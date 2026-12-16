# Adyen portfolio and organization usage baseline

Pulled 2026-12-06. Sources: Looker REST API (models `mv`, `mixpanel`), Mixpanel project 3482888 (Unified Platform Production). Read only.

## 1. Atlas merchant risk (Mixpanel, org "Adyen Internal")

Merchant risk and SmartScan are reported separately. G2RS staff are not split out (Unknown: email domain not queried).

| Figure | Value | Query and window |
|---|---|---|
| Page views | 981 | `page_view` total, `org_display_name` = Adyen Internal, 2026-06-06 to 2026-12-06 |
| Users with a page view | 17 | same, unique users |
| Page views, last 90 days | 472 | same filter, 2026-09-07 to 2026-12-06 |
| Users with a page view, last 90 days | 11 | same |
| Logins | 119 | `unified_login` total, 2026-09-07 to 2026-12-06 |
| Status change applied (single/bulk) | 806 events | same window. Counts events, not findings or merchants. |
| All events | 20,507 events, 11 users | `$all_events`, 2026-09-07 to 2026-12-06 (Mixpanel caps all-event queries at 93 days) |

## 2. SmartScan (Mixpanel, page views, 2026-06-06 to 2026-12-06)

| Organization | Page views | Users |
|---|---|---|
| Adyen - Smart Scan | 1,178 | 27 |
| Adyen - Smart Scan Pilot | 59 | 9 |
| Adyen - Smart Scan Pilot Internal | 33 | 7 |
| Adyen Action Monitoring Test | 12 | 4 |

## 3. Merchants per portfolio (Looker `mv` / `merchant`, current snapshot)

Filter: billing name like "Adyen". The "Sonar ..." names are MerchantView accounts. Whether they match Atlas portfolios is an inference.

| Portfolio | bank_status | Monitoring | Deleted | Other |
|---|---|---|---|---|
| Sonar - Advanced | 3 | 132,218 | 143,347 | none |
| Sonar Manage | 3 | 8,384 | 5,612 | none |
| Sonar Acquiring | 3 | 6,658 | 6,056 | 3 pending |
| Sonar AO - Acquiring | 3 | 4,291 | 1,522 | none |
| Sonar PayFac | 3 | 777 | 8,130 | 249 portfolio not monitored |
| Sonar Investigation | 3 | 94 | 9 | none |
| Sonar AO - Platforms | 3 | none | none | 5 portfolio not monitored |
| Sonar Entity | 4 | 5,327 | 6,769 | 1 pending |
| Sonar non-Acquiring | 4 | 420 | 349 | 7 pending |
| Sonar Lead Evaluation | 4 | none | 998 | 11 pending |

Accounts with bank_status 3 are enabled; accounts with 4 are not. Meaning of the codes: Unknown.

## 4. Rules (Looker `mixpanel` / `rules_customizer`, MerchantView, 2026-06-06 to 2026-12-06)

- 15 rule-customizer events: Sonar Acquiring 9, Sonar - Advanced 5, Sonar AO - Acquiring 1.
- No rule created, deleted, disabled or enabled in the window.
- Active rules per portfolio: 4 to 6, disabled: 0. Taken from event snapshots, so an upper bound.

## Could not be pulled

- Atlas usage per portfolio: `portfolio_name` and `portfolio_id` are empty on all Adyen events in Mixpanel.
- Portfolio types, organization settings, risk appetite: no such field in the Looker `mv`, `mixpanel` or `core` explores, and no Mixpanel event or property.
- Atlas rules: not tracked in project 3482888. Source of rule configuration needs to be named by the analytics owner.
- Meaning of bank_status 3 and 4.
