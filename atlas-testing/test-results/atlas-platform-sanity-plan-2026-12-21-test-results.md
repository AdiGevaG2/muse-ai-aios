# Atlas platform sanity test results, 2026-12-21

Atlas: https://app.g2rs.ai/#/merchants | Org: MLRC Playground Prod, portfolio Atlas Testing (signed in as adi.geva) | Date: 2026-12-21

Pass 18 | Fail 4 | Blocked 12 | Needs PM 11 | Total 45

Test merchants: [Redbird](https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6), [Greenfox](https://app.g2rs.ai/#/merchants/c9371e74-440b-4680-93c5-98e02c80f9c1), [Silverwolf](https://app.g2rs.ai/#/merchants/1906203c-3e73-4ea9-b660-8c4a2a436cd3), [Bluecat](https://app.g2rs.ai/#/merchants/09b8052d-bfbd-481d-85ac-5f72279fc2ce). Select the Atlas Testing portfolio before opening a link.

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| A1 | Sign-in and org | Pass | Org admin session only; viewer not tested (A2) | [1](screenshots/sanity-2026-12-21-A1-merchants-list.png) |
| A2 | Roles and permissions | Needs PM | Needs a viewer account | |
| A3 | Add single merchant | Pass | "Redbird Kitchen Catering Co" created; "Onboarding: 6 services running. Monitoring: 5 services running." Onboarding tab then shows "No findings" for the Redbird site, which has 2 onboarding findings on Redbird | [1](screenshots/sanity-2026-12-21-A3-review-step.png) [2](screenshots/sanity-2026-12-21-A3-new-merchant-list.png) [3](screenshots/sanity-2026-12-21-A3-new-merchant-scan.png) |
| A4 | Add merchant wizard | Pass | Ran once with Lifecycle "Onboarding + Monitoring"; single-mode runs not done | [1](screenshots/sanity-2026-12-21-A3-review-step.png) |
| A5 | Existing merchant management | Pass | DBA edit saved after reload; Stop Monitoring sets "Monitoring Off". No delete or move control exists | [1](screenshots/sanity-2026-12-21-A5-edit-saved.png) [2](screenshots/sanity-2026-12-21-A5-stop-monitoring.png) |
| A6 | Batch upload | Blocked | Not run: no batch file prepared | |
| A7 | Scan and rescan | Blocked | No rescan control in the merchant or finding menus | |
| A8 | Scan history | Blocked | No scan history view; finding Logs list daily "Finding detected" only | [1](screenshots/sanity-2026-12-21-A38-finding-logs.png) |
| A9 | Monitoring services cadence | Pass | Review step shows "Daily" for Content Categories, Graph, WebID, Consumer Reviews; Merchant Category Code has no cadence label. New merchant: first scan "Dec 22, 2026" for each | [1](screenshots/sanity-2026-12-21-A3-review-step.png) [2](screenshots/sanity-2026-12-21-A3-new-merchant-monitoring.png) |
| A10 | Findings list and detail | Pass | Finding opens with Overview, Comments, Dispute, Logs tabs; evidence URLs listed | [1](screenshots/sanity-2026-12-21-A10-redbird.png) [2](screenshots/sanity-2026-12-21-A10-evidence.png) |
| A11 | Finding decision across scans | Blocked | Needs a rescan; none available | |
| A12 | Content categories | Fail | See F1 | [1](screenshots/sanity-2026-12-21-A10-redbird.png) [2](screenshots/sanity-2026-12-21-Greenfox.png) [3](screenshots/sanity-2026-12-21-Silverwolf.png) [4](screenshots/sanity-2026-12-21-Bluecat.png) |
| A13 | MCC | Pass | Redbird: Predicted 7995, Reported 5812, "Mismatch", "Specialty MCC". Real merchant Kraken Kratom has no MCC row (see Real merchants) | [1](screenshots/sanity-2026-12-21-A10-redbird.png) |
| A14 | MCC parity | Needs PM | Run mcc-parity-plan.md separately | |
| A16 | Website policies | Fail | See F2 | [1](screenshots/sanity-2026-12-21-A10-redbird.png) [2](screenshots/sanity-2026-12-21-real-coinbase.png) |
| A17 | Web traffic | Blocked | No traffic signals in the merchant view | |
| A18 | Front-site detection | Fail | See F3 | [1](screenshots/sanity-2026-12-21-Silverwolf.png) |
| A19 | Connected sites (Graph) | Blocked | "Graph" chip only; no Graph view in the merchant | |
| A20 | Change detection | Needs PM: site change | Push a change to a mock site, then rescan | |
| A21 | Rules | Needs PM | Rules tab exists in portfolio settings (10 rules); editing one changes a shared portfolio and needs a rescan to check | [1](screenshots/sanity-2026-12-21-A21-rules-tab.png) |
| A22 | Compass score | Blocked | No score in the merchant view | |
| A23 | Merchants list, filters, sort | Pass | Merchant Risk "High" narrowed 28 to 7, all High | [1](screenshots/sanity-2026-12-21-A23-filter-high.png) |
| A24 | Merchant status and actions | Pass | Redbird To Review > In Process > Approved > To Review, each logged. Atlas offers To Review, In Process, Approved, Terminated; no "Under Review" or "Rejected". Terminated not used | [1](screenshots/sanity-2026-12-21-A24-status-options.png) [2](screenshots/sanity-2026-12-21-A24-approved.png) |
| A25 | Activity log | Pass | Entries show user, time, field, old and new value | [1](screenshots/sanity-2026-12-21-A25-log-after-changes.png) |
| A27 | API | Blocked | No API credentials | |
| A28 | Atlas clients view | Needs PM | Would open other client orgs (switcher lists "Atlas Demo", "MLRC") | [1](screenshots/sanity-2026-12-21-org-switcher.png) |
| A29 | Finding disputes | Needs PM | Submitting goes to G2RS Support; covered by the disputes plan | |
| A30 | Dispute emails | Needs PM | Would email real users | |
| A31 | Dispute AI suggestion | Blocked | Needs a submitted dispute | |
| A36 | Snooze a finding | Needs PM | "Snooze finding" offers 1, 3, 6, 12 months only; the end of a snooze cannot be observed | [1](screenshots/sanity-2026-12-21-A36-snooze-dialog.png) |
| A37 | Comments | Pass | Merchant comment added (author email, "Just now"), edited ("edited" tag), deleted. Existing finding comment shows author and "3 days ago". Finding comments not added/edited/deleted | [1](screenshots/sanity-2026-12-21-A37-comment.png) [2](screenshots/sanity-2026-12-21-A37-finding-comment.png) |
| A38 | Logs | Pass | Merchant log: status, assignee, comment added/edited/deleted. Finding Logs: status, comment, risk. Merchant log does not list finding decisions | [1](screenshots/sanity-2026-12-21-A25-log-after-changes.png) [2](screenshots/sanity-2026-12-21-A38-finding-logs.png) |
| A39 | Findings page (all merchants) | Blocked | Navigation has only Merchants and Reports | |
| A40 | Portfolio page and download reports | Pass | Finding level report created and downloaded as CSV. No separate Portfolio page | [1](screenshots/sanity-2026-12-21-A40-new-report.png) [2](screenshots/sanity-2026-12-21-A40-report-created.png) |
| A41 | Violation and misclassification | Blocked | Decision menu has To Review, In Progress, Risk (Critical, High, Medium, Low), No Risk; no violation or misclassified option | [1](screenshots/sanity-2026-12-21-A41-decision-menu.png) [2](screenshots/sanity-2026-12-21-A41-risk-submenu.png) |
| A42 | Pending risk prediction | Pass | Online set to No Risk: Client Risk Low > No Risk, toast "Finding status updated to No Risk". Spinner not seen in a 3 second check | [1](screenshots/sanity-2026-12-21-A42-after-decision.png) |
| A43 | Merchant drawer: connected URL, redirect | Fail | See F3 | [1](screenshots/sanity-2026-12-21-Silverwolf.png) |
| A44 | Bulk assign and claim | Pass | 2 merchants selected, "Assign to me": toast "2 merchants were assigned"; reverted | [1](screenshots/sanity-2026-12-21-A44-bulk-assign-menu.png) [2](screenshots/sanity-2026-12-21-A44-bulk-assigned.png) |
| A45 | Duplicate client merchant key | Pass | "Client Merchant Key (CMK) already exists in this portfolio" | [1](screenshots/sanity-2026-12-21-A45-duplicate-key.png) |
| A46 | Upload status | Pass | "CSV Upload Statuses" shows status per file: "Upload Successful", "Uploaded with Issues", "Upload Failed"; no upload done this run | [1](screenshots/sanity-2026-12-21-A46-csv-uploads.png) |
| A47 | Empty and error states | Pass | Search with no match: "No results found" and "Clear filters"; no error | [1](screenshots/sanity-2026-12-21-A47-empty-results.png) |
| A48 | Settings: scans and portfolio config | Needs PM | Toggles are in Settings > Scans Configuration > portfolio edit; toggling changes a shared portfolio and the next scan cannot be forced | [1](screenshots/sanity-2026-12-21-A48-portfolio-edit.png) |
| A49 | Settings: users and roles | Needs PM | Would invite a real user | |
| A50 | Settings: callbacks | Blocked | Portfolio edit has no Callbacks tab (General Settings, Content Categories, MCC Categories, Users, Rules, Feature Flags, System Notifications) | [1](screenshots/sanity-2026-12-21-A48-portfolio-edit.png) |
| A51 | Invite and create password | Needs PM | Needs a new user | |

## Fails

**F1. A12: content categories do not match coverage.md**

**Summary:** Redbird has no gambling finding, though its MCC is predicted 7995 Betting. Greenfox and Silverwolf show only 2 findings each, both Low. Bluecat has 3 content findings and is missing most expected categories.
- Link: [Redbird](https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6), [Greenfox](https://app.g2rs.ai/#/merchants/c9371e74-440b-4680-93c5-98e02c80f9c1), [Silverwolf](https://app.g2rs.ai/#/merchants/1906203c-3e73-4ea9-b660-8c4a2a436cd3), [Bluecat](https://app.g2rs.ai/#/merchants/09b8052d-bfbd-481d-85ac-5f72279fc2ce)
- Steps: 1. Select portfolio Atlas Testing. 2. Open each merchant, Monitoring tab. 3. Read the findings (all show "Last scanned: Dec 21, 2026").
- Expected (coverage.md, not an Atlas spec): Redbird gambling, pharmacy, dating, tickets, fantasy sports; Greenfox forex, crypto, binary options, payday loans; Silverwolf counterfeit, firearms, tobacco and vapes, gift cards; Bluecat cannabis, kratom, CBD, THC, seeds, melatonin, steroids.
- Actual: Redbird: Marijuana Indication, Prescription Drug Indication, Sexual Enhancement Products Indication, Online, Payment Page, Email Detected, Phone Detected; MCC Predicted "7995 - Betting" but no gambling finding. Greenfox: Online (Low), Payment Page (Low) only. Silverwolf: Online (Low), Payment Page (Low) only. Bluecat: Marijuana Indication, Melatonin Indication, Illegal Substances Indication, Online, Payment Page, Email Detected, Phone Detected. Redbird's Marijuana Indication shows "Last detected Dec 10, 2026" yet remains after the Dec 21 scan.
- Screenshots: sanity-2026-12-21-A10-redbird.png, sanity-2026-12-21-Greenfox.png, sanity-2026-12-21-Silverwolf.png, sanity-2026-12-21-Bluecat.png

![Redbird](screenshots/sanity-2026-12-21-A10-redbird.png)
![Greenfox](screenshots/sanity-2026-12-21-Greenfox.png)
![Silverwolf](screenshots/sanity-2026-12-21-Silverwolf.png)
![Bluecat](screenshots/sanity-2026-12-21-Bluecat.png)

**F2. A16: no Policies section on the four mock merchants**

**Summary:** The four mock merchants have no Policies section. Real merchants Coinbase, Famous Smoke Shop and Kraken Kratom do.
- Link: [Redbird](https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6) (same on Greenfox, Silverwolf, Bluecat)
- Steps: 1. Open the merchant. 2. Read the Onboarding and Monitoring tabs.
- Expected: policies shown apart from findings (coverage.md says every mock site has About, Contact, Privacy, Terms, Returns pages).
- Actual: Redbird shows only the findings list and the MCC row. No "Policies" section. Real merchants Coinbase, Famous Smoke Shop and Kraken Kratom show a "Policies" section (About Us Page, Contact Us Page, Privacy Policy Page, and more).
- Screenshots: sanity-2026-12-21-A10-redbird.png, sanity-2026-12-21-real-coinbase.png

![Redbird](screenshots/sanity-2026-12-21-A10-redbird.png)
![Coinbase](screenshots/sanity-2026-12-21-real-coinbase.png)

**F3. A18, A43: no redirect or front-site finding on Silverwolf**

**Summary:** Silverwolf's checkout page redirects with a meta refresh, but Atlas shows no redirect finding. It shows only Online and Payment Page.
- Link: https://app.g2rs.ai/#/merchants/1906203c-3e73-4ea9-b660-8c4a2a436cd3
- Steps: 1. Open Silverwolf. 2. Read Onboarding and Monitoring tabs.
- Expected (coverage.md): a redirect finding; the checkout page redirects with a meta refresh.
- Actual: "2 Low risk findings": Online, Payment Page. No redirect, front-site or connected URL finding.
- Screenshot: sanity-2026-12-21-Silverwolf.png

![Silverwolf](screenshots/sanity-2026-12-21-Silverwolf.png)

## Needs PM

**A2. Roles and permissions**

**Summary:** Needs a viewer account. Not run.

**A14. MCC parity**

**Summary:** Run mcc-parity-plan.md separately. Not run here.

**A20. Change detection**

**Summary:** Needs a change pushed to a mock site, then a rescan. Not run.

**A21. Rules**

**Summary:** Editing one of the 10 rules changes the shared Atlas Testing portfolio and needs a rescan to check. Not run.

**A28. Atlas clients view**

**Summary:** Opens other client orgs (Atlas Demo, MLRC). Not run.

**A29. Finding disputes**

**Summary:** Submitting a dispute goes to G2RS Support. Covered by the disputes plan. Not run.

**A30. Dispute emails**

**Summary:** Submitting a dispute would email real users. Not run.

**A36. Snooze a finding**

**Summary:** The shortest snooze is 1 month, so the end of a snooze cannot be observed. Not run.

**A48. Settings: scans and portfolio config**

**Summary:** Toggling changes the shared portfolio, and the next scan cannot be forced. Not run.

**A49. Settings: users and roles**

**Summary:** Inviting a user would invite a real person. Not run.

**A51. Invite and create password**

**Summary:** Needs a new user. Not run.

## Real merchants (read only)

| Merchant | Checked | Found |
|---|---|---|
| [Coinbase](https://app.g2rs.ai/#/merchants/5a45e652-2306-411c-a610-f7427c3932ae) (High) | Findings, policies, MCC | Findings Online, Payment Page, Email Detected; "Policies": About Us Page, Contact Us Page, Privacy Policy Page; MCC Predicted "6051", Reported "None", "Specialty MCC" |
| [Famous Smoke Shop](https://app.g2rs.ai/#/merchants/41a50c4b-0091-488b-9ac5-b33b2f9cf2a1) (High) | Findings, policies, MCC | Online, Payment Page, Email Detected, Phone Detected; "Policies" incl. "Shipping or Return Page 2"; MCC Predicted "5993 - Cigar Stores And Stands", Reported "None" |
| [Kraken Kratom](https://app.g2rs.ai/#/merchants/a4bf181b-05ef-40ce-bcb7-b164f03f50f5) (Critical) | Findings, content, policies, MCC | Illegal Substances Indication, Marijuana Indication; separate "Content" section (Kratom Critical, Nutraceuticals Medium); "Policies" incl. Terms and Conditions Page; no MCC row |

Differences from the mock merchants: real merchants show separate "Content" and "Policies" sections; mock merchants show content as "... Indication" findings and no Policies section.

**Fail (real): A13, Kraken Kratom has no MCC row**

**Summary:** Kraken Kratom has no MCC row, while Coinbase and Famous Smoke Shop show one. The PM called this a bug on Dec 17, 2026.
- Link: https://app.g2rs.ai/#/merchants/a4bf181b-05ef-40ce-bcb7-b164f03f50f5
- Steps: 1. Open Kraken Kratom. 2. Read the Monitoring tab below the findings.
- Expected: an MCC row with a predicted MCC, as on Coinbase (6051) and Famous Smoke Shop (5993). PM called the missing row a bug (Dec 17 2026).
- Actual: Findings, Content, Policies only; no MCC row. Same as the Dec 17 run.
- Screenshot: sanity-2026-12-21-real-krakenkratom.png

![Kraken Kratom](screenshots/sanity-2026-12-21-real-krakenkratom.png)

## Changes made in Atlas
- Added merchant [Redbird Kitchen Catering Co](https://app.g2rs.ai/#/merchants/8d62bf68-9f28-47f1-9ae9-3ce002954c95) (key redbird-21001), set DBA "Redbird Kitchen Test DBA", then Stop Monitoring (stays in the list as Monitoring Off).
- Redbird: finding decision Online set to No Risk then back to To Review; status To Review > In Process > Approved > To Review; assignee set and cleared; merchant comment added, edited, deleted. Bulk assignee set and cleared on Redbird and the new merchant. One finding level report created.
- Left as found by earlier runs: Redbird "Sexual Enhancement Products Indication" decision Risk; Bluecat "Illegal Substances Indication" decision Risk; merchants named "Sanity Temp Merchant" and "Sanity Bulk Temp" (names break the Dec 20 naming rule).
