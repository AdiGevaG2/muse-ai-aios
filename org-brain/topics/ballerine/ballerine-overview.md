# Ballerine overview

Ballerine is a G2RS competitor selling AI-agent merchant risk: onboarding, underwriting, monitoring, partner oversight, AUP checks, and a Mastercard-certified monitoring offer, to acquirers, PSPs, banks, payfacs and marketplaces.

Sources: [part 1](source/2026-12-20-ballerine-website.md), [part 2](source/2026-12-20-ballerine-website-part2.md). Every claim below is [documented] as Ballerine's own marketing, not verified.

## What they sell
- [documented] Lifecycle suite: Onboarding, Underwriting, Monitoring, Partner oversight, Policy Fit, KYB and Ownership, Scam and Fraud API, Mastercard MMSP compliance. Same buyer segments as [g2rs-solution-suite](../../ingestion/g2rs-solution-suite.md).
- [documented] Lead message: "Agents do the gathering. Only the judgment calls reach a person." The pitch is fewer human touches per case, where [g2rs-positioning-and-differentiators](../../ingestion/g2rs-positioning-and-differentiators.md) leads with risk as growth.
- [documented] Delivery: case management UI, API (sync or async), PDF reports; white-label option.

## Where they overlap with G2RS
- [documented] Website monitoring for transaction laundering, prohibited content, card-scheme violations ([transaction-laundering](../../ingestion/transaction-laundering.md), [mastercard-bram-and-mmp](../../ingestion/mastercard-bram-and-mmp.md)).
- [documented] Claims Mastercard MMP certification ("one of five solutions globally", fine relief "up to 75%" on home, "up to 70%" on two other pages). G2RS is also an MMP vendor per [mastercard-bram-and-mmp](../../ingestion/mastercard-bram-and-mmp.md).
- [documented] MCC classification and website compliance checks (T&Cs, privacy, SSL) at underwriting.

## What they claim that G2RS pages do not
- [documented] Policy Fit: the client's own acceptable use policy evaluated per merchant, under 1 minute each.
- [documented] Ownership mapping through multiple layers and an alert on later ownership change.
- [documented] Risk assessment from company name and address with no URL.
- [documented] AI-drafted outreach to the merchant, reviewed by the team before sending.
- [documented] Reason codes and source-linked evidence on every severity rating.
- [documented] Transaction behaviour signals: velocity, refund and chargeback drift.

## Reading the claims
- [inference] Numbers are marketing and internally inconsistent: fine relief 75% vs 70%; decision time under 60 seconds (Fraud API) vs under 8 minutes (underwriting FAQ); logo sets differ by page. Do not quote them as fact.
- [inference] Strongest claim to test against Atlas: ">94% of AI decisions accepted by expert underwriters", because it frames the analyst as reviewer of agent decisions, the opposite of Atlas, where the analyst decides each finding.
- Unknown: pricing, funding, headcount, named KYC vendors, open source (none found).

## Product detail from the second read
- [documented] Company Analysis: risk analysis for merchants with no website (POS, SMB, offline) from registries, ownership, filings, location, watchlists; "tens of thousands of merchants per month with minimal analyst involvement"; one-click AUP misalignment report.
- [documented] Blocklist: shared list across clients; screens applicants and connected entities (shared registrations, reused domains, same operator); each match shows property, reason, confidence; full version history; imports Mastercard MATCH and partner lists. The page says MATCH covers terminated merchants only.
- [documented] Transaction analysis: sends MIDs plus URLs (no PII), compares MCC and volume with the live web footprint, returns one Low/Medium/High rating per merchant; claims "zero" rules to configure.
- [documented] High-risk vertical agents: CBD, adult, gaming, forex, pharma, crypto, IP rights, nutraceuticals, each with licence or age checks; critical findings auto-escalate, moderate ones queue for an analyst. Compare [adult-and-ai-merchants](../../ingestion/adult-and-ai-merchants.md), [gambling-and-miscoding](../../ingestion/gambling-and-miscoding.md), [e-cigarettes](../../ingestion/e-cigarettes.md).
- [documented] GoSignal: pre-submission website check for sales teams (allowed / restricted / prohibited against the AUP, MCC suggestion).
- [documented] Agentic commerce: readiness and ongoing governance of merchants selling through AI agents, for PSPs.
- [documented] Banking page: "replace spreadsheets and scattered notes with structured case management", every action auto-logged.

## More inconsistencies
- [inference] Mastercard program is named MMP, MMSP and "Merchant Monitoring Program (MMSP)" on different pages.
- [inference] "No rules to write" (transaction analysis) vs configurable rule sets (high-risk, fintech).
- [inference] One testimonial stat block repeated on banking, fintech and marketplaces pages; CTA copy errors ("bank", "Marketplace"). Treat stats as boilerplate.

Their card scheme explainers: [ballerine-glossary](ballerine-glossary.md).

See [what-good-looks-like](what-good-looks-like.md) for the bar this sets for analyst and manager work.
