# Ballerine glossary read, 2026-12-20

Raw capture. Fetch-agent report of https://ballerine.com/resources/glossary (69 term links) and 16 definition pages under https://ballerine.com/glossary/. Paraphrase, not verbatim. Ballerine's own explanations of card scheme rules; unverified.

Terms listed (69): 3D Secure; ACMP; Adverse Media Screening; Agentic Commerce; Agentic Commerce Readiness; AI Shopping Agent; American Express; CNP Transaction; Chargeback Ratio; CDD; ECM; EFM; Financial Institutions; Fraud and Compliance Alerts; Friendly Fraud; GMAP; HDA; HECM; High-Risk Merchant; ISO; KYB; KYC; Mastercard BRAM; Mastercard MMP; MATCH List; Merchant Account; MCC; Merchant Disputes Online; Merchant Fraud Prevention; Merchant Monitoring Program (MMP); Merchant onboarding; Merchant Portfolio; Merchant Underwriting; Merchant Verification; Merchant Web Monitoring; Mitigate Risk; Money Laundering; Monitor Merchants; Ongoing Monitoring; Online Fraud Detection; Payment Aggregator; PayFac; Payment Processor; PSP; PCI DSS; PEP Screening; Periodic Review (KYB); QMAP; Reputational Damage; Reserve; Risk Appetite; Risk-Based Approach; Risk Scoring; Sanctions Screening; Suspicious Merchant Activity; Transaction Analysis; Transaction Laundering; Transaction Laundering Detection; Transaction Monitoring; UBO; VAMP; VMSS; Chargeback; Acquirer; Issuer; MMSP; Payment Gateway; Mastercard; Visa.

## Definitions read
- Mastercard MMP: mandatory framework; acquirers, PSPs, PayFacs monitor merchants continuously and document it. Security Rules and Procedures Manual "substantially updated effective January 1, 2026". Duties: pre-transaction scan, ongoing monitoring (BRAM, transaction laundering, MCC mismatch, gated content), resolve issues within 15 calendar days, audit trail.
- MMSP: Mastercard-approved provider performing monitoring for acquirers, PSPs, PayFacs. For merchants onboarded on or after 1 Jan 2026: pre-transaction scan, continuous monitoring, gated content, BRAM and laundering detection, audit documentation, 15-day remediation support. Unapproved vendor "does not satisfy the requirement". "MMP is the mandate. MMSP is the fulfillment mechanism."
- MATCH: confidential Mastercard database of terminated merchants; checked before onboarding; 14 reason codes; five years; a hit is a red flag for investigation, not automatic decline. Visa equivalent named as VRIS.
- Transaction Laundering Detection: finds legitimate accounts processing for undisclosed third parties. Layers: web monitoring, checkout analysis, product and content screening, entity and UBO linkage, case management. Example: MCC 5941 merchant, three undisclosed domains found three months after onboarding.
- VAMP: Visa framework for fraud, disputes, content integrity, "effective April 1, 2025"; consolidates three legacy programs; rolling 30-day windows; alert tiers at 70-80% of a limit, restrictions at 80-90%.
- BRAM: Mastercard framework making acquirers and PayFacs responsible for illegal or brand-damaging activity; fines, forced termination, possible MATCH listing; response "24 hours to several days"; fines "$5,000 to $200,000 per violation" (BRAM page).
- MCC: four-digit code by primary activity; Mastercard calls it Card Acceptor Business Code; high-risk registration programs (Visa HIBR, Mastercard SMR); new generic MCC needs projected annual volume of at least $10 million.
- UBO: natural person who ultimately owns or controls; FATF 25% threshold, some jurisdictions 10% or control-based; re-screen quarterly or annually.
- KYB: six steps: registration, UBO, activity vs MCC, licences, sanctions and adverse media, ongoing monitoring.
- Chargeback: excessive = "exceeding 1.0% of transaction volume or 100 disputes per month"; internal alert near 0.75%.
- High-risk merchant: reserves 10-30% held 90-180 days; enhanced due diligence; dynamic classification.
- ACMP: Mastercard merchant chargeback thresholds, monthly; replaced by GMAP on 1 April 2027.
- ECM: 100-299 first-presentment chargebacks and ratio 1.5%-2.99%, two months; exit after three compliant months.
- HECM: 300+ chargebacks and 3%+, two months; escalating monthly assessments; Issuer Recovery Assessment $5 per chargeback above 300 from month four; six months minimum before downgrade.
- GMAP: effective 1 April 2027; merges EFM, ECM, HECM; combined fraud and non-fraud chargebacks; High Dispute Acquirer 0.5%, Excessive Dispute Acquirer 0.7%; submerchant-level monitoring where available.
- Vendor claims on these pages (unverified): scheme fines reduced "by up to 75%"; VAMP violation rates down 40-60%; at-risk merchants found 10-15 days earlier.

## Inconsistencies on the site (fetch agent)
- MMP updated on 1 Jan 2026 (Mastercard MMP page) vs introduced 1 Jan 2026 (generic MMP page); generic page puts VAMP in the same period, VAMP page says 1 Apr 2025.
- Pre-transaction scan: all merchants (MMP page) vs merchants onboarded on or after 1 Jan 2026 (MMSP, GMAP pages).
- VAMP vs VIRP: VAMP page says VIRP consolidated into VAMP; MMSP FAQ lists them as separate programs.
- BRAM expanded as "Business Risk Assessment and Mitigation" on most pages, "Brand Reputation and Misuse" on the generic MMP page.
- Excessive chargebacks: "1.0% or 100 disputes" (Chargeback page) vs count and ratio both required (ECM page).
- BRAM fines: $5,000-$200,000 (BRAM page) vs "$150,000 or more" historically (MMSP page).
- MCC errors: adult mapped to 7841 and tobacco/e-cigarettes to 5993, which the MCC page defines as video rental and cigar stores.
- HECM fastest exit "about nine months" vs worked example exiting at month ten; $54,000 example total not reconcilable.
- GMAP "5,000+ basis points" for merchant-level threshold (50%) looks like a unit error.
