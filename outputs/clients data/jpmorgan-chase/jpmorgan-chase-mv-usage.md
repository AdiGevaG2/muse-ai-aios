# JPMorgan Chase - MerchantView usage, 20 May to 19 Nov 2026

Source: Mixpanel, MerchantView Production (2040581), Customer = "JPMorgan Chase", Is Customer = true. Pulled 19 Nov 2026. Counts are total events. Queries across all events were run in two windows, 20 May to 19 Aug and 20 Aug to 19 Nov, because of Mixpanel's 92-day limit, and summed. Looker was not pulled.

Atlas, Q3 and Q4 columns come from the Atlas overview deck roadmap slides (Monday board, pulled 14 Nov 2026). PM instruction: every Q3 item is done and every Q4 Must item is done by 27 Feb 2027.

Data accuracy: sent to the data analyst for confirmation. Not confirmed yet.

## Users

- 16 JPMC users logged in, across 3 portfolios: CORE Platform (807 logins), Commerce SMB Platform (667), CMS (2).
- G2 staff in JPMC's account: 39 users, 848 logins, against 1,476 by JPMC's users.

| Month | JPMC users | Logins |
|---|---|---|
| May (from 20th) | 11 | 84 |
| Jun | 11 | 250 |
| Jul | 13 | 247 |
| Aug | 13 | 301 |
| Sep | 14 | 277 |
| Oct | 12 | 232 |
| Nov (to 19th) | 10 | 85 |

Total actions, 20 May to 19 Nov: 51,646.

## Features used, against Atlas

| MV feature | Mixpanel events | Uses | Atlas today, including Q3 | Q4 plan | Gap |
|---|---|---|---|---|---|
| Search for a merchant | findings_merchant_search, PM_PV_portfolio_monitoring_search, PM_PV_all_search | 5,057 | Merchant list view (Q3), search not stated | | Unverified |
| Expand a site row in findings | findings_grid_domain_expand | 4,052 | Not stated | | Unverified |
| Open a finding's change log | findings_grid_finding_log | 3,970 | No | Activity log | Closes in Q4 |
| Review evidence | findings_grid_review_evidence | 2,653 | Screenshots only | Content Compliance full parity | Text snippet and keyword not named on roadmap |
| Add a note to a finding | findings_grid_finding_log_note_add | 2,483 | Finding comments (Q3) | | None |
| Change a finding's status | findings_grid_status_apply | 2,218 | Yes | | None |
| Snooze a finding | findings_grid_snooze_submit | 2,207, plus 514 turned off | Snooze and reactivate (Q3) | | Portfolio snooze setting must be on |
| Open the merchant's website | findings_grid_openweb, findings_grid_evidence_openweb | 1,995 | Not stated | | Unverified |
| Go from portfolio list to findings | PM_PV_portfolio_monitoring_gotofindings, PM_PV_all_gotofindings | 1,858 | Portfolio hierarchy (Q3) | | Unverified |
| Switch portfolio | bank_switch | 845 | Portfolio hierarchy (Q3), switching not stated | | Unverified |
| Filter findings | filter | 794 | Yes | | None |
| Findings and scan history | findings_history_page, findings_history_scans | 399 | No | Activity log, existing merchant management | Closes in Q4 |
| Disputes | findings_grid_dispute_submit | 56 submitted, 232 opened | Yes, including bulk | Finding disputes | Internal ETA 11 Nov has passed |
| Deboard a merchant | findings_merchant_deboard_apply, portfolio_merchant_deboard_apply | 132 | Merchant status (Q3) | Existing merchant management | None |
| Reports and file downloads | create_report_modal_generate, findings_grid_url_report_generate, files_download | 159 | Reports (Q3) | Report Center | None |
| Executive dashboard | ExecDashboard_Tab | 59 | No | None | Not on roadmap |
| Add or remove merchants in bulk | add_merchant_bulk_confirm, remove_merchant_bulk_confirm | 50 | Bulk add (Q3) | Add Merchant wizard, existing merchant management | None |
| Assign a finding | findings_grid_assignee_confirm | 51 | Per merchant | Bulk analyst assignment | None, low use |
| WebID | PM_WEBID_page, PM_WEBID_report | 28 | No | WebID | Closes in Q4 |

## Gaps

1. Text snippet and keyword evidence: 2,653 evidence reviews. No roadmap item names it.
2. Executive dashboard: not in Atlas and not on the Q3 or Q4 plan.
3. Not confirmed in local files: merchant search, site-row expand, open website, portfolio list to findings, portfolio switch.
4. Delivery risk: JPMC relies on Q3 spillover more than other clients. The activity log, scan history and disputes all land in Q4, and the disputes ETA has passed.
