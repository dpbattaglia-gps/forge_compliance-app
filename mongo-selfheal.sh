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

# MONGO_SELFHEAL_REPAIR: auto (default) = repair on a single server, never on a replica-set member
# (decided from the mongod command in compose: --replSet, or replSetName in a --config file); on | off force it.
IS_RS=0
for a in "$@"; do case "$a" in --replSet|--replSet=*) IS_RS=1 ;; esac; done
cfg=$(printf '%s\n' "$@" | grep -A1 -E '^(--config|-f)$' | tail -n 1)
[ -n "$cfg" ] && [ -f "$cfg" ] && grep -q "replSetName" "$cfg" && IS_RS=1
REPAIR="${MONGO_SELFHEAL_REPAIR:-auto}"
[ "$REPAIR" = "auto" ] && { [ "$IS_RS" = 1 ] && REPAIR=off || REPAIR=on; }
NODE="${MONGO_SELFHEAL_NODE:-$(hostname)}"
# One line per event the app should tell admins about (the backend reads this folder read-only).
event() {
  local kind="$1" msg="$2" ts; ts=$(date -u +%FT%TZ)
  msg=${msg//\\/\\\\}; msg=${msg//\"/\\\"}
  { mkdir -p "$SNAPDIR" && printf '{"id":"%s-%s-%s","at":"%s","node":"%s","kind":"%s","message":"%s"}\n' "$NODE" "$ts" "$kind" "$ts" "$NODE" "$kind" "$msg" >> "$SNAPDIR/events.jsonl"; } 2>/dev/null
}
log() { local m; m="[forge-selfheal] $(date -u +%FT%TZ) $*"; echo "$m"; { echo "$m" >> "$DB/forge-selfheal.log"; } 2>/dev/null; }
# MONGO_RUN_AS: who mongod runs as when the container starts as root (no `user:` line in compose).
# "mongodb" (the image default, uid 999) or a numeric "uid:gid" matching your NAS folder, e.g. 1000013:1000001.
AS="${MONGO_RUN_AS:-mongodb}"
case "$AS" in *:*) OWN="$AS" ;; *) OWN="$AS:$AS" ;; esac
ROOT=0; [ "$(id -u)" = "0" ] && ROOT=1
handover() {
  if [ "$ROOT" = 1 ] && [ "$AS" != "mongodb" ] && [ "$AS" != "root" ] && [ "${1:-}" = "mongod" ]; then
    # We skip the stock entrypoint here, so do what it does: listen on all interfaces unless the command or a config file says otherwise.
    local a bind=1
    for a in "$@"; do case "$a" in --bind_ip|--bind_ip=*|--bind_ip_all|--config|--config=*|-f) bind=0 ;; esac; done
    [ "$bind" = 1 ] && set -- "$@" --bind_ip_all
    exec gosu "$AS" "$@"
  fi
  exec "$ENTRY" "$@"
}
fix_owner() {
  # Copying the data folder between servers or NAS shares changes its owner. Root can put it back before mongod opens it.
  [ "$ROOT" = 1 ] && [ "$AS" != "root" ] || return 0
  local bad
  bad=$(find "$DB" \( \! -user "${OWN%%:*}" -o \! -group "${OWN##*:}" -o \! -perm -u+rw \) -print 2>/dev/null | head -n 1)
  [ -n "$bad" ] || return 0
  log "data files aren't owned by $OWN (e.g. ${bad#$DB/} is $(stat -c '%u:%g' "$bad")), usually after copying them. Fixing ownership…"
  local was; was=$(stat -c '%u:%g' "$bad")
  if chown -R "$OWN" "$DB" && chmod -R u+rwX "$DB"; then
    log "ownership fixed"
    event ownership_fixed "The database files were owned by $was (usually after copying them) and were changed back to $OWN before MongoDB started. No data was changed."
  else
    log "WARNING: couldn't fix ownership (read-only mount or NAS ACLs?)"
  fi
}

