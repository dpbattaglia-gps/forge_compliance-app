# Changelog

All notable changes to the Forge Compliance product are documented here.
Newest release first.

## v1.3.155 — 2026-12-22

### Purchasing
- PO Inbox now auto-matches purchase orders to related quotes and jobs, so status updates without manual handling.
- PO Inbox now flags over-assignment and lets you confirm before allocating too much against a PO.
- PO details now show quotes and jobs side by side, with suggested matches folded into the same view.
- PO emails now keep attachments from earlier mailbox polls and can read scanned PDFs and photos more reliably.
### Jobs
- Job closing now follows a configurable rule: sent, paid, or manual.
- Jobs with unfinished milestones cannot be closed.
- The job status previously labeled Scheduled now appears as Created.
- You can now email the client that works are complete from jobs without a report.
- You can now request a new invoice from a job, including from the completion email flow.
### Service reports
- Report review now highlights the stage-one outcome above the notes.
- The send dialog now opens with only this job’s files selected, with an option to include equipment history.
- Service report emails now include outcome and next-steps tokens.
- The default service report email body now includes the outcome summary.
### Quotes
- Optional quote extras now appear below the totals in a grouped layout.
### Sign-off and follow-up
- Accepted quotes no longer close their follow-up flag immediately.
- Follow-up flags now stay open until the linked job is done and marked complete, or the job is closed.
- Reviewers can now close partial follow-up flags from the origin-flag panel.
### Reports and PDFs
- Site status reports now include clearer summary buckets for current, client, scheduled, and next service.
- Site status report PDFs now include an at-a-glance section.

## v1.3.154 — 2026-12-16

### PO Inbox
- All email attachments are now preserved and previewable, except inline signature and logo images.
- You can open each attachment in its own tab, alongside the email message.
- You can mark which attachment is the purchase order, so allocation uses the right file.
- The PO document is clearly flagged, with an option to mark it as “not the PO.”
- Expired, lapsed, and declined quotes now appear in PO matching suggestions.
- Attachments sent with the PO now make that quote a stronger match, and the best match can be preselected.
- Manual quote search now includes every quote except superseded revisions.

## v1.3.153 — 2026-12-16

### Access control
- Purchase orders now have their own access switch, so you can control PO Inbox separately from Quotes.
- PO Inbox access still follows Quotes by default, so existing quote permissions keep working until you change them.
- PO Inbox permissions now cover the inbox, routes, and attachments.
### Reports
- You can mark job types as not report-tracked when reports are not required for that work.
- You can also override report tracking on individual jobs from the Job Overview report section.
- Jobs that are exempt from report tracking are removed from due lists, tiles, and notifications.

## v1.3.152 — 2026-12-15

### PO Inbox
- Added a new PO Inbox where users can upload PO PDFs or pull them from the connected mailbox.
- Forge extracts PO number, client, total, and line items, then suggests matching quotes or jobs to allocate against.
- POs stay open until fully assigned, with partial allocations kept open for the remaining amount.
- Multi-target POs can be split across several jobs or quotes with separate amounts and line items.
- PO revisions are grouped by PO number and client so related updates stay together.
### Service reports
- Added AI-assisted sign-off classification in Review & Sign when a report is not on the first-stage gate.
- Users can review or edit the classification before moving forward.
### Settings
- Added PO mailbox settings so admins can configure the mailbox used for PO imports.

## v1.3.151 — 2026-12-14

### Reports
- You can reposition a signature on an approved service report without revoking approval, while keeping the original approval date, status, and audit trail.
- Signed reports now preserve the exact signature size and box spacing you placed, so the burned-in stamp matches the preview.
- The report review screen now includes a Reposition signature action for approved reports.

## v1.3.150 — 2026-12-07

### Reports
- Very large report pages are now split into browser-friendly sizes, improving PDF opening on Safari and iPads.
- Managers can open report files without permission issues blocking access.
- The report review screen now shows the photo pop-up correctly.
- Approved reports now include the latest review state in their workflow.
### Users
- User profiles now support an admin opt-out setting.
- The Users page now lets admins manage that opt-out setting.

## v1.3.149 — 2026-12-04

### Access Control
- Access Control now groups finer permissions under each area so you can manage access in smaller, clearer sections.
- Each permission includes an info tooltip that explains what Off, Read, and Write allow.
- New access settings start matched to each person’s existing Jobs access, so no one’s permissions changed when this launched.
### Jobs
- Jobs now support better linking to quotes while you build or edit a job.
### Documents
- File uploads now include a drop-zone helper to make adding files easier.
- Purchase order files and document pack uploads have a smoother attachment flow.
### Reports
- Report review and approval screens were updated to reflect the new access rules.
### Invoices
- The invoice details dialog was refreshed to make reviewing invoice information easier.

## v1.3.148 — 2026-12-03

### Quotes
- Quote PDFs now always show the quote number in the reference field.
- New quote tokens let you print the quote revision or the client PO separately.
- Approved quotes now use the approval date as the issue date.
- Approved quotes also push the valid-until date forward by the same number of days.

## v1.3.147 — 2026-12-03

### Quotes
- You can now undo an accepted, declined, or converted quote back to Sent with a required note.
- Revisions now update the existing job’s PO instead of creating a second job.
### Servers
- The Servers tab now includes a Rebuild action for recovering a cluster.
- The Servers tab now shows start-up history so you can review past launches.
### Reliability
- Fixed a backend start-up issue that could stop the app from launching.

## v1.3.146 — 2026-12-01

### Setup
- The Docker Compose setup was updated so single-server and replica-set installs use the right settings for each mode.
- Single-server setups now honor more values from your `.env` file.
- MongoDB keyfile handling was added for multi-node setups.
- The repair toggle remains available for single-server installs and is disabled automatically for replica-set installs.

## v1.3.145 — 2026-12-01

### Platform
- Mongo startup repair now runs automatically on single-server and replica-set deployments, and admins get one in-app and email notice when it makes changes.

## v1.3.144 — 2026-12-01

### Business
- Main service pricing now rolls each job’s price into the correct main service total.
### Jobs
- Clicking a next-step flag now opens one centered window to view and update all open flags.
- Next-step notes and updates are easier to review in the job follow-up report.
- Tooltips now help explain more job fields and actions.
- The job create flow now includes main service selection.
### Reports
- The job follow-up report now uses a cleaner layout for next steps.
### Settings
- MongoDB can now recover file ownership after a restart issue without manual repair.

## v1.3.143 — 2026-11-20

### Jobs
- Jobs now show known issues more clearly so teams can see what needs attention after a visit.
- Job next steps now reflect the new outcome-and-flag setup for clearer follow-up action.
### Service reports
- Service reports now separate visit outcome from follow-up flags, so teams can record what happened and what comes next.
- New follow-up flags can mark work for return visits, quotes, investigation, education, or manager review.
- Report completion now uses the new flag rules, including cases that should stay open for follow-up.
### Settings
- Report workflow settings now use the new simplified outcome-and-flag model.
- Managers can configure how report outcomes trigger follow-up flags and next steps.
### Compliance
- Compliance views now use the updated report workflow logic for service follow-up and completion handling.

## v1.3.142 — 2026-11-20

### Jobs
- Job linking now only shows jobs for the same client and site, making it easier to pick the right existing job.
- The jobs table now shows next-step flags at a glance.
### Compliance
- Client competency rules can now be edited in the app.
- Compliance checks now use the updated competency and role rules for client access.
### Quotes
- Quotes can now be limited to selected sites.
- Quote screens now support choosing which sites are included.
- Quote PDFs and documents now include the selected site information.
### Reports
- Job follow-up reports now show the updated next-step details more clearly.
- Step-pathway reports now better reflect the new workflow and role rules.
### Suppliers
- Supplier details now show the updated role and site-related compliance information.
### PDF viewing
- The app now serves PDF viewer assets correctly in self-hosted setups, so report review and related PDF views load properly.

## v1.3.141 — 2026-11-19

### Site reports
- Users can now open and generate a site report from a site’s overview and client pages.
- Site reports now include the site’s jobs, equipment, photos, documents, quotes, and service history in one PDF.
- Site report PDFs now respect the selected site report layout and quote details.
- Site reports now open in a dedicated dialog for easier review before download or sharing.
### Sites
- The sites list and site overview now surface the new site report action more clearly.
### Frontend performance
- The app build is much faster again after removing an unnecessary PDF viewer dependency from the browser bundle.

## v1.3.140 — 2026-11-19

### Jobs
- The job page header now shows a cleaner summary with the service number, job title, address, current status, and next-step count.
- Outcome flags now follow the job through to closed, so quote-required steps stay linked as the job progresses.
- Short flag labels now appear in the job flow, making outcome statuses easier to scan.
- The job page now shows related steps more clearly, helping you see what follows next.
### Quotes
- Creating or sending a quote now links it back to the job’s required outcome step.
- Quote-related follow-up steps now stay tied to the right job outcome as work moves forward.
### Reports
- Service reports now use the updated step flow so follow-up actions are shown in the correct order.
- Report workflow dialogs now include the latest flag-label behavior.

## v1.3.139 — 2026-11-19

### Admin and settings
- Admins can now see navigation usage, showing which pages and links teams use most.
- The sidebar order settings now make it easier to reorder menu items.
- Email templates can now be edited for compliance and report messages.
### Jobs and follow-ups
- Job follow-ups now show more complete details to help teams review next steps faster.
- Job outcomes are now tracked more clearly from the job workflow.
### Quotes
- The quote toolbar has been streamlined to make quote actions quicker to reach.
- Quote terms have been updated to better support quote setup and review.
### Sites
- Site overview is now available, giving a clearer summary of each site in one place.
- Site status badges now show the current site state more clearly in lists and overview screens.
### Compliance and reports
- Compliance screens now surface more relevant company compliance information.
- Service report review has been refined to make checking reports easier.

## v1.3.138 — 2026-11-19

### Quotes
- Older quote links now keep working when the quote page can load but its data request was blocked.
- Customers can open quote acceptance pages through the public link more reliably.
### Jobs
- Job pages now show status, outcome, and open next steps directly under the job title.
- You can change a job’s status or outcome from the job page.

## v1.3.137 — 2026-11-19

### Quotes
- Clients can now open quote packs online, view included documents, and must accept the pack terms before approving a quote.
- Quote emails now support more flexible sending options for packs and recipients.
### Jobs
- You can now set next steps in bulk from the jobs list.
- Job outcome and next-step details are now easier to capture from job records.
### Service reports
- Report follow-up prompts are now clearer and better integrated into the report workflow.
- Access to report follow-up steps now respects the report gate more consistently.
### Settings
- Email template settings now include the new quote and notification wording used in this release.
- Report workflow settings now reflect the updated follow-up and approval flow.

## v1.3.136 — 2026-11-18

### Quotes
- Forge can now generate exact PDFs for quote templates, client emails, and supplier agreements when Gotenberg is installed.
- Quote template settings now show whether exact PDF generation is available.
- Quote revisions no longer lose your unsaved edits when you click Xero actions.
- Xero update, lodge, and retry buttons stay disabled until you submit or cancel a quote revision.
- Quote terms now support the same rich text formatting as other editable fields.
- Quote descriptions and introductions now use the font, size, and color you set in the Word template.
- Preview as client now shows formatted quote text and placeholder highlights correctly.
### Documents and agreements
- Client emails now use exact PDF generation when Gotenberg is available.
- Supplier agreement PDFs now use exact PDF generation when Gotenberg is available.

## v1.3.135 — 2026-11-18

### Quotes
- Added text formatting tools for quote introduction and client-facing lines.
- Quote PDFs now preserve long text across pages with repeated headings and better column alignment.
- Quote PDFs and previews now include client ABN, ACN, and address details.
### Clients
- Client details now show ABN, ACN, and address information more clearly.
### Suppliers
- Supplier details now show ABN, ACN, and address information more clearly.
### Agreements
- Agreement documents now include client ABN, ACN, and address details.

## v1.3.134 — 2026-11-18

### Quotes
- Word template uploads now work in self-hosted Docker deployments by including the required document-filling support in the runtime image.

## v1.3.133 — 2026-11-18

### Quotes
- Upload checks now let harmless field-name typos through with an amber warning.
- Upload checks now block broken template fields with a clearer message and guidance on where to fix them.
- Server-side template errors now show “Server setup issue — your file is fine” so users know the problem is not their document.

## v1.3.132 — 2026-11-18

### Text checks
- Grammar checks now recover from messy AI responses, so users are less likely to see a spinner instead of results.
- The result panel now shows the last check time and whether changes were found, needed, or failed.
- Each text box now shows its own check status, including no changes, changes shown, failed, or timed out.
### Quote templates
- You can upload multiple Word templates at once.
- Forge now converts .doc and .odt template files to .docx during upload when LibreOffice is available.
- If conversion tools are missing, Forge now tells you clearly what to install.

## v1.3.131 — 2026-11-18

### Quotes
- Quote section headers now use a cleaner, consistent layout with aligned icons and spacing.
- Xero lodge and update actions now live in the Xero chip, keeping quote actions easier to find.
- The price check button now sits beside the review steps for quicker access.
- Quote review now shows Step 1 and Step 2 side by side, with clearer status details on Step 2.
- STC findings now use tabs for To fix, Fixed, Reviewed, and Saved answers.
- You can now act on each finding inline with quick fix, dismiss, and expand controls.
- The review summary now shows how many items need review, need fixing, and have been reviewed.

## v1.3.130 — 2026-11-18

### Admin
- Notification routing now uses a searchable list with a separate editor, plus more settings for digests and sign-on rules.
- You can target notification recipients by role or tag, and see a live preview of reachable recipients.
- Webhooks now use a split layout with triggers, delivery log, and custom triggers grouped in one place.
- Manager assignments are now managed per person, with search, company grouping, and a no-manager filter.
- Access control now uses one streamlined screen for roles, tags, and people.
### Training
- Contractor managers now see only the Training Matrix for their own company.
- Contractor employees no longer get full training page access by default.
### Service Reports
- Contractors without report access can only view or download service reports they created.
- Report file access now follows the same contractor restrictions.

## v1.3.129 — 2026-11-18

### Email
- Email templates now support custom sender names and reply-to addresses, so outgoing mail can come from the right person or team.
- More email types are now fully templated, including quotes, service reports, job documents, project deliverables, cancellations, agreements, and supplier notices.
- The Email Templates settings page now lets you search, edit, preview, copy placeholders, and reset templates from one screen.
- Email log counts can now include each recipient in To, CC, and BCC, matching per-recipient delivery reporting.
- Email log entries now show template and sender details for easier tracking.

## v1.3.128 — 2026-11-18

### Quotes
- The quote builder is cleaner, with the main header and toolbar on one line and view settings moved into the more menu.
- Optional client lines can now be toggled like other quote lines and are grouped as “Optional extras” in section layout.
- The intro section is collapsible and remembers your choice for each quote.
- You can add lines faster from past quotes, building blocks, or the catalogue, with a quicker add-line action in each section.
- Forge now checks quote wording for grammar and consistency, with inline suggestions you can accept or reject.
- You can run a full text check from the quote review flow and manage spelling style in Settings.
### Documents
- Companies can now use their own Word template for quotes and download quote documents as .docx files.
- Quote PDFs, packs, and public PDFs now use the selected Word template.
- Exact Word-to-PDF rendering now depends on LibreOffice and the required fonts being available on your server.

## v1.3.127 — 2026-11-17

### Quotes
- Choose how the internal margin panel appears: floating, pill with side panel, bottom card, or always-open on wide screens.
- Override automatic labour, hourly, call-out, and day-line values directly on the quote line, with undo back to automatic.
- Enter a typed labour rate or day line hours to replace the calculated amount, including client rates and SLA discounts.
- Mark client-facing quote lines as optional so they can be excluded from the main total and shown separately.
- Send optional items to clients on the public quote page and acceptance dialog, where they can be added during acceptance.
- Show optional items separately in the PDF, either inline or in their own section.

## v1.3.126 — 2026-11-17

- Maintenance release.

## v1.3.125 — 2026-11-17

### Jobs
- You can now select multiple jobs and bulk edit status, job type, tasks, people, client, site, quote, PO, invoice number, and invoice state.
- Bulk edits respect each job’s usual validation, and any jobs that can’t be changed are skipped with a reason.
- Jobs list selection follows your current filters, search, and tab, with a bar showing how many jobs are selected.
- You can now edit jobs that are not yet invoiced, including invoice-related fields where you have access.
### Columns
- Invoice and Commercial are now separate columns, so choosing one no longer changes the other.
- Invoice number now appears in the Invoice column, with older layouts converted automatically.
- The Commercial column now shows quote, PO, and invoice icons in one compact strip.
- Admins can save a column layout as the company default for Jobs, Equipment, and Sites.
- You can reset your columns back to the company default from the Columns picker.
### Sites
- Sites now support the same bulk selection and bulk edit workflow as Jobs.
- Sites now use the updated column preferences, including company defaults.

## v1.3.124 — 2026-11-17

### Quotes
- Supporting documents now open in the browser, including PDFs, images, emails, Office files, CSVs, text files, and ZIP contents.
- Email previews now show the message body safely and let you download attached files.
- Quote History now logs document activity, PDF views, AI price checks, STC reviews, and edited fields.
- Quote History updates immediately, so new activity appears without refreshing.
- Payment terms are no longer added to new quotes automatically.
- Deleting a quote now also removes its unshared supporting files.
### Xero
- Quotes now check Xero status while lodging or updating, so write-back errors appear without reloading.
- The error chip now opens the full Xero error and a retry option.
- Quote numbers now resolve to the current revision when checking Xero status or write-backs.
### Admin and audit
- More quote, settings, compliance, integration, and licence changes now appear in the admin audit log with readable names.
- Missing records now return a not found response instead of being handled as updates.

## v1.3.123 — 2026-11-17

### Suppliers
- Suppliers now have one insurance register with required, minimum cover, policy, status, and actions in each row.
- You can override insurance requirements per row, including automatic, required, and not required.
- PI is now exempt when there is no design work, and that exemption is applied across supplier checks and alerts.
- Contractor managers can view their own company’s insurance requirements and gaps, but cannot edit them.
### Agreements
- You can create supplier agreement templates in Settings using Word, PDF, or built-in Forge templates with tokens.
- Supplier agreements now support prepare, send, review, sign, request changes, and countersign flows.
- Fully signed agreements are locked, saved as a final PDF with signatures and signing certificate, and older versions are marked superseded.
- Supplier agreements can now be sent for signature from the supplier page.
### Compliance
- The AI supplier review has moved into the Compliance section.
- Audits are now shown only in the Audits section.
### Supplier profile
- Suppliers now have a registered address field used in agreement templates and signing.

## v1.3.122 — 2026-11-16

### Jobs
- Jobs with bad due-date data now stay visible, so one broken record no longer stops the whole Jobs list from loading.
- Jobs with unreadable due dates now appear without a due date instead of causing an error.
- State names are now accepted in different formats, and unknown states fall back to national holidays.
### Dashboard, Approvals, Compliance, and Notices
- Due-date calculations used across dashboard tiles, approvals, compliance, and daily notices are now more resilient to bad job data.

## v1.3.121 — 2026-11-16

### Jobs
- Jobs now show a “Next visit” column so you can see the upcoming service date at a glance.
### Email
- Fewer email notifications are sent for update notices, reducing unnecessary inbox noise.
- The new email log lets you review sent messages, their status, and AI-assisted checks.
- Update notices now support configurable send times and notice-hour rules.
### Settings
- API keys can now be restricted by IP, proxy hops, and other rules for tighter access control.
- API keys can be grouped by scope so each key only accesses the areas it needs.
- Integration settings are now split into clearer tabs for single sign-on, email, and accounting connections.
### Suppliers
- You can now exempt suppliers from Professional Indemnity insurance requirements when appropriate.
### Reports
- Report workflow settings have been simplified to make managing report submission and review easier.

## v1.3.120 — 2026-11-16

### Settings
- The accounting status map moved to Settings under Integrations, and it no longer appears in the Quote library.
- You can now rename OEMs in the catalog settings.
- Supplier requirements are now easier to manage from Settings with a clearer checklist layout.
### Suppliers
- A new supplier advisor helps you review supplier requirements and recommended actions in one place.
- Supplier details now include a clearer requirements checklist.
- Supplier pages now surface insurance applicability more clearly.
### Assets
- Assets can now show attached files and documents directly from the asset record.
- Asset certificate handling was expanded to better support compliance documents.
### Jobs
- Jobs now link quotes more clearly, with better quote selection and display in the job view.
- Job list columns were updated to show more useful quoting and invoicing details.
- Mobile job details were updated to match the latest job workflow.
### Quotes
- Quote terms suggestions were improved to help you add the right wording faster.
- The quote builder and quote library now reflect the latest terms and status updates.
### Invoicing
- Invoice badges and invoice details were updated for clearer billing status at a glance.

## v1.3.119 — 2026-11-16

### Quotes
- Quote details now keeps Pricing factors visible again.
- The Check prices action has moved into the top toolbar for quicker access.
- New quotes now open with the next-step price card visible straight away.
- Quotes now use three tabs for the main quote, supporting documents, and payments.
- Quote follow-ups now appear on the Compliance timeline, grouped by follow-up or valid-until date.
### Tasks
- Task types can now include SWMS/JSA documents for the job.
- The task editor now lets you configure SWMS/JSA documents more easily.
### Compliance
- The Compliance page now includes quote follow-ups as a filterable item.
- Overdue report deadlines now follow business-day rules.
### Suppliers
- Insurance requirements can now be set by supplier role.
- Supplier insurance settings are easier to manage from the supplier screen.
### Documents
- Document packs and send-document flows now better support the updated quote and job document options.

## v1.3.118 — 2026-11-15

### Mobile Actions
- The mobile Actions screen now includes the same team items as desktop, including missing or expired competencies, due service reports, and due supplier checks.
- Managers can send a reminder from team competency gaps on mobile.
- The “For you” section now shows your assigned checks and actions, plus SWMS/JSA packs not ready for upcoming jobs and service reports due on your jobs.

## v1.3.117 — 2026-11-14

### Quotes
- Saved quotes can now include supporting documents such as emails, PDFs, spreadsheets and supplier pricing notes.
- Default clause sets can now be applied in the quote builder to speed up quote creation.
- The quote builder has been streamlined with a cleaner start flow and improved line-item entry.
### Compliance and actions
- A new QMS Planner replaces Checks & Actions with separate views for scheduled checks and actions.
- You can now create, edit and manage checks and actions from dedicated planner forms.
- The planner highlights overdue checks, checks due this week and open actions at a glance.
### Profile and training
- Your profile now shows which competencies and licences are required for your upcoming jobs.
- Missing or expired competencies can be added or renewed directly from the profile or My Actions.
- Competency tasks are counted once per skill, even if multiple jobs need the same one.
- Company compliance items now count correctly in your action totals.
### Jobs
- Job creation now surfaces required competencies earlier so you can see fit before saving.
- Job details now show clearer competency matching for the assigned team.
### Settings
- Competency and gap settings now include more control over how required skills and action counts are handled.

## v1.3.116 — 2026-11-13

