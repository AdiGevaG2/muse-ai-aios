# Adyen MerchantView Usage Against the Q4 Plan

What Adyen staff do in MerchantView today, compared with the items planned for Adyen by 27 February 2027. Pulled 2026-11-26.

## Headline

1. **12 Adyen users, 1,950 logins in 90 days.** Monthly active users went from 11 in December 2025 to 7–8 in October and November 2026.
2. **Adyen's work is reviewing findings:** 9,217 status changes, 10,044 notes, 12,850 finding logs opened, 2,314 snoozes, 75 disputes in 90 days.
3. **Adyen works across portfolios:** 1,745 portfolio switches by 10 users.
4. **Adyen hardly uses some features:** analyst assignment (14 actions), bulk merchant upload (9), executive dashboard (40), Rules Customizer (1).
5. **320,688 merchant records** under the Adyen account.

## Adyen staff in MerchantView, 90 days

Window 2026-08-28 to 2026-11-25. Filter `Customer = Adyen` and `Email` contains `@adyen.com`.

| Behavior | Events | Users | Mixpanel event |
|---|---|---|---|
| Logins | 1,950 | 12 | `MV_login` |
| Filter findings | 18,712 | 10 | `filter` |
| Open a finding's log | 12,850 | 10 | `findings_grid_finding_log` |
| Expand a domain | 12,277 | 10 | `findings_grid_domain_expand` |
| Add a note to a finding | 10,044 | 8 | `findings_grid_finding_log_note_add` |
| Change a finding's status | 9,217 | 9 | `findings_grid_status_apply` |
| Snooze a finding | 2,314 | 7 | `findings_grid_snooze_submit` |
| Switch portfolio | 1,745 | 10 | `bank_switch` |
| Search for a merchant | 1,524 | 6 | `findings_merchant_search` |
| Review evidence | 1,124 | 8 | `findings_grid_review_evidence` |
| Open the network view | 427 | 7 | `merchantview_general_network` |
| Open a finding's website | 253 | 7 | `findings_grid_openweb` |
| Change statuses in bulk | 151 | 6 | `findings_grid_status_bulk_confirm` |
| Submit a dispute | 75 | 6 | `findings_grid_dispute_submit` |
| Generate a URL report | 46 | 5 | `findings_grid_url_report_generate` |
| Generate a report | 42 | 4 | `create_report_modal_generate` |
| Open the executive dashboard | 40 | 6 | `ExecDashboard_Tab` |
| Assign a finding | 14 | 6 | `findings_grid_assignee_dropdown_open` |
| Remove merchants in bulk | 13 | 1 | `remove_merchant_bulk_confirm` |
| Add merchants in bulk | 9 | 1 | `add_merchant_bulk_confirm` |
| Open Rules Customizer | 1 | 1 | `rules_customizer_clicked` |

## By month

| Month | Users | Logins | Status changes |
|---|---|---|---|
| Dec 2025 | 11 | 795 | 1,419 |
| Jan 2026 | 10 | 890 | 1,973 |
| Feb 2026 | 11 | 927 | 3,940 |
| Mar 2026 | 10 | 703 | 3,475 |
| Apr 2026 | 9 | 524 | 2,655 |
| May 2026 | 9 | 523 | 2,563 |
| Jun 2026 | 9 | 519 | 2,652 |
| Jul 2026 | 9 | 660 | 4,136 |
| Aug 2026 | 9 | 798 | 4,153 |
| Sep 2026 | 9 | 584 | 2,431 |
| Oct 2026 | 7 | 751 | 3,502 |
| Nov 2026 (to 25th) | 8 | 419 | 2,951 |

## Account size, Looker

Merchant records under the Adyen billing account, not deleted, counted once each. Run 2026-11-26.

| Portfolio | Merchants |
|---|---|
| Sonar - Advanced | 266,239 |
| Sonar Manage | 13,582 |
| Sonar Entity | 12,097 |
| Sonar Acquiring | 11,973 |
| Sonar PayFac | 9,156 |
| Sonar AO - Acquiring | 5,748 |
| Sonar Lead Evaluation | 1,009 |
| Sonar non-Acquiring | 776 |
| Sonar Investigation | 103 |
| Sonar AO - Platforms | 5 |
| **Total** | **320,688** |

## Finding types and subtypes, Looker

Findings delivered to the Adyen account, 2026-08-28 to 2026-11-25. A finding appears again in every scan, so "findings" counts records and "URLs" counts distinct websites. H/C means high or critical findings. These are warehouse records before MerchantView's review and display rules, so they do not match what Adyen analysts see in the grid.

### By scan type

| Finding type | Monitoring: findings / URLs | Onboarding: findings / URLs |
|---|---|---|
| Website Section | 1,837,702 / 261,618 | 461,499 / 128,009 |
| Availability | 1,475,192 / 520,692 | 546,142 / 279,738 |
| Connection Type | 869,567 / 326,239 | 194,252 / 122,646 |
| Payment | 350,044 / 141,873 | 105,775 / 65,486 |
| Suspicious Flags | 141,422 / 71,005 | 69,623 / 42,354 |
| Content | 122,636 / 44,149 | 34,300 / 16,736 |
| Security | 48,896 / 19,454 | 12,640 / 7,373 |
| MCC | 33,338 / 6,614 | 6,352 / 1,975 |
| Signals | 31,549 / 11,722 | 6,453 / 3,695 |
| Indication | 8,620 / 3,463 | 1,667 / 1,111 |
| Mobile Application, Policies, Third Party, Reputation, Web ID, Audit, Known Bad, Test Transaction | under 300 each | under 20 each |

### Top subtypes, both scan types

