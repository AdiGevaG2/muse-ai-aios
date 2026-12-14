# Payoneer gaps and conflicts

Known unknowns and source disagreements. Nothing here is resolved. Back to [[payoneer-account-overview]].

## Unknown (no source found)
- Full contract text and per-service pricing. The ARR slide ([[payoneer-contracts-and-arr]]) gives expiry dates and ARR but not terms, notice periods or renewal mechanism. The contracts attached to the CSM email were not provided.
- Renewal: Checkout 1 Jun 2027, core MerchantView 1 Jan 2027, core RIS 1 Jun 2028 per the ARR slide. Notice-period terms, auto-renew, and what happens to core MerchantView on 1 Jan 2027: Unknown.
- RFI content, deadline and competing vendors: Unknown.
- EverC's answer to the client's IP-infringement, image-scanning and decision-orchestration asks ([[payoneer-client-needs-and-asks]]).
- Resolved: Payoneer uses legacy G2RS products, PMM and Global Onboarding. [documented] QD ([[payoneer-contracts-and-arr]]). PMM now reads as Persistent Merchant Monitoring ([[payoneer-products-glossary]]). Still Unknown: what the PMM dissatisfaction is, when Payoneer started on PMM and GO, which GO mode it uses, and whether it has Merchant Map directly.
- Group figure "Total Group Contract Value $1.1M" versus Group ACV $932K: what $1.1M measures.
- Whether core merchants are onboarded and monitored on both G2 and EverC, and which population goes where ([[payoneer-g2-vs-everc-capabilities]]).
- Which optional MV flags (MCC, FSD, ScamAdviser) Payoneer has on.
- Why core monitored merchants fell from about 70.6k (Jul 2026) to 62.5k (Nov 2026): Neer about 39.6k to 34k, Neer Social about 31k to 28.5k. Only 133 were deboarded through the UI, so most left by another route (API, bulk process, or a move to PMM). [hunch] Source: [payoneer-mv-usage](../payoneer-mv-usage.md). The CSM is not available to confirm; kept off client slides.
- No PMM-vs-MV monitoring comparison exists; that section of the capability page is inferred.
- Payoneer's Legacy MV and Atlas migration plan (summary points to the Legacy MV Migration Runbook, not yet read). Migration to Atlas is required eventually, but not in 2027: until then the move is at will. [verbal] PM, 2026-11-26. Exact end date for legacy MV: Unknown.
- Whether the 2018 goals ([[payoneer-goals-and-history]]) still hold. The core doc is 2017-2018.
- Whether Payoneer has a migration plan or timeline to Atlas. Not in either source.
- Whether core and Checkout are on separate contracts or billing. VC (Salesforce or the CSM would confirm)
- Status of the Checkout RIS automation and the Proactive-by-email test.
- Share of core signups sent to EverC: "up to 15%", colleague not certain. [verbal] SN. Base number of signups: Unknown.
- Whether Payoneer now has an owner for EverC's classification and API integration. [verbal] SN says none for a long time.
- Whether core uses WebID or FSD; the Looker flag list ([payoneer-mv-usage](../payoneer-mv-usage.md)) shows no WebID or FSD flag. Payoneer's Line of Business codes and how EverC categories would map to them.

## Conflicts and weak spots
| # | Item | Source A | Source B | Call |
|---|---|---|---|---|
| 1 | Start of relationship | Case study: customer since 2016 [documented] CS | Internal integration notes dated 2017-2018 [documented] IR ref 7 | Not a contradiction (integration can follow signing), but 2016 is vendor-stated. Confirm with account owner. |
| 2 | Scale | Case study: 220K merchants, no date [documented] CS | Ecosystem 800K URLs, Jan 2024 [verbal] IR ref 9 | Different units (merchants vs URLs). Do not compare. Merchant count needs a dated pull. |
| 3 | 3x-5x efficiency | Case study claim [documented] CS | No internal evidence | Marketing claim. Do not cite as a measured result. |
| 4 | Product naming | Case study: "Risk Insight Services" [documented] CS | Internal: "RIS / Proactive" as separate analyst services [documented] IR | Likely RIS is the umbrella; Proactive may be a part. [hunch] Confirm. |

| 5 | Who gets RIS | Case study: RIS delivered to Payoneer generally [documented] CS | Checkout summary: RIS on Checkout QI scans, Proactive for core [documented] VC refs 9, 11 | Case study likely covers both or predates the split. [hunch] Confirm which portfolios receive RIS. |
| 6 | Scan types per account | Earlier summary: QI is one of Payoneer's scan types, with an Oct 2025 QI SLA breach [verbal] IR ref 8 | Checkout summary: core uses Signup/Onboarding/Monitoring; QI is the Checkout flow [verbal] VC ref 7 | The Oct 2025 QI breach was probably Checkout. [hunch] Confirm. |
| 7 | Auto-hold rules | 2018 goal: critical finding stops payments [documented] IR ref 7 | Checkout 2024 config: critical findings auto-released within the hour [verbal] VC ref 12 | Different accounts and years, not a contradiction. Current core and Checkout rules: Unknown. |

