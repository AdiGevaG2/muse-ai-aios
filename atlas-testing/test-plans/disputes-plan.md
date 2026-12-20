# Atlas test plan: finding disputes, end to end

Source of expected behavior: Confluence "HLD: Finding Disputes (RT-1635)", as-built Dec 08 2026 (Rocket space, page 4354408452), and "HLD: Dispute Emails (RT-1696)". Not yet verified against a running Atlas. Only behavior the HLD lists as live in prod is tested: phase 1, the AI suggestion for Support, and dispute emails. Not live and not tested: the dispute Activity Log, disputes in reports, Finding Stale, and the customer API.

## Setup

- Atlas: https://app.g2rs.ai, org MLRC Playground Prod, portfolio Atlas Testing.
- Test merchants only: Redbird, Greenfox, Silverwolf, Bluecat (links in atlas-testing/test-results/atlas-platform-sanity-plan-2026-12-17-test-results.md).
- Jira: service desk project ADISP ("Atlas Disputes", prod), queue https://g2rs.atlassian.net/jira/servicedesk/projects/ADISP/queues/custom/5797. G2RS Support's side is played in Jira.
- Before the run, assign each test merchant used to the PM's own user, so dispute emails reach only the PM (emails go to the submitter and the merchant's assignee).
- Each ticket summary starts with "[Atlas test]" where Atlas allows, so Support can tell test tickets apart.
- After the run, set every changed finding back to its original decision.

## Submit

| # | Test | Expected | Actual |
|---|---|---|---|
| D1 | Open a finding on a test merchant, choose Dispute finding, reason "Not a violation", add a rationale, submit | Stage Submitted; Disputed badge on the row; finding decision and risk unchanged | |
| D2 | In ADISP, find the ticket for D1 | One ticket, status Submitted, label atlas-dispute-{id} and atlas-env label; store URL on the ticket | |
| D3 | Read the ticket comments | An internal AI suggestion comment (outcome and draft reply); not visible in Atlas | |
| D4 | Check the PM's email | Email for the submitted dispute | |
| D5 | Try to dispute the same row again | Blocked: one open dispute per row | |
| D6 | Bulk-select 2 findings on one merchant, dispute them together | 2 disputes, 2 tickets sharing an atlas-batch label | |

## Support works the ticket

| # | Test | Expected | Actual |
|---|---|---|---|
| D7 | In Jira, move the D1 ticket to In Progress | Atlas shows In Progress within seconds; email | |
| D8 | In Jira, add an internal note | Not shown in Atlas | |
| D9 | In Jira, move to Additional Info Required with a comment shared with the customer (Reply to customer) | Atlas shows Additional Info Required, the badge turns amber ("needs your reply"), the shared comment shows as from G2RS Support; email | |
| D10 | In Atlas, reply to the thread | Reply appears in Jira under "Customer reply in Atlas:" without the customer's name; stage stays Additional Info Required; a new AI suggestion comment is added | |
| D11 | In Jira, move back to In Progress, then Accept | Atlas shows Accepted; badge cleared; finding decision No Risk; risk recalculated; email | |

## Other outcomes

| # | Test | Expected | Actual |
|---|---|---|---|
| D12 | New dispute, reason "Wrong business model"; in Jira accept with decision Risk | Finding decision Risk | |
| D13 | New dispute; in Jira, Reject | Atlas shows Rejected; finding unchanged | |
| D14 | On the D13 row, Dispute again | Rationale required; the new ticket links to the old one ("Relates") | |
| D15 | New dispute, reason "Need an explanation"; in Jira, Answer from In Progress | Atlas shows Answered; finding unchanged | |
| D16 | In Jira, try Answer from Additional Info Required | Not possible: Answered only from Submitted or In Progress | |

## Withdraw

| # | Test | Expected | Actual |
|---|---|---|---|
| D17 | New dispute; in Atlas, Withdraw and pick the decision to keep | Stage Withdrawn; decision as picked; ticket moves to Withdraw Dispute; email | |
| D18 | Try to withdraw a dispute already Accepted | Not possible: conflict | |
| D19 | After Accepted, Answered or Withdrawn, dispute the row again | New dispute allowed | |

## Filters and rules

| # | Test | Expected | Actual |
|---|---|---|---|
| D20 | Merchant list: Disputed filter | One option per stage; filtering by a stage shows merchants whose latest dispute is in it | |
| D21 | Inside a merchant: Disputed filter | Same, on findings | |
| D22 | On the Accepted row from D11, snooze, then un-snooze | Decision stays No Risk (does not return to To Review) | |
| D23 | After a dispute outcome, change the decision by hand | The hand change stands (last action wins) | |
