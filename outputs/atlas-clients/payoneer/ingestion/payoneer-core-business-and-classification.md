# Core Payoneer: business model, MV use and classification problems

Core Payoneer screens account holders, not merchants. MV decides whether a business that signs up may receive card payments through Payoneer, which acts as Merchant of Record. Back to [[payoneer-account-overview]]; account split in [[payoneer-core-vs-checkout]].

Source: `SN` = [2026-12-02-core-payoneer-business-slack-notes](../source/2026-12-02-core-payoneer-business-slack-notes.md), Slack notes from an internal colleague (name not given). Every claim below is [verbal] SN unless tagged otherwise.

## What core Payoneer is
- A balance account. Account holders receive money (bank transfers, card payments, deposits from freelance platforms) and send it (to other account holders, or withdrawal to a local bank). [verbal] SN
- Card pay-in is treated as a risky product, so not every account holder qualifies. Eligibility is assessed at signup. [verbal] SN
- Payoneer is the Merchant of Record for those card payments: the payer enters the account holder's details and card details in a form on Payoneer's site. Payoneer must verify the business is not being paid for something illegal. [verbal] SN

## Where MV fits
1. A business signs up for a Payoneer account.
2. Payoneer assesses whether it is eligible for card pay-in.
3. If it is, Payoneer sends its data to EverC over the API.
4. EverC returns the risk. [verbal] SN

This matches the 2018 API design (registration data and declared URLs in, per-URL risk back by callback) in [[payoneer-setup-and-portfolios]]. [documented] IR ref 7

## Why these are not merchants
- Account holders are businesses working with other businesses, not sellers of goods online. [verbal] SN
- Many have no website, or only a "business card" site. [verbal] SN
- Payoneer thinks in Line of Business verification with its own codes, not MCCs, because it does not expose this portfolio to the card brands. Anything EverC offers here must be mapped to Payoneer's codes. [verbal] SN
- Payoneer treats a high-risk MCC as a content violation. [verbal] SN

## Problems Payoneer has with EverC's classification
| # | Problem | Tag |
|---|---|---|
| 1 | Many submitted URLs are social media profiles, which EverC cannot classify. | [verbal] SN |
| 2 | Payoneer is API-based, does not see evidence well, and dislikes false positives. | [verbal] SN |
| 3 | Many account holders process illegal activity through unreported sites, and EverC does not catch it. | [verbal] SN |

## Problems EverC has with Payoneer
| # | Problem | Tag |
|---|---|---|
| 1 | Payoneer sends only a small share of signups, "up to 15%" (colleague not certain). Expansion stalls because joining onboarding means Payoneer asks for sub-second response time. | [verbal] SN |
| 2 | Nobody at Payoneer owns EverC's classification. For a long time EverC could not find one person who knew how the API is integrated. Whether this has changed: Unknown. | [verbal] SN |

## Services
- WebID and Front Site Detection (FSD): colleague not sure Payoneer uses them; thinks they could help. [verbal] SN
- Graph (Ecosystem): Payoneer has it, but may not understand how it works and may be using its outcomes wrongly. [verbal] SN

## Links to other evidence
- Problem 1 and the Neer Social portfolio: the portfolio name suggests social profiles are monitored there. [hunch] See [[payoneer-setup-and-portfolios]].
- Problem 2 and usage: core client users made 122 evidence-review events in six months against Checkout's 1,651, and G2 analysts do most core work (3,646 of 4,723 audits). Consistent with an API client that does not look at evidence. [documented] [payoneer-mv-usage](../payoneer-mv-usage.md)
- Problem 3 against the 2024 complaint about too many unreported findings ([[payoneer-pain-points]]): both can hold (noise from irrelevant hits, misses on real ones). Logged as conflict 16 in [[payoneer-open-gaps-and-conflicts]].
- Sub-second demand and the Mar 2025 real-time onboarding proposal and the client's decision-orchestration ask: see [[payoneer-services-in-use]] and [[payoneer-client-needs-and-asks]]. [hunch] link
- WebID and FSD doubt and the upsell gap (CS unsure Payoneer was convinced by WebID, FSD, MCC): see [[payoneer-pain-points]].
- Line of Business codes and MCC: Checkout's MCC false positives ([[payoneer-core-vs-checkout]]) are a Checkout issue; core does not use MCC at all. [hunch]
