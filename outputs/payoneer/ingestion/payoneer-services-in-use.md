# Payoneer services in use

Payoneer uses MV scans, Ecosystem, analyst services (RIS and Proactive), and one custom service. Back to [[payoneer-account-overview]]; portfolios in [[payoneer-setup-and-portfolios]].

| Service | What it does for Payoneer | Tag and source |
|---|---|---|
| MV scans | Signup, Onboarding, Quick Insights, Monitoring over API with callbacks | [documented] IR refs 7, 8 |
| Risk Insight Services (RIS) | Analyst-written evidence reports on high-risk merchants | [documented] CS |
| RIS for Payoneer Checkout | Daily analyst workflow on top of MV findings for the DS and DTC portfolios. Adds Similarweb traffic, hosting-country check against Payoneer's restricted list, Google tag (BuiltWith) check, ComplyAdvantage adverse media, pricing-pattern check, and a "RIS Report Ready" email | [documented] IR ref 5 |
| Proactive | Analyst-driven proactive violation service with its own category coverage list, tracked on monday.com. Nov 2025: testing delivery of hits by email | [documented] IR ref 11; [verbal] IR ref 12 |
| Ecosystem (connected-URL graph) | Grew from 200K to 800K URLs in Jan 2024 after a data injection; findings rose with it. Dec 2026: Payoneer may not understand how Graph works and may use its outcomes wrongly | [verbal] IR ref 9; [verbal] SN |
| Transaction Pattern Anomaly (custom, 2019) | Monthly transaction CSVs from Payoneer matched against site catalogs to flag likely transaction laundering | [documented] IR ref 10 |

## Legacy G2 products
Payoneer also holds PMM (40k URLs, 5 custom TOS buckets, expires 30 Apr 2027) and GO, Global Onboarding (1,200 reports per year) on the G2RS platform. [documented] QD. Terms in [[payoneer-contracts-and-arr]]; product definitions in [[payoneer-products-glossary]].

## Contracted services (ARR slide)
Core: HUMINT (RIS) and MerchantView. Checkout: RIS (up to 4,500 URLs), Transaction Laundering, MerchantView (minimum 5,000 URLs). No Proactive or Ecosystem line appears. [documented] CT. Terms, expiry and ARR in [[payoneer-contracts-and-arr]]; naming questions in [[payoneer-open-gaps-and-conflicts]] items 8 and 9.

## Feature asks from the 2018 integration work
- MCC mismatch detection.
- Reverse WebID: does the URL match the declared merchant.
- Test transactions, for critical and high-risk merchants only.
- Source: [documented] IR ref 7. These map to current add-on names (MCC, WebID) in [[payoneer-pain-points]] (upsell gap). [hunch]

## Two platforms for core
Core Payoneer uses both G2 (PMM, GO) and EverC (MV, HUMINT); Checkout uses EverC only. Capability comparison and overlap risk: [[payoneer-g2-vs-everc-capabilities]].

## Possible next phase
A Mar 2025 product page, marked outdated, uses Payoneer as the model for a modular API-only real-time onboarding flow. First services: availability, MCC, MLRC classification. Later: graph, WebID, entity extraction. Purpose: risk underwriting and A/B-tested signup funnels. [documented] IR ref 13. Treat as a proposal, not a commitment. Blocker named in Dec 2026: Payoneer asks for sub-second response before EverC joins onboarding, and sends only up to about 15% of signups today. [verbal] SN ([[payoneer-core-business-and-classification]])

## Automation in scope
A Feb 2026 Confluence page scopes automating the Checkout RIS workflow. [documented] IR ref 5. Status of that work: Unknown.
