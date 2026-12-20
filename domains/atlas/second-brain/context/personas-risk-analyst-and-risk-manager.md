# Personas: Risk Analyst and Risk Manager

The two client roles that analyze merchant risk in Atlas. Written 17 Dec 2026 from public research, internal Confluence and Slack (through the Ask G2RS project), MerchantView usage data, client pages in this workspace, and the PRD Jira project. No client interviews were run for this page.

Tags: `[documented]` a source states it; `[verbal]` said in a meeting or Slack; `[hunch]` our inference; `[industry]` public web sources, mostly vendor material.

## At a glance

| | Risk Analyst | Risk Manager |
|---|---|---|
| Job | Works findings, URLs and merchants from a queue of open work | Owns the portfolio and records the business decision on each merchant |
| Atlas rights | Decides findings, snoozes, ignores a store, changes merchant status, turns monitoring on or off, claims merchants | Everything the Analyst can do, plus edit merchant details, reactivate Terminated merchants, assign anyone, remove bulk actions, uncensor evidence, withdraw any dispute |
| Main pain | Volume of findings that end up allowed, and context spread across tools | Card network exposure found late, and manual reporting |
| Main need | Speed and full context inside the finding | Portfolio control and reports they can send |

Sources: Atlas rights [documented] Slack #mlrc-product (15 Nov and 15 Dec 2026), Risk and Actioning PRD.

## Where they work

- Client types: acquirers, PSPs, banks, marketplaces and payment facilitators [documented] AME and CRAM PRD; Intuit as a payment facilitator behind Chase [documented] WT-568.
- Team size: 6 to 17 client users per client in MerchantView: JPMorgan Chase 16, Moneris 17, Adyen 12, Fresno First Bank 10, NAB 6 with 1 to 3 active each month [documented] client usage pages; Mixpanel usage check, Oct 2026.
- G2 staff work inside client accounts too: at JPMorgan Chase 39 G2 staff logged in 848 times against 1,476 client logins; at Fresno First Bank 37 staff logged in 617 times against 690 [documented] client usage pages, May to Nov 2026. These staff are not a persona on this page (PM decision, 17 Dec 2026).
- Titles seen at one client (Payoneer): head of risk and compliance; portfolio risk management in the compliance organisation; line-of-business expert who signs off restricted merchants; product owner for onboarding and merchant risk [verbal] Payoneer QBR, 2 Dec 2026.
- The line between the roles is blurry in MerchantView: in the 90 days to 16 Dec 2026, up to 298 client users held the Supervisor flag and up to 219 did not [documented] Mixpanel, MerchantView Production. Counts are upper bounds; a user whose flags changed counts twice.

## Risk Analyst

### Pain points

1. **Many findings end as allowed.** "Not a violation" is 41% of disputes, and 93% of those are accepted [documented] Dispute Flow Discovery. Moneris resolves 96% of findings as Allowed or Low, Adyen 72% [documented] Mixpanel usage check. Allowed is not the same as a false positive [documented] same source.
2. **Findings come back after every scan** and are reviewed again [documented] Risk and Actioning Discovery.
3. **Context sits outside the product.** Payoneer Checkout analysts check Similarweb and ComplyAdvantage by hand [documented] Payoneer usage page. PayPal underwriting analysts look up merchant category codes by hand on each case [documented] PayPal MCC mismatch discovery. Clients confirm transaction-laundering flags against their own transaction data [verbal] Slack #customer-success, 11 Dec 2026.
4. **Heavy searching and switching.** JPMorgan Chase searched for merchants 5,057 times and Fresno First Bank 5,383 times in six months [documented] client usage pages.
5. **Disputes are slow to file and track**: clients ask for bulk dispute, a status choice on withdrawal (Natixis) and a notice when a dispute is answered (Payoneer) [documented] PRD Jira project; Dispute Flow Discovery.
6. **Feedback on misses goes through spreadsheets and email** (eBay, Adyen) [verbal] Slack #team-marketview-dev.

### Needs

- Faster triage: bulk actions, sort by oldest, snooze by category, fast search. About 25 of 76 client enhancement requests from Jan 2024 to May 2026 ask for this kind of speed or context [documented] PRD Jira project; grouping by role is [hunch].
- Full context on the finding: merchant category code, finding date, merchant ID, evidence for every merchant, attached documents.
- History of each finding: JPMorgan Chase opened finding change logs 3,970 times and Fresno First Bank 2,133 times in six months [documented] client usage pages.
- Notes that colleagues and auditors can read: Fresno First Bank added 1,875 finding notes and 2,441 merchant notes in six months [documented] Fresno usage page.