Also uncited: "core runs monthly monitoring cycles" and the card-scheme and Shopify/drop-shipper risk framing in [[payoneer-core-vs-checkout]] are the summary's own statements.

| 8 | Transaction Laundering | Wiki: Transaction Pattern Anomaly was a 2019 custom service for core [documented] IR ref 10 | Contract slide: Transaction Laundering, $27K, on the Checkout account [documented] CT | Same service or not: Unknown. Supporting evidence that Checkout runs EverC transaction laundering detection inside MerchantView: Looker flag TL_UM_COUPLING active on Checkout DS (Feb 2024) and DTC (Apr 2024), and Checkout's risk matrix sets "Transaction Laundering Denylist" (High) and test-transaction findings ([payoneer-mv-usage](../payoneer-mv-usage.md), [risk matrix](../payoneer-mv-risk-matrix.csv)). EverC's own TL Detection product page (Confluence PROD 4031907441) defines UM as undisclosed merchant. [hunch] on flag meaning. The prep deck's overview diagram omits it. |
| 9 | Core analyst service | Earlier pages: core has Proactive, Checkout has RIS [documented] VC refs 9, 11 | Contract slide: core has HUMINT (RIS), $280K, to Jun 2028; no Proactive line [documented] CT | RIS is on both accounts under the contracts. Whether HUMINT and Proactive are the same service or Proactive is bundled: Unknown. A later research summary calls HUMINT "most likely" Proactive but labels that its own inference [hunch] ([[payoneer-products-glossary]]). |
| 10 | Renewal date | CSM email: renewal June 2027 [verbal] CC | Contract slide: Checkout June 2027, but core MerchantView 1 Jan 2027 and core RIS 1 Jun 2028 [documented] CT | Not a contradiction: June 2027 is the Checkout date only. Core MerchantView renews first. |
| 11 | ARR currency and typo | Slide totals in € [documented] CT | Slide lines in $; MerchantView shown as "$397" [documented] CT | Treat as $397K. The three totals (677 + 206 + 49) add to the deck's $932K group ACV, which supports $397K and equal € and $. [hunch] Confirm with the deck owner. |
| 12 | G2RS ARR | Deck total "$206,256K" [documented] QD | Lines: $100K + $2,400 + $4,560 = $106,960; $7,104 x 12 = $85,248 [documented] QD | Does not reconcile. The $932K group ACV only works with $206,256, so the lines are probably incomplete or mixed units. Confirm. |
| 13 | Group value | Group ACV $932K [documented] QD slide 3 | Total Group Contract Value $1.1M [documented] QD slide 5 | Different measures on the same deck. Which one to quote externally: Unknown. |
| 14 | Dates of the QBR | CSM email: internal prep "next week", QBR in December [documented] CC | Deck: 2 Dec 2026 session titled "Internal Preparation" [documented] QD | Unclear whether 2 Dec is the prep or the client QBR. Confirm. |
| 17 | QBR date | Deck: 2 Dec session titled "Internal Preparation" (conflict 14) [documented] QD | Transcript: 2 Dec was the client QBR with Payoneer attendees [verbal] QT | Conflict 14 resolved: 2 Dec was the client QBR. |
| 15 | What core is | Core = cross-border payouts [documented] VC; case study: 220K merchants [documented] CS | Core = balance with pay-ins and pay-outs; MV screens account holders (businesses, not merchants) for card pay-in eligibility [verbal] SN | Refinement, not a contradiction. "Merchant" counts for core are account holders. Prefer SN framing for core. ([[payoneer-core-business-and-classification]]) |
| 16 | Unreported sites | 2024: Payoneer complained about growth in critical and high unreported findings [verbal] IR ref 9 | Dec 2026: many account holders process illegal activity through unreported sites and EverC misses it [verbal] SN | Both can hold: too many irrelevant hits and misses on real ones. Which one Payoneer feels most today: Unknown. Confirm before using in the QBR. |

## Source quality
- Case study is vendor marketing with a client quote; read it as positioning.
- The internal summary is secondhand. The Confluence and Slack pages it cites were not re-read during this ingest. Read the primary page before quoting a detail.

## Next steps the research suggested
Salesforce (contract, renewal), the monday.com Proactive board, private Slack channels (needs PM approval), and the CSM.
