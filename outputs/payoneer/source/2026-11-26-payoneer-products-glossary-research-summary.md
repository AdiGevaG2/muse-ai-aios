---
captured: 2026-11-26
origin: Claude research summary over internal Confluence/Slack plus a public press release, pasted by the PM
status: raw, do not edit. Secondhand summary; cited pages not re-read.
note: The pasted message began with the full core-vs-Checkout summary and its 18 references. That part is identical to the already-stored 2026-11-26-payoneer-vs-checkout-research-summary.md and is not repeated here. Only the new part follows.
---

The diagram shows Payoneer buying from both sides of the merged company. On the **G2 platform**, Payoneer uses PMM and Global Onboarding. On the **EverC platform**, both Payoneer and Payoneer Checkout use MerchantView plus analyst services (RIS). This corrects my earlier answer: I hadn't found evidence that Payoneer uses G2-native products, but this slide indicates it does.

**G2 Platform (legacy G2RS products)**
- **PMM (Persistent Merchant Monitoring).** G2's ongoing monitoring of an acquirer's or payment provider's merchant portfolio. It rescans merchants over time to catch content violations and risk changes after they've been approved. G2RS describes Global Onboarding as the final building block that ties onboarding into its monitoring products, Persistent Merchant Monitoring and Transaction Laundering Detection. [1]
- **Global Onboarding (GO).** G2's AI-driven merchant underwriting/onboarding product, available via UI and API. Its scoring draws on Merchant Map, plus watchlists and sanctions, consumer ratings, adverse media, and content-compliance and operational-risk insights. [1] Internally, GO has two modes [2]:
  - **GO Automated:** results in under 10 minutes.
  - **GO Analyst:** results within 24 hours.

**EverC Platform (legacy EverC products)**
- **MerchantView (MV).** EverC's merchant risk platform. It runs signup, onboarding/Quick Insights and monitoring scans through AI web crawling and ecosystem (connected-site) analysis. Payoneer has its own MV instance [3][4].
- **RIS (Risk Insight Services).** EverC's team of human analysts who investigate and add findings on top of the automated scans.
- **HUMINT (RIS) for Payoneer core.** HUMINT means human intelligence: analyst-driven investigation rather than automated detection. For Payoneer this most likely refers to the **Payoneer Proactive** service. It has its own violation-category coverage list [5], and analysts were testing delivery of proactive hits by email in Nov 2025 [6]. This is my inference; the slide doesn't spell it out.
- **RIS for Payoneer Checkout.** Analysts add RIS signals to Checkout's Quick Insights scans for the DS and DTC accounts [7]. The daily checks include traffic, hosting country against Payoneer's restricted list, Google tags, adverse media and pricing patterns [8].

**Gap:** I found no internal page confirming when Payoneer started on PMM and GO or what it uses them for. The slide's owner or Payoneer's CSM would know.

*References*
[1] Business Wire - G2RS Global Onboarding launch, Aug 27, 2024 (https://www.businesswire.com/news/home/20240827954388/en/G2-Risk-Solutions-Unveils-Revolutionary-Single-platform-Solution-for-Seamlessly-Integrating-Merchant-Risk-Management)
[2] Confluence PROD - Onboarding: Quick Insights & Global Onboarding (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031909814)
[3] Confluence PROD - Payoneer integration notes, 2017-2018 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031906702)
[4] #team-merchantview - Jan 15, 2026 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1768477322090449)
[5] Confluence RISKB - All Proactive Service Violation Coverage (https://g2rs.atlassian.net/wiki/spaces/RISKB/pages/4029908137)
[6] #the-real-professional-services - Nov 26, 2025 (https://g2risk.enterprise.slack.com/archives/C01JQRFLNQK/p1764148477336569)
[7] #team-merchantview - RIS on Checkout QI scans, Nov 6, 2025 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1762425206315029)
[8] Confluence CATS - Payoneer checkout workflow automation, Feb 2026 (https://g2rs.atlassian.net/wiki/spaces/CATS/pages/4031382568)
