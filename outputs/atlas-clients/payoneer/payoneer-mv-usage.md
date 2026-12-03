# Payoneer MerchantView usage

Window: 2026-05-26 to 2026-11-26. First pulled 2026-11-26; split by product and re-pulled 2026-12-01.
Payoneer is the customer "Payoneer Inc" in Mixpanel and the bank group "Neer" in Looker. It has two products on four accounts:
- **Core** (payouts to marketplace sellers, freelancers and B2B): Neer, Neer Social.
- **Checkout** (card acceptance for merchants' own webstores): Neer Checkout DS, Neer Checkout DTC.

Every figure below names the product it covers.

## Summary

- Checkout is the active product. It has 89% of client logins (2,990 of 3,374) from 19 client users, on about 1,400 merchants.
- Core has more client users (42) but few logins (384) on about 62k merchants. Its use is finding status, allow-all and evidence review.
- In November a Checkout client user logged in about 45 times; a Core client user about 4 times.
- G2 staff do a large share of the work: 83% of Core logins (1,845 of 2,229) and 30% of Checkout logins (1,285 of 4,275).
- All file downloads, URL reports, merchant adds, uploads and bulk actions are Checkout.

## Sources

| Source | Where | Filter |
|---|---|---|
| Mixpanel | MerchantView Production (project 2040581) | Customer = Payoneer Inc. Customer-only (Is Customer = true) unless stated. Product split by the event property Bank Name. |
| Looker | Model `mv`, read through the REST API | Bank group Neer, test account NeerTest excluded |

## Users and logins (Mixpanel, `MV_login`)

| Measure | Core | Checkout | Payoneer total |
|---|---|---|---|
| Client unique users | 42 | 19 | 61 |
| Client logins | 384 | 2,990 | 3,374 |
| G2 staff unique users | 33 | 36 | 35 |
| G2 staff logins | 1,845 | 1,285 | 3,130 |
| All unique users | 75 | 50 | 96 |
| All logins | 2,229 | 4,275 | 6,504 |

G2 staff are users signed in to a Payoneer account with Is Customer = false. They count as usage and are broken out here. A G2 staff user can work in both products, so staff users do not add across products. Client users do not overlap (42 + 19 = 61).

Unique users per account, including G2 staff: Neer 71, Neer Social 34 (Core); Neer Checkout DTC 49, Neer Checkout DS 39 (Checkout). Client users only: Neer 38, Neer Social 7, DS 18, DTC 18.

Monthly, client users only:

| Month | Core users | Core logins | Checkout users | Checkout logins |
|---|---|---|---|---|
| May (from the 26th) | 8 | 15 | 8 | 102 |
| Jun | 24 | 65 | 15 | 467 |
| Jul | 20 | 51 | 17 | 514 |
| Aug | 17 | 42 | 14 | 463 |
| Sep | 19 | 66 | 13 | 454 |
| Oct | 18 | 67 | 11 | 446 |
| Nov (to the 26th) | 19 | 78 | 12 | 544 |

## Capability usage (analytics owner's definitions)

Event definitions follow the analytics owner's Dec 2026 review. Counts are events, not unique actions.

| Capability | Event | Core | Checkout | Total |
|---|---|---|---|---|
| Search for a merchant | `findings_merchant_search` | 5 | 1,359 | 1,364 |
| Network evidence (unreported URLs expanded) | `findings_grid_domain_expand`, `is_registered = false` | 14 | 72 | 86 |
| Reports and file downloads | `files_download` | 0 | 1,752 | 1,752 |
| Open the merchant's website from findings | `findings_grid_openweb` | 27 | 201 | 228 |
| Findings and scan history | `findings_history_page` | 31 | 431 | 462 |
| Disputes submitted | `findings_grid_dispute_submit` | 0 | 2 | 2 |
| Add merchants in bulk (UI only) | `add_merchant_bulk_confirm` | 0 | 7 | 7 |
| Remove merchants in bulk (UI only) | `remove_merchant_bulk` | 0 | 25 | 25 |
| Deboard (deboarded plus paused, any channel) | Looker | not pulled | not pulled | not pulled |

- Disputes: the dispute modal was opened 8 times (Core 1, Checkout 7). That is not a dispute in the queue and is not counted. Submit clicks can repeat on one dispute, so at most 2 disputes entered the queue, both from Neer Checkout DTC. Confirm the count with Support.
- Bulk add and remove count UI actions only, not all additions or removals in the system. `remove_merchant_bulk` (25) and `remove_merchant_bulk_confirm` (20) are different events.
- UI deboards: 88 from findings (Core 12, Checkout 76) and 45 from the portfolio list (all Checkout). The business Deboard count comes from Looker and was not pulled.
- No event is confirmed for "View all findings for a site" or "Go from the portfolio list to findings". Not reported.

## Feature use by product (Mixpanel, client users only, total events)

Total client events in the window: 50,091, summed over three windows because Mixpanel caps all-event queries at 93 days. Heavy, Moderate and Low follow the first pull's grouping.

**Heavy**

| Feature | Event | Core | Checkout | Total |
|---|---|---|---|---|
| Domains expanded in the findings grid | `findings_grid_domain_expand` | 81 | 3,816 | 3,897 |
| Findings section opened | `findings_section` | 5 | 3,131 | 3,136 |
| URL reports generated | `findings_grid_url_report_generate` | 2 | 2,683 | 2,685 |
| Account switches | `bank_switch` | 48 | 2,330 | 2,378 |
| Files downloaded | `files_download` | 0 | 1,752 | 1,752 |
| Portfolio section opened | `portfolio_section` | 9 | 1,455 | 1,464 |
| Findings tab | `findings_tab` | 23 | 1,405 | 1,428 |
| Merchant searches in findings | `findings_merchant_search` | 5 | 1,359 | 1,364 |
| Merchant opened from a finding | `findings_grid_goto_merchant` | 0 | 1,175 | 1,175 |
| Evidence reviewed | `findings_grid_review_evidence` | 70 | 1,026 | 1,096 |
| Report files viewed | `findings_grid_url_report_view_files` | 0 | 975 | 975 |
| Single merchant add started | `add_merchant_solo` | 0 | 898 | 898 |
| Single merchant upload | `add_merchant_solo_upload` | 0 | 796 | 796 |

**Moderate**

| Feature | Event | Core | Checkout | Total |
|---|---|---|---|---|
| Scan history views | `findings_history_scans` | 1 | 807 | 808 |
| Finding status dropdown opened | `findings_grid_status_dropdown_open` | 151 | 629 | 780 |
| Website report views | `findings_history_wesbsite_report` | 2 | 750 | 752 |
| Add/remove page visits | `add_remove_page` | 0 | 735 | 735 |
| Evidence viewer navigation | `evidence_modal_navigation` | 52 | 625 | 677 |
| Finding status applied | `findings_grid_status_apply` | 130 | 536 | 666 |
| Findings and scan history page clicks | `findings_history_page` | 31 | 431 | 462 |
| Merchant clicked in findings list | `findings_merchant_click` | 3 | 493 | 496 |
| Merchant history button | `PM_History_button` | 0 | 259 | 259 |
| Websites deleted | `details_delete_website` | 0 | 248 | 248 |
| Merchant searches in portfolio list | `PM_PV_all_search` | 0 | 236 | 236 |
| Merchant website opened from findings | `findings_grid_openweb` | 27 | 201 | 228 |
| History searches | `PM_History_search` | 0 | 201 | 201 |
| Summary page views | `findings_summary_page` | 27 | 133 | 160 |
| Allow-all applied on a merchant's findings | `findings_findings_merchant_allowall_apply` | 155 | 0 | 155 |
| Assignee dropdown opened | `findings_grid_assignee_dropdown_open` | 12 | 132 | 144 |
| Websites added | `details_add_website` | 0 | 126 | 126 |
| Merchants deboarded from findings (UI) | `findings_merchant_deboard_apply` | 12 | 76 | 88 |

**Low**

| Feature | Event | Core | Checkout | Total |
|---|---|---|---|---|
| Report modal opened | `create_report_modal_open` | 4 | 68 | 72 |
| Report generated from the modal | `create_report_modal_generate` | 0 | 73 | 73 |
| Network page views | `findings_network_page` | 13 | 56 | 69 |
| Network evidence: unreported URLs expanded | `findings_grid_domain_expand, is_registered = false` | 14 | 72 | 86 |
| Owner changed for all | `findings_grid_owner_change_all` | 0 | 68 | 68 |
| Dispute tab views | `dispute_Tab` | 4 | 62 | 66 |
| Merchants deboarded from portfolio list (UI) | `portfolio_merchant_deboard_apply` | 0 | 45 | 45 |
| Executive dashboard tab | `ExecDashboard_Tab` | 2 | 36 | 38 |
| Assignee confirmed | `findings_grid_assignee_confirm` | 0 | 22 | 22 |
| Bulk removal confirmed (UI) | `remove_merchant_bulk_confirm` | 0 | 20 | 20 |
| Snooze started | `findings_grid_snooze_start` | 2 | 9 | 11 |
| Bulk merchant add started | `add_merchant_bulk` | 0 | 10 | 10 |
| Underwriting applied | `PM_PV_all_underwriting_apply` | 0 | 10 | 10 |
| Bulk merchant add confirmed (UI) | `add_merchant_bulk_confirm` | 0 | 7 | 7 |
| Finding notes added | `findings_merchant_notes_added` | 2 | 0 | 2 |

Risk matrix, rules customizer and user permissions: 3 or fewer events each in the first pull, not split by product.

- Core's top features: finding status (151 dropdown opens, 130 applies), allow-all (155, Core only), evidence review (70) and account switches (48).
- Checkout carries 80% or more of every feature except allow-all and finding notes, which are Core only.
- Underwriting applied (10) and finding notes added (2) replace earlier approximate figures ("about 19" and "about 22"), which may have used wider event sets.

## G2 analyst work in Payoneer's accounts (Mixpanel, Is Customer = false, pulled 2026-12-01)

| Measure | Event | Core | Checkout | Total |
|---|---|---|---|---|
| All events | all | 50,481 | 32,901 | 83,382 |
| Merchant audits started | `findings_auditor_audit_merchant` | 3,646 | 1,077 | 4,723 |
| Audits finished | `findings_auditor_finish_merchant` | 5,141 | 1,652 | 6,793 |
| Audits paused | `findings_auditor_pause_audit_merchant` | 139 | 6 | 145 |
| Findings added in the audit screen | `audit_screen_add_finding` | 1,494 | 1,823 | 3,317 |
| Findings removed in the audit screen | `audit_screen_remove_finding` | 3,872 | 107 | 3,979 |
| Finding type set | `audit_screen_finding_type` | 937 | 50 | 987 |
| Live site opened from the audit screen | `audit_screen_openweb` | 4,490 | 156 | 4,646 |
| Finding status menu opened | `findings_grid_status_dropdown_open` | 2,978 | 25 | 3,003 |
| Finding status changed | `findings_grid_status_apply` | 7 | 0 | 7 |

- 26 analysts started audits (Core 25, Checkout 24; most work in both).
- One merchant can be audited more than once; distinct merchants audited are not measured.
- Core is worked mainly by G2 analysts; Checkout mainly by Payoneer's own team. G2 analysts rarely change a finding status, so decisions stay with Payoneer.
- Client events in the same window, by the same two-window method: 50,093 (Core 1,910, Checkout 48,183). The 50,091 above came from a three-window sum; the difference is window boundaries.

## File downloads (Mixpanel, `files_download`, client users only)

All 1,752 downloads are Checkout.

| File type | Scan type on the event | Downloads |
|---|---|---|
| PDF | Quick Insights | 312 |
| PDF | Monitoring | 338 |
| PDF | not recorded | 1,035 |
| CSV | not recorded | 67 |

- The event records file type and scan type, not which report. No Excel files were downloaded.
- The PDFs are most likely the URL reports (2,683 generated, 975 viewed in the files list). That link is inferred, not measured.

## Portfolio size (Looker)

Core: Neer, Neer Social. Checkout: Neer Checkout DS, Neer Checkout DTC.

Merchants monitored per month, from the portfolio-growth explore (`fact_bank_portfolio_growth`):

| Account | Jul | Nov |
|---|---|---|
| Neer | about 39.6k | about 34k |
| Neer Social | about 31k | about 28.5k |
| Neer Checkout DS | 294 | 373 |
| Neer Checkout DTC | 913 | 1,021 |

All-time, not limited to the window (merchant count, findings excluding test):

| Account | Merchants | Findings |
|---|---|---|
| Neer | 1,249,575 | 2,410,313 |
| Neer Social | 615,725 | 87,388 |
| Neer Checkout DS | 4,017 | 60,505 |
| Neer Checkout DTC | 3,256 | 54,920 |

## Client configuration (Looker, `mv` model, pulled 2026-11-26)

Flag names come from Looker. What each flag does is not confirmed.

Active flags, with the month each was activated:

| Flag | Neer | Neer Social | Neer Checkout DS | Neer Checkout DTC |
|---|---|---|---|---|
| CONTINUOUS_BANK | 2018-12 | none | 2024-02 | 2024-04 |
| AUTOMATED_SCAN | 2018-12 | none | 2024-02 | 2024-04 |
| PORTFOLIO_MANAGEMENT | 2018-12 | none | 2024-02 | 2024-04 |
| TL_UM_COUPLING | 2018-12 | none | 2024-02 | 2024-04 |
| PREMIUM_BANK | 2018-12 | none | 2024-02 | 2024-04 |
| USES_ZENDESK | 2021-02 | 2021-08 | 2024-02 | 2024-04 |
| SNOOZE_FINDING_STATUS_ENABLED | 2022-06 | 2022-06 | 2024-02 | 2024-04 |
| RECALCULATE_SUMMARY_DASHBOARDS_ON_SCHEDULE | 2022-08 | 2022-08 | 2024-02 | 2024-04 |
| NEW_FINDINGS_INDICATOR | 2024-08 | 2024-08 | 2024-08 | 2024-08 |
| EVIDENCE_FOR_ALL | 2025-02 | 2025-02 | 2025-03 | 2025-03 |
| SCAN_SCHEDULE | 2021-12 | none | none | none |
| UPGRADED_SIGNUP | 2019-12 | 2021-08 | none | none |
| ONBOARDING_PACKAGE | none | none | 2024-02 | 2024-04 |
| MONITORING_PACKAGE | none | none | 2024-07 | 2024-04 |

Neer and Neer Social list each flag with both a "Yes" and a "No" value. The reason is unknown, so those two columns are approximate.

Risk matrix, current level per finding type compared with the system default (`risk_matrix_last_changes_rs`):

| Account | Finding types | Set away from default | Raised | Lowered | Critical | High | Medium | Low | No risk |
|---|---|---|---|---|---|---|---|---|---|
| Neer | 371 | 124 | 63 | 61 | 39 | 47 | 64 | 13 | 208 |
| Neer Social | 176 | 124 | 63 | 61 | 39 | 47 | 64 | 13 | 13 |
| Neer Checkout DS | 477 | 466 | 437 | 29 | 217 | 151 | 17 | 90 | 2 |
| Neer Checkout DTC | 545 | 474 | 440 | 34 | 239 | 165 | 22 | 111 | 8 |

- Neer and Neer Social have the same 124 changes and the same levels on the 176 types they share. Neer Social appears to hold a copy of Neer's custom set.
- Neer Checkout DS and DTC set almost every type away from default, mostly upward. DS raised 437 and DTC raised 440.
- The 208 "No risk" types on Neer are about 195 types that Neer Social does not list.

Rules: no rule was saved in Mixpanel in the window. The rules customizer was clicked once.

Not pulled: which findings categories are on or off per account, MCC settings, and what each flag does.

## Payoneer against the product feature list

Supplied by the PM on 2026-12-02. These figures were not re-pulled for this file. Where a figure differs from an earlier section, the earlier section was pulled directly.

### Live (15)

| Feature | Payoneer today |
|---|---|
| Content Compliance | 3,897 domains expanded, 3,136 findings section opens |
| Finding investigation (evidence) | 1,096 evidence reviews, 677 viewer navigations |
| Merchant status | 666 status changes: Core 130, Checkout 536 |
| Snooze and reactivate | 11 started: Core 2, Checkout 9 |
| Finding comments | 2 notes, both Core |
| Finding disputes | 2 submitted, both Neer Checkout DTC |
| G2 review | G2 analysts started 4,723 audits: Core 3,646, Checkout 1,077 |
| Monitoring controls | 88 deboards from findings, 45 from the portfolio list |
| URL-level report | 2,685 URL reports, 1,752 downloads, all Checkout |
| Portfolio hierarchy | 4 accounts, 2,378 account switches |
| User management | 61 client users |
| Batch release, Monitoring cadence, MMP report, Merchant summary report | No data |

### This quarter (17)

| Feature | Payoneer today |
|---|---|
| Add Merchant wizard | 796 single uploads, 898 starts, all Checkout |
| Existing merchant management | 7 bulk adds, 25 bulk removals, 126 websites added, 248 deleted |
| Analyst assignment | 144 dropdown opens, 22 confirmed |
| Activity log | 462 findings-history views, 808 scan-history views |
| Report Center | 72 report modal opens, 73 reports generated |
| Connected sites | 86 unreported URLs expanded, 69 network page views |
| Finding summary report | 160 summary page views |
| Web traffic | Checkout analysts check Similarweb by hand |
| Watchlists, Sanctions, and Legal | Checkout analysts check ComplyAdvantage adverse media by hand |
| Create your own categories | Payoneer's G2 PMM service has 5 custom TOS buckets |
| Change detection, Front site detection, Help Center, System notifications, Website policies, Scams detection, Shareable marketplace view | No data |

### In development (5) and starting development (5)

| Feature | Payoneer today |
|---|---|
| Client data migration | 4 accounts. Core has about 62k merchants, Checkout about 1,400. |
| Graph and Merchant Map | Ecosystem grew from 200K to 800K URLs in Jan 2024 |
| MCC Verify, WebID | The 2018 integration asked for both. No usage event. |
| Atlas API | Payoneer scans over the API, which Mixpanel does not track |
| Agentic underwriting | "Underwriting applied" was clicked 10 times. It is a different feature, so the link is weak. |
| Content categories, Interface improvements, Identity check, Website compliance checks | No data |

### Next (12), planned for Q1 (2), coming or in design (2)

- Home dashboard: the executive dashboard in MerchantView had 38 views. That link is inferred.
- Risk policy and scoring setup: the Rules Customizer and risk matrix had 3 or fewer events each.
- No data for the rest: AI summary, Change detection phase 2, Notifications, Evidence languages, Merchant-level report, Pre-migration history, Profile, Simulate rules, Timeline, Saved views, Same finding same decision, Handling rules, Merchant Risk History, Compass Score.

### Used by Payoneer, no feature slide

- Allow-all on a merchant's findings: 155 events, all Core.
- Owner changed for all: 68 events.
- RIS reports, Proactive, and the Transaction Pattern Anomaly custom service.

## Limits

- Counts are events, not unique actions.
- Mixpanel counts only surfaces that fire events. Use of anything without an event, such as email alerts, is not measured.
- The "filter" event (8,559) is not tied to one feature, so it is left out of the feature tables.
- Not pulled: Looker Deboard count (deboarded plus paused, last 6 complete months) and WebID scan count. The analytics owner's Looker source is needed to match their definition.
- Neer and Neer Social have three rows per month in the Looker portfolio-growth explore. What splits them is unknown, so the monthly figures are approximate (rows differ by under 1%). May and June were not read.
- The all-time Looker counts may include deboarded merchants. Not confirmed.
- Looker figures were not checked against a second source.
