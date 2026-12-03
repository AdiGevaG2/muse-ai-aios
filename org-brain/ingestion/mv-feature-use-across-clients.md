# MerchantView feature use across clients (Apr-Jun 2026)

One workbook compares how 55 MerchantView billing customers use the product: which services each has, how many URLs are scanned, and how often each workflow action fires. Use it to place one client against the rest. Source: [2026-11-29-mv-clients-and-usage.xlsx](../source/2026-11-29-mv-clients-and-usage.xlsx).

## What the workbook holds
- **Scan volume:** URLs scanned per account in June 2026, 229 account rows. [documented] source sheet "mv fact_mhs", scan month 2026-06 only.
- **Services per client:** a tick per client for Monitoring, WebID, Signup, Quick Insights, MCC, front site detection and Graph. [documented] source sheet "Data".
- **Action counts per client:** event counts for 1 April to 30 June 2026 from Mixpanel: snooze, notes, disputes, assignee, add and remove merchants, reports, diagnostic file, evidence open-web, pause monitoring. [documented] sheets "Data", "Snooze" to "Pause monitoring".
- Events only exist for instrumented screens. A zero is not proof of no use. [hunch] same limit as [[payoneer-mv-usage]] in the Payoneer wiki.

## How clients split (events, 1 Apr to 30 Jun 2026)
| Action | Clients with any | Total events |
|---|---|---|
| Add a merchant, one at a time | 42 | 4,035 |
| Open website from finding evidence | 35 | 4,084 |
| Note on a finding | 29 | 22,069 |
| Assignee set | 25 | 2,183 |
| Finding-level report | 24 | 260 |
| Dispute | 16 | 131 |
| URL-level report | 16 | 197 |
| Snooze | 10 | 2,678 |
| Pause monitoring from a finding | 3 | 1,245 |
[documented] sheet "Data", totals computed from its rows.

- Note-writing is the common review workflow (29 of 55 clients). Snooze, dispute and pause-monitoring are used by few clients. [documented]
- One-at-a-time merchant add is the most widespread action; 28 clients also add in bulk (798 events). [documented]
- Pause monitoring from a finding is concentrated: STMP (Servired) 1,058 and Akbank 174 of 1,245. [documented]

## Payoneer in this picture
- **Services ticked:** Monitoring, Signup, Graph. Not ticked: WebID, Quick Insights, MCC, front site detection. [documented] sheet "Data" row Payoneer Inc.
- **Scale:** 278,527 URLs scanned in June 2026 across Neer (163,312), Neer Social (113,002), Neer Checkout DTC (1,667) and Neer Checkout DS (546). [documented] sheet "mv fact_mhs".
- **Add a merchant, one at a time:** 459 events, second of 42 clients after C.A.L Visa (1,764). Bulk removal: 13, fourth of 22. [documented]
- **Reports:** URL-level 20 (fourth of 16 clients), finding-level 10, merchant-level 1. [documented]
- **Review workflow:** no notes on a finding (the finding-log count that 29 clients use), no snooze, no dispute. Assignee 3, merchant note 1. [documented]
- **Diagnostic file:** 13. [documented]
- Reading: Payoneer's use centres on keeping the merchant list current and pulling URL reports, not on case handling in the product. [hunch] Matches the Nov 2026 Mixpanel pull in [[payoneer-mv-usage]].

## Conflicts and gaps
- Payoneer's WebID: not ticked here. The Payoneer wiki lists WebID as one of the add-ons Customer Success doubted Payoneer was sold on ([[payoneer-pain-points]]). Whether the tick means contracted or enabled is not stated in the workbook. [hunch]
- The workbook does not say which Mixpanel filter excluded G2 staff. Counts may include internal users. Unknown.
- Event counts cover one quarter, scan counts one month. Rates per URL are not computed.

Links: [[g2rs-merchant-risk-products]] · [[payoneer-mv-usage]] · [[payoneer-services-in-use]]
