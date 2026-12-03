# Payoneer setup and portfolios

Payoneer has its own MV tenant with several portfolios (called "banks" in MV). Checkout is a separate relationship on top of the same tenant. Back to [[payoneer-account-overview]].

## Tenant
- Own MV server and database (`payoneer.evercompliant.com`, `mv-payoneer`), separate from the shared US and EU environments. [verbal] IR refs 1, 2
- Consequence: incidents on this database affect only Payoneer. See [[payoneer-pain-points]]. [hunch]

## Portfolios
| Portfolio | Role | Tag and source |
|---|---|---|
| Neer | Core Payoneer merchant base | [verbal] IR ref 3 |
| Neer Social | Core Payoneer merchant base | [verbal] IR ref 3 |
| Neer Checkout DTC | Payoneer Checkout (direct-to-consumer) | [verbal] IR ref 4 |
| Drop-shipper (DS) account | Payoneer Checkout (drop-shippers) | [documented] IR ref 5 |

Checkout is managed as its own customer relationship with its own QBRs. [verbal] IR ref 6

Update: the DS portfolio is named "Neer Checkout DS". Core (Neer, Neer Social) uses the API Signup/Onboarding/Monitoring flow; Checkout uses regular QI scans. Details in [[payoneer-core-vs-checkout]]. [verbal] VC refs 6, 7

## Integration flow (2018 design)
1. Payoneer sends registration data, application-form data, and declared URLs via API. [documented] IR ref 7
2. EverC returns per-URL risk by callback. [documented] IR ref 7
3. For monitoring, callbacks fire only when a result changes. [documented] IR ref 7
4. Scan types in use: Signup, Onboarding, Quick Insights, Monitoring. [documented] IR refs 7, 8

Related: [[payoneer-services-in-use]].