### Journey

1. Work arrives: a scheduled scan, a new merchant, an adverse-media hit, a snooze that ends, or a dispute set to "Additional Info Required" [documented] Risk and Actioning Discovery; AME and CRAM PRD; Dispute Flow Discovery.
2. Filter to what needs action and open high-risk merchants [documented] Risk and Actioning Discovery.
3. Review evidence, open the website, read the finding's history [documented] client usage pages.
4. Decide each finding: Risk, No Risk, snooze, or dispute, with a note [documented] Risk and Actioning Discovery.
5. Set the merchant's status with a reason code, pause monitoring, or deboard [documented] same source.
6. The merchant reopens when a new scan finds something new [documented] same source.

## Risk Manager

### Pain points

1. **Card network flags arrive with no warning.** Visa flagged an Intuit merchant; Chase told Intuit of a possible $50,000 fine with a short deadline and did not share the notice. The merchant had no critical or high findings in MerchantView before [documented] WT-568.
2. **Fines land on the acquirer**, for non-compliant transactions and for wrong merchant category codes [documented] Mastercard Methodology; MCC Grouping Rationale.
3. **Mastercard MMP reporting is reconciled by hand.** G2 files the MMP report by the 5th of each month, and the client supplies the date each finding was resolved [documented] MMSP page; Risk and Actioning Discovery.
4. **No portfolio view without manual exports** [documented] Dashboard PRD.
5. **Decisions must stand up to an auditor or regulator** months later [documented] Activity Log PRD.

### Needs

- Reports they send to others: findings and resolution, billing, merchant exports, MCC, notes and country columns. About 20 of the 76 enhancement requests ask for reports or portfolio setup [documented] PRD Jira project; grouping by role is [hunch].
- Control of portfolio setup: custom rules, a locked risk matrix for chosen portfolios, scan cadence, merchants grouped under one client [documented] PRD Jira project.
- A record of every action: who, when, what changed and why, never edited, kept 7 years [documented] Activity Log PRD; User and Roles PRD.
- Work assignment, at some clients: Fresno First Bank assigned findings 1,743 times in six months, JPMorgan Chase 51 times [documented] client usage pages.
- A portfolio dashboard is not proven: JPMorgan Chase opened the executive dashboard 59 times and Fresno First Bank 70 times in six months, and one client (Adyen) asked for a KPI dashboard [documented] client usage pages; PRD Jira project.

### Journey

1. Receives the "Results released" email, sent to Risk Managers by default [documented] Slack #mlrc-product, 9 Dec 2026.
2. Assigns merchants to analysts, where the client splits work [documented] client usage pages.
3. Handles actions only a Manager can take: reactivate, edit merchant details, withdraw any dispute [documented] Slack #mlrc-product.
4. Responds to card network cases through the acquirer [documented] WT-568.
5. Downloads reports for the MMP report, auditors and internal use [documented] User and Roles PRD; MMSP page.
6. Reviews the portfolio and tunes rules [hunch]; no source shows how often.

## Open gaps

- Reporting lines and a day in the life: only Payoneer gives partial evidence. Needs client interviews or call recordings (Gong is not connected).
- "High-risk actions" that need a Manager are not defined [documented] Slack #mlrc-product, 6 Sep 2026. PM decision.
- WebShield and Single Platform use by role: not tracked in usage data.
- Atlas usage data has no role field, so Atlas use cannot be split by role.

## Sources

- Confluence: Risk and Actioning PRD and Discovery; User and Roles Management MVP PRD; Dispute Flow Discovery; Activity Log PRD; Dashboard PRD; AME Integration and CRAM PRD; MMSP Mastercard MMP Program; Mastercard Methodology; MCC Grouping Rationale; Agentic Solutions Customer Usage Check (Mixpanel), Oct 2026.
- Jira: WT-568; PRD project enhancement requests PRD-1371 to PRD-1448.
- Slack: #mlrc-product, #customer-success, #team-marketview-dev.
- Mixpanel: MerchantView Production, User Roles breakdown, 90 days to 16 Dec 2026.
- Workspace: client usage pages for JPMorgan Chase and Fresno First Bank; Payoneer pain points and QBR notes; PayPal MCC mismatch discovery; Adyen feedback session, 11 Jun 2026.
- Public research [industry]: job postings and vendor guides on merchant risk roles, card network monitoring programs and the MATCH list.
