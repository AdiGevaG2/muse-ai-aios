# Payoneer: G2 vs EverC capabilities

Core Payoneer uses both platforms, and each has strengths the other lacks. G2 brings merchant history and decisioning; EverC brings live site and ecosystem analysis, identity matching, evidence workflow and analysts. Checkout is EverC only. Back to [[payoneer-account-overview]].

Source: `GE` = [2026-11-26-g2-vs-everc-capability-research-summary](../source/2026-11-26-g2-vs-everc-capability-research-summary.md). The onboarding table comes from an internal Confluence comparison page, relayed by the summary: [documented], secondhand. The monitoring section is the summary's own inference: [hunch]. Product definitions: [[payoneer-products-glossary]].

## Onboarding: Global Onboarding (G2) vs MerchantView Quick Insights (EverC) [documented] GE ref 1
| Capability | G2 Global Onboarding | EverC MV Quick Insights |
|---|---|---|
| Content risk findings | Yes (Content Compliance) | Yes (Content Risk Classification) |
| Payment page check | Yes (Operational Risk Policy Analysis) | Yes |
| MCC | Verification | Detection and verification against reported MCC (flag) |
| UI and API | Yes | Yes |
| Speed | Under 10 min automated; 24h analyst | 60 min, about 90% under 10 min |
| **Merchant risk history** (20+ years of transaction-laundering and content-compliance history, SSL certificate, MCC history, count of acquirers used) | **G2 only** | No |
| Decision | Approve or Pending | Decline only; Allow, Dispute or Reject on findings |
| Risk score on findings | Yes | No |
| **Entity extraction and matching** (phone, address, email against reported) | No | **EverC only** |
| Availability and redirect detection | No | Yes |
| Front-Site Detection (FSD) | Evidence only | Yes (flag) |
| ScamAdviser and Tranco signals | No | Yes (flag) |
| WebID (find a merchant's sites from its details) | Not stated | Included |
| Ecosystem (connected high/critical entities) | No | Yes |
| Evidence workflow (snooze, dispute, notes) | Notes only | Yes |
| Auto-send to monitoring; bulk upload (2K) | Not stated | Yes |

## Monitoring: PMM (G2) vs MV monitoring (EverC) [hunch] GE
No comparison document exists; the summary infers the split.
- Both: ongoing website content monitoring. Both feed the same Mastercard monitoring report through two separate legacy pipelines (G2 Single Platform PMM/GO, and MerchantView), per the MMP Reporting PRD. [documented] GE ref 2
- G2 only: Merchant Map and known-launderer history applied to Payoneer's merchants.
- EverC only: Ecosystem graph (about 800K URLs for Payoneer, [verbal] GE ref 3); callback API that sends results only when they change ([documented] GE ref 4); human analysts, HUMINT/Proactive for core and RIS for Checkout ([documented] GE refs 5, 6).
- G2 has no analyst equivalent in the summary's diagram, unless Payoneer uses GO Analyst mode (24h).

## Overlap and exposure [hunch] GE
- Core Payoneer is on both platforms, so merchants may be onboarded and monitored twice: two sets of findings and two Mastercard report pipelines. Which merchants go where: Unknown.
- Checkout is EverC only, so it gets none of the G2 history signals. Merchant history is a capability Checkout does not have today. This matters for the RFI ([[payoneer-checkout-rfi-and-renewal]]) and for Atlas positioning ([[payoneer-at-risk-and-qbr-plan]]). [hunch]
- Contract context: [[payoneer-contracts-and-arr]]. The G2 contracts (PMM, GO) are the ones with dissatisfaction noted.

## Links to earlier pages
- QI speed target of 60 minutes is the benchmark for the Oct 2025 QI SLA breaches in [[payoneer-pain-points]]. [hunch]
- Core's 2018 integration used API Signup, Onboarding and Monitoring on EverC ([[payoneer-setup-and-portfolios]]); GO is a second onboarding path. Which one Payoneer's decisions rely on: Unknown.
- The client's decision-orchestration ask ([[payoneer-client-needs-and-asks]]) is relevant when two vendors feed one onboarding decision.

## Gaps
- Which Payoneer entity and merchant population goes to PMM/GO versus MV.
- Which MV optional flags Payoneer has on (MCC, FSD, ScamAdviser).
- Payoneer's Legacy MV and Atlas migration plan: not found. The summary points to a Legacy MV Migration Runbook (Confluence Rocket space) not yet read. [documented] GE ref 7
