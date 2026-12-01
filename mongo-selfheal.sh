#!/bin/bash
# Forge Compliance — MongoDB self-heal start-up (wraps the stock mongo image entrypoint).
#
# Each start:
#   1. Fixes data-folder ownership (only when the container runs as root).
#   2. Runs a private trial start (localhost, port 27099). This replays the WiredTiger
#      journal, MongoDB's normal crash recovery after a power cut or crash.
#   3. If the trial fails because the data files are damaged:
#        - copies the whole data folder to /data/selfheal-backup first
#          (no repair runs without that copy),
#        - runs `mongod --repair` once, then tries again.
#      Permission or disk-full errors are reported, never "repaired".
#   4. Hands over to the normal entrypoint.
#
# Turn it off with MONGO_SELFHEAL=0. Progress is in `docker logs` and in
# /data/db/forge-selfheal.log.
set -u
DB="${MONGO_SELFHEAL_DBPATH:-/data/db}"
SNAPDIR="${MONGO_SELFHEAL_BACKUP_DIR:-/data/selfheal-backup}"
KEEP="${MONGO_SELFHEAL_KEEP:-2}"
MARK="$DB/.forge-selfheal-failed"
CHECK_LOG=/tmp/forge-selfheal-check.log
ENTRY="${MONGO_SELFHEAL_ENTRY:-/usr/local/bin/docker-entrypoint.sh}"

log() { local m; m="[forge-selfheal] $(date -u +%FT%TZ) $*"; echo "$m"; { echo "$m" >> "$DB/forge-selfheal.log"; } 2>/dev/null; }
# MONGO_RUN_AS: who mongod runs as when the container starts as root (no `user:` line in compose).
# "mongodb" (the image default, uid 999) or a numeric "uid:gid" matching your NAS folder, e.g. 1000013:1000001.
AS="${MONGO_RUN_AS:-mongodb}"
case "$AS" in *:*) OWN="$AS" ;; *) OWN="$AS:$AS" ;; esac
ROOT=0; [ "$(id -u)" = "0" ] && ROOT=1
handover() {
  if [ "$ROOT" = 1 ] && [ "$AS" != "mongodb" ] && [ "$AS" != "root" ] && [ "${1:-}" = "mongod" ]; then exec gosu "$AS" "$@"; fi
  exec "$ENTRY" "$@"
}
fix_owner() {
  # Copying the data folder between servers or NAS shares changes its owner. Root can put it back before mongod opens it.
  [ "$ROOT" = 1 ] && [ "$AS" != "root" ] || return 0
  local bad
  bad=$(find "$DB" \( \! -user "${OWN%%:*}" -o \! -group "${OWN##*:}" -o \! -perm -u+rw \) -print 2>/dev/null | head -n 1)
  [ -n "$bad" ] || return 0
  log "data files aren't owned by $OWN (e.g. ${bad#$DB/} is $(stat -c '%u:%g' "$bad")), usually after copying them. Fixing ownership…"
  chown -R "$OWN" "$DB" && chmod -R u+rwX "$DB" && log "ownership fixed" || log "WARNING: couldn't fix ownership (read-only mount or NAS ACLs?)"
}

[ "${MONGO_SELFHEAL:-1}" = "1" ] || handover "$@"
# Only for a plain `mongod` start; anything else (e.g. mongosh) passes straight through.
case "${1:-mongod}" in mongod|-*) ;; *) handover "$@" ;; esac
fix_owner
if [ ! -r "$DB" ] || [ ! -x "$DB" ]; then
  log "ERROR: Mongo (uid $(id -u)) can't read $DB, which is owned by $(stat -c '%u:%g' "$DB" 2>/dev/null)."
  log "  Fix: on the host run  sudo chown -R $(id -u):$(id -g) <your mongo data folder>"
  log "  Or remove the 'user:' line from the mongo service and set MONGO_RUN_AS=$(id -u):$(id -g); the container then fixes ownership itself on every start."
  handover "$@"
fi
# A fresh, empty volume needs nothing else.
[ -f "$DB/WiredTiger" ] || handover "$@"

RUN=()
if [ "$ROOT" = 1 ]; then
  mkdir -p "$SNAPDIR" 2>/dev/null
  [ "$AS" = "root" ] || RUN=(gosu "$AS")