### Access control
- You can now restrict who can edit job equipment and job notes separately, with contractor managers blocked by default.
- Existing custom roles kept their current level of access, so this change only takes effect when you adjust it.
- Editing job equipment now checks access to that specific job, not just general job-edit rights.
### Documents and packs
- SWMS/JSA packs now let you choose whether edited-and-restored content stays approved or needs fresh sign-off.
- Other document types can now use the same prepare, review, sign, and reuse flow.
- Signed packs with high-severity AI findings now lose reusable approval.
### Checks and approvals
- AI review badges now show when a document has been checked.
- You can now open and approve notes from the approvals screen.
### Jobs
- Project engineers assigned to a job can now send client documents themselves.
- Job equipment and notes are now read-only for users without the right access.
- You can now add and edit job equipment from the job screen when your role allows it.
### Quotes
- Contractor managers no longer see client totals on jobs and quotes they cannot access.
### Suppliers
- Supplier audits now have dedicated settings and a public audit page for sharing evidence.
- The supplier QA area now supports audits and review of supplier responses.

## v1.3.115 — 2026-11-12

### Settings
- You can now set how many minutes before a server update staff are warned.
- The server update email template is now editable from Email Templates.
- Scheduled updates now send a warning email before the update starts.
### Server updates
- Pending updates now show an amber banner with a Cancel update button.
- Cancelling a scheduled update now sends staff an all-clear email.
- The deployment webhook now runs at the warning time, so scheduled updates still happen on time.
### Tools
- Tool asset-booking scans now load faster.
### Jobs
- Deliverables and job files now use stricter job-scope access checks.
### Suppliers
- The suppliers overview now loads clients more efficiently.

## v1.3.114 — 2026-11-12

### Tasks & Deliverables
- Tasks and deliverables now share a cleaner table view with filters, search, and separate create buttons.
- Deliverable types can start from a document template, require client review, and optionally require client sign-off.
- Service tasks still use report templates, while deliverables use output settings and milestone percentages.
### Projects
- Project jobs now show a Deliverables tab with file upload, issue tracking, and client sign-off status.
- Issuing a deliverable emails the pack and marks its files as issued.
- Project billing can pre-fill milestones from deliverables and records invoiced milestones for Xero.
### Catalogs
- Catalogs is now a single searchable explorer for job, document, people, equipment, supplier, and job status lists.
- You can reorder and edit catalog options in place, and saved order now drives dropdowns.
### Suppliers
- Supplier settings now include editable supplier types and a requirements catalogue for compliance checks.
- The supplier page now guides verification with upload, attestation, AI review, and approve or reject steps.
- Supplier audits now show whether blocking requirements are outstanding or complete.
- Supplier agreements and contacts have been reorganised for easier tracking.
### Tools
- Jobs and task types can now define required tools, including who brings them and how many are needed.
- Adding a matching task type to a job auto-adds its required tools, with job-level overrides allowed.
- Job tools can be booked against assets, and clashes with other open jobs are flagged without blocking.
- Crew-assigned assets now appear as booked on their rostered jobs and show up in sign-on and dispatch emails.
### Sign-on
- The mobile sign-on page now shows the crew’s tool list so workers can confirm what they bring.

## v1.3.113 — 2026-11-12

### Project jobs
- Project jobs now have their own form profile, separate from service jobs.
- Project creation now includes a brief, deliverables, team roles, and optional site details.
- Project pages now show a brief card with scope, disciplines, dates, and deliverables.
- Task types can now be marked for Service, Project, or Both, with filters and clearer badges.
- New project disciplines and project team roles lists make project setup more structured.
### Suppliers
- Suppliers now open to a full supplier page with summary details and one place for compliance, insurances, agreements, people, contacts, audits, and notifications.
- The suppliers list is now a scan-friendly table with compliance, insurance, audit, and contact columns plus faster filtering and sorting.
- Supplier insurance records now use an inline register with expiry tracking, certificate upload, AI prefill, and approve actions.
- Contractor managers can upload their own insurance records, while approval stays with the right team.

## v1.3.112 — 2026-11-11

### Compliance
- Contractors are now tracked as companies, with a daily compliance status based on insurance, agreements, audits, tickets, training, and accepted invites.
- You can view contractor company compliance on Suppliers, Compliance, and My Training, with exports including the new company category.
- Admins can set the baseline insurance and agreement rules used to score contractor companies.
- AI can review signed agreement PDFs and flag whether they appear signed and what insurance minimums they specify.
### Notifications
- Company compliance issues now notify the company’s contacts immediately, then weekly until resolved.
- Contractor companies can have a designated compliance manager who manages the contact list.
- Individual worker compliance notices now copy the company’s contacts.
### Server updates
- Update notices now go only to active, fully set-up accounts, skipping pending invites, suspended users, and people without an email.
- The update settings page now shows who will be notified and how many people will be skipped.
- When an update is about to start, Forge can email and notify staff in-app with the expected downtime and an optional message.

## v1.3.111 — 2026-11-11

### Jobs
- Job forms now adapt to the selected job type, hiding sections you do not need and using that type’s own work type list where configured.
- Create and edit job screens now use collapsible sections with a quick summary when closed.
- You can now drag to reorder the job menu and company default navigation in Admin settings.
### Admin settings
- Settings cards across admin pages are now collapsible, and your open or closed preference is remembered.
- Job types now let you control which job form sections appear for that type.
- Job type setup now supports separate work type lists for different job types.
### Pickers
- Selection lists keep their scroll position while you tick multiple items, so rows stay in view.
- A “Move checked to top” action now lets you regroup selected items after searching or selecting.

## v1.3.110 — 2026-11-10

### Compliance
- Export filtered compliance schedules to PDF or Excel from the Compliance screen.
- Choose a branded PDF timeline, a table report, or both in one export.
- Export Excel with separate Schedule and Timeline sheets for easier filtering and review.
- Pick, order, sort, and group report columns, and save your preferred column setup.
- Add a report title and reader notes before exporting.
- Include last service, service interval, and last and next site visit dates in the report.
- Send the exported schedule straight to a client’s contacts with a short email note.
### Branding
- Set document header and footer details in Branding settings for compliance exports and quote PDFs.
- Show your logo, company name, contact details, and custom footer text on exported documents.
- Add generated date, author, and page numbers to exported reports.
### Automation
- Schedule a monthly client digest that emails a fresh compliance schedule PDF automatically.

## v1.3.109 — 2026-11-10

### Reports
- Review, sign, and send now follow one guided workflow with clearer buttons at each step.
- Report status badges now show the current stage, from manager review through sent to client.
- Rejecting, uploading a revised report, or revoking restarts the review flow.
- Eligible signers are notified when a report is marked reviewed.
### Task Types
- Task type cards now show a shorter summary with document count, competency count, role rules, and default duration.
- In-house task types now show their attached report template in a dedicated template row.
- Long document and competency lists are collapsed behind a “+N more” link.
### Jobs
- Engineers can download the task type’s report template from the job’s Service Reports section.

## v1.3.108 — 2026-11-09

- Maintenance release.

## v1.3.107 — 2026-11-09

- Maintenance release.

## v1.3.106 — 2026-11-09

### Branding
- You can now place the approval stamp logo above, below, left, or right of the full signature block.
- The signing preview and PDF output now match the chosen stamp layout more closely.
### Admin settings
- Explanatory helper text is now tucked behind info icons across most settings and library pages.
### Job reports
- Service reports now show a short summary line up front, with full send and history details behind an info icon.
### Job files
- File upload guidance is now behind info icons, and AI notes are collapsed into compact chips with an observation flag.
### Access control
- Access Control now uses info icons to hide longer helper text.
### Quotes and pricing
- Quote library, pricing, terms, line fields, and related setup screens now use info icons for helper text.
### Servers
- The Servers card can now show update results per node when your deploy workflow calls back the status.

## v1.3.105 — 2026-11-09

### Settings
- Added a Server updates card showing your current and latest release, with a Check now action and an Update servers now button.
- You can trigger server updates manually with an optional note, and admins get an in-app notification plus a logged request history.
- You can choose automatic update behavior: manual only, immediate on new release, or a scheduled maintenance window by day and time.
- Forge now sends an update_requested webhook payload so your host workflow can pull and restart servers.
- The Servers & updates webhook group now includes update_available and update_requested events.
- The Server updates card warns if no update webhook is connected and links you to webhook setup.

## v1.3.104 — 2026-11-09

### Access control
- You can now preview the app as another person to see their exact sidebar, dashboard, and permissions in read-only mode.
- Preview mode shows a banner with an Exit preview button and automatically ends after an hour.
- Admins can only preview other admins, and every preview is audited.
### Dashboard
- You can choose how many tiles appear per row, from Auto to 8, and your choice is saved for next time.
- Dashboard tiles now show a small up or down trend indicator compared with last month.
### Sign in
- Signing in is more reliable and no longer leaves some users on a blank page.

## v1.3.103 — 2026-11-09

### Dashboard
- You can now choose and reorder your own KPI tiles from the Dashboard.
- Dashboard tiles are limited to sections you’re allowed to access.
- New tiles include report overdue, reports on time this month, actions, compliance alerts, and service and invoicing summaries.
- Each tile opens the matching filtered list so you can act faster.
### Reports
- The report due clock now starts from the engineer’s last actual sign-off when that is later than the scheduled time.
### Jobs
- The jobs list now highlights items that are overdue for report submission.

## v1.3.102 — 2026-11-09

### Jobs
- Jobs now show a Report due status, based on the last scheduled site visit plus your configured deadline.
- Report due badges now show due soon, overdue, and sent on time or late status.
- Jobs can now be filtered by report state, and the last site visit can be shown as a column.
- My Actions now includes service reports due for assigned engineers and service managers.
- New notifications warn the right people before a report is due and while it stays overdue.
### Sites
- The Sites list now has a Columns picker so you can show, hide, and reorder site fields.
- Sites can now display SLA, last service, next service due, equipment count, and job counts.
- Site columns and CSV exports now match your chosen layout.
### Serviced Equipment
- Serviced Equipment now has a Columns picker for base fields and custom specs.
- Your equipment column choices are saved to your account and carried over automatically.
- CSV export now follows the columns you choose.
### Access control
- Access control is now organised into one screen where you can see each person’s permissions at a glance.
- You can switch between person-first and roles-and-tags views.
- Changes now show who is affected, and you can undo them from the toast.

## v1.3.101 — 2026-11-08

### Reports and approvals
- Reports now follow configurable approval gates before sign-off, with per-gate assignees and support for job-specific workflows.
- Reviewers can see the full gate trail, and My Approvals now shows which gate is waiting and who owns it.
- Report outcome flags can now trigger follow-up actions like return visits, draft quotes, and defect tracking.
- Signing is blocked until the first required gate is approved.
### Jobs
- You can now schedule a return job from a follow-up with the new job prefilled and linked back to the original case.
- Job details now show active report holds and related follow-ups, with a resolve action to clear them.
### Quotes and pricing
- Quotes now price SLA-covered sites differently and explain why the price changed.
- You can now create a draft quote directly from a rectification recommendation in a report.
### New job creation
- You can now attach a PO document while creating a new job.
### Clients
- Clients now show an SLA badge and can be filtered to SLA-only.
### Navigation
- Users can now reorder the sidebar menu and save their preferred layout.
- Admins can set the company-wide default sidebar order.

## v1.3.100 — 2026-11-06

### Business
- Added a Business page with revenue, gross profit, jobs, win rate, monthly trends, top clients, and service mix by task type.
- Added date filters for this year, FY, 6/12/24 months, last year, and custom ranges.
- Added a goal planner to set annual revenue and gross profit targets and track pace, gap, and monthly run-rate needed.
- Added sales mix planning to show how many jobs of each service type are needed to close the gap.
- Added a what-if planner so managers can model their own sales mix.
- Added a note for unpriced jobs so missing revenue inputs are easy to find and fix.
### Access control
- Rebuilt access around roles, permission sets, and per-person exceptions.
- Roles now show who a user can see, whether they are in-house, and whether they manage people.
- Added reusable permission sets for common access bundles and special grants like quote approval and report signing.
- Added an effective access view so each person can see where their permissions come from.
- Moved approval and reporting switches into the main access screen.
- Added separate access tabs for people and permission sets.

## v1.3.99 — 2026-11-04

### Jobs
- Each job now shows its site timezone so date and time details are easier to interpret.
### Service reports
- Sign-on times in service reports are shown in the site’s local time with clear timezone labels.
- Daylight saving time is handled automatically for sign-on times in service reports.
### Incidents
- Incident emails now list personnel sign-on times in the correct local timezone.
### Exports
- Attendance CSV exports now show sign-on times in the site’s local time with timezone labels.

## v1.3.98 — 2026-10-27

### Jobs and sites
- Job and site address fields now accept pasted Google Maps links as well as plain street addresses.
- Address links now display a clean place name or pin location instead of the raw URL.
- Open in Google Maps now opens the exact pasted location.
- Directions and Navigate to site now route to the saved pin.
- The jobs map now plots addresses from pasted Google Maps links, including short share links.
### Where you’ll see it
- Address links now work across job details, job lists, client sites, sign-on, and both mobile job screens.
- The map preview now centers on the linked location.

## v1.3.97 — 2026-10-26

### Quotes
- Sent quotes now keep a send history showing who sent them, when, to whom, and which revision was sent.
- Quotes now show whether the client is still on an older version and need re-sending after changes.
- The send button now changes to “Re-send (changed)” when the client’s copy is out of date.
- You can now revise a sent quote and send it back through approval again.
- Quotes show a sent-status badge with recipient count and a history popover for past sends.

## v1.3.96 — 2026-10-26

### Quotes
- Quotes past their valid-until date now show a past-validity warning and an extend action.
- You can extend a sent, expired, or approved quote’s validity with a new date and optional note.
- Expired quotes move back to Sent after extension, and the customer acceptance link works again.
- Expired quotes still keep Record decision and Create revision as manual next steps.
### Accounting sync
- Failed Xero lodgements now show as a retryable Xero failed status without changing the Forge quote status.
- Accounting write-back webhooks now point to the external-status endpoint, with external reference details included.
- The older xero-status endpoint is still supported but marked deprecated.

## v1.3.95 — 2026-10-26

### Quotes
- Quotes now show a cleaner header with key status and accounting details as pills, with full explanations hidden in tooltips.
- Locked quotes now offer Create revision or Revise from a small popover on the lock pill.
- Approved quotes can now store an external accounting reference directly from the header.
- Quote library sections are now collapsible, and your open/closed state is remembered per browser.
- Clause library now opens by default and keeps the New clause action in its header.
### Accounting
- You can now map accounting statuses per system in the Quote library, including Xero’s default status matrix.
- Quotes can now sync from an external accounting status, updating Forge status without sending emails, creating jobs, or notifying users.
- External status sync now records accounting details on the quote and supports webhook firing only when requested.
- Approved quotes can now be linked to an external quote number without changing the quote’s status.

## v1.3.94 — 2026-10-26

### Quotes
- You can now filter quotes by status, exclude status, Xero status, and whether they have a Xero link.
- Quote list filters now support “not these statuses” so Xero sync searches are easier.
- Quotes now return a clearer error when you use an invalid status filter.
- You can revise an approved quote and send only the changes back through approval.
- Approvers now see exactly what changed on a revised quote before approving it.
- Revised quotes stay in approval flow without going back to draft.
- Quote status updates from Xero can now move quotes to sent, accepted, or declined.
- Xero status updates can also trigger quote accepted or declined notifications.
### Approval pages
- The approval gate now highlights when a quote is a revision of an approved version.
- The Approvals page now shows revision changes alongside the quote.
### Quote editing
- The quote builder now includes a dedicated revise action for approved quotes.
- The submit button now sends approved quote edits as a revision instead of a draft reopen.

## v1.3.93 — 2026-10-23

### Quotes
- Standalone titled client lines now appear in quotes, PDFs, webhooks, and the acceptance page, with any entered price included.
- When you edit an approved quote, the send and Xero lodge actions are hidden until you cancel or save.
- After Xero writes back a quote number, the lodge button stays available as an update action and shows the Xero number.
- Lodge webhook payloads now include the Xero action, quote number, and quote ID so automations can create or update correctly.
- The app now shows the Xero write-back URL in the lodge tooltip, webhooks tab, and status message to make setup easier.
### Line Fields
- Line field layout and client-PDF printing are now separate settings.
- Fields can now be placed beside the line or under it, depending on the selected layout.
- Layout choices now control where fields appear in the quote builder and in the printed PDF.
- Each field can now be included or excluded from the client PDF independently.

## v1.3.92 — 2026-10-22

### Settings
- Add custom line fields in Quote library settings, with text, number, dropdown, and tick box options.
- Choose which line types each field applies to, and whether it appears on the client PDF.
- Set whether a field shows by default, include catalogue items, and reorder fields by drag and drop.
### Quotes
- Use the new custom fields on quote lines, grouped quote sections, and catalogue item defaults.
- Add line fields from the builder view menu and edit hidden fields from the sliders panel.
- See client-facing line fields under quote line titles and grouped section titles in the builder.
### PDFs and acceptance pages
- Include custom line fields in quote PDFs as extra columns or as labels under the description.
- Apply custom line fields to itemised, grouped, and optional line layouts.
- Hide internal-only fields from PDFs and acceptance pages.
### Webhooks and integrations
- Webhook payloads now include custom line field values and their definitions for quote rows.

## v1.3.91 — 2026-10-22

### Quotes and pricing
- Edit in place now keeps an approved quote approved until you choose Save, and Cancel discards edits without changing status.
- Save is disabled when nothing changed, so you can see when there is nothing to save.
- Internal notes and follow-up dates can be edited without triggering an MSA re-check.
### MSA review
- Re-checks now ask for an explicit fixed, still present, or cannot tell verdict on every accepted issue.
- Previously accepted issues can now be signed off as fixed directly from the review list.
- Issues the review no longer mentions are cleared automatically, while still-present issues stay visible.
### Approval and sending
- Approve, lodge, send, and reopen no longer trigger a review re-check unless quote content changed.

## v1.3.90 — 2026-10-22

### Quotes
- Locked quotes are now read-only, with a clear note explaining how to make changes.
- Approved and later quote states now open in client view, with all placeholders filled in throughout the quote and terms.
- The toolbar now uses Create revision to copy a locked quote into a new draft and open it for editing.
- Reopen as draft is still available from the more menu for approved quotes.
- Terms & Conditions now always open in client preview when the quote is locked.

## v1.3.89 — 2026-10-22

### Quotes
- You can now cancel a running MSA or quote review from the quote screen.
- Cancelling keeps the previous findings and records who cancelled and how long it had been running.
- Quotes now show a clear cancelled state if a review is stopped.
- Late results from a cancelled review no longer overwrite the quote.
### Approval
- The approval gate now includes a Cancel action for an in-progress quote review.

## v1.3.88 — 2026-10-22

### Quotes
- Quote webhook payloads now match the client-facing quote exactly, including pricing rows, document sections, attachments, MSA details, and pack PDF links.
- Quote webhooks now include the same payload shape across lodge, sent, accepted, declined, and converted events.
- Public quote links can now download approved in-pack attachments and the MSA document.
### Settings
- Webhooks now have a shared delivery log covering every webhook, with filters for webhook, event, and status.
- Each delivery log row shows delivery timing, attempts, and the webhook that received it.
- You can retry or cancel individual webhook deliveries from the log.
- Each webhook’s Log button now opens the shared delivery log already filtered to that webhook.
### Compliance checks
- Mark still current is now disabled when an accepted finding still needs a quote fix and re-check.
- The button now shows the reason it is unavailable.

## v1.3.87 — 2026-10-22

### Quotes
- You can now mark a stale quote review as still current, with a required reason, without running AI again.
- The quote review banner now offers both re-checking and confirming the current review.
- Confirming a review records who did it, when, and why in quote history and audit logs.
- Quote review AI now reuses a stable prompt prefix so repeated checks can hit prompt caching.
### AI
- The AI calls log now shows how much of each prompt was cached.
- Settings now includes a plain-English explanation of prompt caching and how to tell when it is working.
- Prompt layouts were adjusted across the app so large shared instructions are sent first, improving cache reuse for several AI features.
### Service Reports
- Report proof checks now send shared review context in a cache-friendly prompt order to improve reuse across jobs.

## v1.3.86 — 2026-10-22

### Invoicing
- You can now assign one invoice to multiple jobs in a single update.
- Invoice status updates can target jobs by job ID or service number, and the response now shows every linked job.
- You can update an invoice by invoice number alone, and the change applies to every job sharing that number.
- Invoice list results can now be grouped by invoice number, with all linked jobs returned together.

## v1.3.85 — 2026-10-22

### Invoicing
- Jobs marked invoiced from the Invoicing screen now appear in invoice sweeps and are treated as sent invoices.
- Turning invoiced on or off now keeps the job’s invoice status in sync across both invoicing paths.
- Paid invoices now show as complete, alongside open and awaiting statuses in API responses.
### API
- Invoice sweep results now include all invoice stages in the response so users can see exactly what was checked.

## v1.3.84 — 2026-10-22

### Quotes
- Draft quotes now save and autosave normally, while awaiting-approval quotes keep their approval unless you change core content.
- Approved, sent, accepted, declined, and expired quotes now open in locked mode, where edits must be saved as a new revision.
- Locked quotes now show Create revision instead of Save, and the button stays disabled until you make a change.
- You can now reopen an approved quote as a draft from the More menu.
- Creating a revision now carries your edits into the new draft and marks the previous version as superseded.
- Internal notes and follow-up date still save on locked quotes, even when other content changes are blocked.
- The follow-up column now explains that it is an internal reminder and highlights overdue follow-ups in red.

## v1.3.83 — 2026-10-21

### Quotes
- Each quote now shows a review status pill so you can see whether it needs checking, has blockers, or is clear.
- Use the new “Needs review” filter to focus on open quotes that still need attention.
- Quotes now show review counts and status details like blockers, findings, or re-check needed.
### Pricing
- Each pricing row now shows review status so approvers can spot unresolved issues before sending or approving.
### Labour
- Labour items now hide the “2 days × 2 people = 4 days” hint when that hint is turned off in view settings.

## v1.3.82 — 2026-10-21

### Quotes
- Quote titles now appear in the heading as `Quote ID — Title`.
- You can reorder quote pack attachments by drag and drop.
- The pack now merges PDFs in the attachment order you set, with the MSA always first.
### AI
- AI call logs now keep much longer raw responses and reasoning, with a clear note if storage was clipped.
- The AI calls panel now shows character counts and whether a response was complete or cut off by token limits.
- You can expand the AI calls panel to full height for easier reading.
### Notifications
- Toast notifications now appear at the bottom center, away from the main action buttons.
- Toasts now fit their text, include a close button, auto-hide after 3.5 seconds, and show up to three at once.

## v1.3.81 — 2026-10-21

### Quotes
- Labour lines now calculate from hours or days multiplied by people, so crew-based pricing is clearer.
- Past quotes open in a docked side panel, letting you keep editing while you compare and copy from them.
- You can choose which client line to write into from past quotes, and the current quote is excluded from the list.
- Site and job history now opens from the quote header, showing recent activity plus reports, photos, uploads, and events.
- Quote starter text is now managed per quote type, with a starter menu beside Introduction and a renamed Quote library tab.
- Quote details now use a simpler layout, with a new Issued date that prints on the PDF.
- Pricing factors now live in a single popover next to calculation lines.
- Follow-up reminders moved out of quote details into the internal panel for approved, sent, and expired quotes.
- Quote attachments and the company MSA now appear in one ordered pack list with the same in-pack controls.
### Approvals
- Quote approvals now appear in the Approvals page and My Actions, where authorised users can approve or reject them.
### Xero
- Approved quotes can now be lodged in Xero from the quote toolbar, with retry and re-lodge actions when needed.
- Quote status now shows Xero lodge progress and errors until Xero returns the quote number.
- Xero auto-lodging can now be turned on or off in Settings.
### Webhooks
- Pending webhook deliveries can now be cancelled from the delivery log, and the queue continues automatically afterward.