[ "${MONGO_SELFHEAL:-1}" = "1" ] || handover "$@"
# Only for a plain `mongod` start; anything else (e.g. mongosh) passes straight through.
case "${1:-mongod}" in mongod|-*) ;; *) handover "$@" ;; esac
fix_owner
# A read-only keyfile copied between servers often has the wrong owner or mode, and mongod refuses it.
# Use a private copy owned by the run-as user with mode 400 (the original is never changed).
stage_keyfile() {
  local dst=/tmp/forge-keyfile
  if cp "$1" "$dst" 2>/dev/null && chown "$OWN" "$dst" && chmod 400 "$dst"; then echo "$dst"; else echo "$1"; fi
}
if [ "$ROOT" = 1 ] && [ "$AS" != "root" ]; then
  args=(); next=0
  for a in "$@"; do
    if [ "$next" = 1 ]; then a=$(stage_keyfile "$a"); next=0
    elif [ "$a" = "--keyFile" ]; then next=1
    elif [[ "$a" == --keyFile=* ]]; then a="--keyFile=$(stage_keyfile "${a#--keyFile=}")"
    fi
    args+=("$a")
  done
  set -- "${args[@]}"
fi

# Rebuild requested from the app (Settings → Servers): keep a copy, empty the data folder, and let
# MongoDB re-sync this member from the healthy ones. Replica-set members only.
REQ="$SNAPDIR/requests/rebuild"
[ "$ROOT" = 1 ] && mkdir -p "$SNAPDIR/requests" && chmod 1777 "$SNAPDIR/requests" 2>/dev/null
if [ -f "$REQ" ]; then
  rm -f "$REQ"
  if [ "$IS_RS" != 1 ]; then
    log "rebuild request ignored: this isn't a replica-set member"
  elif [ -f "$DB/WiredTiger" ] || [ -n "$(ls -A "$DB" 2>/dev/null)" ]; then
    need=$(du -sk "$DB" | awk '{print $1}'); avail=$(df -Pk "$SNAPDIR" 2>/dev/null | awk 'NR==2{print $4}')
    if [ -z "$avail" ] || [ "$avail" -lt $((need + need / 10)) ]; then
      log "rebuild NOT started: not enough free space in $SNAPDIR to keep a copy (need ~$((need / 1024)) MB)"
      event rebuild_failed "The rebuild of $NODE didn't start: there isn't room in its self-heal folder to keep a copy of the old data (needs about $((need / 1024)) MB). Free some space and press Rebuild again."
    else
      snap="$SNAPDIR/prerebuild-$(date -u +%Y%m%d-%H%M%S)"
      log "rebuild requested: copying the old data to $snap…"
      if ! cp -a "$DB" "$snap"; then
        rm -rf "$snap"
        log "rebuild NOT started: copying the old data failed, nothing was deleted"
        event rebuild_failed "The rebuild of $NODE didn't start: copying its old data failed, so nothing was deleted. Check the disk on that server."
      elif ! find "$DB" -mindepth 1 -delete; then
        log "WARNING: couldn't fully empty the data folder; the copy in $snap is kept"
        event rebuild_failed "The rebuild of $NODE couldn't fully empty its data folder. Its old data is safe in $(basename "$snap"). Check the folder's permissions."
      else
        ls -1dt "$SNAPDIR"/prerebuild-* 2>/dev/null | tail -n +"$((KEEP + 1))" | xargs -r rm -rf
        rm -f "$MARK"
        log "data folder emptied: MongoDB now re-syncs this member from the healthy ones"
        event rebuild_started "$NODE is rebuilding: its old data was copied to $(basename "$snap") in its self-heal folder and it's now copying everything back from the healthy members. That can take a while on a large database; it shows as STARTUP2 until it's done."
      fi
    fi
  fi
fi
if [ ! -r "$DB" ] || [ ! -x "$DB" ]; then
  log "ERROR: Mongo (uid $(id -u)) can't read $DB, which is owned by $(stat -c '%u:%g' "$DB" 2>/dev/null)."
  log "  Fix: on the host run  sudo chown -R $(id -u):$(id -g) <your mongo data folder>"
  log "  Or remove the 'user:' line from the mongo service and set MONGO_RUN_AS=$(id -u):$(id -g); the container then fixes ownership itself on every start."
  event permission_problem "MongoDB on $NODE can't open its data folder: it's owned by $(stat -c '%u:%g' "$DB" 2>/dev/null) but MongoDB runs as $(id -u):$(id -g). Run sudo chown -R $(id -u):$(id -g) on the data folder, or remove the user: line and set MONGO_RUN_AS so it's fixed automatically."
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
  event permission_problem "MongoDB on $NODE couldn't open its data files (Operation not permitted). Check the data folder's owner, NAS ACLs, or whether it's on a share."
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
if [ "$REPAIR" != "on" ]; then
  log "Data files look damaged but automatic repair is OFF (MONGO_SELFHEAL_REPAIR=${MONGO_SELFHEAL_REPAIR:-auto}; replica-set member = off)."
  log "  Replica set: stop this member, empty its data folder and start it again; it re-syncs from the healthy members."
  log "  Single server: restore a backup, or set MONGO_SELFHEAL_REPAIR=on and restart."
  event repair_needed "MongoDB on $NODE didn't start: its data files look damaged and automatic repair is off. On a replica set, empty this member's data folder and restart it so it re-syncs. On a single server, restore a backup or turn repair on."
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
  event repaired "MongoDB on $NODE found damaged data files after an unclean shutdown and repaired them. A full copy of the files from before the repair is in the self-heal folder ($(basename "$snap")). Check recent records look right, then delete that copy."
  handover "$@"
fi
date -u +%FT%TZ > "$MARK"
event repair_failed "MongoDB on $NODE couldn't repair its damaged data files and isn't running. The original files are untouched in the self-heal folder ($(basename "$snap")). Restore from a backup."
log "Repair didn't fix it. Your data is untouched in $snap. Restore from a backup (DR_AND_FAILOVER.md) or contact support with $DB/forge-selfheal.log."
handover "$@"
