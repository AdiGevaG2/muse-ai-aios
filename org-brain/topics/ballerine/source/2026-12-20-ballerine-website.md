# Ballerine website read, 2026-12-20

Raw capture. Fetched 2026-12-20 from https://ballerine.com/ and 12 linked pages (home, /company/about, /solutions/merchant-onboarding, /solutions/merchant-underwriting, /solutions/merchant-monitoring, /solutions/partner-oversight, /company-fit-policy, /kyb-ownership, /fraud-scam-detection-api, /solutions/mmp-standards, /industries/merchant-acquiring, /blog). This is a fetch-agent report of those pages, not a verbatim page copy. All claims are Ballerine's own marketing. Not fetched: /company-analysis, /blocklist, /agentic-commerce, /transaction-analysis, /high-risk-vertical-coverage, /vetting-tool-gosignal, /industries/banking, /industries/fintech, /industries/marketplaces, /resources/glossary.

## Identity
- Positions as "Agentic AI transformation" for merchant risk and compliance; "redesigns merchant risk operations around AI agents" (home, /company/about). Offices: Palo Alto, Singapore, Tel Aviv.
- Leadership (About): CEO Noam Izhaki; CPO Nitzan Guy; CTO Alon Peretz; Chief Risk Officer Cihat Fitzgerald; VP R&D Jonathan Shemer. Funding, headcount, founding year: not found.

## Products (nav)
Underwriting, Monitoring, Onboarding, Partner oversight, Policy Fit (AUP violation detection), Company Analysis, Blocklist, Agentic Commerce, Transaction analysis, High Risk verticals, GoSignal, KYB & Ownership, Scam & Fraud API, Mastercard MMSP Compliance. Home also shows a voice / call-center "Build" section, unverified and apparently unrelated.

## Customers served
Merchant acquiring, banking, fintech, marketplaces. Onboarding FAQ: "banks, PSPs, acquirers, PayFacs, ISOs, marketplaces, embedded finance platforms, lenders, insurers, and vendor risk teams".

## Onboarding / KYB
- "Intake and enrich every application"; agents pull registry data and web presence from legal name and URL.
- Entities, directors and UBOs screened against "MATCH/VMAS, sanctions lists, PEP databases and adverse media at intake".
- Claims: ">80%" auto-approval; "Less than 1 Day" application to decision; "Up to 10 Minutes" human work per case.
- KYB: input registration number + country; registry enrichment, ownership mapping (direct and indirect shareholders, multiple layers), risk screening, "structured risk summary". Ownership change after onboarding triggers alert and re-evaluation.
- Scam & Fraud API works "without a URL", from company name and address; "only about 25% of merchant inquiries include a website".
- No dedicated KYC (individual identity) product page found.

## Monitoring / risk
- "Agents re-crawl merchant sites on a schedule"; frequency "configurable". Checks: transaction laundering, prohibited content, card-scheme violations. Alerts on "website content updates, risk score shifts, or compliance flags".
- Transaction behaviour: velocity spikes, refund and chargeback drift.
- Underwriting web checks: restricted content, transaction laundering, adverse media, MCC classification, website compliance (T&Cs, privacy, SSL).
- Fraud API: six categories (business identity, website content, business model, domain and registration, reputation, compliance); output "a severity rating", narrative summary, reason codes, source-linked evidence. "Transparent, not a black box"; explainability and audit trail.
- Rules: configurable rule sets, thresholds, risk categories by geography, industry, framework; auto-approve / review / reject thresholds.

## Analyst workflow
- Three channels: case management UI, API, PDF reports.
- Manual review: "add manual reviews, comments, or approval steps directly within the case management dashboard". AI assistant answers analyst questions about cases.
- Agents draft outreach ("Request info") emails; team reviews before sending. "Only the judgment calls reach a person."
- Policy Fit: AI check of a merchant against the client's own acceptable use policy, "under 1 minute per merchant".
- Partner oversight: unified dashboard over partner data via API, batch upload or files.

## Integrations
API-first, sync or async; batch upload, CSV, web UI; white-label. "Curated set of best-in-class providers already integrated", none named. No open-source or GitHub link found. No pricing found.

## Mastercard
"One of five solutions globally certified by Mastercard's Merchant Monitoring Program. Up to 75% fine relief" (home); "up to 70%" on /solutions/merchant-monitoring and acquiring page. /solutions/mmp-standards: standards "Effective 1 January 2026", initial scan before first transaction, 15-day remediation window, documented evidence. Blog also cites Visa VIRP and a FinCEN NPRM.

## Other claims
- SOC 2 Type II; "GDPR aligned. DORA ready. AI Act compliant."
- "70% lower cost per case"; "90% faster onboarding decisions"; ">94% of AI decisions accepted by expert underwriters on review"; false positives down "90%" (underwriting) / "up to 90%" (monitoring).
- Acquiring page: 70% less manual effort, 49% better review resolution time, 30% more detected fraud, "4.8 rating from 1.5k reviews".
- Fraud API: 70% less manual review volume, 3x faster decisions, 45% fewer fraud-related chargeback disputes. "Sub-60-second SLA" (Fraud API) vs "less than 8 minutes" (underwriting FAQ).
- Logos: DBS Bank, Banco Azteca, Bybit, EBANX, KTC, 2C2P, Priority Commerce, Metropolitan Commercial Bank, emerchantpay, Trust Payments, payabl., Convesio, PayXpert, AFS, Flowlix, Fido, eToro, Akua, Kurv. Logo sets differ between home and acquiring page.
- Blog (Nov 2026): storefront-link analysis for transaction laundering; one streaming site traced to nine domains of one operator. Sep 2026: agents "own a risk operation end to end". Apr 2026: AUPs as a decision engine.
