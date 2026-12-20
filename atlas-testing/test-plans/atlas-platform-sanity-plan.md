# Atlas platform sanity plan (all capabilities)

Draft built from the feature folders under outputs/. One row per capability: does it load and do its main thing. Expected results are generic until each row is checked against that feature's spec. Not verified against a running Atlas. Record the actual result in the last column.

Test merchants: Redbird, Greenfox, Silverwolf, Bluecat (see ../coverage.md). Detailed Redbird rows are in redbird-plan.md.

| # | Capability | Feature folder | Sanity check | Expected | Actual |
|---|---|---|---|---|---|
| A1 | Sign-in and org | user-roles-permissions | Sign in as org admin; open each role (admin, viewer) | Access matches role | |
| A2 | Roles and permissions | user-roles-permissions | Viewer tries add, edit, delete | Blocked per role | |
| A3 | Add single merchant | add-single-merchant | Add a merchant with name and website | Merchant appears, scan starts | |
| A4 | Add merchant wizard (onboarding or monitoring) | wizard-add-merchant-to-onboarding-or-monitoring-mvp, add-merchant-wizard-enhancements, add-merchant-flow-enhancements | Run the wizard once for onboarding and once for monitoring | Merchant lands in the chosen mode | |
| A5 | Existing merchant management | existing-merchant-management | Edit details, move, delete a merchant | Change saved and shown | |
| A6 | Batch upload | atlas-scan-batch-and-findings-behavior | Upload a small batch of merchants | All rows created, scans run | |
| A7 | Scan and rescan | atlas-scan-batch-and-findings-behavior | Rescan a merchant with no site change | Same findings, no duplicates | |
| A8 | Scan history | merchant-scan-history | Open history of a rescanned merchant | Each scan listed with date | |
| A9 | Monitoring services cadence | monitoring-services-cadence | Check the cadence per service on a portfolio | Cadence shown and respected | |
| A10 | Findings list and detail | atlas-scan-batch-and-findings-behavior | Open a merchant's findings; open a count to see evidence | Evidence opens | |
| A11 | Finding decision across scans | finding-decision-across-scans | Set a finding to No Risk, rescan | Decision carries to the new scan | |
| A12 | Content categories | content-categories | Scan Greenfox, Silverwolf, Bluecat, Redbird | Categories per ../coverage.md | |
| A13 | MCC | mcc-service-atlas, full-mcc-parity-in-atlas, mcc-prohibited-and-registered-flags | Compare reported and predicted MCC; check prohibited and registered flags | Mismatch and flags shown | |
| A14 | MCC parity | mcc-parity-plan.md | Run mcc-parity-plan.md | See that plan | |
| A16 | Website policies | website-policies, separate-website-policies-from-findings | Open a merchant's policies | Policies shown apart from findings | |
| A17 | Web traffic | web-traffic | Open traffic signals for a merchant | Signals shown | |
| A18 | Front-site detection | front-site-detection-service | Scan a site that redirects or is a front | Detection result shown | |
| A19 | Connected sites (Graph) | connected-sites-graph | Open Graph for a merchant | Links shown | |
| A20 | Change detection | change-detection | Change a test site, rescan | Change flagged | |
| A21 | Rules | Rule Martix, rules-parity | Open rules; change a threshold | Severity changes accordingly | |
| A22 | Compass score | compass-score | Open score on a merchant | Score shown | |
| A23 | Merchants list, filters, sort | ui-alignments-merchants | Filter by category, status, risk | List narrows correctly | |
| A24 | Merchant status and actions | existing-merchant-management | Move a merchant through To Review, Under Review, Approved, Rejected, Terminated | Status updates, logged | |
| A25 | Activity log | activity-log | Change a field, then open the log | User, time, field, old and new value | |
| A27 | API | api-atlas, merchantview-api-surface | Create a merchant and read findings by API | Same data as the UI | |
| A28 | Atlas clients view | atlas-clients | Open a client org | Client data isolated per org | |
| A29 | Finding disputes | Jira RT-1438; Confluence HLD: Finding Disputes (RT-1635) | Submit a dispute on a finding; move it through its stages | Stage changes saved | |
| A30 | Dispute emails | Confluence HLD: Dispute Emails (RT-1696) | Submit a dispute, move it to a new stage | Email to the submitting analyst and the merchant's assignee | |
| A31 | Dispute AI suggestion | Confluence HLD: Dispute AI Suggestion (RT-1653) | Reply to a dispute as the customer | AI reply type suggested | |
| A36 | Snooze a finding | finding-decision-across-scans, Confluence HLD: Finding Disputes (RT-1635) | Snooze a finding, rescan, then wait for the snooze to end | Finding stays snoozed, returns when the snooze ends | |
| A37 | Comments | existing-merchant-management | Add, edit and delete a comment on a merchant and on a finding | Comment shows author and time | |
| A38 | Logs | activity-log | Snooze, comment, decision and status change, then open the log | Each action logged with user, time, old and new value | |
| A39 | Findings page (all merchants) | code: marketview-portal components/pages/Findings | Open Findings; filter; bulk-select and change decision | List filters; bulk change applies to every selected finding | |
| A40 | Portfolio page and download reports | code: marketview-portal components/pages/Portfolio, DownloadReportsModal | Open Portfolio; filter; download a report | Report file downloads | |
| A41 | Finding resolution: violation and misclassification | code: marketview-portal components/shared/FindingResolution | Set a violation on a finding; mark one as misclassified | Choice saved and shown on the finding | |
| A42 | Pending risk prediction | code: marketview-portal features/MerchantDetails/pendingRisk | Change a finding decision | Risk chip shows a spinner while the risk is recalculated, then the new risk | |
| A43 | Merchant drawer: connected URL, redirect finding | code: marketview-portal features/MerchantDetails/Drawer/tabs | Open a merchant with a redirect (Silverwolf) and a connected URL | Redirect and connection shown | |
| A44 | Bulk assign and claim | code: marketview-portal features/merchantTab/components/BulkActions | Select merchants; assign to a user; claim | Assignee updated on each | |
| A45 | Duplicate client merchant key | code: marketview-portal AddMerchant/DuplicateCmkModal | Add a merchant with a key already in use | Duplicate warning shown | |
| A46 | Upload status and incoming merchants | code: marketview-portal UploadStatusesModal, IncomingMerchantsStrip | Upload a batch, open upload status | Per-row status shown | |
| A47 | Empty and error states | code: marketview-portal EmptyPortfolio, EmptyResults, Error, DisabledStrip | Open an empty portfolio; filter to no results | Empty state shown, no error | |
| A48 | Settings: scans and portfolio config | code: marketview-portal features/settings (MLRCPage, /settings/scans) | Open Settings, change a portfolio service toggle | Change saved and applied to next scan | |
| A49 | Settings: users and roles | code: marketview-portal features/settings/pages/UsersAndRoles | Invite a user, change a role | User gets the role | |
| A50 | Settings: callbacks | code: marketview-portal features/settings/pages/MLRCPage/Callbacks | Add a callback URL | Callback saved. Unknown what triggers it | |
| A51 | Invite and create password | code: marketview-portal components/pages/Auth/CreatePassword | Open an invite link, set a password | User can sign in | |

Source: Confluence and Jira search on Dec 16 2026, excluding the Unified Platform space. Rows for features not live in production were removed (PM, Dec 17 2026).

Rows A39-A51 come from the Atlas frontend code (atlas-platform/marketview-portal, read Dec 16 2026). Expected results are inferred from component names, not specs.

Not testable with a test website: sanctions and criminal records, transaction limits, review-site and scam scores, domain registration data, adverse media (see ../coverage.md).

Never test a feature that is not live in production (PM, Dec 17 2026).
