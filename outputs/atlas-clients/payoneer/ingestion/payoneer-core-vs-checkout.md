# Payoneer core vs Payoneer Checkout

Core Payoneer pays out marketplace sellers, freelancers and B2B; Checkout lets merchants accept card payments on their own webstores. In house they are two accounts on one MV server with different portfolios, scan flows and services. Back to [[payoneer-account-overview]].

Source files: `VC` = [2026-11-26-payoneer-vs-checkout-research-summary](../source/2026-11-26-payoneer-vs-checkout-research-summary.md); `IR` and `CS` as in the overview. [industry] = public press.

## Business difference
- Core: cross-border payouts. Sellers, freelancers and B2B get paid into a Payoneer account. [documented] VC
- Core, refined: a balance account with pay-ins (bank transfer, card, freelance platforms) and pay-outs. MV screens account holders for card pay-in eligibility, with Payoneer as Merchant of Record. Account holders are businesses, often with no real website. [verbal] SN, see [[payoneer-core-business-and-classification]]
- Checkout: card acceptance (acquiring) for direct-to-consumer webstores, launched May 2022 on top of the marketplace and B2B base. [industry] VC refs 1-3
- Checkout accepts Visa, Mastercard and PayPal in 120+ currencies, with chargebacks and refunds; on Stripe infrastructure in some markets. [industry] VC refs 4, 5
- Risk consequence: Checkout merchants process cards, so card-scheme rules (BRAM/GBPP, MMP) apply directly. Their merchants are webstores, often Shopify, often drop-shippers. [hunch] VC (summary's inference, no cited source)

## In-house comparison
| | Core | Checkout | Tag and source |
|---|---|---|---|
| MV portfolios | Neer, Neer Social | Neer Checkout DS (drop-shippers), Neer Checkout DTC | [verbal] VC refs 6, 7 |
| Scan flow | API-integrated Signup, Onboarding, Monitoring with callbacks, since about 2017-18 | Regular Quick Insights (QI) scans, no unique requirements | [documented] VC ref 8; [verbal] VC ref 7 |
| Analyst services | Proactive | RIS adds signals to QI scans, monitoring carries them forward; daily workflow (traffic, hosting country, adverse media, pricing) | [documented] VC refs 9, 11; [verbal] VC ref 10 |
| Config | Monthly monitoring cycles (no source cited) | Critical findings auto-released within the hour (2024 config) | [hunch] VC; [verbal] VC ref 12 |
| Classification model | Line of Business verification with Payoneer's own codes, not MCC [verbal] SN | MCC (card-scheme rules apply) | see [[payoneer-core-business-and-classification]] |
| Typical issues | Ecosystem growth drives findings volume; social profiles submitted as URLs; misses on unreported sites [verbal] SN | Shopify URL-pair false-positive redirects; MCC false positives | [verbal] VC refs 13, 14, 15 |

## Relationship
- CS manages Checkout as its own customer, with its own communications and QBRs. [verbal] VC ref 16
- Parent-entity GM attended the Feb 2026 Checkout QBR. [verbal] VC ref 17
- Same MV schema and server: a Jan 2026 Checkout bug was logged under "Schema: Payoneer". [verbal] VC ref 18
- Contract and billing split: Unknown. See [[payoneer-open-gaps-and-conflicts]].

Related: [[payoneer-setup-and-portfolios]], [[payoneer-services-in-use]], [[payoneer-pain-points]].
