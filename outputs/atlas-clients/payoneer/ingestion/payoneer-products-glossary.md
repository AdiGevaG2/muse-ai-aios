# Payoneer products glossary

What each product on Payoneer's contracts is, by platform. Back to [[payoneer-account-overview]]; contract terms in [[payoneer-contracts-and-arr]].

Source key: `PG` = [2026-11-26-payoneer-products-glossary-research-summary](../source/2026-11-26-payoneer-products-glossary-research-summary.md) (a secondhand research summary). `QD` = [QBR prep deck](../source/2026-11-26-payoneer-q4-qbr-internal-prep-deck.md). [industry] = public press release.

## G2RS platform (legacy G2 products)
| Product | What it is | Payoneer's contract | Tag and source |
|---|---|---|---|
| PMM, Persistent Merchant Monitoring | Ongoing monitoring of a client's merchant portfolio. Rescans merchants over time to catch content violations and risk changes after approval | 40k URLs, 5 custom TOS buckets, expires 30 Apr 2027 | [industry] PG ref 1; [documented] QD |
| GO, Global Onboarding | AI-driven merchant underwriting and onboarding, via UI and API. Scoring draws on Merchant Map, watchlists and sanctions, consumer ratings, adverse media, content-compliance and operational-risk insights | 1,200 reports per year | [industry] PG ref 1; [documented] QD |
| GO Automated / GO Analyst | The two GO modes: results in under 10 minutes, or within 24 hours | Which mode Payoneer uses: Unknown | [documented] PG ref 2 |

## EverC platform (legacy EverC products)
| Product | What it is | Payoneer's contract | Tag and source |
|---|---|---|---|
| MerchantView (MV) | Merchant risk platform. Signup, onboarding/Quick Insights (QI) and monitoring scans through AI web crawling and ecosystem (connected-site) analysis | Core: expires 1 Jan 2027. Checkout: minimum 5,000 URLs | [documented] PG refs 3, 4; QD |
| RIS, Risk Insight Services | EverC's human analysts, who investigate and add findings on top of the automated scans | Checkout: up to 4,500 URLs, expires 1 Jun 2027 | [documented] PG; QD |
| HUMINT (RIS) | Human intelligence: analyst-driven investigation. This is the contract name for core Payoneer's RIS | Core: expires 1 Jun 2028 | [documented] QD |
| Transaction Laundering | Detection of transaction laundering. Described only as a G2RS monitoring product elsewhere | Checkout: expires 1 Jun 2027 | [industry] PG ref 1; [documented] QD |

## Reading HUMINT as Proactive
The summary says HUMINT (RIS) for core "most likely" means the Payoneer Proactive service, which has its own violation-category list and a Nov 2025 test of email delivery. The summary itself calls this its inference. [hunch] PG refs 5, 6. The contract slide has a HUMINT (RIS) line and no Proactive line, which fits but does not prove it ([[payoneer-open-gaps-and-conflicts]] item 9). See [[payoneer-services-in-use]].

## Gaps
- When Payoneer started on PMM and GO, and what it uses them for. No internal page found. PG
- Whether Payoneer uses GO Automated, GO Analyst or both: Unknown.
- Merchant Map: GO draws on it; whether Payoneer has Merchant Map directly: Unknown.
