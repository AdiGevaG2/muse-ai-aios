<!-- Raw source. Pasted by the PM on 15 Dec 2026. Research summary, not legal advice. Stored as received; do not edit. -->

The need comes from rules that require acquirers to monitor merchants continuously and then prove they did, plus a liability standard that punishes processors who ignored warning signs. The scan history is that proof. (This is a research summary, not legal advice.)

1. Card-brand rules require ongoing monitoring that can be demonstrated

Mastercard MMP: Since Jan. 1, 2026, newly onboarded merchants have been required to undergo a website scan before their first transaction, and persistent monitoring after that must also cover restricted, members-only areas of merchant websites. The updated rules require acquirers to demonstrate deeper visibility into merchant activity. Mastercard's manual describes MMSP registration, initial scans, persistent monitoring, and reporting requirements. Our internal page adds that providers must send acquirers a complete and accurate monthly report [1]. www.legitscript.com +2
Mastercard timelines: If a monitoring provider flags something during the initial scan, the acquirer has 15 days to investigate and remediate. The date of each scan and what it found is what shows those deadlines were met. chargeflow
Visa VIRP: For Tier 1 and Tier 2 merchants, the acquirer must do enhanced due diligence, attest to Visa, monitor on an ongoing basis, and register the merchant. VIRP also increased the work acquirers must do to prove their controls. chargeflow
Visa VARS: The Visa Rules hold the acquirer responsible for merchant and third-party agent oversight and for any losses either one causes. VARS includes a process for control reviews, followed by remediation. usa.visa.com review.visa.com

2. Card-brand notices and investigations
When Visa detects potentially illegal activity, it acts through the acquirer to investigate, and it can require the merchant to be terminated if the merchant can't comply. In those reviews, acquirers are expected to pull website content alongside transaction and chargeback records (the review can include onboarding files, transaction records, website content, billing descriptors and merchant communications). A scan history lets the client show what was on the site, when, and how they responded. This is the "card-brand notice" use case behind our WT investigation tickets. review.visa.com cside

3. Bank regulators examine merchant monitoring

In the US, the OCC's Merchant Processing booklet guides bank examiners and bankers on merchant processing activities. It sets the OCC's expectations for sound risk management and controls, and establishes examination procedures. occ occ.treas.gov
OCC guidance on processors says that initial due diligence, effective underwriting, and ongoing account monitoring are critical for bank safety and soundness and consumer protection. occ
For AML-related records, the BSA generally requires a bank to keep most records for at least five years. The BSA doesn't name website scans specifically. However, monitoring evidence that supports risk decisions is usually kept on similar retention schedules. bsaaml.ffiec.gov

4. Legal liability ("knew or should have known")
The FTC has kept pursuing processors that ignored red flags.

Humboldt Merchant Services will pay $12 million and is permanently banned from processing for merchants with a heightened fraud risk. ftc
Paddle was ordered to implement effective client screening and monitoring, and provide periodic reporting about merchant-clients' transactions. ftc
In an October 2026 settlement, the FTC's stated standard may reduce the risk that a processor is held liable solely for a merchant's fraud, where the processor kept and followed reasonable underwriting and monitoring procedures and had no reason to know of the misconduct. gtlaw

A timestamped scan history is how a client shows it had and followed reasonable monitoring. The flip side also holds: departing from written onboarding rules after staff spot merchant-specific warning signs may support an inference of knowledge or conscious avoidance. That makes it important to record how each finding was handled, which is the Activity Log side of the problem. gtlaw

What this means for the product
Clients don't only need the current state of a merchant. They need to answer three questions after the fact: "what did we know, when, and what did we do?" That covers scans and evidence over time, plus the actions taken on them. Requirements differ by region (for example EU and UK AML rules have their own retention periods). Compliance or Legal should confirm specific retention periods before the history store is designed.
