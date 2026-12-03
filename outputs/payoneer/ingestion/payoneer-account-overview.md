# Payoneer account overview

Payoneer is a cross-border payments platform and one of the longest-standing EverC clients. It runs its own dedicated MerchantView instance and also registers for analyst services. Start here, then follow the links.

Tags: [documented] = Confluence, Jira or the published case study. [verbal] = Slack thread. [hunch] = our inference. Source files: `CS` = [2026-11-26-everc-payoneer-case-study](../source/2026-11-26-everc-payoneer-case-study.md), `IR` = [2026-11-26-payoneer-internal-research-summary](../source/2026-11-26-payoneer-internal-research-summary.md), `SN` = [2026-12-02-core-payoneer-business-slack-notes](../source/2026-12-02-core-payoneer-business-slack-notes.md).

## Snapshot
| Item | Value | Tag and source |
|---|---|---|
| Client since | 2016 | [documented] CS (vendor-authored; see [[payoneer-open-gaps-and-conflicts]]) |
| Merchant base | 220K merchants | [documented] CS (vendor-authored, date not stated) |
| Products | MerchantView and Risk Insight Services (RIS) | [documented] CS; IR confirms MV, RIS and Proactive |
| Tenant | Dedicated MV server and database, separate from shared US/EU | [verbal] IR refs 1, 2 |
| Client contact quoted | Compliance Administration Officer | [documented] CS |
| Checkout relationship | Separate account with its own QBRs; parent-entity GM attended Feb 2026 QBR | [verbal] IR ref 6 |
| CSM | Juan Jose Jovel Ramos (Senior Customer Success Manager); holds a bi-weekly call with Checkout | [verbal] IR; [documented] CC |
| Status | Tier 1, marked "At Risk" (dissatisfaction with PMM; Checkout validating services against the market) | [documented] QD, see [[payoneer-at-risk-and-qbr-plan]] |
| Expiries | Core MerchantView 1 Jan 2027; PMM 30 Apr 2027; Checkout RIS and Transaction Laundering 1 Jun 2027 (90-day notice to be verified); core RIS (HUMINT) 1 Jun 2028 | [verbal] CC; [documented] QD, CT |
| Group ACV | $932K: core EverC $677K, G2RS $206K, Checkout $49K (the three add up to $932K) | [documented] QD, see [[payoneer-contracts-and-arr]] |
| G2 products | PMM (Persistent Merchant Monitoring) and Global Onboarding (G2RS platform); see [[payoneer-products-glossary]] | [documented] QD; [industry] PG |

## Watch now (Nov 2026)
Payoneer is marked "At Risk" internally. Core MerchantView expires 1 Jan 2027, PMM 30 Apr 2027. Checkout plans a multi-vendor RFI at the end of November 2026, and its contracts expire 1 Jun 2027. See [[payoneer-at-risk-and-qbr-plan]]. The December QBR is split into an Atlas product session and a compliance session. See [[payoneer-checkout-rfi-and-renewal]] and [[payoneer-client-needs-and-asks]]. [verbal] CC (CSM email)

## What Payoneer needs from EverC
- Find and remove high-risk merchants at onboarding and on an ongoing basis. [documented] CS
- Scan for the violations in Payoneer's own acceptable use practices (AUP): Forex/binary options, pharmaceuticals, IP infringement, marijuana, and more. [documented] CS
- Meet regulator and card-scheme requirements. [documented] CS
- Detail: [[payoneer-goals-and-history]].

## Two accounts
Core Payoneer (payouts) and Payoneer Checkout (card acceptance, launched May 2022) run as two accounts on one MV server. See [[payoneer-core-vs-checkout]]. [documented] VC

Core in more detail: account holders are businesses, screened for card pay-in eligibility with Payoneer as Merchant of Record; Payoneer uses Line of Business codes, not MCC. See [[payoneer-core-business-and-classification]]. [verbal] SN

## Pages
- [[payoneer-g2-vs-everc-capabilities]] - what G2 and EverC each cover for Payoneer, overlap, Checkout's missing history signals.
- [[payoneer-products-glossary]] - what PMM, GO, MV, RIS, HUMINT and Transaction Laundering are.
- [[payoneer-at-risk-and-qbr-plan]] - "At Risk" status, December QBR objectives.
- [[payoneer-contracts-and-arr]] - products, ARR and expiry dates across G2RS, core EverC and Checkout.
- [[payoneer-checkout-rfi-and-renewal]] - RFI, renewal, December QBR.
- [[payoneer-client-needs-and-asks]] - IP infringement, image scanning, orchestration, AI agents.
- [[payoneer-core-vs-checkout]] - business and in-house differences between the two accounts.
- [[payoneer-core-business-and-classification]] - core business model, where MV fits, classification problems on both sides.
- [[payoneer-setup-and-portfolios]] - tenant, portfolios, integration flow.
- [[payoneer-services-in-use]] - MV scans, Ecosystem, RIS, Proactive, custom Transaction Pattern Anomaly.
- [[payoneer-goals-and-history]] - stated goals, results claimed, timeline.
- [[payoneer-pain-points]] - incidents, data-quality bugs, upsell gap.
- [[payoneer-open-gaps-and-conflicts]] - what is unknown and where sources disagree.