## v1.3.80 — 2026-10-21

### Quotes
- You can save a custom quote calculation line to the catalogue from the quote builder.
- Saved catalogue items can be added to the quote at the same time.
- Linked calculation lines now show they’re already saved to the catalogue.
- Quote level and unit fields are wider, so long values no longer get cut off.
- You can reuse text from past quotes in a new quote without leaving the page.
- Search past quotes across client lines, calculations, and intros with all words matching.
- You can add a past match as a client line, calculation line, or copy it into the current line.
- You can replace or append a past description directly into a client line.

## v1.3.79 — 2026-10-21

### Invoicing
- Added an invoicing sweep API to list jobs needing invoice checks, including open, awaiting, or all stages.
- Added filters for invoice status, client, stale items, and recently updated invoices to narrow sweep results.
- Added paging to sweep results so large invoice lists can be processed in batches.
- Returned job, service, site, and invoice details needed to look up each invoice in Xero.
- Updated invoice status writes to record when each invoice was checked.
- Kept invoice history quiet when a sweep finds no status change.

## v1.3.78 — 2026-10-21

### Quotes
- You can now duplicate any quote into a new draft from the list or quote page.
- Duplicate quotes get a fresh number, new validity date, and no approval or send history.
- The duplicate keeps the quote content but creates new line and group IDs for the new draft.
### Quote lines
- Labour lines now support a people multiplier in the quantity.
- Labour quantities show as people multiplied by hours or days, with totals calculated from that value.
- The line display now explains the labour total directly under the quantity.
### Quote builder
- The clause library now collapses into a narrow side strip so the terms editor has more space.
- Opening the clause library expands it to a wider panel beside the editor.
### Approvals
- You can now allow selected users to approve their own quotes and handle their own job-deletion requests.
- The approval queue no longer flags those items as needing another approver when the user has that permission.
### Settings
- Admins can grant or remove self-approval access from user overrides.
- These permission changes are recorded in the audit log.
### Tooltips
- Quote and MSA info icons now show tooltips on hover or tap.

## v1.3.77 — 2026-10-21

### Quotes
- You can now drag calculation lines to reorder them, and the order carries through to groups and the PDF.
- Quote attachments now show a simple in-pack or internal badge, and you can switch each file between those states.
- Internal attachments stay with the quote but are excluded from the client pack and public page.
- Terms, attachments, and clause library content now sit under a single terms-and-attachments section with cleaner spacing.
- The clause library now stays in a sticky side column while you edit.
- The quote card can now collapse to a compact summary and remembers its state per browser.
- Quote line items now support direct edits to quantity, unit price, and amount, with overrides highlighted clearly.
- Calculation lines now use the same cleaner input styling as the quote document.
### Mobile
- You can now add licences and competencies from one combined list on mobile, matching desktop.
- Mobile licence uploads now support taking a photo or choosing from files and the library.
- Mobile cert photos can now be read automatically to prefill qualification details, certificate number, and expiry.
- On mobile, people can now open uploaded licence documents directly from their profile or team member record.
### Compliance Passport
- Passport and competency records now include a View button for any uploaded document, opening the file in a new tab.
- Managers can now access passport documents for people they manage.

## v1.3.76 — 2026-10-21

### Quote
- Quotes now open as a client-facing document with a cleaner, fuller-width layout that matches the final quote the customer reads.
- You can reorder quote lines by drag and drop.
- Quote line descriptions now expand and collapse per line, with your preference remembered.
- Calculation lines can appear either above the quote or tucked under each client line.
- Internal pricing details now stay in a fixed panel while you scroll the quote.
- Discount percentage is now kept within 0–100%.
### Quote details
- Quote details are reorganized into clearer sections so the form follows the way you build a quote.
- Collapsed detail chips can now show more context at a glance, including attachment summaries.
### Response context
- The intro message now has its own card in the quote form, with a collapsed preview and click-to-edit behavior.
- Your editor text size preference now applies to the intro, line descriptions, terms, and internal notes.
- A larger text size option is now available.
### Terms & attachments
- Attachments now appear on the quote header even when the terms section is collapsed.
- Uploaded MSAs are now automatically added to quote packs after the quote, with an option to turn that off per quote.
### Quote packs
- Quote pack previews now show the MSA section and its page count so you can see the final order before sending.

## v1.3.75 — 2026-10-20

### Quotes
- Quote price checking now runs against live web search and shows progress while it searches and compares prices.
- Price results appear in a side panel with online prices, source links, alternatives, and quick actions to use them as cost, sell, or optional lines.
- Each checked line now shows which sites were searched and which pages were read.
- The quote checks card is now focused on MSA conflict checks, with price checking moved to calculation lines.
### MSA checks
- Dismissed and accepted MSA findings are now remembered and reused on the next check.
- Previously dismissed items come back closed with your reason, accepted fixes can be confirmed, and only new issues need review.
- Saved answers are shown in a list so you can review or forget them.
- You can reopen an auto-closed finding to make it show up again next time.
### Settings
- A new AI settings section lets you configure live quote price search.
- You can add search keys, choose preferred supplier sites, and run a test to prove the search works.

## v1.3.74 — 2026-10-20

### Quotes
- Quote checks now sits below Terms and attachments as a full-width collapsible card with an MSA and price summary.
- Terms now use a stacked layout with the clause library, terms editor, and attachments in one vertical flow.
- Internal notes moved into the right sidebar under the margin card.
- Autosave status now appears beside Save with clear on/off coloring.
- Part-number and hour hints are now hidden by default, with a View menu toggle to show them.
- Text areas in quotes now grow to fit their content.
- You can set quote editor text size to Small, Medium, or Large.
### Quote Versioning
- Every draft save now creates a quote version snapshot, keeping the latest 25 unique saves.
- Version history shows who saved each draft and lets you restore older content back into the editor.
### Quote Descriptions
- Each client line now includes a Description Coach to draft or improve line descriptions with AI.
- Template-based drafting uses your quote calculations without revealing prices or hours-at-rate.
- You can manage description templates from the coach or from the Terms library.

## v1.3.73 — 2026-10-20

### Quotes
- You can now override a client line’s total, and the quote recalculates margins, discounts, and approval checks from that client-facing figure.
- Client-line overrides stay hidden from the client PDF, acceptance page, and webhooks, and are ignored in Itemised presentation.
- Terms clauses now stay matched when you renumber headings, change numbering style, or remove prefixes.
- The Terms editor can preview clauses as the client will see them, with missing quote tokens flagged before you send.
- Quote tokens now fill in automatically for AI checks, so MSA review and assistant prompts use the same client and site values the client will see.
- MSA and assistant checks now focus on client-visible quote content and treat internal calculation issues as non-blocking working notes.
- Draft quotes now autosave shortly after you stop typing, with a status shown next to Save.
- The quote builder layout has been streamlined with a clearer toolbar, stepper, sticky checks panel, tabbed terms, and collapsible calculation lines.

## v1.3.72 — 2026-10-20

### Security and access
- Added an “API Documentation” permission to control access to Swagger, ReDoc, and the raw OpenAPI spec.
- Admins can now open API docs from Settings → API Keys, with links shown only when they have permission.
- Signed-out users who open API docs are sent to sign in and returned to the docs afterward.
### Quotes
- MSA review now shows one finding at a time with a clearer summary, reasoning, and suggestion.
- Review findings now support dismissing or accepting, with accepted items kept blocking until the quote is changed and rechecked.
- Reviewed findings are collapsed into a “Reviewed” list so the queue stays compact.
- The review screen now shows progress, end-state messages, and a warning when the quote changed after the check ran.

## v1.3.71 — 2026-10-20

### API Docs
- Swagger and ReDoc now load from the app itself, so API docs open correctly under the strict production security policy.

## v1.3.70 — 2026-10-19

### Quotes
- Quotes now remember which library version each clause came from, so later library edits can be flagged on the quote.
- When a library clause changes, quotes show an amber alert with options to update that clause, keep your wording, or update all changed clauses.
- Updating a changed clause keeps its position and numbering in the quote.
### Terms library
- Knowledge entries that have not been relied on, confirmed, or created in 12 months are marked review due.
- Review due entries can be confirmed for another year or retired from use.
- Each review due entry is clearly surfaced in the Terms library.
### Compliance dashboard
- A new Quote knowledge section highlights terms that are due for review and links directly to them.

## v1.3.69 — 2026-10-19

### Quotes
- You can save a dismissed MSA finding as house knowledge with a reason and title so future quotes can reuse the explanation.
- Quotes → Terms library now shows house knowledge entries, including their source quote and how many findings each one has explained.
- The quote assistant and MSA checks use house knowledge to mark covered findings as explained instead of open.
- Explained findings stay visible for audit, but they no longer block approval.
- You can manage house knowledge entries by adding, editing, disabling, or deleting them.

## v1.3.68 — 2026-10-19

### Quotes
- The clause library in Terms can now be collapsed, and your expanded or collapsed state is remembered per browser.
- Added clauses now have an X to remove the whole clause, renumber the Terms, and drop unused attachments.
- Quote AI failures now stay in the thread with the reason and Retry, Edit message, or Dismiss actions.
- The quote assistant now shows how long it has been thinking, with a longer-reply notice after 45 seconds.
### AI settings
- Admin → AI/LLM now controls model, timeout, max output tokens, temperature, and thinking for all AI features.
- Per-call token caps and temperature or timeout overrides were removed from quote, photo, report, and brand-voice AI.
- Setting max output tokens to 0 now sends no cap, so the server can decide.
- You can now check what your server allows by probing its context limit and whether your max-token cap is accepted.
### MSA checks
- MSA checks now run in the background with running, done, or error status.
- The MSA panel and approval gate now show elapsed time, the last failure reason, and keep the previous findings visible while a new check runs.

## v1.3.67 — 2026-10-19

### Quotes
- You can add a clause again after removing it from the Terms text, and the applied count and numbering update correctly.
- “Add all suggested” and saved quotes now follow the same Terms text rule for clause state.

## v1.3.66 — 2026-10-19

### Catalogue
- Import catalogue items from CSV or Excel with flexible column matching, duplicate suggestions, and per-row create, update, or skip choices.
- Review proposed changes before import, with bulk actions and a summary of what will be added or updated.
- Export the catalogue to CSV or Excel, and download an import template to get started.
- Cost fields stay hidden from users without margin access, including during export and import.
### Quotes
- Export the quote catalogue from the toolbar, including the new import and export actions.

## v1.3.65 — 2026-10-16

