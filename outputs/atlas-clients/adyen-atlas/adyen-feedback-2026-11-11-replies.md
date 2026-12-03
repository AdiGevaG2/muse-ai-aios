# Replies to "Adyen Product Feedback and Requirements" (Bi-Weekly, 11 November 2026)

Comments to add by hand to the Adyen feedback doc prepared by Juan Jose Jovel Ramos. Each row names the text to highlight and the reply to post.

"Planned by 27 Feb 2027" means a Q3 item or a Q4 Must item on the Monday board "Atlas Migration Packages Roadmap". "On the roadmap, not committed" means a Q4 item not marked Must.

| Where | Highlight this text in the doc | Reply |
|---|---|---|
| Sec. 3, item 1 | "Front-site/front detection, MCC signals, AI agent outputs and other website intelligence." | Planned by 27 Feb 2027: Front Site Detection, MCC parity with registration and prohibited flags, and agentic underwriting. The date these reach the Atlas API is not confirmed yet. |
| Sec. 3, item 2 | "The manual file process takes time to prepare and upload, creates difficulties when unresolved findings overlap with the next batch and can require manual reconciliation." | Available now: the MerchantView API sends a webhook for each scan, but Adyen's integration waits on a change to its own systems. Planned by 27 Feb 2027: an Add Merchant wizard, bulk upload with AI that fixes errors in the file, and choosing the portfolio during the upload flow. Status sync is not on the roadmap yet. |
| Sec. 3, item 3 | "Adyen wants to submit a URL during onboarding and receive risk signals early enough to request licences or stop problematic merchants before payment capabilities are granted." | Planned: onboarding in Atlas as it works in MerchantView, mostly by end of 2026 and complete by 27 Feb 2027. No response SLA is set yet. A scan of uploaded URLs takes up to 3 business days today. |
| Sec. 3, item 4 | "confidence that a website belongs to the legal entity, as the first problem to solve." | Planned by 27 Feb 2027: Verify Merchant Details Against Website compares the name, phone, email and address Adyen submits with what the website shows. Available now: Connected Sites shows the websites linked to a merchant. Finding missing URLs and a confidence score are not on the roadmap yet. |
| Sec. 3, item 5 | "Adyen wants indicators for fake storefronts, fraud/scams, sanctions evasion, counterfeit or illegal goods, regulated products and other financial-crime risks." | Planned by 27 Feb 2027: Front Site Detection for fake storefronts, Graph and Merchant Map, and Content Categories Enhanced Coverage. A structured output with severity, confidence and reason codes is not on the roadmap yet. |
| Sec. 3, item 6 | "Adyen wants to detect changes to products, services, T&Cs, shipping destinations and payment/payout methods" | On the roadmap, not committed for 27 Feb 2027: Change Detection Phase 1. Available now outside Atlas: we offer change detection as a separate service. |
| Sec. 3, item 7 | "Sasha asked whether cadence could be set per company" | Available now: weekly or monthly scanning for each portfolio. Setting the cadence per merchant or by risk tier is not on the roadmap yet. |
| Sec. 3, item 8 | "Adyen wants G2 to infer MCC, compare it with Adyen's declared MCC and monitor material changes." | Available now outside Atlas: we can provide MCC to Adyen today. Planned in Atlas by 27 Feb 2027: Full MCC Parity MVP and MCC registration and prohibited flags. Comparing against the declared MCC and alerts grouped by MCC category are not on the roadmap yet. |
| Sec. 3, item 9 | "Sasha asked whether recurring false-positive MCC transitions could be suppressed." | Not on the roadmap yet. |
| Sec. 3, item 10 | "SmartScan is currently UI-only. Adyen also identified difficulty linking a marketplace finding to a submerchant it processes." | A SmartScan API and submerchant mapping are not on the roadmap yet. Available now: the SmartScan CSV export includes analyst comments. Planned by 27 Feb 2027: a shareable marketplace view and category risk levels set per marketplace. |
| Sec. 3, item 11 | "Adyen probed page limits, crawl duration, page-selection logic, JavaScript and crawler blockers." | We will prepare a technical explanation of how the crawler works with the core engine team. Returning blocker and coverage data as risk signals is not on the roadmap yet. |
| Sec. 3, item 12 | "Strong interest in agents for AI-merchant testing, nudification and face swapping, restricted shipping, age verification and T&C validation." | Available now: AI detection of nudifying content, in production with another client. Planned by 27 Feb 2027: agentic underwriting. Agents for age verification, restricted shipping and T&C checks are not on the roadmap yet. |
| Sec. 3, item 13 | "standard monitoring does not fully analyse their content." | Not on the roadmap yet. Today we check that T&C and About pages exist. |
| Sec. 3, item 14 | "Sasha asked what can be assessed when problematic functionality is behind a paywall, subscription, login or mobile app" | Not on the roadmap yet. Our scans cover public website pages. |
| Sec. 3, item 15 | "Adyen wants automated checks for batches of hundreds of URLs and coverage beyond Canada." | Not on the roadmap yet. |
| Sec. 5, last question | "How will false-positive reasons and recategorisations be persisted, exported and reported?" | Available now: comments on each finding, snooze, and bulk dispute. Planned by 27 Feb 2027: Finding Dispute and Reassessment with full history, and a Merchant & Finding Activity Log. |

## Sources

- [atlas-for-adyen-by-feb-27.md](atlas-for-adyen-by-feb-27.md): Monday board read 2026-11-13.
- [adyen-asks-mv-atlas-list.md](adyen-asks-mv-atlas-list.md): Adyen's asks, MerchantView use and Atlas status.
- [wiki/meeting-2026-11-16-qbr-internal-sync.md](wiki/meeting-2026-11-16-qbr-internal-sync.md): verbal statements on onboarding, agentic underwriting, MCC outside Atlas and nudifying detection.
- Items 7 and 13: the current cadence and T&C page check come from the Adyen feedback doc and were not checked against other sources.
- No Atlas API delivery date was found in the workspace or the org brain. Confluence and Jira were not checked.
