# Payoneer MerchantView usage

Window: 2026-05-26 to 2026-11-26. Pulled 2026-11-26.
Payoneer is the customer "Payoneer Inc" in Mixpanel and the bank group "Neer" in Looker. Both hold the same four accounts: Neer, Neer Checkout DS, Neer Checkout DTC, Neer Social.

## Sources

| Source | Where | Filter |
|---|---|---|
| Mixpanel | MerchantView Production (project 2040581) | Customer = Payoneer Inc. Customer-only (Is Customer = true) unless stated. |
| Looker | Model `mv`, read through the REST API | Bank group Neer, test account NeerTest excluded |

## Users and logins (Mixpanel, MV_login)

| Measure | Customer-only | Including internal users |
|---|---|---|
| Unique users | 61 | 96 |
| Logins | 3,374 | 6,504 |

Internal users are G2 staff signed in to the Payoneer account: 35 users and 3,130 logins (derived by subtraction). They count as usage and are broken out here.

Unique users per account, including internal users: Neer 71, Neer Checkout DTC 49, Neer Checkout DS 39, Neer Social 34. A user can appear in more than one account, so these do not add to 96.

Monthly, customer-only:

| Month | Unique users | Logins |
|---|---|---|
| May (from the 26th) | 16 | 117 |
| Jun | 39 | 532 |
| Jul | 37 | 565 |
| Aug | 31 | 505 |
| Sep | 32 | 520 |
| Oct | 29 | 513 |
| Nov (to the 26th) | 31 | 622 |

## Feature use (Mixpanel, customer-only, total events)

Total events in the window: 50,091. Counts are summed over three windows (05-26 to 07-25, 07-26 to 09-24, 09-25 to 11-26) because Mixpanel caps all-event queries at 93 days.

**Heavy**
- Findings section opened: 3,136. Findings tab: 1,428.
- Domains expanded in the findings grid: 3,897. Merchant opened from a finding: 1,175.
- Evidence reviewed: 1,096. Evidence viewer navigation: 677.
- URL reports generated: 2,685. Report files viewed: 975. Files downloaded: 1,752.
- Merchant searches in findings: 1,364. In the portfolio list: 236.
- Account switches: 2,378.
- Portfolio section opened: 1,464.
- Single merchant add started: 898. Upload: 796.

**Moderate**
- Finding status dropdown opened: 779. Status applied: 665.
- Scan history views: 808. Website report views: 752.
- Add/remove page visits: 735. Websites added: 126. Websites deleted: 248.
- Report modal opened: 72. Report generated from it: 73.
- Allow-all applied on a merchant's findings: 155.
- Merchant history button: 259. History searches: 201.
- Merchants deboarded: 88 from findings, 45 from the portfolio list.
- Summary page views: 160.
- Assignee dropdown opened: 144. Confirmed: 22. Owner changed for all: 68.

**Low**
- Bulk merchant add started: 10. Confirmed: 7. Bulk removal confirmed: 20.
- Network page views: 69.
- Dispute tab views: 66. Dispute submissions or cancellations: about 11.
- Snooze started: 11.
- Underwriting applies: about 19.
- Executive dashboard tab: 38.
- Finding notes: about 22.
- Risk matrix, rules customizer, user permissions: 3 or fewer.

## Portfolio size (Looker)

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

## Limits

- Mixpanel counts only surfaces that fire events. Use of anything without an event, such as email alerts, is not measured.
- The "filter" event (8,559) is not tied to one feature, so it is left out of the feature groups.
- Neer and Neer Social have three rows per month in the Looker portfolio-growth explore. What splits them is unknown, so the monthly figures are approximate (rows differ by under 1%). May and June were not read.
- The all-time Looker counts may include deboarded merchants. Not confirmed.
- Looker figures were not checked against a second source.
