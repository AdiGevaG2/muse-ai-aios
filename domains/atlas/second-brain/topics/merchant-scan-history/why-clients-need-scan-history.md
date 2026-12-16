# Why Clients Need Merchant Scan History

Clients must monitor merchants continuously and later prove they did. A timestamped scan history, with the action taken on each finding, is that proof. Research summary, not legal advice. Source: `source/2026-12-15-scan-history-regulatory-need-research.md`.

## The question clients must answer

After the fact, a client must answer: "What did we know, when, and what did we do?" The current state of a merchant does not answer it. It takes scans and evidence over time, plus the actions taken on each finding. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## Card-brand rules: monitoring that can be shown

- **Mastercard MMP:** Since 1 Jan 2026, a newly onboarded merchant needs a website scan before its first transaction. Ongoing monitoring must also cover restricted, members-only areas of the site. Acquirers must show deeper visibility into merchant activity. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- **Mastercard monthly report:** Monitoring providers must send acquirers a complete and accurate monthly report. The source cites an internal page for this. [documented] `source/2026-12-15-scan-history-regulatory-need-research.md`
- **Mastercard 15-day window:** If the initial scan flags something, the acquirer has 15 days to investigate and fix it. The date of each scan and what it found show the deadline was met. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- **Visa VIRP:** For Tier 1 and Tier 2 merchants, the acquirer must do enhanced due diligence, attest to Visa, monitor continuously, and register the merchant. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- **Visa VARS (Visa Acquirer Risk Standards):** Visa holds the acquirer responsible for merchant and agent oversight and for their losses. VARS includes control reviews followed by remediation. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## Card-brand investigations

When Visa detects possibly illegal activity, it investigates through the acquirer and can require the merchant to be terminated. The review can include onboarding files, transaction records, website content, billing descriptors, and merchant communications. Scan history shows what was on the site, when, and how the client responded. The source ties this to the "card-brand notice" use case behind WT investigation tickets. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## Bank examiners

- The OCC Merchant Processing booklet sets examiners' expectations for merchant processing risk management. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- OCC guidance calls initial due diligence, underwriting, and ongoing monitoring critical for safety and soundness. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- The BSA requires most AML records to be kept at least five years. It does not name website scans. Monitoring evidence behind risk decisions is usually kept on similar schedules. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## Liability: "knew or should have known"

- The FTC keeps pursuing processors that ignored red flags. Humboldt Merchant Services will pay $12 million and is banned from processing for high fraud-risk merchants. Paddle was ordered to screen and monitor clients and report periodically. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- An October 2026 settlement suggests a processor that kept and followed reasonable underwriting and monitoring, with no reason to know of the fraud, faces less risk of liability for a merchant's fraud. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`
- Departing from written onboarding rules after staff spot warning signs may support an inference of knowledge. So the record of how each finding was handled matters as much as the scan itself. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## What this means for Atlas

- Scan history is the evidence half; the record of actions on each finding is the other half. [hunch] Links: [[merchant-scan-history]] feature, Activity Log.
- Atlas scan history starts on 10 Dec 2026, the first date log entries hold a scan ID (PM decision, 15 Dec 2026). A five-year retention expectation means the gap before that date stays permanent for those scans. [hunch]
- Retention periods differ by region (EU and UK AML rules have their own). Compliance or Legal should confirm them before the history store is designed. [industry] `source/2026-12-15-scan-history-regulatory-need-research.md`

## Links

- [[crawler-capability-gaps]]: the Mastercard rule on members-only areas matches the login-gated content gap.
- [[go-policy-analysis-vars-fiserv]]: name clash. There, "VARS" is the component name of GO's Policy Analysis report. Here it is Visa's acquirer risk program.
- [[change-detection]]: what changed on a merchant site between scans.
- [[finding-disputes]]: how a finding's handling is recorded.
