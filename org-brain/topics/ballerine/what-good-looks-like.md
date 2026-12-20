# What good looks like: Risk Analyst and Risk Manager benchmark

A benchmark drawn from how a competitor, Ballerine, designs merchant risk work. Used by the `risk-analyst` and `risk-manager` agents as a bar for judging Atlas features. It is a competitor bar, not Atlas evidence about our own users.

Sources: [part 1](source/2026-12-20-ballerine-website.md), [part 2](source/2026-12-20-ballerine-website-part2.md); overview in [ballerine-overview](ballerine-overview.md). Tags: [documented] = Ballerine says it ships this; [inference] = our reading of why it matters. Persona pain points stay in `domains/atlas/second-brain/context/personas-risk-analyst-and-risk-manager.md`, which wins on any conflict.

## Risk Analyst: good means
1. [documented] Evidence is gathered before the analyst opens the case: registry data, web presence, adverse media, MCC, site compliance already on the case. [inference] Matches the analyst pain "context sits in other tools".
2. [documented] Every score carries reason codes, a short narrative and source-linked evidence. [inference] An analyst can decide a finding without searching elsewhere.
3. [documented] Only judgment calls reach a person; routine cases resolve by threshold (auto-approve / review / reject). [inference] Answers "many findings end as allowed".
4. [documented] Comments, manual review steps and approvals live inside the case. [inference] Notes colleagues and auditors can read.
5. [documented] Merchant outreach ("Request info") is drafted for the analyst, who reviews before sending. [inference] Less switching to email.
6. [documented] An assistant answers questions about a case in place.
7. [documented] Monitoring alerts say what changed: content update, score shift, compliance flag. [inference] A returning finding should show what is new since the last scan.
8. [documented] Matches show why: the property matched, the reason and a confidence (Blocklist); critical findings escalate, moderate ones queue (high-risk agents). [inference] Triage order is visible, not guessed.
9. [documented] Findings carry what changed, when and why. [inference] History per finding.

## Risk Manager: good means
1. [documented] Rules, thresholds and risk categories are configurable by geography, industry or framework, and apply to the portfolio. [inference] Matches "control of portfolio setup".
2. [documented] Audit trail and explainability on every decision. [inference] Decisions must stand up to an auditor months later.
3. [documented] Card network readiness is built in: initial scan before first transaction, 15-day remediation window, documented evidence (Mastercard MMP from 1 January 2026). Links to [mastercard-bram-and-mmp](../../ingestion/mastercard-bram-and-mmp.md). [inference] Fines land on the acquirer, so the manager needs this proof ready.
4. [documented] PDF reports and API export alongside the UI. [inference] Managers send reports to others.
5. [documented] One unified view across partners or sub-merchants via API, batch or file upload (Partner oversight). [inference] Answers "no portfolio view without manual exports".
6. [documented] Alert and re-evaluation when ownership changes after onboarding.
7. [documented] Review of a merchant against the client's own acceptable use policy (Policy Fit).
8. [documented] Every action auto-logged; blocklist changes keep full version history; immutable logs of governance checks. [inference] A record that is never edited.
9. [documented] Portfolio-wide scoring by risk level and continuous portfolio tracking, with exportable AUP misalignment reports. [inference] Answers "no portfolio view without manual exports".
10. [documented] Pre-onboarding screening of applicants and connected entities against a shared list before a merchant enters the portfolio.

## Market standard practice (from Ballerine's glossary)
Tags: [documented] on Ballerine's glossary; no figures, dates or fines used. 46 of 69 terms read; scheme program pages excluded. Figures differ between pages, so none are used.
- [documented] KYB is a sequence: registration check, owner identification, business activity matched to the merchant category code, licence check, sanctions and adverse media, then ongoing re-verification. A merchant file missing a step is below standard.
- [documented] Ultimate owners are real people who own or control the company, found even when not in public filings, screened, and re-screened on a schedule.
- [documented] Monitoring is continuous, not a one-time check at onboarding; a laundering case is found by combining website monitoring, checkout review, content screening and links between entities.
- [documented] A MATCH hit is a flag to investigate, not an automatic decline. [inference] The analyst needs the hit and the reason in the case, and the decision stays human.
- [documented] High-risk merchants get enhanced due diligence, continuous monitoring and a risk class that changes with behavior, not a fixed list.
- [documented] Schemes expect an audit trail and fast remediation after an identification. [inference] The manager needs the record and the clock.

### More market practice, analyst
- [documented] Alerts are tiered: low flags reviewed by automation, medium by an analyst within a set time, high held and escalated. [inference] The analyst needs severity and a due time on each finding.
- [documented] Screening hits (sanctions, politically exposed people, adverse media) are resolved with a second identifier such as date of birth, and the reason is recorded. [inference] Notes must show why a match was cleared.
- [documented] Adverse media is time-sensitive and gets a decision: decline, escalate, or accept with conditions such as limits and a re-screen date.
- [documented] Website change after approval, volume jump, undisclosed product line, ownership change and refund or decline spikes are the standard triggers. [inference] The finding should name which trigger fired.
- [documented] Transaction laundering is found by linking sites, owners and infrastructure, not one URL at a time.
- [documented] Disputes need evidence kept and a deadline tracked. [inference] Matches the analyst's slow-dispute pain.
- [documented] False positives eat analyst time; the standard answer is tiering and rules by risk, not more alerts.

### More market practice, manager
- [documented] Risk appetite is written down as portfolio limits (loss, chargeback, fraud, exposure to gambling or crypto), reviewed on a cadence, and the portfolio is tracked against them.
- [documented] Merchants are tiered by risk (3 to 5 tiers), with checks, monitoring frequency and review cadence set per tier, and tiers recalibrated periodically.
- [documented] Terms follow the score: reserve, volume cap, review frequency; the score is re-run and terms relaxed when behavior improves.
- [documented] Portfolio view finds hidden links (merchants sharing an address, owner or infrastructure) and caps concentration by segment.
- [documented] Periodic review of existing merchants refreshes ownership, registration, business model, screening; an ownership change triggers extra checks.
- [documented] Alerts fire before a network threshold is hit, not at it. [inference] Answers "card network flags arrive with no warning".
- [documented] Policy and termination rules are written, with graduated actions (notify and re-scan, suspend, terminate). [inference] The manager needs control over which actions analysts can take.

## How the agents use this
- Compare the feature to the points above; name a gap only when a point applies to the feature.
- Cite a point as "[competitor benchmark]". Never present it as Atlas user evidence or quote Ballerine's numbers as fact: they are unverified and inconsistent ([ballerine-overview](ballerine-overview.md)).
- Use the glossary's market-standard practice (below). Do not cite its scheme thresholds, fines or dates: it contradicts itself and our own brain ([ballerine-glossary](ballerine-glossary.md)).
- Do not copy the "agent decides, analyst reviews" model. Atlas analysts decide each finding; judge features against that.
