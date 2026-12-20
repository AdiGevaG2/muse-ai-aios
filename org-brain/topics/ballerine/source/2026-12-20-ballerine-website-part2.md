# Ballerine website read, part 2, 2026-12-20

Raw capture. Fetch-agent report of 10 more pages on https://ballerine.com (/company-analysis, /blocklist, /agentic-commerce, /transaction-analysis, /high-risk-vertical-coverage, /vetting-tool-gosignal, /industries/banking, /industries/fintech, /industries/marketplaces, /resources/glossary). Not a verbatim copy; quotes short. All claims are Ballerine marketing. Continues [part 1](2026-12-20-ballerine-website.md).

## Company analysis
AI-agent OSINT-style company risk analysis for POS, SMB and offline merchants, including those with no website; one-off or continuous. For acquirers, payfacs, processors. AI policy rule engine, image and content understanding, MCC classification, explainability, one-click AUP misalignment reports. Data: business registries, ownership, financial filings, location, sanctions and watchlists. Merchants scored by risk; only flagged cases go to human review, in Ballerine's case management system. Portfolio-wide scoring; exportable AUP reports and PDF. "Monitor tens of thousands of merchants per month with minimal analyst involvement." "Reveal the real risk behind each business in minutes."

## Blocklist
Shared merchant blocklist screening new applicants and connected entities (shared registrations, reused domains, same operator) before onboarding. Matches explainable: property, reason, confidence. Team chooses auto-decline, manual review or more info. Full version history of every list change; audit-ready evidence per match. Imports internal lists, Mastercard MATCH / Member Alert, partner-shared lists. Page states "VMSS and MATCH cover terminated merchants only."

## Agentic commerce
"Trusted Agentic Commerce Enablement Platform" for PSPs: merchant readiness and continuous governance for selling through AI agents. Eligibility and legitimacy checks, agent-specific policy controls (regional limits, max transaction value). Ongoing checks: inventory integrity, policy drift, UBO and business-status change, behavioural anomalies. "Immutable logs" of every check; PSPs get alerts, dashboards, audit-ready evidence without re-onboarding.

## Transaction analysis
Cross-references merchant transaction data (MIDs plus URLs, no PII) with live web footprint. MCC vs actual business model, geography and infrastructure signals, volume and pricing anomalies; laundering, card testing, chargeback manipulation, bust-out, refund patterns. One Low/Medium/High rating per merchant; scheduled checks; analysts notified when reports are ready; review, annotate, export PDF. Labels: "80%" reduction in analyst review time; "+1,000s" merchants per cycle; "Zero" rules to configure. "No rules to write, no models to train."

## High-risk vertical coverage
Eight vertical agents: CBD, adult, gaming, forex, pharma, crypto, IP rights, nutraceuticals. Examples: licence checks (FCA, CySEC, ASIC, VASP/CASP), age verification, wallet screening for crypto. Stages: underwriting (high-risk apps to enhanced due diligence), monitoring (configurable cadence), decisioning (critical findings auto-escalate, moderate signals queue for analyst). Configurable rule sets, industry filters, geography thresholds; "exactly what changed, when, and why." FAQ: fines "up to $100,000 per violation."

## GoSignal
Pre-qualification for sales teams at ISOs, payfacs, acquirers. Checks a site before the file goes to risk: allowed, restricted or prohibited against the organization's or sponsor bank's AUP; validates business model from site content; recommends MCC; source link per finding. PDF reports; reports also in the case management platform; API embed in onboarding, CRM or underwriting.

## Industry pages
- Banking: KYB + web + behavioural profile; monitors content changes, expired licences, prohibited activity. "Replace spreadsheets and scattered notes with structured case management"; every action auto-logged; continuous portfolio tracking. Labels: 60-80% fewer false positive cases; 2x-3x faster partner onboarding; 50-70% less manual work. FAQ: "MMSP-certified by Mastercard, GDPR-compliant, and SOC2-ready."
- Fintech: onboarding and partner oversight; region-specific compliance; modular API-first; "structured case management and AI risk triage"; configurable thresholds and review triggers. Labels: 80% less manual review time; 5x more merchants per team; 40% fewer risk escalations.
- Marketplaces: seller onboarding, underwriting, monitoring; prohibited content, counterfeits, impersonation, transaction laundering; "structured audit trails, auto-logged reviews, and compliance-ready reporting"; real-time portfolio monitoring. Labels: 70% faster seller onboarding; 60% fewer manual escalations; 100% audit-ready.
- Same testimonial block on all three (70, 49, 30, 67, 98, 4.8 from 1.5k): boilerplate. Copy errors: fintech and marketplaces CTAs say "bank"; GoSignal CTA says "Marketplace".

## Glossary
Index of dozens of terms (3D Secure, VAMP, MATCH List, Transaction Laundering Detection); definitions not retrieved. Lists "Mastercard MMP" and "MMSP" as separate terms.

## Checks against part 1
- Fine relief 75% vs 70%: neither figure on these pages. Decision time 60 seconds vs 8 minutes: neither on these pages. Part 1 conflicts stand unresolved.
- Mastercard program naming varies across pages (MMP vs MMSP).
- "Zero rules to configure" (transaction analysis) vs configurable rule sets (high-risk, fintech).