elif [ ! -w "$DB" ] || [ ! -r "$DB/WiredTiger.wt" ] || [ ! -w "$DB/WiredTiger.wt" ]; then
  log "ERROR: the data files belong to $(stat -c '%u:%g' "$DB/WiredTiger.wt" 2>/dev/null), but Mongo runs as $(id -u):$(id -g), so it can't open them."
  log "  Fix: on the host run  sudo chown -R $(id -u):$(id -g) <your mongo data folder>"
  log "  Or remove the 'user:' line from the mongo service and set MONGO_RUN_AS=$(id -u):$(id -g); the container then fixes ownership itself on every start."
  handover "$@"
fi

fs="$(stat -f -c %T "$DB" 2>/dev/null)"
case "$fs" in nfs*|cifs|smb*|fuse*) log "WARNING: /data/db is on a '$fs' filesystem. MongoDB needs a local disk; network shares cause corruption." ;; esac

trial() {
  : > "$CHECK_LOG"
  [ "$ROOT" = 1 ] && chown "$OWN" "$CHECK_LOG" 2>/dev/null
  if "${RUN[@]}" mongod --dbpath "$DB" --bind_ip 127.0.0.1 --port 27099 --fork --logpath "$CHECK_LOG" >/dev/null 2>&1; then
    "${RUN[@]}" mongod --dbpath "$DB" --shutdown >/dev/null 2>&1
    return 0
  fi
  return 1
}

log "checking the database files (an unclean shutdown is recovered here automatically)"
if trial; then
  rm -f "$MARK"
  log "database OK — starting normally"
  handover "$@"
fi

log "trial start failed. Last lines of mongod's log:"
grep -E '"s":"(E|F)"' "$CHECK_LOG" | grep -v BACKTRACE | tail -n 8 | sed -E 's/.*"msg":"([^"]*)"(.*"message":"([^"]{0,160}))?.*/\1 \3/' | while read -r l; do log "  $l"; done

if grep -qiE "Operation not permitted|Permission denied|EACCES|EPERM" "$CHECK_LOG"; then
  log "Permission problem, not corruption: no repair attempted. Files are owned by $(stat -c '%u:%g' "$DB/WiredTiger.wt" 2>/dev/null); Mongo runs as ${RUN[*]:-uid $(id -u)}."
  log "  If ownership already matches, check for NAS ACLs or a read-only mount, or a Synology share / Drive / ShareSync folder (DR_AND_FAILOVER.md section 1)."
  handover "$@"
fi
if grep -qiE "No space left|ENOSPC" "$CHECK_LOG"; then
  log "Disk full. Free some space; no repair attempted."
  handover "$@"
fi
if ! grep -qiE "corrupt|checksum|WT_PANIC|WT_TRY_SALVAGE|WT_ERROR|unable to read|--repair|salvage" "$CHECK_LOG"; then
  log "The failure doesn't look like damaged data files, so no repair was attempted. Check the lines above."
  handover "$@"
fi
if [ -f "$MARK" ]; then
  log "An automatic repair already ran and didn't fix it ($(cat "$MARK")). Not retrying: restore from a backup or get help. Pre-repair copies are in $SNAPDIR."
  handover "$@"
fi

need=$(du -sk "$DB" | awk '{print $1}')
mkdir -p "$SNAPDIR" 2>/dev/null
avail=$(df -Pk "$SNAPDIR" 2>/dev/null | awk 'NR==2{print $4}')
if [ -z "$avail" ] || [ "$avail" -lt $((need + need / 10)) ]; then
  log "Not enough free space in $SNAPDIR for a safety copy (need ~$((need / 1024)) MB). Repair skipped so no data is put at risk."
  handover "$@"
fi
snap="$SNAPDIR/prerepair-$(date -u +%Y%m%d-%H%M%S)"
log "copying data to $snap before repairing…"
if ! cp -a "$DB" "$snap"; then
  log "Safety copy failed. Repair skipped."
  rm -rf "$snap"
  handover "$@"
fi
ls -1dt "$SNAPDIR"/prerepair-* 2>/dev/null | tail -n +"$((KEEP + 1))" | xargs -r rm -rf

log "running mongod --repair (this can take a while on a large database)…"
: > /tmp/forge-selfheal-repair.log; [ "$ROOT" = 1 ] && chown "$OWN" /tmp/forge-selfheal-repair.log 2>/dev/null
"${RUN[@]}" mongod --dbpath "$DB" --repair --logpath /tmp/forge-selfheal-repair.log >/dev/null 2>&1
if trial; then
  rm -f "$MARK"
  log "repair succeeded. Starting normally. The original files are kept in $snap; delete it once you're happy."
  handover "$@"
fi
date -u +%FT%TZ > "$MARK"
log "Repair didn't fix it. Your data is untouched in $snap. Restore from a backup (DR_AND_FAILOVER.md) or contact support with $DB/forge-selfheal.log."
handover "$@"