| Type | Subtype | Findings | H/C | URLs |
|---|---|---|---|---|
| Content | Alcohol | 31,434 | 659 | 11,782 |
| Content | Medical spas | 17,080 | 0 | 6,718 |
| Content | Health Beauty Spas | 17,072 | 0 | 7,121 |
| Content | IP Rights Protected | 16,295 | 0 | 6,445 |
| Content | Third Party Payment Service Provider | 11,724 | 10,365 | 5,144 |
| Content | Marketplaces | 11,284 | 9,079 | 5,023 |
| Content | Nutraceuticals | 7,095 | 334 | 2,858 |
| MCC | MCC Type Detected | 18,427 | 0 | 6,989 |
| MCC | 5912 Drug Stores and Pharmacies | 7,297 | 7,297 | 2,818 |
| MCC | 4816 Computer Network Services | 2,814 | 2,814 | 1,084 |
| MCC | 7995 Betting | 1,988 | 1,988 | 792 |
| MCC | 7273 Dating and Escort Services | 1,970 | 1,970 | 728 |
| Indication | Marijuana Indication | 6,994 | 0 | 2,745 |
| Indication | Prescription Drug Indication | 1,390 | 1,390 | 612 |
| Indication | Illegal Substances Indication | 1,252 | 1,252 | 563 |
| Signals | Recurring Billing | 10,442 | 0 | 4,444 |
| Signals | Phone Mismatch | 9,249 | 0 | 3,383 |
| Signals | Email Mismatch | 7,683 | 0 | 2,773 |
| Signals | PO Box | 7,055 | 0 | 2,781 |
| Security | Crawling Block Attempt | 21,750 | 0 | 8,261 |
| Security | Website Not Secure | 18,433 | 0 | 7,037 |
| Suspicious Flags | Insufficient Data | 211,045 | 0 | 95,647 |
| Payment | Payment Page | 404,570 | 0 | 155,998 |
| Payment | Donations | 48,195 | 385 | 22,614 |
| Reputation | Card Brands Notification Record | 8 | 8 | 4 |
| Reputation | Transaction Laundering Denylist | 3 | 3 | 1 |

Which services Adyen has registered for is not in this data. Finding types are not mapped to services here.

## Usage against the Q4 plan

Plan items from [Atlas for Adyen by 27 February 2027](../atlas-for-adyen-by-feb-27.md). Recommendation, not measured data.

### Merchant risk

| Q4 item | Adyen's MerchantView use, 90 days | What the data says |
|---|---|---|
| Client Data Migration (Q4 Must) | 320,688 merchants; all review work | All the items below reach Adyen only after migration. |
| Add Merchant & Finding Comments (Q3, Done) | 10,044 notes by 8 users | Adyen's second most frequent action. Must carry over in migration. |
| Merchant & Finding Activity Log (Q4 Must) | 12,850 finding logs opened by 10 users | Used daily. |
| Finding Dispute and Reassessment (Q3, Q4 Must) | 75 disputes by 6 users | Used regularly, in low volume. |
| Snooze | 2,314 snoozes by 7 users | Not a named board item. Confirm it exists before migration. |
| Bulk analyst assignment (Q4 Must) | 14 assignee actions by 6 users | Adyen hardly uses assignment today. It asked for it in June (#5). |
| Wizard for Add Merchant; Existing Merchant Management (Q4 Must) | 9 bulk adds, 13 bulk removals, 1 user | Adyen onboards about 35K URLs a month (QBR deck), mostly outside the MerchantView UI. |
| Portfolio navigation | 1,745 portfolio switches by 10 users | Core to Adyen's day. |
| Text snippet and keyword evidence (parity gap) | 1,124 evidence reviews by 8 users | Closes only if the CC / UI parity work covers it. |
| Graph and Merchant Map; Front Site Detection (Q4 Must) | 427 network view opens by 7 users | Adyen uses today's network view. |
| Client Rules, Risk Matrix and Decisions (Q4, not Must) | 1 Rules Customizer open | Adyen does not self-serve rules today. |

### SmartScan

| Q4 item | Adyen's MerchantView use |
|---|---|
| Category Severity and Risk in PLRC (Q4 Must) | Not measurable. SmartScan is outside MerchantView. |
| Shareable marketplace view in SmartScan (Q4 Must) | Not measurable. SmartScan is outside MerchantView. |

## Not pulled

- SmartScan usage. SmartScan is not in MerchantView.
- G2RS staff work inside Adyen's MerchantView account. See the [13 Nov baseline](adyen-mv-usage-baseline.md).

## Queries

| Figure | Source | Query |
|---|---|---|
| Events and users by event | Mixpanel, MerchantView Production (project 2040581) | Insights, `$all_events` total and unique, filter `Customer = Adyen` and `Email` contains `@adyen.com`, breakdown `$event_name`, 2026-08-28 to 2026-11-25 |
| Monthly users, logins, status changes | Mixpanel, project 2040581 | Insights, `MV_login` unique and total, `findings_grid_status_apply` total, same filters, by month, 2025-12-01 to 2026-11-25 |
| Finding types and subtypes | Looker REST API, model `mv`, explore `fact_finding` | Fields `scan_type.name`, `category_types.display_name`, `categories.display_name`, `fact_finding.count_findings_wo_test`, `fact_finding.count_hc_findings_wo_test`, `fact_finding.count_urls_wo_test`; filters `billing.name = Adyen`, `fact_finding.delivery_date_date` 2026-08-28 to 2026-11-26; run 2026-11-29 |
| Merchant records | Looker REST API, model `mv`, explore `merchant` | Fields `account.name`, `merchant.count`; filters `billing.name = Adyen`, `merchant.deleted = No`; run 2026-11-26 |
