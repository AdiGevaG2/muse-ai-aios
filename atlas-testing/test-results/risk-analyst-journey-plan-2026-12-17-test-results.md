# Risk Analyst journey test results

Atlas: https://app.g2rs.ai, org MLRC Playground Prod, portfolio Atlas Testing. Run Dec 17 to Dec 18, 2026, as adi.geva@g2risksolutions.com (the PM's own Org Admin user, playing both roles; one user only). Plan: atlas-testing/test-plans/risk-analyst-journey-plan.md.

Counts: Pass 8, Fail 0, Needs PM 5, Blocked 1, Not run 2.

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| S1 | Invite analyst user | Not run | PM decision: no test users, the PM's own user plays both roles | |
| S2 | Invite and create password | Not run | PM decision: no test users, the PM's own user plays both roles | |
| RA1 | Filter To Review, search "Redbird" | Pass | 27 > "26 Merchants" (status filter needs Apply) > "1 Merchant", Redbird | [RA1](screenshots/rajourney-RA1-filter-search.png) |
| RA2 | Open Redbird, open a finding | Pass | Tabs Overview, Comments, Dispute, Logs | [RA2](screenshots/rajourney-RA2-redbird.png) |
| RA3 | Marijuana Risk > Low; Prescription Drug No Risk | Pass | After reload: Marijuana Risk, Client Risk Low; Prescription Drug No Risk, Client Risk No Risk. Client Risk in the open row updated only after reload. Reverted to To Review, Marijuana Client Risk Critical again | [RA3](screenshots/rajourney-RA3-after-reload.png) |
| RA4 | Comment on RA3 finding | Needs PM | Comment shows "adi.geva@g2risksolutions.com", "Just now" (email, not a name). Manager read needs a second user. Comment cannot be deleted in Atlas, so it stays | [RA4](screenshots/rajourney-RA4-comment.png) |
| RA5 | Snooze Greenfox finding 1 month, un-snooze | Pass | Reason required (Snooze disabled while empty); "Finding snoozed", "Snooze ends Jan 18, 2027"; "Finding un-snoozed", decision To Review | [RA5](screenshots/rajourney-RA5-snoozed.png) |
| RA6 | Dispute Bluecat finding, withdraw | Needs PM | Not run: source is disputes-plan.md (HLD); no product doc | |
| RA7 | Dispute "Need an explanation", answer in ADISP | Needs PM | Not run: same reason as RA6 | |
| RA8 | Redbird To Review > In Process > Approved | Pass | Toasts "Merchant status changed to In Process. Risk and monitoring are unchanged." and "...to Approved...". Set back to To Review | |
| RA9 | Assign Redbird and Greenfox to yourself | Pass | "2 merchants were assigned"; both show adi.geva@g2risksolutions.com. First try "Couldn't assign 2 merchants" (network error in console), retry worked. All four test merchants set back to Unassigned at the end | [RA9](screenshots/rajourney-RA9-assigned.png) |
| RA10 | Rescan Redbird | Blocked | No rescan control: Merchant actions has Stop Monitoring, Generate Merchant Summary Report, View Logs; URL menu has "Snooze whole URL" | |
| RA11 | Finding Logs tab, Redbird activity log | Pass | Finding log: "Comment added", "Status changed ... To Review → Risk · Risk level: Low" with user and time. Merchant log: status and assignee changes with old → new. Finding decisions are only in the finding log | [RA11](screenshots/rajourney-RA11-finding-logs.png) |
| RA12 | Edit Greenfox details as Analyst | Needs PM | This Org Admin user sees the edit pencil and Save works (reverted) | |
| RA13 | Manager-only actions as Analyst | Needs PM | "Reactivate merchant" offered on a Terminated merchant; bulk bar offers only "Assign to"; withdraw not run | |
| RA14 | Filter with no match | Pass | Status Terminated: "0 Merchants", "No results found", link "Clear filters", no error | [RA14](screenshots/rajourney-RA14-empty.png) |

## Needs PM

**RA4**: https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6 (Redbird). Steps: 1. Open Redbird. 2. Click the Marijuana Indication row. 3. Open the Comments tab. 4. Type "[Atlas test] RA4 comment on Marijuana finding", click send. Expected (plan RA4): comment shows the analyst's name and time; the manager test user can read it. Actual: author "adi.geva@g2risksolutions.com", time "Just now"; second user not available. Screenshot: RA4 above.

**RA6, RA7**: Bluecat, https://app.g2rs.ai/#/merchants/09b8052d-bfbd-481d-85ac-5f72279fc2ce. Not run. Expected comes from disputes-plan.md, built on an HLD, which the Dec 18 rule does not allow. Need a product doc (Confluence space UP) or drop the rows.

**RA12, RA13**: Greenfox, https://app.g2rs.ai/#/merchants/c9371e74-440b-4680-93c5-98e02c80f9c1. Role limit cannot be checked with one Org Admin user. Seen: Merchant Details tab has an edit pencil and Save is accepted; Bluecat (Terminated) offered "Reactivate merchant".

## Blocked

RA10: no rescan control in Atlas for this user (see table).
