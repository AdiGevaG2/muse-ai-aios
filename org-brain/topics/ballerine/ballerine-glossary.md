# Ballerine glossary: what they teach about card scheme rules

Ballerine publishes a 69-term merchant risk glossary that explains Mastercard and Visa programs in its own words. Useful to see how a competitor frames acquirer obligations; not a source for scheme rules.

Sources: [part 1](source/2026-12-20-ballerine-glossary.md), [part 2](source/2026-12-20-ballerine-glossary-part2.md). 46 of 69 terms read. All [documented] as Ballerine's claims, unverified. For scheme rules use [mastercard-bram-and-mmp](../../ingestion/mastercard-bram-and-mmp.md), which comes from G2RS academy material.

## How they frame it
- [documented] "MMP is the mandate. MMSP is the fulfillment mechanism": the acquirer must monitor; only a Mastercard-approved provider counts. Same split as in [mastercard-bram-and-mmp](../../ingestion/mastercard-bram-and-mmp.md); they sell their own site as that mechanism ([ballerine-overview](ballerine-overview.md)).
- [documented] Four obligations repeated across pages: scan before first transaction, continuous monitoring (BRAM, laundering, MCC mismatch, gated content), fix within 15 calendar days, keep an audit trail. The 15 days matches our page.
- [documented] Chargeback programs are explained in depth (ACMP, ECM, HECM, EFM, GMAP from 1 April 2027, VAMP) and tied to "reduce scheme fines by up to 75%". [inference] The sales hook is fines avoided; the manager's pain "fines land on the acquirer".
- [documented] MATCH is explained as a pre-onboarding check with 14 reason codes and a five-year listing; a hit is a flag for investigation, not an automatic decline.
- [documented] Analyst-relevant: transaction laundering is found by layering web monitoring, checkout analysis, content screening and entity or UBO linkage, then a case. Links to [transaction-laundering](../../ingestion/transaction-laundering.md).

## Conflicts with our brain
- [documented] Pre-transaction scan scope: our page says merchants onboarding on or after 1 Jan 2026; Ballerine's MMP page says every merchant, its MMSP and GMAP pages say on or after 1 Jan 2026. Our page agrees with the latter.
- [documented] Fine relief 75% (home, scheme-program pages) vs 70% (monitoring and acquiring pages). Unresolved ([ballerine-overview](ballerine-overview.md)).

## Practice terms
[documented] Non-scheme terms (KYC, CDD, sanctions, PEP, adverse media, monitoring, risk scoring, risk appetite, reserves, portfolio) describe market-standard practice; the useful points are folded into [what-good-looks-like](what-good-looks-like.md). Their figures vary page to page (review cadence, chargeback triggers, volume-spike triggers), so only the practice is used.

## Why not to trust the glossary
- [inference] It contradicts itself: MMP dated "updated" vs "introduced" on 1 Jan 2026; VAMP 1 Apr 2025 vs placed in 2026; VIRP both merged into VAMP and separate; chargeback threshold "or" vs "and"; BRAM fines two ranges; MCC 7841 and 5993 mislabelled; a likely unit error in GMAP thresholds. Full list in the raw capture.
- [inference] Treat as marketing content written to win search traffic. Do not quote thresholds, fines or dates from it.
