---
captured: 2026-11-26
origin: Claude research summary over internal Confluence, Jira and Slack, pasted by the PM
status: raw, do not edit. Secondhand summary; the cited Confluence pages and Slack threads are the primary sources and were not re-read.
---

Several Payoneer-specific pages turned up. Let me read the key ones.

Internally, Payoneer is a long-standing legacy EverC customer. It has its own dedicated MerchantView (MV) instance with several portfolios, and also buys analyst services (RIS / Proactive). The original reasons were automating merchant underwriting, eliminating card-scheme (GBPPP) violations, and reducing manual production-support work. Several key docs are old (2017–2019) or marked outdated, so treat the "why" as historical unless confirmed by the current account owner.

**How Payoneer is set up**
- **Dedicated tenant.** Payoneer runs on its own MV server and database (`payoneer.evercompliant.com`, `mv-payoneer`), separate from the shared US/EU environments [1][2].
- **Portfolios ("banks") in MV:**
  - **Neer** and **Neer Social**, the core Payoneer merchant base [3].
  - **Neer Checkout DTC** [4] and a drop-shipper (DS) account [5], which together serve **Payoneer Checkout**. Checkout is managed as a separate customer relationship with its own QBRs. The Payoneer parent-entity GM attended the Feb 2026 QBR [6].

**Products and services Payoneer uses**
- **MerchantView scans** (Signup, Onboarding/boarding, Quick Insights, and Monitoring), integrated via API with callbacks [7][8].
  - **Flow:** Payoneer sends registration data, application-form data, and declared URLs.
  - **Callbacks:** EC returns per-URL risk, and monitoring callbacks fire only when a result changes [7].
- **Ecosystem (connected-URL graph).** Payoneer's ecosystem jumped from 200K to 800K URLs in Jan 2024 after a data injection. Findings rose with it, and Payoneer complained about the growth in critical/high unreported findings [9].
- **Feature asks from the 2018 integration work** [7]:
  - MCC mismatch detection.
  - Reverse WebID (does the URL match the declared merchant?).
  - Test transactions, recommended only for critical/high-risk merchants.
- **Transaction Pattern Anomaly (custom service, 2019).** Payoneer sent monthly transaction CSVs. The PS team matched them against site catalogs to flag likely transaction laundering, because test transactions alone were missing many launderers [10].
- **RIS for Payoneer Checkout.** This is a daily analyst workflow on top of MV findings for the DS and DTC accounts. It adds:
  - Similarweb traffic data.
  - Hosting-country checks against Payoneer's restricted list.
  - Google tag (BuiltWith) checks.
  - ComplyAdvantage adverse media.
  - Pricing-pattern checks.
  - A "RIS Report Ready" email to the client.

  A Feb 2026 page scopes automating it [5].
- **Payoneer Proactive.** This is an analyst-driven proactive violation service with its own category coverage list (tracked on monday.com) [11]. In Nov 2025 the team was testing delivery of proactive hits by email [12].
- **Possible next phase.** A 2025 product page (marked outdated) uses Payoneer as the model for a modular, API-only real-time onboarding flow. MVP services are availability, MCC, and MLRC classification, with graph, WebID, and entity extraction to follow. It is meant to support both risk underwriting and A/B-tested signup funnels [13].

**Why Payoneer uses it (stated goals from the 2018 notes)** [7]
- **Automation:** auto-approve good merchants and auto-decline bad ones.
- **Compliance:** reach zero GBPPP (card-brand) violations.
- **Efficiency:** reduce production-support workload.
- **"Underwriting first":** no payments before a merchant is approved, with a 4-day SLA.
- **Automated payment holds:** a critical finding auto-stops payments, and a high finding stops the next payment.

**Current state and pain points (2025–2026)**
- **Recurring incidents** on the Payoneer instance:
  - Aurora read-only failovers in Oct 2025 and Jul 2026 [2][14].
  - SLA breaches and stuck scans [8].
- **Checkout data-quality bugs:**
  - Phone/email mismatch findings with unexplained data, possibly leakage (MERV-44980) [15].
  - An evidence screenshot taken from the wrong website (RT-1407) [16].
  - Shopify back-end/front-end URL pairs causing false-positive redirect hits [17].
- **Upsell gap.** CS was unsure Payoneer was convinced by the MV add-on options (Ecosystem, WebID, MCC, Instant Onboarding, Front Site Detection) [18].

**Gaps**
- I found no contract or SOW, pricing, renewal date, or account plan. There is also no confirmation that Payoneer uses legacy G2RS products (Merchant Map, Global Onboarding).
- The core "why" doc dates from 2017–2018 [7].
- Next steps could be searching Salesforce, monday.com (Payoneer Proactive board), or private Slack channels, or asking the CSM (Juan Jose Jovel Ramos). Searching private Slack would need your OK.

*References*
[1] #team-merchantview – Missing evidence URL bug, Jan 15, 2026 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1768477322090449)
[2] #production-alerts-mvu – Payoneer DB read-only, Jul 17, 2026 (https://g2risk.enterprise.slack.com/archives/C07LSHMMXV2/p1784303995396389)
[3] #announce-production-escalations – Scan retrigger, Aug 31, 2026 (https://g2risk.enterprise.slack.com/archives/C01V12FNLTB/p1788175014594659)
[4] #team-merchantview – Neer Checkout DTC RIS findings, Oct 31, 2025 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1761901123608149)
[5] Confluence CATS – Payoneer checkout workflow automation, Feb 2026 (https://g2rs.atlassian.net/wiki/spaces/CATS/pages/4031382568)
[6] #team-cs – Payoneer Checkout QBR, Feb 12, 2026 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1770903932243669)
[7] Confluence PROD – Payoneer (integration notes and goals), 2017–2018 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031906702)
[8] #team-merchantview – Payoneer QI scan SLA, Oct 21, 2025 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1761051599407439)
[9] #team-cs – Payoneer ecosystem growth, Feb 5, 2024 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1707141662404449)
[10] Confluence PROD – Payoneer: Transaction Monitoring PRD, 2019 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031907502)
[11] Confluence RISKB – All Proactive Service Violation Coverage (https://g2rs.atlassian.net/wiki/spaces/RISKB/pages/4029908137)
[12] #the-real-professional-services – Payoneer proactive hits via email, Nov 26, 2025 (https://g2risk.enterprise.slack.com/archives/C01JQRFLNQK/p1764148477336569)
[13] Confluence PROD – Payoneer use case (outdated), Mar 2025 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031909449)
[14] #announce-production-escalations – Payoneer SLA breaches, Oct 17, 2025 (https://g2risk.enterprise.slack.com/archives/C01V12FNLTB/p1760719376556949)
[15] #team-merchantview – Payoneer Checkout phone/email bug, Jan 15, 2026 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1768473903557179)
[16] Jira RT-1407 – Payoneer Checkout wrong evidence screenshot (https://g2rs.atlassian.net/browse/RT-1407)
[17] #team-cs – Shopify redirect false positives, Aug 14, 2025 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1755176007777849)
[18] #team-cs – MV add-on options discussion, Nov 7, 2025 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1762525021620349)
