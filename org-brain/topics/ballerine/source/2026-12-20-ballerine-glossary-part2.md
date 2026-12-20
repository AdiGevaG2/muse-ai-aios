# Ballerine glossary read, part 2, 2026-12-20

Raw capture. Fetch-agent paraphrase of 30 pages under https://ballerine.com/glossary/ (card scheme program pages excluded). Continues [glossary part 1](2026-12-20-ballerine-glossary.md). Ballerine's own explanations; figures unverified and inconsistent between pages.

## Onboarding / KYB
- merchant-onboarding: identity and legitimacy checks, mapping related storefronts and entities, automated screening, monitoring triggers set at approval.
- merchant-verification: legal entity, owners or controllers (UBO at 25%+), preliminary business-model fit. Vendor claim: over 80% auto-approved.
- merchant-underwriting: five parts: ownership and key management background, MCC classification, financial review, digital footprint and ecosystem mapping, risk-based terms. Example: CBD merchant approved with 10% rolling reserve, monthly limits, quarterly reviews.
- know-your-customer-kyc: identity at account opening, then sanctions, PEP, adverse media; tiered checks; periodic refresh. Figures: initial match rates 5-15%; abandonment 30-40% when flows are poor; SLAs under 60 seconds auto-approve, under 4 hours manual, 24-48 hours enhanced due diligence; watchlists rescreened at least monthly.
- customer-due-diligence-cdd: standard vs enhanced (adds owner verification down to people, source of funds and wealth, lower alert thresholds). Sanctions match confidence typically 80-90%, manual review for ambiguous.
- sanctions-screening: merchant, owners, directors, key management against OFAC, EU, UN, UK lists at onboarding and continuously; audit trail at least five years; example: date of birth cleared a name collision.
- pep-screening: PEP status triggers enhanced due diligence; matches above about 70% similarity go to manual review; former PEPs de-escalated after 12-18 months; re-screen quarterly or semi-annually.
- adverse-media-screening: news, court, regulator sources at onboarding and ongoing; escalation categories (auto-decline, escalate, accept with conditions). "Adverse media is time-sensitive." Example: GBP 8,000 consumer claim, approved with 90-day velocity limits, weekly chargeback review, re-screen in six months.

## Monitoring
- ongoing-monitoring: triggers: chargeback ratio, volume deviation, adverse media, ownership change, website change. High-risk reviewed quarterly, low-risk annually. Example: 300% volume rise over two weeks plus undisclosed product line.
- monitor-merchants: five practices; example triggers chargebacks above 0.9%, volume up over 150% month on month; high-risk checks daily or weekly, lower-risk monthly; example kratom listings led to a 48-hour removal notice.
- merchant-web-monitoring: "Merchants can change their business after approval." Scan weekly or biweekly (high), monthly (medium), quarterly (low). Tier 1 notify and re-scan after 7 days; Tier 2 suspend processing; Tier 3 terminate and freeze funds.
- transaction-monitoring: volume spikes, unusual amounts, high declines, risky-country purchases, profile mismatches; supports SAR reporting.
- transaction-analysis: payment data cross-referenced with website and business model; auto-escalate on MCC-website mismatch, analyst review for volume anomalies, enhanced monitoring for low severity.
- fraud-and-compliance-alerts: four alert categories; medium severity assigned within 24 hours, high gets immediate hold; volume deviation 200% over 7-day average; declines above 15-20%.
- periodic-review-kyb: scheduled refresh of ownership, registration, signatories, model, transactions, screening, financials; high-risk quarterly or semi-annual, medium annual, low biennial. Example: co-founder sold 50% to a holding company, triggered enhanced due diligence and temporary limits.
- card-not-present-cnp-transaction: higher fraud and chargeback exposure; controls CVV, AVS, device fingerprint, behavioural analytics; example chargebacks 0.4% to 1.8% in two weeks after 3DS2 disabled.
- online-fraud-detection: before, during, after transaction; fraud merchants, laundering, synthetic identities, portfolio drift. Figures: USD 48 billion losses (year differs between text and URL).
- chargeback-ratio: chargebacks / transactions; networks commonly enforce 0.9-1.0%; internal warning 0.65%; fees USD 20-100 per dispute.

## Scoring / policy
- risk-based-approach: 3-5 tiers, controls per tier, automated scoring, review and escalation workflows, periodic recalibration; about 80% of diligence hours to the 20% highest-risk merchants; quarterly tier review.
- risk-scoring: numeric score, tiers (low, medium, high, prohibited), 15-25 features (MCC, geography, processing history, maturity, financials, ownership). Example: 65/100 gave 10% reserve for 180 days and USD 100,000 monthly cap; re-scored 40/100 after 90 days, reserve 5%, cap USD 300,000. Review: high monthly, medium quarterly, low annually.
- risk-appetite: accepted risk defines portfolio mix, thresholds, controls. Illustrative limits: 0.75% max chargeback ratio, 0.10% max fraud rate, 15% cap on gambling and crypto volume; reviewed quarterly or semi-annually.

## Analyst work
- suspicious-activity: low flags automated review; medium manual review within 24-48 hours; high settlement hold and compliance escalation. Velocity 3-5x baseline; declines above 15-20%; structuring just under USD 10,000; refunds above 10-15%; teams may spend 40-60% of time on false positives; SAR within 30 days.
- money-laundering: placement, layering, integration; controls: enhanced due diligence at onboarding, real-time monitoring, behavioural analysis, re-evaluation, SAR escalation. Example: average ticket fell from USD 150 to under 10, USD 1.2 million in two weeks.
- transaction-laundering: approved merchant processes for an undisclosed third party; detection by website monitoring, pattern analysis, ownership and infrastructure mapping, re-screening.
- friendly-fraud: valid transaction disputed; burden of proof on merchant; controls: clear descriptors, evidence retention, repeat-offender tracking, pre-dispute alerts, representment workflows; representment deadlines often 7-10 days.

## Manager / portfolio work
- merchant-portfolio: segmentation, entity mapping, metric tracking vs network thresholds, exposure caps, drift analysis; alerts at 70-80% of thresholds. Example: 18 of 2,400 merchants shared one address (USD 4.2M a month); seven offboarded, about USD 800,000 chargebacks avoided.
- reserve: rolling, fixed, upfront, hybrid; rolling 5-15% released at 60, 90 or 120 days; raise if chargebacks above 0.75%, lower if below 0.5% for two periods; review quarterly (high-risk).
- reputational-damage: fines, client attrition, harder scaling; prevention: layered underwriting, continuous monitoring, termination policy, transparency with networks, automation.
- mitigate-risk: chargebacks above 0.9% to watch list or reserve; above 1.5% manual review or suspension; policy review quarterly or biannually.
- merchant-fraud-prevention: layers: KYB, AI web analysis, risk intelligence, transaction monitoring, MATCH screening. Vendor claims: 60-second API, up to 90% fewer false positives.

## Inconsistencies (fetch agent)
Review intervals differ by page (high-risk: monthly, quarterly, semi-annual, annual); Visa threshold 0.9% vs 1.0%; internal chargeback triggers 0.65/0.75/0.9/1.5%; volume-spike triggers 150%, 200%, 3x, 3-5x; fee range USD 15-100 vs 20-100; medium-alert time 24h vs 24-48h; MMSP expanded three ways; travel and crypto in high-risk lists vary; AML directive citations vary (4th, 5th, 6th). Vendor claims unverified: over 80% auto-approval, fines down 75%, false positives down 90%, 60-second API.
Not fetched: KYB, UBO, MATCH, MMP, VAMP, BRAM pages (covered in part 1 or excluded).