- Catalogue filters/sort/compact rows
- Stackable Building blocks
- Drag & drop — Users can now drop PDFs/images directly onto the catalogue item Files area (multiple at once), the supplier a…
- Supplier contacts — Each supplier (parts or contractor) includes a Contacts section with name, role, email, phone, and a star to…
- Live crew positions — The dispatch map displays workers signed on today as initials markers at their GPS sign-on locations
- Supplier scorecard — A Scorecard button on every supplier row reveals quote usage stats (quotes, quoted vs
- Quote Pack Preview — The "Pack" button on the quote toolbar and a row inside the approval dialog open the merged PDF the client re…
- Site Map View — Jobs & Sites includes a List/Map toggle
- Directions — Navigate button on mobile job cards, "Navigate to site" bar on mobile job detail, and "Directions from my loc…

## v1.3.64 — 2026-10-15

- Jobs & Sites: address → Google Maps (self-tested) - The Address column on Jobs & Sites is now a pin-marked link that opens the location in Google Maps in a new tab
- The mobile jobs list does the same. Verified in the browser (7 linked rows
- Correct Maps URL
- `target=_blank`). - Also widened the new production CSP so the existing map embed on the Job Detail page keeps working
- Code review — (independent reviewer): Completed with fixes including adding `tzdata` to the slim production image to preven…
- Security audit — No critical or high severity code flaws found
- Release notes — The generator now outputs one bullet per feature for clarity

## v1.3.63 — 2026-10-15

- Line types simplified, Suppliers & Compliance settings hub, part/supplier files on quotes (agent-tested with initial fi…
- Supplier types, verification audits & custom fields (agent-tested with fixes verified)

## v1.3.62 — 2026-10-15

- GitHub build fix + Vite 8 / Rolldown (verified)
- Platform update summary after agent testing (iteration 137 with verified fixes)
- Approval gate + concise release notes - The **Approve dialog** now features an approval gate including an MSA verdict p…

## v1.3.61 — 2026-10-15

### Quotes / Builder
- In the quote builder’s dense row view, the edit popover now focuses on fields that are not already shown as columns, so it’s easier to find hidden details like type, description, optional, and SLA.
- If all of the row’s fields are already visible as columns, the dense row popover now tells you that clearly instead of showing an empty or confusing menu.
- The quantity column header now reads **Qty**, making the builder easier to scan at a glance.
- The **Client line** column now shows a dashed **“no client lines yet”** placeholder when there are no entries, so the empty state is clearer.
- The margin pill in the dense row view is now centered and kept on one line, improving readability in the quote builder.
- The Assistant launcher has moved to a floating button at the bottom-right of the screen, positioned to the left of the notification bell for quicker access.

## v1.3.60 — 2026-10-15

### Quotes Builder
- The quote builder now opens with a simpler default layout: separate sections with dense rows, so more of the quote fits on screen without feeling cramped.
- The builder header is now more compact and flexible, with content-sized fields, collapsible sections, and the quote intro moved into the header area for easier editing.
- The presentation toggle has been moved into the top toolbar, making it quicker to switch between the customer-facing view and the working view.
- Client selection now includes a one-click create-new-client flow, so you can add a client without leaving the quote.
- Contact selection has been simplified to one field, with support for picking an existing contact, adding a new contact to the client, or entering a one-off contact.
- The Terms section can now be built from suggested clauses, adding them individually or all at once, which speeds up quote assembly and reduces missed wording.
- The builder now shows an MSA status badge and an MSA check panel, helping you spot agreement issues before sending a quote.
- Saved reusable blocks can now be edited, created, or deleted directly from the builder, making quote content easier to maintain.
### Quote Terms & Reusable Clauses
- A new Terms library has been added under Quotes & Pricing, giving you a central place to manage reusable clauses.
- Clauses can now be organised with categories, trigger rules, active flags, and “always include on new quotes” settings, so the right wording appears automatically.
- The library supports matching clauses by quote type, keywords, manufacturer, supplier, and linked catalogue items, making suggestions more relevant.
- Clause suggestions now explain why they matched and highlight gaps, helping you choose the right wording faster.
- You can now use AI to draft or improve clause text from a brief, pasted text, or an attached supplier PDF, while still reviewing the suggestion before applying it.
- Clause attachments now ride along with the terms they belong to, so related PDFs are included automatically in the quote.
- Terms entered in older quotes are now normalised into the newer combined Terms format when opened, so legacy quotes still display correctly.
- Numbered headings in the Terms area now print in bold on PDFs and the public quote page, making longer terms easier to read.
- Existing untouched older quotes still render their legacy terms fields on PDF and public pages, so nothing breaks for previously created quotes.
### MSA Checks & Approvals
- You can now upload a Master Service Agreement once and run an MSA check against saved quotes to catch conflicts, inconsistencies, duplicates, and gaps.
- MSA results are stored on the quote and surfaced with a status badge, so approvers can quickly see whether a quote is clear, needs review, or has conflicts.
- The MSA check now reviews the whole quote, not just the terms, including the title, intro, client lines, line items, labour, discounts, payment terms, validity, attachment names, and terms.
- Each MSA finding now points to where the issue appears in the quote, making it faster to fix.
- MSA uploads now support viewing metadata and deleting the uploaded agreement when it needs to be replaced.
- The quote assistant and MSA tools now work from a compact whole-quote summary, improving the relevance of checks and suggestions.
### Quote Assistant
- A new Quote Assistant drawer has been added to the toolbar, giving you a chat-style helper for building quotes.
- The assistant understands the current unsaved quote, the clause library, catalogue items, pricing rules, and the MSA summary, so it can answer questions in context.
- It can suggest quote changes as proposals, such as adding clauses, changing line items, editing client lines, or rewriting the intro and terms, which you can preview before applying.
- Proposals are applied one at a time, so the assistant helps without making hidden changes.
- Conversations are saved per user and per quote session, so you can return to the same discussion later.
- The assistant includes starter prompts and sends messages with Enter for quicker use.
- Demo and preview handling has been added so the assistant degrades gracefully when AI is not configured.
### Pricing & Catalogue
- Catalogue items can now have quantity price breaks, letting you define different sell and cost prices for different volume tiers.
- The catalogue editor now includes a price-break table, so you can set a base price and any number of higher-quantity break points in one place.
- The catalogue list and quote item picker now show a badge when an item has quantity breaks, helping you spot tiered pricing at a glance.
- Quote lines now re-price automatically when quantity changes, so the correct break price is applied without manual recalculation.
- Editing the sell price now locks the line to your manual price, preventing tiers from overriding your choice.
- You can re-apply tier pricing from the line itself, making it easy to switch back to automatic pricing when needed.
- The pricing engine now carries tiered pricing through to saved quotes and PDFs, keeping the on-screen quote, saved data, and printed output consistent.
- Labour can now be priced in days as well as hours, with a day treated as a fixed number of rate-card hours based on pricing rules.
- Labour lines now display the correct quantity and unit in the quote output, so quotes read naturally for day-based work.
### Quote Content & Layout
- Quote client lines now use a single description field, making them easier to read and edit.
- Client line descriptions now display as multi-line text in PDFs and public quotes, improving readability for longer notes.
- Terms, internal notes, and attachments are now handled more cleanly in the combined terms area, reducing confusion between customer-facing and internal content.
- The dense quote line view now exposes more columns in the View menu, so teams can choose which details matter most on screen.
- The builder now keeps totals, discounts, and internal information visible beneath the main line area, making review easier before sending.
### Delete & Quote Management
- Quotes can now be deleted directly from the builder toolbar and from quote list rows, which makes cleanup faster.
- Draft quotes and superseded quotes that were never sent can be deleted by any quotes writer.
- Approved, sent, accepted, and other later-stage quotes can only be deleted by admins or managers, protecting important records.
- Converted quotes cannot be deleted, preserving the source of record for downstream work.
### PDFs & Customer-Facing Output
- The PDF output now reflects the updated quote layout, including the new header sizing, terms formatting, and labour day display.
- Customer-facing quote pages now render the updated combined terms and quantity pricing correctly, matching what users see in the builder.
- Terms headings print more clearly in PDFs and on public quote pages, improving readability for customers and approvers.
### Performance & Reliability
- Quote rendering and pricing now stay aligned across the builder, saved quote, PDF, and public page, reducing the chance of mismatched totals or tiers.
- Older quote data is now normalised as it loads, which helps the builder and output screens handle legacy quotes more reliably.
- AI-based suggestions and checks now fail gracefully when AI is not configured, so users can still work without interruptions.

## v1.3.59 — 2026-10-14

### Quotes
- The quote builder now supports a new nested layout, so each client-facing line can contain its own itemised cost lines underneath it instead of everything living in one flat table.
- When adding Catalogue, Custom, or Labour lines in nested mode, the new line drops straight into the selected client line, making it much easier to build quotes in the right place.
- A client-facing details toggle has been added per quote line, so equipment, personnel, duration, and similar details can be tucked away until needed.
- The quote builder now includes a separate “Itemised & optional lines” section at the bottom for lines that sit outside client groupings.
- Reusable blocks inserted into a quote now bring the client line and its cost lines in together, so templates and saved structures are easier to reuse and adjust.
- The template editor now uses the same nested quote editor experience, so templates match the way quotes are built.
- Quote lines can now be shown in a compact two-row format or a dense single-row format, giving more room on smaller screens without needing a horizontal scrolling table.
- The compact line layout now keeps the money information on the first row and the type, level, description, and flags on the second row for clearer scanning.
- In dense mode, line details are available in a popover, so users can review extra information without leaving the line.
- The line editor no longer relies on a minimum-width table layout, which helps quotes fit comfortably on common laptop and mobile screen sizes.
- The top-right view menu now lets users switch quote layouts and row styles on the fly, so teams can trial the setup that suits them best in their own browser.
- From the view menu, users can now show or hide description, discount/optional/SLA flags, cost, part numbers, the pricing-rules panel, and auto-open details, making the builder easier to tailor to each workflow.
- Quote view preferences are now saved locally in the browser, so the chosen layout and display options persist between sessions on the same device.
- A reset option has been added to restore the quote builder view settings back to default.
- The quote header has been redesigned into a more compact form with a collapsible summary strip, freeing up space for the rest of the quote.
- Saved quotes now open with the header summary collapsed by default, while new quotes without a client open the header for easier data entry.
- The quote header is now much shorter on small screens, improving usability on narrow mobile and tablet widths.
- Quote line groups now show each client line with inline title and quantity details in nested mode, making grouped quotes easier to read at a glance.
- The same grouped-line screen now includes a “Client-facing details” toggle, so supporting information is available without cluttering the main quote.
- The group picker issue in nested mode has been fixed, so lines can now be moved out of a client line as expected.
- Quote totals were updated to work cleanly with the new quote line layout, keeping totals aligned with the rebuilt builder experience.
- The quote fields and quote builder screens were adjusted to support the redesigned quoting flow and layout controls.
### Performance & Reliability
- The quote builder now avoids the old wide-table layout, which improves usability and reduces the need for sideways scrolling on 1366px and 390px wide screens.
- Header space usage in the quote builder has been cut significantly, helping users see more line items and reduce vertical scrolling.
- The nested editor and layout controls were tuned so the builder stays workable as quotes become more complex.
### Admin & Settings
- Quote builder preferences are now stored per browser, so each user can keep their preferred quote layout and display settings on their own device.

## v1.3.58 — 2026-10-14

### Quotes
- Quotes now auto-number per client on the quote screen, using the client’s abbreviation when available or a derived shorthand, so each new quote gets the next available number in sequence.
- You can still edit a quote number on the quote details screen, and the app now keeps it unique while recording when a quote has been renumbered.
- The quote builder now supports grouped presentation lines, so related items can be bundled under a single client-facing section instead of always showing as a flat item list.
- Quote templates can now include reusable blocks, making it easier to reuse common quote sections across different jobs.
- New client-facing quote sections for “Response context” and “Method” can now be added in the quote editor and shown in the PDF or public quote view.
- Quote placeholders now fill in client, site, contact, quote number, validity date, totals, device count, site count, and job details automatically in the PDF and public quote page.
- The quote builder now lets you pick an existing client contact or add a new one directly from the quote screen, and the new contact is saved back to the client.
- Quote expiry date shortcuts are now available on the quote screen, including 5, 7, 14, and 30 days, plus end-of-month and end-of-next-month options.
- The quote builder layout has been adjusted so totals and other fields no longer get cut off on narrower screens.
### Pricing & Discounts
- Quote pricing now respects SLA discount settings more precisely on the quote screen, so labour, catalogue items, and quote lines are only discounted when all required settings allow it.
- The default “subcontract” labour level now starts with SLA discounts turned off, helping prevent accidental discounting.
- Grouped quote sections now calculate their own total, unit price, and line count automatically, making section pricing clearer on the quote builder.
### Quote Attachments & PDF
- You can now upload quote attachments from the quote screen, including PDF, PNG, and JPG files.
- Uploaded quote attachments are stored separately for quotes and can be included with the quote package.
- Multiple PDF attachments are now merged into the quote PDF pack automatically, so customers receive one combined document.
- Quote PDFs now include page numbers in the footer for easier reference when reviewing or printing.
### Quotes List & Acceptance
- The quote accept page now reflects the updated quote presentation and numbering flow, so customers see the latest quote structure when reviewing or signing.
- The quote builder and quote acceptance screens now stay in sync with the new quote fields and template blocks.
### Admin & Settings
- A new weekly quote digest can now be scheduled in pricing rules, sending quote update summaries once per ISO week at the configured day and hour.
- Weekly quote digest emails are now limited to admins and in-house managers, and only send when email notifications are enabled.
### Performance & Reliability
- The quote builder and quote PDF generation have been updated to handle grouped content, merged attachments, and new placeholders more reliably.
- Quote numbering now handles gaps and edited numbers safely, reducing the risk of duplicate quote IDs when creating new quotes.
- The latest quote workflow changes have been fully tested across backend and frontend quote flows.

## v1.3.57 — 2026-10-14

### Quotes & Pricing
- Added a new Quotes & Pricing area so teams can build, price, approve, send, and track quotes from start to finish without leaving Forge.
- Added a Quotes list with tabs for Quotes, Catalogue, Templates, Pricing rules, and Reporting, so you can move between quoting tasks from one place.
- Added a quote builder on the new quote screen with live totals and a clearer line-by-line workflow, making it easier to assemble accurate quotes quickly.
- Added quote templates to speed up repeat quoting on common jobs, with reusable structures that reduce rework.
- Added a quote catalogue for parts, products, labour, services, sale items, and optional services, including fields like part number, model, manufacturer, supplier, cost, sell price, availability, lead time, and Xero code.
- Added pricing rules for labour rates, complexity bands, margin bands, SLA tiers, bundles, multi-site and multi-device pricing, discount caps, approval thresholds, GST, quote validity, call-out fees, and quote prefixes, so pricing can match your business rules.
- Added client pricing overrides in the Clients screen, so negotiated pricing can be managed per customer without leaving the customer record.
- Added quote-from-job prefill on the Job Detail screen, helping users turn existing work into a quote faster.
- Added quote reporting so managers can review quote activity and outcomes more easily.
- Added a quote header form and totals section that make the quote summary easier to review and update.
- Added quote line tools for selecting catalogue items and managing line details more comfortably while building a quote.
- Added quote action dialogs so submit, approve, send, accept, decline, convert, and revise flows are more guided and easier to complete.
- Added a public quote acceptance page with signature capture, so customers can accept a quote online with their name, title, signature, and optional selections.
- Added quote PDF generation, so quotes can be sent as a polished document by email or shared through a secure link.
- Added quote lifecycle tracking for draft, submitted, approved, rejected, sent, accepted, declined, converted, revised, expired, and follow-up states, giving users clearer visibility of where every quote stands.
- Added quote history and expiry/follow-up handling, so teams can see what happened to a quote and follow up when needed.
- Added AI-assisted price checking for quotes, giving users an advisory check on pricing before sending.
- Added quote webhooks for sent, accepted, declined, and converted events, so connected systems can react to quote progress.
- Added quote write-back support for external status updates, helping keep Forge in sync with other accounting or admin tools.
- Added quote approval controls so managers and admins can review and approve quotes, with approval rules based on margin, discount, and pricing policy.
- Added automatic discount handling so the system can apply the best eligible quote-level discount and block conflicting manual discounts where needed.
- Added support for optional lines being excluded until accepted, helping keep initial quotes cleaner and reducing confusion for customers.
- Added support for quote revisions and variations, so users can update quotes without losing the original version history.
- Added support for converting an accepted quote into a job, including carrying across task types, customer PO details, and quoted value.
### Jobs
- Added quote conversion from the quote workflow into a new job, making it easier to turn approved work into scheduled work.
- Added variation support on linked jobs, so changes to an existing quote can be managed against the related job.
- Added job prefill from quotes, which reduces duplicate data entry when the quote is created from an existing job.
### Clients
- Added a client pricing editor in the customer dialog, so negotiated pricing can be viewed and maintained directly on the client record.
- Extended client records to store pricing details, enabling customer-specific labour and quote pricing rules to be applied automatically.
### Admin & Settings
- Added role-based access for quoting, including separate permissions for quote access and quote margin visibility, so pricing detail is shown only to the right people.
- Added quote settings in administration for pricing rules such as rate cards, margin thresholds, call-out fees, GST, validity periods, approval thresholds, and prefixes.
- Added a Quotes group in the Webhooks settings, making quote-related event integrations easier to configure.
- Updated job records to carry quote references and quote identifiers, so quote-to-job links are easier to manage across the system.
### Security & Access
- Added controlled public quote acceptance through a secure tokenized link, so customers can accept quotes without needing a Forge login.
- Restricted quote approval so users generally cannot approve their own quotes unless they are admin, improving financial control.
- Added permission-based visibility for quote margin information, keeping sensitive pricing detail limited to authorized users.
### Performance & Reliability
- Improved quote pricing calculations with a dedicated pricing engine, helping ensure totals, discounts, margins, and approvals are calculated consistently.
- Added backend support for quote PDFs and quote workflows, reducing manual steps and making quote operations more reliable.
- Added automated follow-up and expiry handling for quotes, so overdue quotes are surfaced without manual tracking.
- Fixed and hardened the new quote workflows across backend and frontend, including quote creation, approval, acceptance, conversion, and reporting screens.

## v1.3.56 — 2026-10-09

### Webhooks
- Webhooks now deliver through a durable queue, so events are saved first and sent later in strict order for each webhook. If one delivery fails, that webhook’s queue pauses until it recovers, preventing out-of-order workflow triggers.
- When a webhook endpoint comes back online, queued deliveries drain one at a time with a short pause between sends, which helps avoid flooding the destination.
- Failed webhook deliveries now retry automatically after 1 minute, 5 minutes, 30 minutes, 2 hours, 12 hours, and 24 hours before being marked as failed.
- Queued webhook deliveries now use the webhook’s current URL, headers, and secret, so fixing a webhook configuration lets existing queued events succeed without re-sending anything manually.
- Webhook delivery history is now kept in the app, with the last 50 deliveries per webhook available for review.
- Admins can now open a delivery log for each webhook to see the status, HTTP response, latency, retry count, next retry time, error hints, payload, and response details.
- A new health pill in the webhooks list now shows whether each webhook is healthy, sending, or failing with queued deliveries, making problem hooks easier to spot in Settings.
- Webhooks can now be marked Critical when added or edited in Settings, so important hooks raise attention faster if delivery starts failing.
- You can now manually retry a single delivery or retry all queued deliveries for a webhook from the webhooks screen in Settings.
- A new webhook health page endpoint powers better monitoring of webhook status from the app.
### Notifications & Alerts
- Webhook failures and recoveries now create notifications, so admins are alerted when a webhook starts failing and again when it recovers.
- Webhook failure alerts now go to Administrators by default, with in-app, push, and email delivery enabled.
- Webhook failure alerts are now marked urgent, so they bypass quiet hours and digests when immediate attention is needed.
- Critical webhooks now alert on the first failed delivery, while non-critical webhooks alert once retries have been exhausted.
- You now get one alert per outage, a daily reminder while the webhook remains down, and a recovery notice when service is restored.
- A red webhook alarm banner now appears across admin pages until the outage is acknowledged, making active webhook problems hard to miss.
- The alarm banner can be acknowledged per outage, and it re-arms if the same webhook fails again later.
- The notifications system now supports webhook failure and recovery events, expanding the kinds of operational alerts Forge can send.
### Admin & Settings
- The Settings area now honors the current `tab` in the URL, making it easier to land on the right settings section directly.
- The Webhooks tab in Settings now includes the new health indicators, delivery log access, critical toggle, and retry actions in one place.
- Admin pages now surface webhook alarms prominently so you can see delivery issues without digging into settings.
### Performance & Reliability
- Webhook delivery processing now resumes after restarts or redeploys, so temporary downtime won’t drop queued events.
- Retry processing now continues in the background after outages, helping queued webhook deliveries recover automatically once the destination is healthy again.
- The webhook system now keeps workflows from seeing events out of order, improving reliability for downstream automations and integrations.
- Delivery pacing between webhook sends now helps protect external systems from bursts after downtime.

## v1.3.55 — 2026-10-08

### Webhooks
- Added custom webhook headers in Settings so you can send the extra auth or routing headers your endpoint expects when Forge delivers events.
- Added optional webhook signing in Settings so outbound webhooks can be verified with a shared secret and HMAC signature.
- When you save a webhook secret, Forge now keeps it if you leave it unchanged, or clears it only when you explicitly remove it.
- Webhook tests now show a full, verbose breakdown in Settings: the final request URL, resolved IPs, masked headers, request body, response status, response headers, and response body up to 4 KB.
- Webhook test results now include troubleshooting hints that help identify common causes such as Synology reverse-proxy blocks, Cloudflare, n8n authentication issues, or test URLs that are not active.
- Webhook delivery now uses consistent request metadata, including a Forge user agent and delivery timing headers, to make outbound calls easier to trace and debug.
- Real webhook failures in the backend are now logged for 4xx and 5xx responses, making delivery problems easier to diagnose.
### Settings
- The webhook setup screen now includes fields for adding multiple headers and a secret, making outbound integrations easier to configure without leaving Forge.
- Webhook entries now show badges that indicate when headers are configured and when a webhook is signed.
- The webhook test result panel now surfaces the new verbose request and response details directly in the Settings screen.
### Performance & Reliability
- Webhook delivery and webhook testing now share the same request-building path, so tests and live events behave consistently.
- Webhook testing now resolves destination IPs and reports them back, which helps confirm where requests are actually going and whether a reverse proxy is intercepting them.
### Security
- Outbound webhook secrets are now masked in the UI and in test output so sensitive values are not exposed unnecessarily.
- Signed webhook requests now include an HMAC signature based on the shared secret and timestamped body, helping receivers verify authenticity.

## v1.3.54 — 2026-10-06

### Store & Pricing
- The welcome page now shows the current licence price more clearly, including an Early Bird sale badge, the percentage saved, a crossed-out list price, and “once-off · ex. GST” messaging.
- The checkout dialog now displays the amount being charged so customers can confirm the price before paying.
- Licence pricing is now driven by environment settings, so admins can update the currency, list price, sale price, sale label, optional sale end date, and tax behaviour without changing app code.
- If the sale price is left blank, the store falls back to the full list price automatically.
- Pricing changes on the welcome page take effect after a backend restart, so the display stays in sync with the configured sale or full-price amount.
- Store checkout now creates or reuses the matching Stripe Price for the Forge licence product based on the configured amount, currency, and tax behaviour.
- Checkout now refuses mismatched Stripe pricing, preventing customers from overriding the amount on the client side.
- Payment fulfilment now rejects orders when the paid subtotal does not match the expected amount, protecting customers and the business from incorrect charges.
- The store API now exposes the current pricing details so the frontend can present the live sale and full-price information consistently.
### Payments & Security
- The checkout flow now enforces price and currency matching end to end, reducing the risk of tampering or accidental mischarges.
- The system now guards against orders being fulfilled when Stripe reports an unexpected subtotal, with mismatches marked as an amount error.
### Admin & Deployment
- Stripe setup tooling was updated to support the new environment-driven licence pricing model, making initial payment configuration match the live store behaviour.
- Deployment documentation and local compose configuration were updated to reflect the new pricing and Stripe setup requirements.

## v1.3.53 — 2026-10-06

### Compliance Timeline
- The compliance timeline now includes **Next 3 years** and **Next 5 years** views, so you can plan much further ahead from the Compliance screen.
- Long-range timeline views are easier to read: the ruler now shifts from months to **quarters** after one year and to **half-years** after three years, helping you scan distant due dates faster.
- Due-date pills on multi-year compliance views now show full **year/month/day** style dates, so items years apart are less ambiguous.
### Invoicing
- You can now attach a **PO document** to a job from the **Invoice** popup, making it easier to keep the client’s purchase order with the right invoice.
- The Job Details **Invoicing** row now shows a **PO document** link, so invoice-related files are visible from the job record.
- If the same PO file is uploaded again on another job, Forge now reuses the existing file instead of creating a duplicate, and shows which other job already has it.
- When you type a PO number that already exists on another job, Forge can now offer a **Use this file** option, saving you from re-uploading the same document.
- Removing a PO document now only deletes the file when no jobs still reference it, so shared documents are not lost by accident.
- PO documents are now restricted to people with **Invoicing** access, so office users without that permission and signed links can no longer open them.
### Leave Certificates
- My Profile now has a **Leave evidence** section where you can upload a sick, carer’s or compassionate certificate as a PDF or photo, add the dates covered, and include a note.
- Each leave certificate now has a **Copy link** action on the My Profile screen, making it easy to paste the evidence into a Clockify time-off note.
- Leave certificate links now require a signed-in Forge user, so files stay private and are not exposed as public links.
- Managers can now view a **Team leave evidence** list from the Personnel page, helping them check supporting documents for their team.
- A new **Leave certificates** access control option is available in Directory, with read access for your own uploads and write access for team viewing, so permissions match how the feature is used.
- Leave certificates are stored as restricted files and are no longer visible in the standard document library, improving privacy on the My Profile and Personnel screens.
### Profile
- My Profile has been streamlined into five fold-away sections — **Details & login**, **Competencies & Licences**, **Leave evidence**, **Report signing**, and **Notification preferences** — so the page fits much better on screen.
- Long competency lists now auto-collapse on the My Profile screen, making large profiles easier to navigate.
- Your expanded or collapsed section state is now remembered on My Profile, so the page opens the way you last left it.
- The Competencies & Licences section now shows a count and expiry hint, helping you spot issues faster without digging through the list.
### Mobile
- The new leave evidence features are available on **mobile My Profile**, so field staff can add certificates from their phone as well as desktop.
- My Profile on mobile now uses the same streamlined section layout, making it easier to find details, competencies, leave evidence and notifications on a small screen.
- Managers can now access leave evidence from the mobile profile flow as part of the broader profile updates.
### Security & Access Control
- Restricted file handling has been tightened so files tagged for invoicing or leave certificates now require the right signed-in permission before they can be opened.
- Files marked as restricted are now blocked from direct access through office bypasses and signed URLs when the user does not have the needed permission, reducing accidental exposure.
- The PO document feature and leave certificate feature both now use permission-based access controls, so sensitive documents stay visible only to the right people.
### Reliability & Fixes
- A profile settings bug was fixed where toggle changes could fail under StrictMode, so profile preference switches now behave reliably again.

## v1.3.52 — 2026-09-23

### Jobs, Invoicing & Client PO
- Added a new Client PO number field on the job form, so office users can record the customer’s purchase order with the job before work starts.
- Added an optional PO value on the job form, letting invoicing users capture the amount to be billed against the PO.
- In the Job Details and Invoice popup screens, PO number and PO value are now visible and editable for users with invoicing access, making it easier to confirm billing details without leaving the job.
- Jobs sent to the client now carry the PO number through to downstream invoicing, and when a PO value is present the first invoice line is automatically set to that value with the rest zeroed out to match the PO.
- Jobs awaiting invoice now show a red “No client PO” warning badge wherever the invoice badge appears, including the Jobs & Sites list, Job Details, and mobile job views, so missing PO information is easier to spot before invoices bounce.
- My Actions and mobile “Jobs awaiting invoice” lists now call out jobs with no recorded PO, helping office and mobile users follow up sooner.
- Invoicing-only fields and warnings are now hidden from users without the right permission, so non-invoicing users only see the information they need.
### Admin & Settings
- The admin password is now set on first create only, reducing the chance of accidental password resets; admins can still force a reset explicitly when needed.
- Fresh installs now generate a one-time random admin password, improving out-of-the-box security for new deployments.
- Demo login is now suppressed in production, so public demo authentication options no longer appear in live production builds.
- CORS no longer defaults to allowing every origin, tightening API access control by default.
- An optional setting now blocks private webhook and LLM URLs, helping prevent unsafe outbound requests when that extra protection is enabled.
- These security-related settings are documented in the environment template, making deployment configuration clearer for admins.
### Security
- Anonymous sign-on uploads are now rate-limited per device, reducing abuse and improving protection for public sign-on flows.
- Public file uploads now have additional rate limiting and related hardening applied, improving resistance to misuse.
- Security hardening updates were applied across the app, including safeguards around admin setup, demo login, public uploads, and outbound URL handling.
### Welcome, Login & Desktop App
- The “Install Forge as an app” prompt now appears only for signed-in desktop users, so it no longer shows on the welcome page, login page, or public sign-on screens.
- The live demo welcome popup now renders correctly on dark surfaces, with the header and footer matching the dialog background instead of showing a white band.
- In-app dialogs continue to render on a white surface as intended, while the welcome/demo popup now inherits its own background for consistent appearance.
- The app’s colour styling is now confirmed to be independent of the browser or OS dark/light theme, so the welcome page and dialogs render consistently regardless of system appearance settings.
### My Training
- Fixed an issue that could interfere with the My Training page loading behavior, making training content more reliable to open and update.
### Job Capture, Sign-On & Mobile
- The sign-on flow now benefits from the new upload rate limiting, improving reliability and protection during public device sign-on.
- Mobile job lists and job detail views now surface invoice/PO warnings, helping field users see when a job is awaiting invoice and needs PO follow-up.
- Mobile actions screens now include the “no client PO recorded” reminder for jobs awaiting invoice, reducing missed billing handoffs.
### Photos, Files & Reports
- File upload handling has been hardened to better protect public upload endpoints.
- Camera capture and report review screens now use the updated dialog/background behavior, preventing white-on-white display issues in popup-style views.
- PDF/report page viewing components now follow the corrected dialog styling, improving readability in overlay displays.
### Performance & Reliability
- Several React hook dependency issues were fixed, eliminating runtime warnings and making page loading behavior more stable.
- The frontend build now compiles cleanly without those previous hook warnings, improving developer and release confidence.
- Console output has been routed through a production-safe logger so unnecessary logging no longer appears in production users’ sessions.
- A legacy job edit path now safely handles missing task and document data instead of crashing, improving reliability when opening older jobs.

## v1.3.51 — 2026-09-21

### Invoicing
- On the Jobs table, Job Details screen, and mobile job page, the invoice badge now opens a full invoice editor for anyone with invoicing write access, making it easier to update invoice information without leaving the job.
- In the invoice popup, you can now edit the invoice number, status, issued/sent/due/paid dates, total, currency, and Xero link, with blank values hidden until needed and saved values restored when you reopen it.
- The invoice status flow now supports Draft, Sent, Paid, and Voided, and the new “Clear invoice” action marks the invoice voided/cleared from the job.
- Changing invoice details now writes through the same invoicing status path used by Xero, so manual edits behave consistently with future connector automation.
- From the Jobs & Sites Invoice column, Job Details Invoicing row, mobile job page, or the Edit / Mark invoiced buttons, you can now open the same invoice editor to update billing status directly from wherever you’re working.
- When an invoice is marked Sent or Paid, the job is treated as invoiced, and once the service report is out the job can close as expected.
- The invoice badge now refreshes to show the updated invoice number and status immediately after changes, so the current billing state is visible at a glance.
### Notifications
- Admin → Settings → Notifications now includes a new “invoice overdue” notification for jobs whose service report was sent but who still have not been invoiced after a set number of days.
- The new overdue invoice nudge defaults to 7 days, and the lead time is editable in the Notifications tab so teams can set their own reminder cadence.
- The overdue invoice notification repeats every N days until the job is invoiced or closed, helping prevent forgotten billing.
- The notification message now includes the service number, client, site, days waiting, and whether a Xero draft exists, with a direct Open link to the job for quick follow-up.
- A new recipient option, Invoicing users, is now available for notifications and is selected by default for overdue invoice nudges, so the right billing team members get alerted automatically.
- Invoicing users are resolved from access control at send time, meaning anyone with invoicing read access can receive the reminder without extra manual setup.
- The overdue invoice scan now runs automatically in the daily background expiry check, so reminders continue to be generated without manual intervention.
- Overdue invoice notifications now dedupe per job and reporting period, preventing duplicate reminders on the same cycle while still allowing the next nudge to be sent later if the invoice remains outstanding.
### Admin & Settings
- In Admin → Settings → Notifications, the new invoice overdue event appears as a normal configurable notification row, so it can be reviewed and adjusted alongside the rest of your alerts.
- The notification setup now includes the new invoicing-user recipient choice in the same place as other recipient options, making billing reminders easier to route to the right people.
### Performance & Reliability
- The daily notification scan now includes overdue invoice detection, so billing reminders are generated as part of the existing automated job rather than relying on a separate manual process.
- Duplicate overdue invoice nudges are now suppressed within the same job/reporting period, improving signal quality and reducing noisy repeat alerts.
- Manual invoice edits and automated invoice status updates now share the same backend flow, reducing the chance of mismatched billing states between the app and connected invoicing systems.

## v1.3.50 — 2026-09-21

### Invoicing
- Added a new Invoicing permission in Access Control so administrators and in-house managers can be allowed to see invoice status and details, and separately granted the ability to mark jobs invoiced and edit pricing.
- On Jobs and Sites, invoice information is now hidden unless you have Invoicing access, so sensitive billing details are only shown to the right users.
- The Jobs table now has its own Invoice column, making invoice progress easier to scan at a glance.
- Job rows now show clearer invoice states such as none, awaiting, drafted and invoiced, with a more detailed view showing sent, paid, due, total and Open in Xero when that data has been supplied.
- On Job Details, invoice information is now shown only to users with permission, helping keep the screen cleaner for everyone else.
- Mobile job list and job detail screens now also respect Invoicing access, so invoice status appears consistently across desktop and mobile.
- My Actions on both desktop and mobile now includes a “Jobs awaiting invoice” view, helping invoicing users find work that still needs billing faster.
- Marking a job as invoiced now requires Invoicing write access, so only authorized users can change invoice status.
- If your role permissions were previously customized, you may need to enable Invoicing once in the access matrix to restore the new invoice screens and actions.
### Task Types
- Task Types now support invoicing pricing fields, including Xero item code, quantity mode, quantity and optional unit price, so billing can be configured per task type.
- Invoicing-related pricing fields are now shown only to users with Invoicing access, keeping billing setup focused for the right roles.
- Job report payloads now include invoice line items built from task types, so completed work can be passed through to invoicing systems with the right quantities.
- Quantity calculations now use scheduled hours or days where appropriate, with a sensible fallback to the default duration, improving invoice accuracy.
### Xero Integration
- Job report sent data now includes invoice line items, making it possible to create draft invoices in Xero from the job’s reported work.
- Xero status updates can now write back to Forge through the invoicing status endpoint, so invoice state can stay in sync automatically.
- Draft invoice updates now store the invoice number only, while sent and paid statuses mark the job invoiced and can trigger the close workflow.
- Voided invoice updates now clear the invoice status, so cancelled invoices no longer leave the job in an incorrect billed state.
- Sent, paid, due, total and Open in Xero details are now shown only when those values exist, reducing noise on the job screen.
### My Actions
- Added a new “Jobs awaiting invoice” action for invoicing users on desktop, helping office teams pick up unbilled jobs quickly.
- Added the same “Jobs awaiting invoice” action on mobile, so invoicing follow-up can happen away from the office too.
### Documents
- The Documents type filter now includes system-generated document types as well as catalogue items, so service reports, templates and asset documents can be found and filtered more easily.
### Mobile
- Mobile job list and job detail screens now follow the same invoicing permissions as desktop, so invoice information only appears for authorized users.
- Mobile My Actions now includes the new “Jobs awaiting invoice” view, bringing invoicing follow-up into the field experience.
### Security & Access Control
- Access to invoice details and pricing is now permission-based rather than broadly visible, reducing exposure of billing information.
- The API now strips invoice fields for users without Invoicing access, so restricted data is protected consistently across the app.

## v1.3.49 — 2026-09-18

### Jobs
- The Send Service Report screen now uses a cleaner two-column layout, so To, Cc, Bcc, Subject and message fields are easier to work with on desktop and still fit well on smaller screens.
- Related photos and files are now shown as a thumbnail tick-grid on the Send Service Report screen, making it much easier to choose the right attachments at a glance.
- You can now include or remove attachments directly from the Send Service Report screen, with clearer counts and a compress option for sending smaller files.
- Jobs that have had a report sent now stay at Works Complete and show an awaiting invoice status until they are marked invoiced.
- A new Mark invoiced action on the Job Details screen lets you record that an invoice has been created, including an optional invoice reference.
- Jobs list now shows awaiting invoice and invoiced badges so it is easier to spot which jobs still need billing.
- The Job Status tab now includes an invoicing section, giving admin and office users a central place to manage the new close-after-invoicing flow.
- The report-sent step no longer closes the job immediately when invoicing is required, so teams can finish billing before the job is marked closed.
- Manual closing is now blocked until the job has been marked invoiced when the invoicing requirement is turned on, helping prevent jobs being closed too early.
- Administrators can now choose whether a job must be invoiced before it can be closed, with this setting enabled by default for new behaviour.
- There is now a new automation for when a job is marked invoiced, allowing jobs to move to Closed automatically after invoicing.
- Existing installs are affected by the new invoicing gate, so report sent alone no longer closes the job unless that requirement is turned off in settings.
### Webhooks & Automations
- New job webhooks now fire when a service report is sent, when a job is marked invoiced, and when that invoiced mark is removed.
- The job report sent webhook now includes the job snapshot and invoicing details, making it suitable for connecting to accounting tools like Xero to create an invoice.
- The invoiced and uninvoiced webhooks now include invoice reference and who changed the status, so downstream systems can reconcile billing changes more easily.
- The job snapshot used by job webhooks now includes job type and invoicing fields, giving integrations more complete context.
- The Webhooks settings screen now lists the new invoicing-related job events.
### Admin & Settings
- A new setting in Job Status lets you require invoicing before closure, giving offices better control over job lifecycle rules.
- The Job Status settings screen now includes the new invoiced-to-closed automation option alongside the invoicing requirement.
- Webhooks settings now expose the new job invoicing events so they can be used without custom backend setup.
### Popup & Dialog Experience
- Dialogs now fit within the screen height, with the title and action buttons staying visible while only the middle section scrolls.
- Popup content can no longer be clipped at the edges as easily, making forms and pickers more usable on smaller laptops and phones.
- Several larger dialogs were widened to better fit their content, improving layout for forms, pickers and detail screens across the app.
- The photo upload dialog now uses the improved dialog spacing, so the content feels cleaner and less cramped.
- The iOS install card now uses the updated dialog layout without extra padding, improving presentation in that popup.
### Serviced Equipment
- The Add Job Equipment dialog now uses the updated larger popup sizing, making equipment entry easier on smaller screens.
- Equipment merge, equipment edit and bulk reminder dialogs now open wider to reduce clipping and improve readability.
### Clients, Assets, Suppliers & Documents
- The Client edit screen now uses a wider dialog layout, making client details easier to view and edit.
- The Asset dialog now opens in a wider layout, improving space for asset details.
- The Supplier dialog now uses the improved wider popup sizing for easier editing.
- The Documents bulk edit dialog now has a wider layout, which makes bulk changes easier to review before saving.
### Training, Users, Incidents & Attendance
- The Take Training dialog now opens wider, making training assignment details easier to manage.
- The Assign Training dialog now uses a wider popup layout, improving usability when assigning courses.
- The Invite User dialog now uses a wider layout, helping administrators review invitation details more easily.
- The Incident detail dialog now has more horizontal space, making incident information and actions easier to read.
- The Attendance detail dialog now opens wider, improving visibility of attendance information.
- The Users page dialogs now benefit from the improved popup sizing, reducing cramped layouts when managing users.
### Jobs, Photos & Mobile
- The photo upload popup now uses the improved dialog layout, helping mobile and desktop users see more of the upload workflow.
- The Jobs and related job detail screens now benefit from the new popup sizing rules, reducing the chance of form fields being cut off.
- The in-app photo upload flow was included in the latest reliability checks to make sure camera-captured files upload correctly on mobile devices.
### Performance & Reliability
- Dialog performance and usability were improved by changing popup scrolling so only the center section moves, which reduces awkward clipped content in busy forms.
- The updated popup sizing rules reduce overflow issues across many screens, making the app more reliable on smaller displays.
- The Send Service Report flow was tested across desktop and phone sizes to verify that the redesigned layout remains usable on both.

## v1.3.48 — 2026-09-17

### Photos & Files
- The related photos and files panel now has a clear Show/Hide control with a more obvious orange bar and chevron, making it easier to see when the panel is open or closed.
- You can now choose where related photos appear in the report workflow: under the report, under the AI proof-check, or in both places, using the picker on the photos bar.
- Choosing Both now shows one continuous full-width photo panel instead of duplicate panels, so the same photos stay available without wasting space.
- The photo panel now remembers your preference in the browser and uses the same setting in both Review & Sign and the pre-upload proof-check.
- The photos panel now keeps a minimum visible height when shown in grid mode, so it does not collapse into a thin sliver when the AI panel is tall.
- Photo tiles, photo pickers, and emailed attachments now show clearer photo labels built from the tag, equipment, and note instead of relying on the original camera filename.
- Photos now also show a second line with the worker and date, making it easier to identify the right image at a glance.
- In the email attachment list, photos now appear with a thumbnail plus the clearer label and smaller filename, so recipients can identify attachments faster.
### Review & Sign
- The PDF toolbar now floats in the viewer corner with zoom out, zoom percentage, zoom in, fit to width, and fit to page controls, giving reviewers quicker control over how the report is displayed.
- Compare and Reset signature actions are now grouped with the PDF review controls, making the review/sign workflow easier to use from the same toolbar.
- The PDF and AI panel now start aligned at the top, so the page feels cleaner and more balanced when reviewing a report.
- Findings that are dismissed now sink to the bottom in a greyed-out state, so the most important unresolved items stay front and center.
- When every finding has been handled, reviewers now see a clear completion banner, making it obvious that the report is done.
- Cleared findings now move into a collapsible bin with a Re-open action, so reviewers can review or undo decisions without losing track of what was cleared.
- Clicking a photo-related item in review now keeps the chosen photo label consistent with the new photo naming format, making attachments easier to match to findings.
### Pre-upload Proof-check
- Marked findings, answered claims, and answered corrections now sink into their own cleared-item bins, keeping the active checklist easier to scan.
- Cleared proof-check items remain editable in the bin, so reviewers can still adjust decisions after clearing them.
- When all checks are cleared, the proof-check screen now shows a clear ready-to-submit banner, making the next step obvious.
- The same photo placement options used in review now also apply in the proof-check dialog, so teams can keep photos where they are most useful.
### Performance & Reliability
- The related photos panel now expands to use the space the AI section leaves available, helping the PDF remain as tall and readable as possible.
- The report review and proof-check screens now keep photo placement and collapse state in sync more reliably, so the chosen layout stays consistent while you work.
- The new cleared-item bins help reduce clutter in both review and proof-check flows, making long reports easier to work through without losing context.

## v1.3.47 — 2026-09-17

### Mobile & Camera
- Take photo now opens Forge’s in-app camera on supported phones, giving a live preview with capture, retake and use controls instead of launching the phone’s camera app. This avoids the Android issue where the camera app could return an empty file after Chrome was killed, so photos are much more reliable on the Sign On screen, the risk photo flow, sign-on job files and the mobile job detail page.
- When the device or browser doesn’t support camera access, the photo flow falls back to the standard phone camera/file picker so users can still attach an image instead of being blocked.
### Review & Proof Check
- The Review & sign screen now uses a split-pane layout with a draggable divider between the PDF and AI panels, and the divider position is remembered for each user so the layout reopens the way they left it.
- Double-clicking the divider resets the review layout back to its default balance, making it easy to recover from an awkward panel size.
- The PDF viewer area now keeps a proper bounded scroll region in both single-document and compare mode, so later pages remain reachable and stamp placement works reliably again.
- The signature reset control now floats in the top-right corner of the PDF pane with hover help, so reviewers can quickly move a misplaced signature back into position without hunting through the page.
- The Related photos & files strip on the review screen is now collapsible and remembers its state, giving more room to the PDF when needed.
- Compare mode now includes a Sync scroll toggle, turned on by default, so both PDFs stay aligned page-for-page while reviewing changes.
- The review header now keeps the status, filename and Upload revised version action together on one line, making the document state and upload action easier to scan at a glance.
### AI Review Panel
- The AI panel has been streamlined so the reviewer sees a clearer scoreboard row with issues, contradicted, unsupported and verified counts, helping them understand the overall review status faster.
- Run options are now tucked behind a settings button, reducing clutter and leaving more room for the findings list and document preview.
- AI findings are now shown in a more compact format that clamps each item to two lines, with a more · suggested fix link when a finding needs expansion.
- Flagged claims are now shown first in the AI panel, so the items that need action are easier to find and work through.
- Verified claims are now hidden behind a N verified chip, which keeps the list focused on unresolved items while still making the checked claims available when needed.
- The pre-check dialog uses the same streamlined review layout, with verified claims tucked behind the verified chip and a reviewed count that reflects only findings, corrections and flagged claims.
### Photos & Files
- You can now select multiple photos in the gallery by dragging a marquee across thumbnails, which makes bulk selection much faster than clicking each item one by one.
- The gallery marquee selection supports Ctrl/Cmd additive selection, so users can build up a selection in multiple passes without losing what they already picked.
- Shift-click range selection is now supported in the gallery for faster selection across a run of photos.
- Selected photo cards now show an orange highlight ring, making it obvious which items are included in the current selection.
- While dragging to select, the gallery suppresses the bulk action bar to avoid layout jumping, so the selection experience stays smooth and predictable.
- A helper hint has been added above the gallery grid to make the new selection behavior easier to discover.
### Templates & Settings
- The document template token panel is now wider and lets tokens wrap instead of truncating, so long field names and example expressions are easier to read and copy when building templates.
### Performance & Reliability
- Review and proof-check scrolling is now stable again after the layout change, so the PDF pane no longer loses its scroll container in normal mode.
- Stamp placement and dragging were verified in both single and side-by-side review modes, improving confidence that later-page signatures and annotations remain usable.
- The camera flow avoids relying on the Android OS camera handoff that could produce a zero-byte file, which improves reliability for photo capture on affected devices.

## v1.3.46 — 2026-09-17

### Proof-check
- The proof-check dialog now uses a wider two-pane layout, so uploaders can review the PDF and the AI checks side by side before submitting for approval.
- The left side of the proof-check screen now shows the uploaded PDF with zoom controls, making it easier to inspect the report while you work through the findings.
- The proof-check screen now includes the related job and equipment photos in a shared strip beside the document, helping you confirm evidence without leaving the page.
- The right side of the proof-check screen now shows AI findings, claim checks, and suggested corrections together, so uploaders can review everything in one place.
- Non-PDF uploads now show a clear note in the proof-check screen telling you to open the file separately.
### Review & Sign
- Review & sign now includes a Compare versions button when earlier PDF versions exist, letting approvers switch between a previous version and the current one.
- When comparing versions in Review & sign, the document pane splits into Previous and Current so changes are easier to check before signing.
- The signature placement area now re-fits properly when switching versions, so signing stays accurate even as the document view changes.
### AI Review Coverage
- The proof-check screen now lets uploaders mark every AI item, not just the claim-by-claim statements, so the review can be completed more consistently.
- Findings now have thumbs up/down marking for relevant or not relevant, helping uploaders confirm whether each AI result applies.
- Suggested corrections now have thumbs up/down marking for will apply or not needed, making it easier to confirm whether the AI edits should be used.
- Claim statements still support agree/disagree marking, so all AI review items can now be handled in the same flow.
- The proof-check footer now shows progress as “n of N AI items reviewed,” so uploaders can immediately see how much is left to do.
- Review & sign now shows an uploader review banner with the number of marked items and the agree/disagree split, so approvers can tell at a glance whether the proof-check was completed.
- The review banner now turns red when nothing was marked, helping approvers spot an incomplete uploader review before approving.
- When the AI check is rerun automatically, Review & sign now shows that the uploader was not marked manually, so approvers can distinguish an auto-check from a completed upload review.
- Reviewers can now see an uploader badge beside each finding, making it easier to tell which AI items were covered by the uploader.
- Review & sign now includes a collapsible Suggested corrections section, so approvers can review AI edits that were previously missing from the screen.
### Performance & Reliability
- The PDF page renderer has been rebuilt for the proof-check and review flows, improving consistency between the upload and approval screens.
- Signature placement now survives switching between previous and current versions, reducing the chance of losing work while comparing report history.

## v1.3.45 — 2026-09-17

### Report Reviews
- On the job’s report card, revised reports now show a clearer revision history line with the revision number, who revised it, when it was revised, whether it is awaiting review, who last rejected it, and who originally created it.
- On the report card, users now see live AI review status tags such as “AI re-check running” and how many earlier issues have been rectified.
- When a revised PDF report is uploaded from the job’s report flow, the app now automatically re-runs the AI check if AI is enabled and no earlier pre-check was attached, so reviewers do not have to start that again manually.
- In Review & sign, revised uploads now include a “Previous issues” section that shows each earlier issue and whether it was rectified, still present, or unclear, making it easier to see what changed since the last rejection.
- Re-uploading a revised report now clears stale AI findings and check status so the new revision is reviewed cleanly.
### Approvals & Sign-off
- In Approvals and on mobile Actions, service reports now only appear for people who actually have the “Can approve & sign” permission, which removes the phantom approve option that would previously be rejected by the backend.
- The action for reports is now clearly labeled “Review & sign” and opens the report’s signing dialog directly, instead of sending users to an approval path that could not be completed.
- Self-approval is still allowed where your account permissions permit it.
### Photos & Files
- On sign-on and mobile job screens, photo and file picking is now split into separate camera and gallery choices, so Android users can choose the direct camera path or browse files without getting stuck in the wrong picker.
- On mobile job pages, camera capture and gallery upload are now shown as separate actions for a smoother upload flow.
- Gallery uploads now accept multiple files at once and send them through in sequence, making it easier to add several job files in one go.
- Files attached from the public sign-on flow are now treated as field-uploaded files, which means they can be managed later instead of being locked away as office-only uploads.
- From Job Detail and Equipment Detail, files can now be deleted even if they came from the field, so managers are no longer blocked by the file source.
- The file gallery now supports bulk selection, including a Select all control and a Delete N action, so large cleanup jobs are much faster.
- Bulk file deletion is now available from both job files and equipment files, letting users remove multiple files in one action instead of deleting them one by one.
### Template Tokens & Doc Templates
- Doc templates now support equipment-based tokens, so templates can pull equipment type, OEM, model, serial, rating, site, location, client, notes, and custom specification fields directly from the equipment record.
- Template tokens can now use custom spec labels and keys, which makes it easier to reference site-specific equipment fields without hardcoding them.
- Equipment tokens now merge the register record with the job’s equipment item, giving templates access to the most complete equipment data available.
- Template fields can now include simple arithmetic, so users can build calculated values directly inside a token when generating documents.
- Unresolved calculation or token values are left in place instead of being blanked out, making it easier to spot missing data before a document is used.
- The Settings > Doc Templates area now includes a grouped token catalog with copy-to-clipboard support, helping admins find and insert the right token faster.
### Mobile & Sign-on
- The sign-on page now offers a direct camera option for photo capture, alongside a separate gallery option, instead of forcing Android users into the wrong file chooser.
- On mobile job detail screens, users now have clearer Camera, Gallery, and Files actions for attachments.
- The mobile actions area now follows the same report review and sign flow, reducing confusion between viewing and signing.
### My Training
- If the My Training page fails to load, users now see a visible red error message with the status code and a Retry button instead of the page quietly hiding the problem.
- The training page now handles job and company gap lookup failures more safely, so one bad record no longer hides the rest of the training list.
### Backup Health & Cluster
- Backup health now uses a stable server identity instead of the Docker container hostname, so the same server no longer appears as multiple fake rows after upgrades.
- Ghost backup rows now collapse into the real server row automatically, keeping the latest successful backup while removing stale duplicates and old trackers.
- In the Servers/cluster backup health view, each row now shows a friendly label and clearly marks the current server, making it easier to spot the active node.
- On standalone installs, the current server is now correctly recognized in backup health instead of being treated like a missing node.
### Landing & Links
- The Welcome page now includes a GitHub link in the top navigation, giving users a quick way to find the project releases.
- The Welcome page footer now also includes a GitHub Releases link next to the portal link, so release notes are easier to find from the landing page.
### Performance & Reliability
- Static assets are now cached more aggressively in the web layer, which helps pages load faster for repeat visits.
- The app shell, service worker, and manifest are now served without caching so users get the latest version reliably after a deployment.
- File uploads are now streamed more efficiently through the web server, improving upload behavior for larger files.
- The server proxy now avoids unnecessary request buffering, which helps reduce upload delays and memory pressure.
- The backend image now starts with a single Uvicorn worker by default, preventing duplicate background loops from running on the same server.
- A redundant backend curl dependency was removed from the image build, reducing container overhead.
- In the app’s backend code, unused imports and placeholder-style string issues were cleaned up, reducing noise and helping keep the codebase healthier.
### Admin & Settings
- The Edit Personnel dialog is now wider and lays out fields more cleanly on larger screens, making it easier to edit staff details.
- Certification rows in the personnel editor now stack properly on smaller phones, improving usability on mobile devices.
### Security
- The web server now hides version details from responses, reducing unnecessary exposure of server information.
- Cloudflare Access sign-out behavior is now better understood for admins: signing out ends the Access session, while Microsoft sign-in on managed Windows devices may still re-authenticate automatically because of device SSO.

## v1.3.44 — 2026-09-16

### Sign-on
- The sign-on page now uses a compact sticky mobile header and safer top/bottom spacing, so the logo stays clear of the iPhone status bar and the footer no longer sits under the home indicator.
- On the Sign-on screen, if Android Chrome reloads the page after opening the camera, your sign-on progress is now restored automatically instead of being lost.
- Sign-on now shows a “Welcome back” message when it restores a saved in-progress session, so users know they can carry on where they left off.
- The risk-photo picker on Sign-on now lets Android users choose either Camera or Gallery, instead of forcing camera capture only.
- Sign-on photos are now reduced in the browser before upload, which helps large camera images upload more reliably on mobile and weaker connections.
- Upload errors on Sign-on are now shown as clear, specific messages, so users can tell whether the problem was an empty camera file, a file that was too large, an expired session, a timeout, no connection, or a server-side issue.
### Photos & Files
- Photo and file uploads across the app now compress large images before sending them, helping reduce failed uploads and making uploads faster on mobile.
- The upload tray now shows clearer progress and failure reasons, so users can see what happened without guessing.
### Mobile
- Mobile upload handling is more resilient on Android, especially when the camera app interrupts the browser and returns to the app.
- The app now handles common Android camera-return failures better by keeping upload state and surfacing the real error instead of silently losing the file.
### Performance & Reliability
- Large camera images are now resized client-side before upload, which lowers memory usage and improves reliability on devices with limited resources.
- Upload failures now produce more useful diagnostics for support and troubleshooting, including the file size and the type of failure.
- The app now warns more clearly when uploads fail, making intermittent network issues and server rejections easier to spot and recover from.
### Security
- Sign-on progress is stored only for the current job session and is cleared when signing out or restarting the sign-on flow.

## v1.3.43 — 2026-09-14

### My Actions
- The desktop sidebar now shows **My Actions** instead of **My Training**, giving office users one place to see everything that needs their attention.
- The **My Actions** page now groups items into **For you** and **Your team**, so it’s easier to find what you personally need to finish versus what you need to review for others.
- On the **My Actions** page, you can now see rejected service reports you uploaded, tickets and licences needing approval or about to expire, onboarding items, job-required compliance gaps, company insurance gaps, and policies and training still to complete.
- Managers and approvers now get a clearer **Your team** view on the **My Actions** page, with approvals grouped by type, approved-but-unsent reports, and team tickets that are expiring or already expired.
- Count chips on the **My Actions** page now show how many items are open in each area, with an overall **N open / All clear** summary at the top.
- Completed training is now tucked into a collapsible section on **My Actions**, so the page stays focused on unfinished work.
- Links from grouped approvals now take you to the **Approvals** page and jump straight to the matching section, making review faster.
- Team ticket items now link into **Users** with the right person highlighted, so managers can act on them more quickly.
- The old **My Training** route now redirects to **My Actions**, so existing bookmarks and links still work.
### Service Reports
- When reviewing a report, you can now see whether the uploader agreed or disagreed with each AI finding, helping reviewers understand the uploader’s perspective before making a decision.
- The **Review & sign** screen now includes an uploader summary line showing how many AI claims were agreed with versus disputed.
- Report history now shows manual send changes more clearly, including reports that were **marked sent manually** or **marked not sent**, with the note, recipients, and send details preserved in the timeline.
- Manual send and not-sent entries are now shown in chronological order alongside real email sends in the **History** drawer, so the full report trail is easier to follow.
### Mobile
- On the mobile job page, users can now upload a service report directly from the job, instead of needing to switch back to desktop.
- PDF report uploads on mobile now run the same AI proof-check flow as desktop, so mobile users can review findings before submitting.
- While the proof-check is running on mobile, the job page shows a banner and lets the uploader close the dialog and get notified when the review is ready.
- Mobile uploaders can now reopen a pending proof-check from a notification link and continue from the job page.
- After the AI proof-check finishes on mobile, users can tick agree/disagree against each finding, then submit the report, submit without waiting, or cancel the upload if they need to fix the file first.
- Revised-version report uploads on mobile now also use the proof-check flow, keeping the experience consistent for resubmissions.
- Non-PDF uploads on mobile continue to submit directly, so simpler file types still move through quickly.
### Photos & Files
- Uploading a report now includes a safer pre-submission check that gives users time to review AI findings before the report is sent.
- If a report upload is cancelled during the proof-check, the uploaded file is now discarded so unfinished uploads do not linger.
### Notifications
- Users now receive an in-app and push notification when a background report proof-check is ready, making it easier to return and finish the upload.
- Notification links now open the correct report check on mobile, so the action takes users straight back to where they left off.
### Approvals
- Approval items are now grouped by type on the **My Actions** page, making it easier to jump into the right kind of review.
- Clicking an approval group now takes approvers to the **Approvals** page with that group highlighted and scrolled into view.
### Performance & Reliability
- Report AI proof-checks now run in the background instead of holding the browser open, which avoids long waits and reduces timeout failures during large or slow LLM checks.
- Users can now close the proof-check dialog while the AI runs and come back later, instead of being forced to wait on the same screen.
- If a report is submitted before the proof-check finishes, the result is now attached later when it becomes available, so users do not lose work.
- Re-running a proof-check on the same uploaded file now supersedes the previous check, keeping the latest review attached.
- The report proof-check flow now exposes clearer error details, including a log reference when something goes wrong, which should make support easier.
### Security
- The report proof-check now stores uploader agreement and disagreement marks with the report, so review decisions keep a fuller audit trail of what was checked and how the uploader responded.

## v1.3.42 — 2026-09-14

### Service Reports
- On a job’s approved report card, you can now manually **Mark as sent** for reports emailed outside Forge or sent before the job was tracked here, so the report no longer stays stuck in “approved, not sent.”
- From the same report card, you can also **Mark not sent** when a send failed; the report moves back to the “approved, not sent” queue in Actions so it can be handled again.
- When marking a report as sent, you can add the real send date, choose recipients, and leave a note so the report history reflects what actually happened.
- The report status now shows a **MANUAL** indicator when sent outside Forge, along with who made the change, when it happened, and any note for a clearer audit trail.
- Manual sent/not sent changes are now written into the report’s send log and audit history, so support and admins can see how the report was handled later.
### Admin & Settings
- In **Settings › Job Status**, admins can now control who is allowed to manually mark service reports sent or not sent, making the feature available to office managers or other roles when needed.
- The new report-sent override setting is visible to the app so the job page only shows the manual action buttons to people who are allowed to use them.
### Performance & Reliability
- Attempting to mark a report as already sent or already not sent now returns a clear validation error, helping prevent duplicate status changes and keeping report status data consistent.
- Marking a report not sent now requires a note, which improves traceability and reduces accidental status reversals.

## v1.3.41 — 2026-09-11

### Jobs
- Deleting a job now starts an approval request instead of removing it right away, so the job stays usable while it waits for a decision on the Job page.
- A red “Deletion awaiting approval” banner now appears on the Job page when deletion is pending, with options to withdraw the request, keep the job, or approve and delete it if you’re an approver.
- The trash action is disabled while a deletion request is pending, so users can see at a glance that the job is already under review.
- The Jobs list now shows a “deletion pending” badge, making pending removals visible from the list view.
- Approvers now get a Job Deletions item in Approvals on desktop and in mobile Actions, with the job linked from the approval card.
- Requesters can no longer approve their own job deletion request, and contractor managers can no longer see or decide job deletions.
- When a deletion request is approved, the job is deleted as before, including calendar cancellations, webhook handling, and audit history that records who requested the deletion.
- When a deletion request is rejected, the job stays in place and the requester gets the rejection reason.
- Requesters and approvers can withdraw a pending job deletion request from the Job page or through the approvals flow.
### Approvals & Actions
- The Actions hub now correctly includes service reports that were uploaded from the office or mobile and are still under review, so report approvals no longer disappear from Actions, desktop Approvals, or the dashboard “Reports pending” tile.
- Actions now serves as the one place to see everything needing attention, including training and policies, job-required gaps, your own tickets and renewals, your own rejected reports, team competency expiries, approvals for certs, new users, email changes, service reports, supplier insurance, and approved reports that still need to be sent.
- Personal Actions now includes rejected service reports you uploaded, with the rejection reason, so you can jump back to the related job from “For you.”
- For people with Service Reports write access, Actions now also shows approved reports that have not yet been sent to the client, under “Your team.”
- On the desktop Approvals page, Job Deletions now appears as its own approval group, with a disabled approve action on your own requests and a link back to the job.
- On mobile, the Actions approvals list now includes job deletions alongside the other approval types.
- The Actions badge count now includes the new report items as well as the expanded approval coverage.
### Service Reports
- You can now upload a revised version of a service report while it is still under review, so you can correct it before it is approved.
- The same “Upload revised version” option is now available from the desktop Job page, the Report Review sheet, and the mobile Job page.
- Rejected reports still show “Upload corrected version,” keeping the fix-up flow clear.
- Reports in the old revoked state no longer show the re-upload option, since revoked reports are reopened as under review instead.
### Photos, Videos & Files
- Video thumbnails now show a real poster frame instead of a generic tile, making galleries easier to scan on desktop and mobile.
- Video poster frames are generated from the clip itself and cached like other thumbnails, so the first view is quick and repeat visits are faster.
- When a video can’t be decoded for a poster frame, the app now remembers that result and stops retrying, which avoids repeated delays and speeds up gallery loads.
- In file galleries, video tiles now show the poster under the play button when available, and fall back to the dark play tile when it isn’t.
- In the lightbox, videos now use a poster image while the player loads, which makes opening clips feel smoother.
### Mobile
- The mobile Job page now supports uploading a revised report while it is still under review, matching the desktop workflow.
- Mobile Actions now includes the new Job Deletions approval items, so approvers can handle deletion requests from the phone.
- Mobile gallery video tiles now use the new poster-frame thumbnails, giving media a clearer preview on smaller screens.
### Performance & Reliability
- Video thumbnails now use a bundled ffmpeg-based poster generator, which removes the need for a system ffmpeg package and makes video preview generation more reliable in the app’s runtime.
- Poster frames are cached in the same thumbnail pipeline as photos and PDFs, reducing repeat processing and speeding up gallery browsing.
- Undecodable videos are flagged once so the app does not keep reprocessing the same failed clip on every gallery load.
- Approval routing now correctly treats both submitted and under-review reports as pending, preventing missing approval work in the queue and dashboard counts.

## v1.3.40 — 2026-09-08

### Photos & Files
- You can now upload videos as well as photos on job and equipment records, including iPhone `.mov`/`.mp4` files, Android `.mp4`/`.3gp`/`.webm`, and other common formats like `.mkv`, `.avi`, and `.m4v`.
- The upload screen now shows videos clearly with a film-style icon, file size, and a note that they are not AI-reviewed, helping you understand what’s being stored before you submit.
- Files over 100 MB are now flagged at upload time, so you get early feedback before a large video fails.
- On photo and file screens, video items now appear as a dedicated dark video tile with a play icon instead of looking like a broken or empty image.
- Video attachments now open and play directly in the file viewer and mobile media viewer, so you can review clips without leaving the job.
- If a video codec can’t be played in the current browser, the viewer now shows a clear message with an option to open or download the original file instead of displaying a black box.
- Video playback now supports seeking and scrubbing in the viewer, so longer clips can be jumped through like normal media.
- On mobile job details, the media grid now shows video tiles correctly, making it easier to spot clips attached to a job.
- From the mobile Photos/Files pickers, you can now choose video files when adding media to a job or equipment record.
### Job Records
- Video attachments now behave as server-owned video records, so they are consistently treated as videos no matter what the browser sends.
- AI review actions are no longer available for video files, which prevents confusing attempts to run photo AI on clips.
- The rerun AI option now returns an error for videos in both job and equipment areas, so users are guided away from unsupported actions.
### Mobile
- Mobile media screens now support video playback in the same viewer used on desktop, giving a consistent experience across devices.
- Mobile Photos/Files selection now includes video formats, so field users can attach clips directly from the app.
### Performance & Reliability
- Large video uploads are supported up to 100 MB, with longer server timeouts and higher request limits to make big clips more reliable to send.
- Video files now stream with proper byte-range support, which improves playback reliability and lets browsers seek through clips smoothly.
- Video files are served inline for in-browser playback, reducing friction when reviewing media attached to a job or asset.

## v1.3.39 — 2026-09-08

### Photos & Files
- Upload photos and documents from a much larger dashed drop area in the Files screen, with the whole gallery panel now accepting drag-and-drop so it’s easier to add files.
- See clear page-wide drag feedback across Forge: every upload drop zone now pulses as soon as you drag a file anywhere on the page, including the Documents, Reports, Incidents and Assets areas.
- Uploads are more reliable for big batches on the Files screen: they now run three at a time, keep going if one file fails, and finish with a summary of what added successfully and what did not.
- If a file fails to upload, you can retry just the failed items instead of starting over, with the server’s reason shown for each problem file.
- Duplicate checks now help with re-uploads: when you try the same files again, Forge can identify items already in the system and let you skip them.
- Delete a file directly from the photo/video viewer with the trash icon, confirm the removal, and continue browsing the next item without closing the viewer unless it was the last file.
- Arrow-key navigation in the viewer no longer jumps away while you are typing in the caption field.
### Video Support
- Upload and view video files in photos and documents: Forge now accepts .mp4 and .mov files up to 100 MB.
- Play videos inline in the desktop lightbox and on mobile, with proper video controls and seeking support.
- Video files now show as dark video tiles with a play icon in galleries, making them easy to spot.
- Video uploads are stored as video, not as photos, so AI review does not run on them and rerun actions are blocked for videos.
- The upload dialog now shows video-specific cues such as a film icon, file size, and a note that videos are not AI-reviewed.
- File pickers on mobile now accept video files too, so you can add videos from mobile screens as well.
- Video playback works better in the viewer and on iPhone/iPad Safari thanks to support for ranged loading and inline streaming.
### Uploads
- Keep uploads running while you move around Forge with a new persistent upload tray in the corner, showing overall progress and each file’s status.
- The upload tray lets you retry a failed file, retry all failed files, remove items, clear the list, or collapse the tray when you want it out of the way.
- The tray includes a quick link back to the destination screen so you can jump straight to the job or equipment record where the files belong.
- Your uploads now survive in-app navigation, so you can leave the page and come back without losing the batch as long as the browser tab stays open.
- Forge warns you before leaving the page while uploads are still active, helping prevent accidental interruption.
- Upload progress is now easier to understand during large batches, with live counts and failure summaries instead of a silent stall.
### Jobs & Equipment
- Job detail pages now respect the tab in the URL, so upload tray links can take you directly to the Files tab for the right job.
- Mobile job screens now use the shared upload flow, so uploads from the mobile view also keep working in the background.
- Equipment screens now use the same refresh flow after uploads, keeping attached files up to date there as well.
### Admin & Settings
- In Settings > Backup > Storage, run a duplicate sweep to scan legacy files, fingerprint them, and flag duplicate or similar files across your existing records.
- Storage reports now surface duplicate-related counts and sweep status, including files that still need fingerprints and storage wasted by spare duplicate copies.
- Merge duplicate files from the Storage area to repoint records to a single shared copy and delete spare blobs, helping reduce storage use.
- Duplicate handling now respects files that are already referenced elsewhere, so reports, documents, people and settings assets are not accidentally changed.
- Duplicates are now marked at the record level so older files can also show duplicate and similar badges in galleries after the sweep.
### Performance & Reliability
- Large batches no longer stop at the first bad file, which prevents the old “stalled halfway through” behavior during drag-and-drop uploads.
- Video uploads are configured for larger files and longer transfers, improving reliability for media-heavy field jobs.
- Upload handling is more resilient overall, with a clearer in-progress state and a safer before-leave warning while work is still active.
- Duplicate fingerprinting and merge operations now run in the background so storage cleanup can happen without blocking normal app use.

## v1.3.38 — 2026-09-08

### Photos & Files
- Uploaded files are now fingerprinted and reused when the exact same bytes are uploaded again, so re-uploads no longer create duplicate storage or bloat the file database.
- File galleries now show a red Duplicate badge when the same file is already attached to that job or piece of equipment, helping you spot repeats at a glance.
- File galleries now also flag visually near-identical images with an amber Similar badge, which makes it easier to catch re-shoots, re-crops, and re-compressed photos.
- A new Duplicates filter chip in the gallery lets you narrow the view to only repeated or similar files when checking a job or equipment record.
- Before uploading, the app now checks whether any selected files are already on that job or equipment and warns you with a clear Skip or Add anyway choice, so you can avoid accidental duplicates.
- PDF uploads now generate a real first-page thumbnail in the gallery, with a PDF badge, so PDFs are easier to recognize and open from the file view.
- Clicking a PDF thumbnail now opens the PDF directly from the gallery, making document review faster from the job or equipment screen.
### Settings & Admin
- A new Storage report in Settings › Backup gives you a clear view of total storage use, broken down by file type, so you can understand where space is going.
- The Storage report now highlights the largest files and shows what records are using them, which helps you find oversized items that may be worth reviewing.
- The Storage report now shows how much storage has been saved by deduplication, so you can see the impact of repeated uploads.
- The Storage report now counts flagged duplicate and similar files, giving you a quick sense of how much repeated content exists in the system.
- The Storage report now includes orphaned blobs, helping you identify storage that is no longer linked to any record.
- A new Remove orphans action in the Storage report deletes unreferenced files safely, while protecting anything still used by jobs, equipment, settings assets like logos and stamps, reports, signatures, and recent uploads under 2 hours old.
- The storage cleanup view now helps admins spot and remove old leftover test or unused files without affecting active records.
### Performance & Reliability
- File uploads now reuse existing stored blobs when the same file is uploaded again, which reduces storage growth and keeps the system leaner over time.
- Orphan-file cleanup now scans across all collections for anything still referenced before deleting storage, reducing the risk of accidental data loss.
- The storage cleanup process now avoids removing very recent uploads, which protects in-progress work while background checks run.
### Security
- Storage cleanup now treats referenced assets conservatively, including settings assets such as logos and stamps, as well as reports and signatures, so important files are not removed by mistake.
- The new storage reporting and cleanup flow helps administrators find and remove unneeded files while preserving records that are still in use.

## v1.3.37 — 2026-09-07

### Release Notes
- Release notes now include the full set of user-visible changes since the last tag, so nothing important is missed in the published notes.
- The notes builder now uses the detailed changelog entries, real commit subjects, and file change summary to produce more complete release notes.
- Release notes are now grouped by area and aim to cover every visible change, rather than a short partial summary.
### Performance & Reliability
- Release notes generation is more reliable and complete, reducing the chance of missing changes from the latest release.
- A live verification showed the new process captures a much fuller change list across the app, improving trust in release communications.

## v1.3.36 — 2026-09-07

- Fixed a GitHub save conflict issue so changes now go through cleanly without manual overwrite steps.

## v1.3.35 — 2026-09-07

- Mobile upload and equipment dialogs now fit better on phones, with scrolling that stays within the screen.
- Mobile Jobs now includes a sort control, with newest jobs shown first by default and your choice saved on each device.
- Full-size photos now open faster and more reliably on mobile by loading a smaller viewing copy first, with an option to open the original image.
- Older photos are being automatically reduced in size in the background to improve performance and save memory.
- The Equipment page now has a clearer layout with Overview, Files, and a new Timeline showing the full history for each unit.
- QR labels are back on the Equipment side panel for quicker access.
- The Equipment table now shows ratings and lets you add more useful columns like OEM, model, location, and notes.
- Equipment list columns are now sortable, making it easier to find and compare assets.

## v1.3.34 — 2026-09-07

- Faster photo galleries now load thumbnails more efficiently, so large job and equipment photo sets open much quicker.
- Added a dedicated Equipment page with tabs for details, service reminders, files, and service history, plus QR and print actions.
- You can now add equipment directly from a job’s Equipment card, including selecting existing site equipment or creating a new item.
- The photo crop tool now appears on top of the viewer and is easier to use, with the caption and category controls centered below the image.
- Job and equipment files now use the same shared gallery, making photo features consistent across the app.
- Improved AI and upload workflows for files, including cropping, batch upload, and gallery actions from the new equipment files area.
- Fixed a build issue caused by temporary package registry failures by making installs retry automatically during deployment.
- Reduced app size by removing unused packages, which should help the app start and load more efficiently.

## v1.3.33 — 2026-09-06

- Added stronger access controls for file downloads so users can only open files they’re allowed to see.
- Fixed a regression that was blocking legitimate contractor downloads for files without owner details.
- Required users to be signed in before adding or editing on-site equipment, closing an access gap on public pages.
- Made photo category updates more reliable so your chosen category is no longer overwritten by background AI or other updates.
- Improved equipment edit rows in Settings so they behave correctly after the recent form changes.
- Reduced the chance of silent data mix-ups by giving user edits higher priority than automated updates.

## v1.3.32 — 2026-09-06

- Added photo categories, so users can organize uploads more easily.
- Enabled captions to be added when uploading photos.
- Added photo cropping so images can be trimmed before saving.
- Removed the Fleet page, since compliance due dates are already shown on the Compliance page.

## v1.3.31 — 2026-09-06

- Added inline captions for each photo in Job Detail so managers can label images quickly and save changes instantly.
- Made equipment field specs easier to organize by adding drag-and-drop reordering, with up/down buttons as a backup.
- Kept equipment spec display order aligned with the order set in Admin, so the on-equipment view matches what admins arrange.

## v1.3.30 — 2026-09-04

- Fixed an issue where custom field values could be saved under the wrong key when labels started the same or changed as you typed.
- Improved custom field handling so data now stays tied to the correct field as you enter or edit labels.

## v1.3.29 — 2026-09-03

- You can now apply one custom equipment field to multiple equipment types at once, making setup easier and reducing duplicate entries.
- The Catalogs area has been redesigned into a cleaner grouped accordion layout, making it easier to find and manage items.
- The first Catalogs section now opens by default, helping you get to the most-used settings faster.

## v1.3.28 — 2026-09-03

- Added custom equipment fields so teams can define their own specs, capture them on equipment records, and keep them visible in the relevant parts of the app.
- Made equipment rules easier to set up with separate dropdowns for type, OEM, and model, improving matching and reducing manual entry.
- Added a one-click select-all for the equipment list that works with the current filters and sorting, so bulk actions are faster and safer.
- Let users show custom fields as columns in the equipment register, sort them, and save those columns as the default view.
- Added a field-based filter in the equipment register so users can narrow equipment lists by custom field values.
- Enabled service reminders to be calculated from an equipment date field plus an interval, such as setting an end-of-life reminder from a battery install date.
- Improved reminder setup so users can choose to use a date field when creating or updating reminders on equipment and in rules.

## v1.3.27 — 2026-09-02

- Job types now have their own colors, making Service and Project work easier to spot in job lists and job details.
- Job lists now show a Type column with colored badges, so you can scan job type at a glance on web and mobile.
- Equipment records now include an Equipment Type field, with common types like UPS, BESS, RTU, PLC, Diesel Generator, Transformer, and Switchgear.
- You can now filter Serviced Equipment by type, sort by type, and include the type in CSV exports.
- Mobile and web equipment screens now support scanning a nameplate photo to auto-fill equipment details, including equipment type when available.
- Job numbers and service numbers now auto-generate from the job type and client, with separate counters for each prefix.
- The old job-level Equipment Type field has been replaced by Job Type settings, giving more flexible setup and clearer job classification.
- Existing jobs were updated automatically during the release so current records keep working without manual cleanup.

## v1.3.26 — 2026-09-02

- Clarified the mobile bell badge so it now shows unread notifications only, with “Actions due” shown separately.
- Service reminders now link to the Description of Works instead of a task, making reminder setup clearer across equipment, rule, and bulk edit screens.
- When a reminder rule is applied, due dates are now filled in automatically from the completed job, reducing manual entry.
- Existing task-only reminder rules now show as manual until a Description of Works is selected, with a simple way to re-link and update all matching items at once.

## v1.3.25 — 2026-09-02

- Add and edit equipment directly from the mobile job page, with fields for make, model, serial number, rating, and details.
- Equipment entered on a job now stays linked for reporting and photo tagging, making job records more consistent.
- Updated the notifications recipient layout so chips are easier to scan and fit better on the page.
- Kept the preview/test button in its own space for a cleaner, more usable notifications screen.

## v1.3.24 — 2026-09-02

- Maintenance release.

## v1.3.23 — 2026-09-02

- The preview/test action is now a separate button column, making it easier to spot and clearly distinct from recipient choices.
- You can now send a test alert to yourself directly from the recipient setup modal.
- Notification recipient routing has been fixed so the right managers receive report submitted and expiring competency alerts.
- Web push notifications are now much easier to set up in production, with the needed settings and key file wiring fixed.
- A ready-to-use VAPID key setup has been added, so push notifications can be enabled without needing local Python tools.
- The setup guide and environment template were updated with simpler Docker-based steps for generating and configuring push keys.
- Once push is configured, the iOS app can show the “Turn on notifications” card and Forge notifications in the iOS settings page.

## v1.3.22 — 2026-09-02

- Fixed a notification-routing bug so alerts now reach the right people more reliably, including manager-based recipients.
- Improved push notification delivery so “report ready for review” and similar alerts are less likely to be missed.
- Audited notification sending across the app and corrected remaining recipient-type issues.

## v1.3.21 — 2026-09-02

- Added a “Test push notification” button in Admin > Settings > Notifications so admins can verify push alerts are working.
- Improved push notification reliability by automatically re-sending the device’s current subscription whenever the app opens or returns to the foreground.
- Made push setup easier to troubleshoot by confirming the push endpoint is active and properly protected, rather than unavailable.

## v1.3.20 — 2026-09-02

- Fixed a login/logout issue so users can sign out and back in more reliably.
- Improved the Cloudflare Access sign-in flow to handle short delays after logout.
- Reduced the chance of being temporarily blocked from logging back in after ending a session.

## v1.3.19 — 2026-09-02

- Added a branded sign-out screen so users see a clear “Signing you out…” message before being logged out.
- Improved logout behavior to redirect more smoothly after sign-out.

## v1.3.18 — 2026-09-01

- Fixed Cloudflare sign-out so users are properly re-challenged by Access instead of being dumped back to the app login screen.
- Improved logout behavior to remove the brief “flash” of the wrong page during sign-out.

## v1.3.17 — 2026-09-01

- Fixed Microsoft sign-in so users stay on the same site they started on, instead of being bounced to the Cloudflare access page.
- Improved logout behavior so it uses the current site’s address and only shows the Cloudflare logout step when it’s actually needed.
- Added support for multiple Microsoft redirect addresses, so each site can use the right login path automatically.
- Resolved an issue that could send users to the wrong host after successful login when the app base URL was set to a public address.
- Added test coverage to prevent this login/logout host mix-up from coming back.

## v1.3.16 — 2026-09-01

- Fixed sign-in on the internal domain so the app no longer routes users through Cloudflare during login.
- Improved authentication handling to keep the internal Microsoft/Entra login flow on the correct domain.

## v1.3.15 — 2026-09-01

- Fixed an issue where older Forge versions could appear as separate offline servers after an update.
- Improved server tracking so machines are recognized consistently across version or image changes.

## v1.3.14 — 2026-09-01

- Fixed logout so LAN users stay on the local domain instead of being sent through Cloudflare sign-out.
- Removed a brief password-form flash when signing out on the Cloudflare domain, making logout smoother.
- Cleaned up unused code and files from the app to reduce bloat and keep the product lean.

## v1.3.13 — 2026-09-01

- Simplified sign-in so login flows are more reliable behind Cloudflare Access.
- Fixed the “Something went wrong” error that could block users from logging in.
- Added clearer push notification handling and messaging.
- Added a bell badge to make unread alerts easier to spot.

## v1.3.12 — 2026-09-01

- See outstanding work at a glance with a red count badge on the Actions tab and on the app icon.
- Open job photos in a full-screen in-app viewer with swipe and arrow navigation, then return cleanly to the job page.
- Browse attached files as thumbnail grids for easier review on mobile.
- Fixed Microsoft sign-in errors caused by a date/time mismatch during the login callback.

## v1.3.11 — 2026-08-31

- Added an Actions hub on mobile to bring together your due training, licences, renewals, and team approvals in one place, with quick approve/reject actions.
- Let managers approve or reject items directly from the mobile app without leaving the main workflow.
- Added an admin-only option to hide owners or other excluded staff from personnel lists, approvals, training views, and related tracking screens.
- Improved compliance views so excluded accounts no longer clutter team lists or reporting.
- Simplified our release process so updates are generated automatically from recent changes.
- Reduced build overhead by stopping an extra backend image from being published on every update.

## v1.3.10 — 2026-08-31

- The phone experience is now a full, self-contained app: a bottom tab bar (Home, Jobs, Training, More) with its own screens, so field crews stay in the mobile app instead of jumping to the desktop site
- New mobile dashboard shows what matters onsite at a glance — active jobs, what's coming up, and renewals due for you and the people you manage — with tap-through tiles
- Managers get a quick mobile job view (sign-on QR, who's onsite, and required documents) without opening the full desktop page
- Notifications now live inside the mobile app, and today's jobs are cached so "Coming up" and sign-on still work with no signal on site
- Microsoft (Entra ID) sign-in is more reliable, with clear on-screen messages instead of a generic error if something is misconfigured
- Signing out under Cloudflare now cleanly signs you back in next time, including on the installed phone app
- Smaller, faster app images for quicker, more reliable updates
- Mobile home dashboard streamlined: tappable tiles now stay inside the phone app, a one-tap "Report an incident" button, searchable team list, tidier header, and renewals you can tap straight through to fix
- Mobile Jobs now lists the job number with client and site, with Active/All filtering and search
- New mobile "My profile" screen (details, licences and competencies with expiry status)
- Clearer "Install app" guidance on iPhone, and Microsoft sign-in now shows a helpful message instead of an error page if something needs fixing

## v1.3.9 — 2026-08-31

- The phone experience is now a full, self-contained app: a bottom tab bar (Home, Jobs, Training, More) with its own screens, so field crews stay in the mobile app instead of jumping to the desktop site
- New mobile dashboard shows what matters onsite at a glance — active jobs, what's coming up, and renewals due for you and the people you manage — with tap-through tiles
- Managers get a quick mobile job view (sign-on QR, who's onsite, and required documents) without opening the full desktop page
- Notifications now live inside the mobile app, and today's jobs are cached so "Coming up" and sign-on still work with no signal on site
- Microsoft (Entra ID) sign-in is more reliable, with clear on-screen messages instead of a generic error if something is misconfigured
- Signing out under Cloudflare now cleanly signs you back in next time, including on the installed phone app
- Smaller, faster app images for quicker, more reliable updates
- Mobile home dashboard streamlined: tappable tiles now stay inside the phone app, a one-tap "Report an incident" button, searchable team list, tidier header, and renewals you can tap straight through to fix
- Mobile Jobs now lists the job number with client and site, with Active/All filtering and search
- New mobile "My profile" screen (details, licences and competencies with expiry status)
- Clearer "Install app" guidance on iPhone, and Microsoft sign-in now shows a helpful message instead of an error page if something needs fixing

## v1.3.8 — 2026-08-31

- The phone experience is now a full, self-contained app: a bottom tab bar (Home, Jobs, Training, More) with its own screens, so field crews stay in the mobile app instead of jumping to the desktop site
- New mobile dashboard shows what matters onsite at a glance — active jobs, what's coming up, and renewals due for you and the people you manage — with tap-through tiles
- Managers get a quick mobile job view (sign-on QR, who's onsite, and required documents) without opening the full desktop page
- Notifications now live inside the mobile app, and today's jobs are cached so "Coming up" and sign-on still work with no signal on site
- Microsoft (Entra ID) sign-in is more reliable, with clear on-screen messages instead of a generic error if something is misconfigured
- Signing out under Cloudflare now cleanly signs you back in next time, including on the installed phone app
- Smaller, faster app images for quicker, more reliable updates
- Mobile home dashboard streamlined: tappable tiles now stay inside the phone app, a one-tap "Report an incident" button, searchable team list, tidier header, and renewals you can tap straight through to fix
- Mobile Jobs now lists the job number with client and site, with Active/All filtering and search
- New mobile "My profile" screen (details, licences and competencies with expiry status)
- Clearer "Install app" guidance on iPhone, and Microsoft sign-in now shows a helpful message instead of an error page if something needs fixing

## v1.3.7 — 2026-08-31

- Servers page: give each server a friendly name, and single standalone servers now show their version
- AI Calls log now shows the model's reasoning (chain-of-thought) and flags responses that were cut off
- Report AI review now runs in the background — keep working while it checks; results appear when ready
- Report AI review is now more reliable: deterministic checking, an automatic retry, and a clear High-confidence / Review-carefully badge showing exactly what was analysed
- Job photos are now understood automatically on upload — each gets an AI caption, category and any notable observations, which you can edit
- Report AI review now verifies the report claim-by-claim (a statement check: verified / contradicted / unsupported) and understands your attached photos
- Report AI review learns your brand voice from your own reject notes on past reports, plus an optional house-style you can set in Settings → Brand
- Cleaner, controlled release notes (curated per release instead of auto-scraped from commits)

## v1.3.6 — 2026-08-28

- Servers page: give each server a friendly name, and single standalone servers now show their version
- AI Calls log now shows the model's reasoning (chain-of-thought) and flags responses that were cut off
- Report AI review now runs in the background — keep working while it checks; results appear when ready
- Report AI review is now more reliable: deterministic checking, an automatic retry, and a clear High-confidence / Review-carefully badge showing exactly what was analysed
- Job photos are now understood automatically on upload — each gets an AI caption, category and any notable observations, which you can edit
- Report AI review now verifies the report claim-by-claim (a statement check: verified / contradicted / unsupported) and understands your attached photos
- Report AI review learns your brand voice from your own reject notes on past reports, plus an optional house-style you can set in Settings → Brand
- Cleaner, controlled release notes (curated per release instead of auto-scraped from commits)

## v1.3.5 — 2026-08-27

- Servers page: give each server a friendly name, and single standalone servers now show their version
- AI Calls log now shows the model's reasoning (chain-of-thought) and flags responses that were cut off
- Report AI review now runs in the background — keep working while it checks; results appear when ready
- Report AI review is now more reliable: deterministic checking, an automatic retry, and a clear High-confidence / Review-carefully badge showing exactly what was analysed
- Job photos are now understood automatically on upload — each gets an AI caption, category and any notable observations, which you can edit
- Report AI review now verifies the report claim-by-claim (a statement check: verified / contradicted / unsupported) and understands your attached photos
- Report AI review learns your brand voice from your own reject notes on past reports, plus an optional house-style you can set in Settings → Brand
- Cleaner, controlled release notes (curated per release instead of auto-scraped from commits)

## v1.3.4 — 2026-08-27

- Servers page: give each server a friendly name, and single standalone servers now show their version
- AI Calls log now shows the model's reasoning (chain-of-thought) and flags responses that were cut off
- Report AI review now runs in the background — keep working while it checks; results appear when ready
- Report AI review is now more reliable: deterministic checking, an automatic retry, and a clear High-confidence / Review-carefully badge showing exactly what was analysed
- Job photos are now understood automatically on upload — each gets an AI caption, category and any notable observations, which you can edit
- Report AI review now verifies the report claim-by-claim (a statement check: verified / contradicted / unsupported) and understands your attached photos
- Report AI review learns your brand voice from your own reject notes on past reports, plus an optional house-style you can set in Settings → Brand
- Cleaner, controlled release notes (curated per release instead of auto-scraped from commits)

## v1.3.3 — 2026-08-27

- Servers page: give each server a friendly name, and single standalone servers now show their version
- AI Calls log now shows the model's reasoning (chain-of-thought) and flags responses that were cut off
- Report AI review now runs in the background — keep working while it checks; results appear when ready
- Report AI review is now more reliable: deterministic checking, an automatic retry, and a clear High-confidence / Review-carefully badge showing exactly what was analysed
- Job photos are now understood automatically on upload — each gets an AI caption, category and any notable observations, which you can edit
- Report AI review now verifies the report claim-by-claim (a statement check: verified / contradicted / unsupported) and understands your attached photos
- Report AI review learns your brand voice from your own reject notes on past reports, plus an optional house-style you can set in Settings → Brand
- Cleaner, controlled release notes (curated per release instead of auto-scraped from commits)

## v1.3.2 — 2026-08-27

- All four items are implemented and verified

## v1.3.1 — 2026-08-27

- AI error deep-link
- AI Calls audit log
- AI tuning knobs + shared helper + reviewer-picked photos + thinking-safe parsing — built & tested (7/7)
- Install nudge + desktop start-view fix + offline-node alert
- PWA install offer + phone→mobile routing + stale-node badge
- Per-node version check on the Servers page
- Automated release notes + GitHub Release
- Release image-name fix + Backup Health on Servers page
- Servers Page: Cluster Dashboard + Guarded Failover
- Nameplate Reader + Incident AI Assist
- Quiet Hours + Vision (VLM) AI Upgrades
- Web Push + Server Nudge + Tunable Timing
- Auto-Retry Nudge + App-Tile Badge
- Tappable sync badge — details + retry
- Offline photos + sync badge
- Offline sign-on
- install banner + manager "My team" ticket upload (offline sign-on scoped next)
- Worker mobile app — Phase 1
- Clarified backup question + fixed a real backup gap
- verified (features #1, #3, #4) + DB/failover advice (#2)
- Serviced Equipment — reminder rules + bulk edit + sort/filter
- Security Audit + Remediation
- Photo compression + send-history detail
- Report send/re-upload enhancements
- Image slimming + release automation
- Confirmed — here's the clean model and what to do
- Distribution build scaffolded — streamlined product image (no demo/welcome/Stripe/licence-gen)
- Admin Integrations tab + Cloudflare Access diagnostics
- Licence-server default + Forge Compliance branding
- Cloudflare Access SSO + dedicated marketing SMTP
- Landing form + spam protection + Licensing (model B)
- Landing lead form — email validation + simplified consent (TESTED iter104 via testing_agent: backend 100%, frontend 100…

## v1.3.0 — 2026-08-27

- AI error deep-link
- AI Calls audit log
- AI tuning knobs + shared helper + reviewer-picked photos + thinking-safe parsing — built & tested (7/7)
- Install nudge + desktop start-view fix + offline-node alert
- PWA install offer + phone→mobile routing + stale-node badge
- Per-node version check on the Servers page
- Automated release notes + GitHub Release
- Release image-name fix + Backup Health on Servers page
- Servers Page: Cluster Dashboard + Guarded Failover
- Nameplate Reader + Incident AI Assist
- Quiet Hours + Vision (VLM) AI Upgrades
- Web Push + Server Nudge + Tunable Timing
- Auto-Retry Nudge + App-Tile Badge
- Tappable sync badge — details + retry
- Offline photos + sync badge
- Offline sign-on
- install banner + manager "My team" ticket upload (offline sign-on scoped next)
- Worker mobile app — Phase 1
- Clarified backup question + fixed a real backup gap
- verified (features #1, #3, #4) + DB/failover advice (#2)
- Serviced Equipment — reminder rules + bulk edit + sort/filter
- Security Audit + Remediation
- Photo compression + send-history detail
- Report send/re-upload enhancements
- Image slimming + release automation
- Confirmed — here's the clean model and what to do
- Distribution build scaffolded — streamlined product image (no demo/welcome/Stripe/licence-gen)
- Admin Integrations tab + Cloudflare Access diagnostics
- Licence-server default + Forge Compliance branding
- Cloudflare Access SSO + dedicated marketing SMTP
- Landing form + spam protection + Licensing (model B)
- Landing lead form — email validation + simplified consent (TESTED iter104 via testing_agent: backend 100%, frontend 100…

## v1.2.1 — 2026-08-27

- Install nudge + desktop start-view fix + offline-node alert
- PWA install offer + phone→mobile routing + stale-node badge
- Per-node version check on the Servers page
- Automated release notes + GitHub Release
- Release image-name fix + Backup Health on Servers page
- Servers Page: Cluster Dashboard + Guarded Failover
- Nameplate Reader + Incident AI Assist
- Quiet Hours + Vision (VLM) AI Upgrades
- Web Push + Server Nudge + Tunable Timing
- Auto-Retry Nudge + App-Tile Badge
- Tappable sync badge — details + retry
- Offline photos + sync badge
- Offline sign-on
- install banner + manager "My team" ticket upload (offline sign-on scoped next)
- Worker mobile app — Phase 1
- Clarified backup question + fixed a real backup gap
- verified (features #1, #3, #4) + DB/failover advice (#2)
- Serviced Equipment — reminder rules + bulk edit + sort/filter
- Security Audit + Remediation
- Photo compression + send-history detail
- Report send/re-upload enhancements
- Image slimming + release automation
- Confirmed — here's the clean model and what to do
- Distribution build scaffolded — streamlined product image (no demo/welcome/Stripe/licence-gen)
- Admin Integrations tab + Cloudflare Access diagnostics
- Licence-server default + Forge Compliance branding
- Cloudflare Access SSO + dedicated marketing SMTP
- Landing form + spam protection + Licensing (model B)
- Landing lead form — email validation + simplified consent (TESTED iter104 via testing_agent: backend 100%, frontend 100…

## v1.2.0 — 2026-08-26

- Per-node version check on the Servers page
- Automated release notes + GitHub Release
- Release image-name fix + Backup Health on Servers page
- Servers Page: Cluster Dashboard + Guarded Failover
- Nameplate Reader + Incident AI Assist
- Quiet Hours + Vision (VLM) AI Upgrades
- Web Push + Server Nudge + Tunable Timing
- Auto-Retry Nudge + App-Tile Badge
- Tappable sync badge — details + retry
- Offline photos + sync badge
- Offline sign-on
- install banner + manager "My team" ticket upload (offline sign-on scoped next)
- Worker mobile app — Phase 1
- Clarified backup question + fixed a real backup gap
- verified (features #1, #3, #4) + DB/failover advice (#2)
- Serviced Equipment — reminder rules + bulk edit + sort/filter
- Security Audit + Remediation
- Photo compression + send-history detail
- Report send/re-upload enhancements
- Image slimming + release automation
- Confirmed — here's the clean model and what to do
- Distribution build scaffolded — streamlined product image (no demo/welcome/Stripe/licence-gen)
- Admin Integrations tab + Cloudflare Access diagnostics
- Licence-server default + Forge Compliance branding
- Cloudflare Access SSO + dedicated marketing SMTP
- Landing form + spam protection + Licensing (model B)
- Landing lead form — email validation + simplified consent (TESTED iter104 via testing_agent: backend 100%, frontend 100…

## v1.1 — 2026-08-25

**Automated release notes + GitHub Release**
- **Name**: desc` lines) render tidily. You can always hand-polish any single release by editing it on the Releases tab afterwards

**Servers Page: Cluster Dashboard + Guarded Failover**
- **Settings → Servers** (admin-only, on every node): live replica-set view — "This server is PRIMARY (master) / STANDBY" banner, per-member health, replication lag, uptime, priority/votes, auto-refresh, plus a warning when you're on 2 voting members. Single-server installs just show "standalone" - **Guarded actions replace every §5 docker-exec command**: Step down primary (Mongo refuses without a caught-up standby), Promote this node (locked until NO primary is reachable + typed PROMOTE; force-reconfig on the survivor — split-brain refused server-side), and Re-add mem…
- **Tested with a full disaster drill** on a real local 2-member replica set: killed the primary → promote unlocked → promoted → old node re-added and rejoined as SECONDARY (no split-brain) → step-down handed primary back → watchdog fired both down and recovered alerts. All guard rails (wrong confirm, primary-alive refusal, quorum failures) verified; preview restored to standalone afterwards - **To enable on your cluster**: create the `forgecluster` Mongo user and set `MONGO_CLUSTER_URL` + `CLUSTER_SELF_HOST` per the new §5b in MULTI_SERVER_SETUP.md (compose + env.template updated). ⚠️ Not yet run on your real Synology/Nebula cluster — t…

**Nameplate Reader + Incident AI Assist**
- **Nameplate Reader**: "Read nameplate (AI)" in the Serviced Equipment detail sheet — snap/pick a photo (camera capture on mobile) and the VLM pre-fills OEM, model, serial, rating and appends extras (voltage/year/etc) to Details; you review…
- **Incident AI Assist**: new "AI assist" panel in the incident GPS review — one click gives a summary, suggested severity (with Apply button when it differs), likely root cause, and suggested corrective actions each with "+ Add" into the real…
- **Testing**: full E2E verified with a mock OpenAI-compatible server — nameplate field-fill in the browser, assist with photos routed to the vision model, vision-off fallback to the main model, persistence, and "+ Add" flow all pas…

**Quiet Hours + Vision (VLM) AI Upgrades**
- **Quiet hours**: the server sync nudge now skips workers inside their My Profile quiet hours (same window as email) and fires once the window ends — tested with per-user prefs and safe defaults
- **Vision (VLM)**: new Settings → AI/LLM "Enable vision (VLM)" toggle + optional separate vision model (blank = main model). Scanned/no-text PDFs are now rendered to page images for the VLM everywhere (report proof-check, cert/insurance…
- **Testing**: backend unit tests 5/5 + testing agent iteration_106 — 11/11 backend, 100% frontend, no defects. Note: preview has no live LLM, so real qwen3.8-VL output quality is yours to validate — point Settings → AI/LLM at your…

**Web Push + Server Nudge + Tunable Timing**
- **Closed-app push (VAPID)**: new backend push router + `core/push_service.py`, VAPID keys generated (private PEM git-ignored, public key in env), service-worker `push` handler, and `lib/push.js` opt-in. The "Remind me" button now registers a real…
- **Server nudge**: a background `sync_nudge_loop` pushes a reminder to a worker's phone when their offline sign-on stays unsynced past the threshold — even if the app is shut. The client reports its queue state (`reportQueueState`) when…
- **Tunable timing**: admins set "Nudge workers after (minutes unsynced)" in Settings → Notifications (`sync_nudge_minutes`, default 30, 5–1440), used by both the in-app nudge and the server push

**Auto-Retry Nudge + App-Tile Badge**
- **Fixed the blocker**: `window.forgeOffline` now exposes `updateAppBadge` + `oldestAgeMs` (the missing hook that caused the earlier `is not a function` test error; the real app already imported them directly). - The feature set was already…

**Tappable sync badge — details + retry**

**Offline photos + sync badge**
- **Offline photos**: the offline queue now holds an image
- **Risk photos offline**: when a worker attaches a risk photo with no signal, it's stored as a blob with a local preview; `finalize()` chains its upload before the sign-on so the photo lands with the record on sync
- **Sync badge**: a calm, generic pill on the mobile home — "{n} waiting to sync" when offline, "Syncing…" when online, hidden when nothing's queued. Verified it renders ("1 waiting to sync") and auto-clears. Kept it simple as you aske…

**Offline sign-on**

**Worker mobile app — Phase 1**

**What I built for your exact setup**

**Built all four + fixed your Mongo error's real cause**

**Clarified backup question + fixed a real backup gap**

**Both requested features**
- **Compliance timeline — insurance type**: supplier/personnel insurance records now display the actual insurance type in the timeline label (backend `compliance.py`, already in place — confirmed)
- **Editable job files**: added an Edit action + dialog to the job Files tab (`JobDetail.jsx`) driven by the existing job-scoped `PUT /api/jobs/{jid}/files/{fid}` endpoint. Managers can edit name, note/description and re-link equipment; visibi…

**1. Save default view (per‑user)**

**1. Autosave scheduling**

**Serviced Equipment — reminder rules + bulk edit + sort/filter**
- **Precedence:** most‑specific rule wins, and a rule with a **client set always beats a client‑agnostic (global)** one — verified: `ZZMTM · THYCON · MPX` got the client rule (L1@3mo, L2@12mo), while `OtherCo · THYCON · MPX` fell back to the global rule. - Each reminder **links to a Task Type** (L1/L2, selectable). - **Auto‑applies on equipment creation**; existing gear gets a manual **"Apply matching rule"** (single) or **"Apply rules"** (bulk) button. - **Never clobbers your hand‑edited reminders** — verified a manual reminder survived a rule re‑apply while the rule ones refreshed. **Bulk edit**: Select rows →
- **"Apply rules"** runs matching rules across the selection. **Table sort/filter**: Every shown column is now

**Your question: does an email go out?**
- **Licence key**: **Registry username + access token** - A 5‑step quick setup: open the guide → `docker login` (ready‑to‑paste) → configure `.env` → `docker compose up -d` → activate in Settings → Licence - A link to the

**Security Audit + Remediation**
- **SEC-001 (CRITICAL) — privilege escalation to Administrator**: any manager (or personnel-write user) could set a teammate's role to `admin`/`gps_manager` via invite or user-update and take over the platform. Fixed with a role-hierarchy guard (`_assign_role_allowed`) on both endpo…
- **SEC-002 (HIGH) — unauthenticated file-download signing oracle**: the public sign-on "attach file" endpoint needed no session and would sign a download URL for any stored file id. Fixed: attach now requires a valid job attendance, the file must have been uploaded via the public uplo…
- **SEC-003 (MEDIUM) — SSRF in webhook test**: blocked private/loopback/link-local/metadata targets + disabled redirects. Verified: metadata IP & localhost → 400. Accepted/low-risk items (CORS via env, demo seed password, admin-only regex search, self-only templat…

**Photo compression + send-history detail**
- **Compress Large Files**: the Send dialog now has a "Downscale large photos before sending" toggle (default on when photos are selected). The backend downscales image attachments to max 1600px / JPEG q80 via Pillow before sending (report PDF &…
- **Send History Detail**: each send is now logged with recipients + the exact attachment filenames, shown as a "Send history" section in the report History popover. Verified: log recorded `['report.pdf','photo.jpg']`. Backend logic verified wi…

**Report send/re-upload enhancements**
- **Re-upload Notify**: submitting a corrected version of a rejected report now notifies admins + in-house managers + the person who rejected it ("ready for review & sign-off"). Verified: notification created (2 recipients), same report id k…
- **Ignored-file Notice**: the send endpoint returns `{attached, ignored}` and the Send dialog shows a warning toast when selected files can't be attached. Verified: bogus ids → ignored=2, attached=1 (report file)
- **Attachment Size Guard**: `/jobs/{jid}/review-files` now returns each file's size; the Send dialog shows per-file MB + total, warns inline over ~15 MB, and asks to confirm before sending an oversized batch. Verified: size returned correctly. A…

**Image slimming + release automation**

**Why the build crashed**
- **Removed my duplicates:** `dist/`, `forge-compliance-app/`, the root `.dockerignore`, and `.github/workflows/build-images.yml`. Only your original **`docker-publish.yml`** remains. - **Kept two safe, non-duplicative wins**: `server.py` now imports the storefront router only when `STOREFRONT_ENABLED=1` (no behaviour change — product installs default to `0`). - Added `backend/.dockerignore` so tests/pycache/.env stay out of the backend ima…

**Confirmed — here's the clean model and what to do**

**Distribution build scaffolded — streamlined product image (no demo/welcome/Stripe/licence-gen)**

**Admin Integrations tab + Cloudflare Access diagnostics**

**Licence-server default + Forge Compliance branding**

**Cloudflare Access SSO + dedicated marketing SMTP**

**Landing form + spam protection + Licensing (model B)**

**Landing lead form — email validation + simplified consent (TESTED iter104 via testing_agent: backend 100%, frontend 100%, no issues)**
- **Email validation**: invalid emails like "test" / "test@" are now blocked on the Try-the-demo, Buy-the-licence and Stripe-checkout flows — frontend regex + backend `EmailStr` (returns 422). A valid email is required to proceed
- **Simplified form**: removed the

**Why your Stripe keys weren't in the panel**

<details><summary>Other changes in this release</summary>

- Saved both, in one place
- Added a copy‑paste **⚡ Quick start** right below "What you'll need" — four commands (registry login → clone → configure → `docker compose up -d`), then "open :8080 → Settings → Licence." The detailed sections remain below for anyone who wants the full walkthrough
- Done — and verified end‑to‑end in preview
- Done. Here's the honest summary of what I changed and why it's now genuinely a cleaner product build
- All three fixes verified
- All done and verified locally by simulating the release step. Here's what changed
- Everything's ready. Here's the summary
- The workflow will now fail fast with a clear message if the token is missing. The root cause is that the `DEPLOY_REPO_TOKEN` secret isn't set, and GitHub's built‑in `GITHUB_TOKEN` **cannot** push to a *different* repo — so cross‑repo release sync needs your own token. Here's the exact one‑time setup
- auto-commit for dd50b24a-93fc-4c43-b073-c5839b90e44c
- auto-commit for 90038171-906c-47a3-a6ed-09cb6bdf0f7f
- auto-commit for 73f1a8de-d1c2-465f-962f-3d658ca8eb14
- auto-commit for 40842568-337a-4502-9558-bcaadd966832
- auto-commit for 317ca021-7b6d-4b1f-a238-e152cb15bcbe
- auto-commit for aa828f44-40e8-4021-b5be-699c8460491c
- auto-commit for 08a76b4e-6f27-4af9-bc6f-fda789142122
- auto-commit for 15261869-52a7-482c-bb23-39d9ed83567e
- auto-commit for a1834077-4dcb-474e-9dff-3ba2b8d46dfc
- auto-commit for cee717a9-2db9-46a3-ae1b-87adeab362cd
- auto-commit for 4cc27742-0ec3-4cc0-a535-ef6e316971de
- auto-commit for 330d9b94-a627-4aa4-adf7-f701eeffbb89
- auto-commit for 7d0d7787-a6f6-43cd-b8c7-7fa7d6cfd399
- auto-commit for d00459b3-4b80-4624-98b5-70bbc1bf5536
- auto-commit for adbe6aba-2d61-4074-8c9e-22623cff2a53
- auto-commit for 707a54b9-c82b-4c38-9cc7-7e2f1f23b056
- auto-commit for 9c1ad122-6dd5-4a50-a98e-7bb910f16c89
- auto-commit for 25249b7d-4ce7-4262-a8ff-be479508edce
- auto-commit for 667aef6f-70fa-4804-bb0f-ab2ee8b3d2b7
- auto-commit for d772edfb-35fe-469f-b3b1-f980535e4e5d
- auto-commit for ec209cef-740a-40f5-80ff-b4096c3f0d11
- auto-commit for 443b736e-def3-49c2-ab9b-8418a74fff2c
- auto-commit for bd1e2856-0957-4827-9116-99ea7e3160b4
- auto-commit for ba550bc8-5f34-49f4-b277-64ab4a111a09
- auto-commit for 427723f6-5213-4d1d-bb73-f3fea7b0bdb8
- auto-commit for d8aa87d7-4014-459e-89fe-a0e1d1302596
- auto-commit for ee734092-d588-46ba-8c39-e72ce41812aa
- auto-commit for 9dfab80e-fc30-4753-99f9-ed31b2878a26
- auto-commit for b60de77e-7702-4d5d-98ce-9d3e4969e3f7
- auto-commit for 004f953a-dea1-45d7-96ea-c89ac4d498c0
- auto-commit for 24c711f4-1fe6-47c7-bdd2-78c1b17a82ee
- auto-commit for c341b6bc-8c5f-471c-814b-d7ab2e3f0885
- auto-commit for eb531240-7512-4d6c-b393-54d3785fa47f
- auto-commit for 24c577da-fa95-4323-9580-af2ef7fddeef
- auto-commit for 5c4332d5-7b96-40c2-9a17-5acae0ea716f
- auto-commit for 111e5d2c-0b9c-4a81-b0f7-616789d1ec3a
- auto-commit for dca0879c-642a-406f-9e7d-6c7ed9be4d32
- auto-commit for 50768d62-19b8-475c-9fa6-34d9f2c7d3c7
- auto-commit for 45c5a173-4a5f-44c2-8689-93ea88cdfc7d
- auto-commit for 1655b06b-bc27-4de2-add4-6a4f9b6a666d
- auto-commit for 80c1a00f-4a68-4003-99eb-f0d5a64c236b
- auto-commit for f4046475-5fb5-4495-a23d-5fa64d2fdfec
- auto-commit for e8b1b4cd-edad-488a-8bfe-d8817f33c6da
- auto-commit for 5fd874ad-31d3-484e-b4e1-e3ecc3d52308
- auto-commit for 809f3053-c1f7-4544-a951-b021826d41a6
- auto-commit for a75f66cb-7889-4baa-b98d-22407ed55d3c
- auto-commit for 1907b96b-7518-42bd-ab33-c34f774ba263
- auto-commit for 7dff893f-6e65-4449-9092-d58d8d72a178
- auto-commit for 6b0627a2-b4f7-4e98-950a-a9b510105f8b
- auto-commit for 7d0d7c64-4cbc-412e-963e-8db912d52122
- auto-commit for 2d1dd3b3-317e-48b4-9e08-b23911620d13
- auto-commit for 35bed9ae-90d6-462b-ba0a-348f708aed4b
- auto-commit for ea21377d-bfd0-4ddd-aacb-5b666a5237e9
- auto-commit for ad4aad25-5a70-4c74-8833-2f5a4edf1c14
- auto-commit for aedf0a01-b423-4ec9-a8c4-d69152889ac0
- auto-commit for b55e6dee-444b-4a16-84fe-e6dbe42392aa
- auto-commit for a6072ea2-05bc-4e68-b4b9-dd18aed15601
- auto-commit for c7932162-377a-4716-b5e9-75657d1716b6
- auto-commit for bd1176ef-076f-4534-a639-e95d1fe4ac9f
- auto-commit for 5ad5b582-f6dd-4f94-a7ed-f6f7a70cf792
- auto-commit for c59737c0-c203-45da-af06-287d8a6bb6fe
- auto-commit for 53490539-f2bf-4171-99c6-c61c5c964166
- auto-commit for c69338d4-ec2b-4f31-a666-e08ca548e40d
- auto-commit for 3952e6f4-6cd2-4ab5-8539-0ef0aa7bd994
- auto-commit for 1b42f1ba-9309-480c-821a-52ef6b9aa5e6
- auto-commit for e3f4171e-d98d-4c6b-8647-8be889fe22a3
- auto-commit for ff4f4b2b-b1d4-487d-93f6-27faa39a150c
- auto-commit for d099390d-6c3a-44a7-94c6-34e43b5d9e23
- auto-commit for 58463889-fa5e-4263-9e68-36411b4baa95
- auto-commit for 313f8408-8944-437f-95bb-9c2c907d8709
- auto-commit for ef355c84-fdb4-478e-af6f-c27c62867578
- auto-commit for 07e5ced0-e514-4a3d-98b3-f9d0c2d438ac
- auto-commit for 1d684242-5b5f-4497-82f6-750ca9a6e8fe
- auto-commit for 3e99ace1-610e-46e6-8d4d-5e2512d84775
- auto-commit for 9f27c648-fe57-44c7-9310-6b1aa51b6bf3
- auto-commit for f05c6203-3035-400c-aa16-e2994738656d
- auto-commit for 019afaa7-7b96-4a6e-8f1e-afb1dac5d1c4
- auto-commit for 69dae3d4-7d50-4888-b2db-d87fd2861520
- auto-commit for c08cee1e-2c37-419d-9ad9-f8a1c9b7b8ed
- auto-commit for 3630f303-5ca1-430d-9110-265fb3b4c988
- auto-commit for d36ca572-e123-43fd-99a8-4a7eeffbe523
- auto-commit for 0297c06b-2e3b-411c-bb67-4522f0d8d196
- auto-commit for 9c6dc734-220c-46d8-a39a-f8b5ac330698
- auto-commit for 270a62b7-f83d-4895-b82f-635b474d4129
- auto-commit for 45d165c0-6b90-41aa-b9ba-075e11fcbf10
- auto-commit for 8e91267d-e654-4871-be31-cac620d9a809
- auto-commit for 7fc464dd-0b0d-4124-b6f5-5cfca66df46a
- auto-commit for 8b426112-3b8f-4513-aba2-f8e5c5ea54c7
- auto-commit for 347832b7-cd21-4c0b-b4f0-f7cf5aa3cd05
- auto-commit for 350fe710-6e09-40ff-9d79-5c56cb595d31
- auto-commit for 160c43cd-9d25-4f11-930c-5b10972c0dc9
- auto-commit for 87d0c218-04fe-44d6-91ae-9afdadec48b4
- auto-commit for 4abe6141-4cb6-4a1f-8529-d7b29c603cbb
- auto-commit for 2c2904a7-1667-4818-82f2-6f52bf6575d7
- auto-commit for deef5c59-6de8-480b-a9eb-435ddfd0b637
- auto-commit for 1b109dd6-91e9-4fc5-b15c-9793cbb67dc2
- auto-commit for b5eca32e-e742-4c8f-bdc9-111df912a8f5
- auto-commit for 2f3580be-e688-4520-90a9-29df4adebaed
- auto-commit for 8edcf44c-982d-4b31-b178-1f6148bcf4ec
- auto-commit for a1f9d927-d9ef-4d76-9b9c-97a02a4863c0
- auto-commit for d986d94b-5829-47bc-aaa4-3cd63cb425c5
- auto-commit for 066e53fd-2e2b-4a2f-8dfb-13d9fec51e45
- auto-commit for 4e2eb8f6-4f3f-4f71-9803-dbbf27ef7b78
- auto-commit for 745a8a37-de50-4bf1-a6de-cd2ca55d6261
- auto-commit for 779c4d4d-3150-494f-a4b1-b5dfca4f94c8
- auto-commit for 8965a211-301f-444c-9526-633612cdc186
- auto-commit for c43dc4e3-d661-4aae-8430-6c2393185a39
- auto-commit for 695e77fb-40cf-4daa-b299-93d15798e3f1
- auto-commit for 279fc023-a25b-49c4-a57d-63bafc0859aa
- auto-commit for 7d28dd6b-3c9a-467d-85e0-38be7d5e776c
- auto-commit for f038e04a-47f0-4397-ab53-f692257dabe0
- auto-commit for b35ef5fd-70f3-4721-9df5-450a71895aa2
- auto-commit for bb802936-eea6-4aab-8abe-8caed93d9abb
- auto-commit for 979e8136-6d27-4d5d-8be4-6b1dc5e17dd7
- auto-commit for 08d1ce77-90a6-4a93-b9ef-a2bb75fa57fa
- auto-commit for 7ea8ab5f-ec0e-4eed-afe8-4b967a5fbc9a
- auto-commit for 778d3bd0-fc70-4447-9b83-4150efc03410
- auto-commit for 5908f804-4c8a-4dca-9023-62619456e4ba
- auto-commit for 9b409c9b-73f4-46a0-9198-477b04651474
- auto-commit for 6ad2df2c-11cb-4e94-ae2d-96a9d9f274fe
- auto-commit for 01283028-c369-4daf-8eb1-4739eff62f21
- auto-commit for 93a7d2f7-451d-4adc-ab91-466125314103
- auto-commit for e2cbf85d-4bf8-4fe3-a47e-7bdb91d0d2e2
- auto-commit for 85cd5cd1-65e2-4237-a81d-bfa79e159f39
- auto-commit for 50196493-76dc-496f-b6f5-9c5e078d030e
- auto-commit for 60fb427f-1f7c-4241-b03c-7f2d81087042
- auto-commit for 092ba65c-b98b-401d-809d-72a5d9917009
- auto-commit for 81f57196-efdd-40d7-95fb-c7a7b3d96797
- auto-commit for 3576385d-3e0c-4533-82bd-6b986bed99f8
- auto-commit for 50e313ac-2733-4562-9616-4f7fe8e9cbc4
- auto-commit for c4fbc0ee-a1c7-4bc0-9fbf-9aaf818c015b
- auto-commit for a5c86b19-6121-4b2c-a5e0-c8437c109dcc
- auto-commit for cc10b078-9d8a-49ec-b484-b8ebc6ef4c8a
- auto-commit for a400d5f0-e8a1-4f0f-9b04-f201647c20ff
- auto-commit for 7bb544e3-6e1c-4948-9bd7-6dc7a1c5a1f9
- auto-commit for 04406d68-51d2-445a-af83-38f8b59bd82c
- auto-commit for e00cb451-b1be-490c-9ad1-85ce678effd6
- auto-commit for 22c3ec85-fc50-4139-a9b0-08b1d363882f
- auto-commit for dcd3c6e8-e2e3-4ae0-b5e7-2b26f04213e3
- auto-commit for 76883d44-0c3f-4cdd-91c6-59c97b659871
- auto-commit for 72073aa6-9f93-49ba-8e9e-77630f0b285c
- auto-commit for 17f20357-982e-4bbf-bf2b-e43daef4d252
- auto-commit for 6f9374bb-0d40-4d3f-9521-a6f8e5f211fd
- auto-commit for 0f573e69-3655-4581-aebd-dc08a67cb97e
- auto-commit for b267e0b7-c396-4fc8-b829-2260a694fb02
- auto-commit for 802eb0c9-1686-44b1-9b44-2e7ccbfb0bee
- auto-commit for 01cf0ad9-7c0f-4d8e-a18b-68f8eccc2d16
- auto-commit for 9977aea9-77ec-41c1-a06e-4bfd1979ffb5
- auto-commit for 588d1ecd-c80e-4d21-9a9c-707d973db666
- auto-commit for 800d9c09-8b24-4ea3-b308-b1d090c1faa8
- auto-commit for cda2d81b-9092-462d-b118-f2e045b61948
- auto-commit for 6accae02-1659-4a6e-9840-e28055c882fc
- auto-commit for 1e183dae-818d-447f-9018-65e31337d7a3
- auto-commit for 3f1ee679-c69e-4cae-b11b-ed84b9394a72
- auto-commit for 5269a225-a8b2-4d1a-b7ce-1bc8bfddf681
- auto-commit for 84a98cc0-8a70-41a9-b0e1-448180b676c4
- auto-commit for 4ec9ee31-07dd-4e94-ae2e-ad3b9f7fc12c
- auto-commit for e920904a-774b-4564-af30-340f112a8855
- auto-commit for 9b04a3d7-7094-4d48-841d-d255d1d1e9b9
- auto-commit for 39d08377-295c-4ad6-89be-d4e5e3d7b2d9
- auto-commit for 6a75a66d-b1aa-4aad-9aae-70a4d7f905a5
- auto-commit for 8426efb2-8a93-4fb4-9d04-7edd0445be03
- auto-commit for 8be90fae-849b-4059-b39c-7f4e62de9e7b
- auto-commit for 87f9430d-1d37-46ba-8fab-8c9236b64250
- auto-commit for 877d3b5c-ce7f-4ddb-b668-2c689c6ef340
- auto-commit for ce636ed6-22fa-43db-b101-23588bf9bec2
- auto-commit for e61d95ea-47f0-434e-92c5-fe466e78e6f3
- auto-commit for 965bab17-e4b2-44f4-915a-1082b4ded5d7
- auto-commit for 121477de-68e6-46eb-b4bc-ed4885bf73b3
- auto-commit for 0ad4f229-7a3c-472d-97d6-44feead3d054
- auto-commit for ed73dc87-6f3f-435e-b444-94f0d698c785
- auto-commit for 1b1927db-b48b-409a-8b1c-b2d0751e2a38
- auto-commit for 43abd4d8-2a41-4c13-b183-dc7b736ba63e
- auto-commit for 64197907-1878-4802-893c-688115735c1e
- auto-commit for 084c8eaa-91ce-46c0-a109-5e46fe4112bd
- auto-commit for d14d07cb-1d83-4076-a829-1b85300ddb96
- auto-commit for 9832418e-74e2-492c-b499-bc5c5afd95f3
- auto-commit for 4e7e86fc-2b45-42a4-a81d-3011096f3497
- auto-commit for 932b6f93-e4ff-43d7-b7ca-3f09805309d9
- auto-commit for f3690b05-03f5-42ff-a982-a63daa05722e
- auto-commit for 656ce96f-71b7-4761-87dd-3858931be6d5
- auto-commit for 5ba1778e-3ad3-4e06-86fb-06a45a292184
- auto-commit for afe22675-44f1-45d2-9dfd-627609377489
- auto-commit for 026b4cb3-1a2f-4bc6-ab21-057135b82301
- auto-commit for 85482fcb-a543-43af-af61-b8f3a3b21e47
- auto-commit for 7a536230-0483-4192-8053-cba2e57a7a15
- auto-commit for d4df70d1-8755-4662-a6e6-e74c7ac5161e
- auto-commit for 916e0e6c-181c-413f-9361-b41896df324d
- auto-commit for 0f6c99ab-ee3a-43d7-94ea-e48da7650572
- auto-commit for aa326480-bf60-4c6d-ae87-f828f135425f
- auto-commit for ac56d2c0-5c76-424a-a275-a6e64c714693
- auto-commit for 022240ff-d135-47be-b982-cb38cb1eb8b0
- auto-commit for baa4dcb5-b519-4a4d-b49e-6c879394b58f
- auto-commit for 59f8d83c-f2f7-41bb-a47b-4980211a30eb
- auto-commit for 09fbd106-beb8-456f-a13b-57178ac21366
- auto-commit for acfd0025-6f90-4c94-bf4f-f04fe9271f4c
- auto-commit for 288b9bfe-1a63-4a84-96ea-937f5b39e92a
- auto-commit for 0a99ecd3-ad6a-453a-a2ef-cc0378a31b93
- auto-commit for c4679ceb-01ed-4c69-8c38-15297f89f346
- auto-commit for ca67c465-eeda-454b-b79e-8d1e407453bf
- auto-commit for 17934888-6663-4084-8c18-1ce3901c19e6
- auto-commit for 5820fa08-7ae9-4c20-a900-3b80278d7542
- auto-commit for 4712160b-908d-4177-a0b5-6a4903e719d5
- auto-commit for 3ad1765f-595c-404a-b9c1-5438ce389923
- auto-commit for ac2830ca-10cf-4ef0-850b-06d56e693932
- auto-commit for 834faf54-73eb-4308-af94-ef4b48fe77fb
- auto-commit for ebb6639d-dd0a-4d89-a464-b91f94fa1a7c
- auto-commit for 20b510c1-757d-40da-98d5-41ee633392c1
- auto-commit for 6f4917f5-40b2-4f3f-bd7f-b5749f1cd051
- auto-commit for 0eb7e1f5-0854-4b4f-94fc-5dd530ceefd0
- auto-commit for d5f1a0e1-8e87-4838-b916-ba18c19813e9
- auto-commit for 6eb02b01-e396-4f10-bb0a-ad6a24ab27b4
- auto-commit for 85ae4a81-85ef-47b0-8b3c-964d6f8cf8f8
- auto-commit for 46a4d2f8-7b75-4100-90c7-9e51d0ae6669
- auto-commit for b0c72605-e499-4f05-90a2-ba323a35f309
- auto-commit for 8f2c9a35-7773-471e-9b6b-6d55e9028c2c
- auto-commit for 09fde956-d5da-466e-9558-d595e54227da
- auto-commit for cd3b60bf-dfab-4f47-9f8d-dee4f02b1885
- auto-commit for 67e1d967-629e-4e0c-8ea1-d8cb9f176058
- auto-commit for e5e4ef03-18b4-44a8-821f-9cafb3334321
- auto-commit for a4b44d86-0964-4baa-8b7c-0ab6e754315f
- auto-commit for ed962cb5-9bd5-4266-b7e7-cdd81063428e
- auto-commit for 5386ef05-d2c1-4d83-924d-70eeb59e0620
- auto-commit for 1c4d6967-1261-493e-a56c-60a590b0e65e
- auto-commit for ca708073-b0ea-4fd4-b001-81baee9b27bc
- auto-commit for 3f23ce08-fa89-491b-8e8b-bc30b4f003c9
- auto-commit for df45870d-0e19-4838-990e-628c4214b939
- auto-commit for ccfb136f-7380-4d68-859b-681e9dda8a55
- auto-commit for 831b0fea-8a88-4263-b874-3576f7c2610b
- auto-commit for d38bdf72-99e3-43ea-8876-74f225f7bfa6
- auto-commit for 330da219-5552-464e-9286-e6d6aae9b0d6
- auto-commit for d2d86ca8-cd07-496a-8afe-d8cbbbb6ee15
- auto-commit for 550ef197-9a06-41cd-a885-34fc2600ea5a
- auto-commit for 6ebe5be9-9acb-40ea-8dd8-7f24ed5164ac
- auto-commit for 4f99ceb9-6212-48d8-8d6c-b9db6e8e7b57
- auto-commit for 344fc6b0-f8c2-461c-a49e-77a5c8648579
- auto-commit for 99d35861-486c-437d-b8c8-9e225774620d
- auto-commit for 88d433f4-997f-484f-bcce-609c368c6a2b
- auto-commit for 708294e6-aacb-44a6-912e-e16e3c015fd6
- auto-commit for c26ad314-dc78-44e1-b82c-03d5ce4339c2
- auto-commit for 53db3fa4-ae0e-4219-a37a-cf296c91e755
- auto-commit for d3708b79-bc28-4f03-871a-9a6fdb99e22d
- auto-commit for cffacc9b-b056-4e6c-88f9-aba15b575a3b
- auto-commit for 18ccb553-9132-40ce-adb9-abe333f3bd00
- auto-commit for cdec730d-df4b-4f02-a05b-d2c2b0946d43
- auto-commit for 7d877190-348a-4b81-baf8-dbbfbde6ac4d
- auto-commit for 81849472-9f7a-4c03-935f-8c6c023be3ec
- auto-commit for d8160d7b-7e7d-4e21-8946-348684bb2276
- auto-commit for 3b5abf61-c6d4-4750-8307-ec2de12913e4
- auto-commit for 5b287db7-cbec-4f03-bfba-eaced6012bc5
- auto-commit for dd02a861-16b9-44e7-b348-4844832c37fc
- auto-commit for ecbe9820-050b-4305-bedb-61ef787d2821
- auto-commit for c1542edb-4929-4312-8cc6-604a1061bdeb
- auto-commit for 68c47160-761e-4962-a491-cee675b27e9f
- auto-commit for f2130849-07e4-4d14-89c4-a7f544ff280f
- Initial commit

</details>

## v0.9 — 2026-08-25
- Release v0.9.

## v1.0.0
- Initial packaged release: jobs, service reports & PDF approvals, on‑site sign‑on,
  attendance, equipment/assets, incidents, clients & suppliers, document control,
  staff & training, notifications, and admin settings.
- Report delivery: choose related site photos/files as email attachments, optional
  automatic photo downscaling for large attachments, and a per‑report send history.
- Rejected reports can be corrected and re‑uploaded under the same report trail, with
  reviewers/managers notified automatically.
- Cloudflare Access SSO (Settings → Integrations) with password sign‑in fallback.
- Offline + online licence activation (Settings → Licence).
