---
captured: 2026-11-26
origin: Claude research summary over internal Confluence/Slack plus public press, pasted by the PM
status: raw, do not edit. Secondhand summary; cited pages not re-read.
---

**Payoneer** is the core cross-border payouts business: marketplace sellers, freelancers and B2B get paid into a Payoneer account. **Payoneer Checkout** is Payoneer's newer card-acceptance (acquiring) product for merchants' own online stores. Internally they are set up as two separate accounts on the same Payoneer MerchantView server, with different portfolios, scan workflows and services.

**The business difference**
- Payoneer launched Checkout to enter payment acceptance for direct-to-consumer (DTC) webstores. It built on its existing marketplace and B2B payments business. [1][2] The announcement was in May 2022 [3].
- Checkout accepts Visa, Mastercard and PayPal in 120+ currencies, and supports chargebacks and refunds. [4] In some markets it runs on Stripe infrastructure. [5]
- **Why this matters for risk:**
  - Checkout merchants process card payments, so card-scheme rules (BRAM/GBPP, MMP) apply directly.
  - Their merchants are webstores, often on Shopify and often drop-shippers.

**How they differ in house**

| | Payoneer (core) | Payoneer Checkout |
|---|---|---|
| MV portfolios | Neer, Neer Social [6] | Neer Checkout DS (drop-shippers) and Neer Checkout DTC [7] |
| Scan flow | API-integrated Signup, Onboarding and Monitoring with callbacks (since ~2017-18) [8] | Regular Quick Insights (QI) scans with no unique requirements [7] |
| Analyst services | Payoneer Proactive service [9] | RIS analysts add signals to the QI scans, then monitoring carries them forward [10]. This is a daily workflow covering traffic, hosting country, adverse media and pricing checks [11] |
| Config | Monthly monitoring cycles | Critical findings auto-released within the hour (2024 config) [12] |
| Typical issues | Ecosystem growth driving findings volume [13] | Shopify back-end/front-end URL false-positive redirects [14], MCC false positives [15] |

**Relationship**
- CS manages Checkout as its own customer, with its own communications and QBRs [16].
- The GM of the Payoneer parent entity joined the Feb 2026 Checkout QBR [17].
- Both sit on the same Payoneer MV schema/server. A Checkout bug in Jan 2026 was logged under "Schema: Payoneer" [18].

**Gap:** I didn't find whether they are on separate contracts or billing. Salesforce or the CSM (Juan Jose Jovel Ramos) would be the place to confirm.

*References*
[1] Payoneer IR - Checkout launch (https://investor.payoneer.com/node/6831/pdf)
[2] MarketScreener - Payoneer Announces Launch of Payoneer Checkout (https://in.marketscreener.com/quote/stock/PAYONEER-GLOBAL-INC-124221589/news/Payoneer-Announces-Launch-of-Payoneer-Checkout-40397238/)
[3] Business Wire - Checkout launch, May 10, 2022 (https://www.businesswire.com/news/home/20220510005399/en)
[4] WooCommerce - Payoneer Checkout (https://woocommerce.com/pl/products/payoneer-checkout/)
[5] The Paypers - Checkout live in Singapore (https://thepaypers.com/payments/news/payoneer-launches-checkout-in-singapore-with-stripe-infrastructure)
[6] #announce-production-escalations - Aug 31, 2026 (https://g2risk.enterprise.slack.com/archives/C01V12FNLTB/p1788175014594659)
[7] #announce-production-escalations - Checkout accounts, Sep 30, 2024 (https://g2risk.enterprise.slack.com/archives/C01V12FNLTB/p1727678134602809)
[8] Confluence PROD - Payoneer integration notes, 2017-2018 (https://g2rs.atlassian.net/wiki/spaces/PROD/pages/4031906702)
[9] Confluence RISKB - All Proactive Service Violation Coverage (https://g2rs.atlassian.net/wiki/spaces/RISKB/pages/4029908137)
[10] #team-merchantview - RIS on Checkout QI scans, Nov 6, 2025 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1762425206315029)
[11] Confluence CATS - Payoneer checkout workflow automation, Feb 2026 (https://g2rs.atlassian.net/wiki/spaces/CATS/pages/4031382568)
[12] #team-merchantview - Checkout auto-release rule, Jun 13, 2024 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1718277285939819)
[13] #team-cs - Payoneer ecosystem growth, Feb 5, 2024 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1707141662404449)
[14] #team-cs - Shopify redirect false positives, Aug 14, 2025 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1755176007777849)
[15] #categories-knowledgebase - Precious Metals FP, Feb 25, 2026 (https://g2risk.enterprise.slack.com/archives/C02KEJ8PG8P/p1772023774670309)
[16] #team-cs - Email to Payoneer Checkout team, Feb 19, 2026 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1771524175621559)
[17] #team-cs - Checkout QBR, Feb 12, 2026 (https://g2risk.enterprise.slack.com/archives/C01UA5TPYSG/p1770903932243669)
[18] #team-merchantview - Checkout phone/email bug, Jan 15, 2026 (https://g2risk.enterprise.slack.com/archives/C02B6S7NRAM/p1768473903557179)
