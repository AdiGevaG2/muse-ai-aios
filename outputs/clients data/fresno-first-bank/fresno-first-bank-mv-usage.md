# Fresno First Bank - MerchantView usage, 20 May to 19 Nov 2026

Source: Mixpanel, MerchantView Production (2040581), Customer = "Fresno First Bank - FFB", Is Customer = true. Pulled 19 Nov 2026. Counts are total events. Queries across all events were run in two windows, 20 May to 19 Aug and 20 Aug to 19 Nov, because of Mixpanel's 92-day limit, and summed. Looker was not pulled.

Atlas, Q3 and Q4 columns come from the Atlas overview deck roadmap slides (Monday board, pulled 14 Nov 2026). PM instruction: every Q3 item is done and every Q4 Must item is done by 27 Feb 2027.

Data accuracy: sent to the data analyst for confirmation. Not confirmed yet.

## Users

- 10 Fresno users logged in, across 9 portfolios. Most logins: MVK (251), NTH (163), NTV (99), FFB Payments (81), QUM (77).
- G2 staff in Fresno's account: 37 users, 617 logins, against 690 by Fresno's users.

| Month | Fresno users | Logins |
|---|---|---|
| May (from 20th) | 5 | 32 |
| Jun | 9 | 100 |
| Jul | 9 | 140 |
| Aug | 8 | 125 |
| Sep | 7 | 108 |
| Oct | 5 | 129 |
| Nov (to 19th) | 7 | 56 |

Total actions, 20 May to 19 Nov: 61,494.

## Features used, against Atlas

| MV feature | Mixpanel events | Uses | Atlas today, including Q3 | Q4 plan | Gap |
|---|---|---|---|---|---|
| Expand a site row in findings | findings_grid_domain_expand | 6,105 | Not stated | | Unverified |
| Search for a merchant | findings_merchant_search, PM_PV_portfolio_monitoring_search, PM_PV_all_search | 5,383 | Merchant list view (Q3), search not stated | | Unverified |
| Change a finding's status | findings_grid_status_apply | 4,077 | Yes | | None |
| Filter findings | filter | 3,477 | Yes | | None |
| Review evidence | findings_grid_review_evidence | 2,527 | Screenshots only | Content Compliance full parity | Text snippet and keyword not named on roadmap |
| Add a merchant note | findings_merchant_notes_added | 2,441 | Comments (Q3) | | None |
| Open a finding's change log | findings_grid_finding_log | 2,133 | No | Activity log | Closes in Q4 |
| Add a note to a finding | findings_grid_finding_log_note_add | 1,875 | Finding comments (Q3) | | None |
| Assign findings to an analyst | findings_grid_assignee_confirm, findings_grid_owner_change_all, findings_grid_owner_change_bulk | 1,743 (863 single, 610 all of a merchant's findings, 270 bulk) | Per merchant | Bulk analyst assignment | No per-finding assignment |
| Open the merchant's website | findings_grid_openweb, findings_grid_evidence_openweb | 1,773 | Not stated | | Unverified |
| View all findings for a site | findings_grid_domain_view_all_findings | 1,014 | Not stated | | Unverified |
| Bulk status change | findings_grid_status_bulk_confirm | 557 | Yes | | None |
| Switch portfolio | bank_switch | 473 | Portfolio hierarchy (Q3), switching not stated | | Unverified |
| Deboard a merchant | findings_merchant_deboard_apply, portfolio_merchant_deboard_apply | 250 | Merchant status (Q3) | Existing merchant management | None |
| Network view | findings_network_page, merchantview_general_network | 133 | Connected sites (Q3) | Graph enhancements | None |
| Findings summary page | findings_summary_page | 123 | Not stated | | Unverified |
| Reports and file downloads | create_report_modal_generate, findings_grid_url_report_generate, files_download | 84 | Reports (Q3) | Report Center | None |
| Executive dashboard | ExecDashboard_Tab | 70 | No | None | Not on roadmap |
| Allow all of a merchant's findings | findings_findings_merchant_allowall_apply | 43 | Ignore a whole store | | None |
| Add merchants in bulk | add_merchant_bulk_confirm | 29 | Bulk add (Q3) | Add Merchant wizard | None |
| Disputes | findings_grid_dispute_submit | 7 | Yes | Finding disputes | None, low use |

## Gaps

1. Per-finding assignment: about 1,700 assignment actions. Atlas assigns per merchant, and the Q4 work is per merchant.
2. Text snippet and keyword evidence: 2,527 evidence reviews. No roadmap item names it.
3. Executive dashboard: not in Atlas and not on the Q3 or Q4 plan.
4. Not confirmed in local files: site-row expand, merchant search, portfolio switch, open website, view all findings for a site, findings summary page.
