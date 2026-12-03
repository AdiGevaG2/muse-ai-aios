# Adyen - MerchantView usage, 20 May to 19 Nov 2026

Source: Mixpanel, MerchantView Production (2040581), Customer = "Adyen", Is Customer = true. Pulled 19 Nov 2026. Counts are total events. Queries across all events were run in two windows, 20 May to 19 Aug and 20 Aug to 19 Nov, because of Mixpanel's 92-day limit, and summed. Portfolio figures come from Looker, model mv, explore ndt_customer_portfolio_health_monthly.

Atlas, Q3 and Q4 columns come from local files: the Atlas overview deck roadmap slides (Monday board, pulled 14 Nov 2026) and outputs/adyen-atlas. PM instruction: every Q3 item is done and every Q4 Must item is done by 27 Feb 2027.

Data accuracy: sent to the data analyst for confirmation. Not confirmed yet.

## Users

- 12 Adyen users logged in, across 6 portfolios: Sonar Acquiring (1,425 logins), Sonar AO - Acquiring (1,079), Sonar - Advanced (1,050), Sonar Manage (168), Sonar PayFac (44), Sonar AO - Platforms (14).
- G2 staff in Adyen's account: 36 users, 3,537 logins, against 3,780 by Adyen's users.

| Month | Adyen users | Logins | All actions |
|---|---|---|---|
| May (from 20th) | 9 | 145 | Not pulled |
| Jun | 9 | 519 | 29,220 |
| Jul | 9 | 660 | 43,418 |
| Aug | 9 | 798 | 43,374 |
| Sep | 9 | 584 | 26,349 |
| Oct | 7 | 751 | 37,974 |
| Nov (to 19th) | 7 | 323 | 18,080 |

Total actions, 20 May to 19 Nov: 202,138.

## Portfolio, Looker

| | May | Oct | Change |
|---|---|---|---|
| Active merchants | 141,977 | 168,722 | +19% |
| Monitoring URLs | 296,077 | 348,558 | +18% |
| Billed URLs | 319,312 | 388,380 | +22% |
| New onboarding URLs in the month | 23,235 | 39,822 | |

The QBR deck's "URLs scanned" uses billed URLs for May (319,312) and monitoring URLs for October (348,558). Which metric is correct is open.

## Features used, against Atlas

| MV feature | Mixpanel events | Uses | Atlas today, including Q3 | Q4 plan | Gap |
|---|---|---|---|---|---|
| Filter findings | filter | 36,670 | Yes | | None |
| Open a finding's change log | findings_grid_finding_log | 26,245 | No | Activity log | Closes in Q4 |
| Expand a site row in findings | findings_grid_domain_expand | 24,933 | Not stated | | Unverified |
| Add a note to a finding | findings_grid_finding_log_note_add | 20,501 | Finding comments (Q3) | | None |
| Change a finding's status | findings_grid_status_apply | 19,071 | Yes | | None |
| Search for a merchant | findings_merchant_search, PM_PV_portfolio_monitoring_search, PM_PV_all_search | 6,146 | Merchant list view (Q3), search not stated | | Unverified |
| Snooze a finding | findings_grid_snooze_submit | 4,883 | Snooze and reactivate (Q3) | | None |
| Switch portfolio | bank_switch | 3,228 | Portfolio hierarchy (Q3), switching not stated | | Unverified |
| Review evidence | findings_grid_review_evidence | 2,721 | Screenshots only | Content Compliance full parity | Text snippet and keyword not named on roadmap |
| Open the merchant's website | findings_grid_openweb, findings_grid_evidence_openweb | 571 | Not stated | | Unverified |
| Network view | merchantview_general_network | 471 | Connected sites (Q3) | Graph enhancements, Merchant Map | None |
| Bulk status change | findings_grid_status_bulk_confirm | 331 | Yes | | None |
| Submit a dispute | findings_grid_dispute_submit | 226 | Yes, including bulk | Finding disputes | Internal ETA 11 Nov has passed |
| Generate a report | create_report_modal_generate, findings_grid_url_report_generate | 157 | URL-level, risk summary and MMP reports (Q3) | Report Center, finding summary report | None |
| Executive dashboard | ExecDashboard_Tab | 78 | No | None | Not on roadmap |
| Download files | files_download | 62 | Not stated | Report Center | Unverified |
| Add merchants in bulk | add_merchant_bulk_confirm | 38 | Bulk add (Q3) | Add Merchant wizard, existing merchant management | None |
| Remove merchants in bulk | remove_merchant_bulk_confirm | 34 | Not stated | Existing merchant management, coverage not confirmed | Unverified |
| Assign a finding | findings_grid_assignee_dropdown_open | 30 | Per merchant | Bulk analyst assignment | None, low use |
| Rules Customizer | rules_customizer_clicked | 5 | Category risk per portfolio | Create your own categories | None, low use |

## Gaps

1. Text snippet and keyword evidence: 2,721 evidence reviews. No roadmap item names it.
2. Executive dashboard: not in Atlas and not on the Q3 or Q4 plan.
3. Not confirmed in local files: site-row expand, merchant search, portfolio switch, open website, file download, bulk remove.
4. Delivery risk: the finding change log and disputes are Q3 spillover. The disputes ETA has passed.

Adyen's own asks not on the Q4 plan are in outputs/adyen-atlas/adyen-asks-mv-atlas-list.md.
