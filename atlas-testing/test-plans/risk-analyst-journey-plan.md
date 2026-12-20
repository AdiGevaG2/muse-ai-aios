# Risk Analyst journey test plan (basic)

Checks whether Atlas supports the Risk Analyst's daily journey and needs, signed in as a client user with the Risk Analyst role. Rows come from the persona page (domains/atlas/second-brain/context/personas-risk-analyst-and-risk-manager.md). Rights come from the production role setup (evercompliant/terraform, marketview/permit.io-resources/prod/permit-roles.tf, read Dec 17 2026). What Atlas shows comes from the platform sanity run of Dec 17 2026 (atlas-testing/test-results/atlas-platform-sanity-plan-2026-12-17-test-results.md). Features not live in production are left out. Record the actual result in the last column.

## Setup

- Atlas: https://app.g2rs.ai, org MLRC Playground Prod, portfolio Atlas Testing.
- Test merchants only: Redbird, Greenfox, Silverwolf, Bluecat.
- Test users: one with the role "Risk Analyst - External" (created in S1 and S2) and one with "Risk Manager - External" (created in the Risk Manager plan). Both use email addresses the PM owns and have access to Atlas Testing only.
- Disputes go to Jira service desk project ADISP. Start each rationale with "[Atlas test]". The full dispute flow is in disputes-plan.md.
- After the run, set every changed finding, status and assignee back to its value before the run. Keep both test users for later runs.

## Tests

| # | Capability | Feature folder | Sanity check | Expected | Actual |
|---|---|---|---|---|---|
| S1 | Settings: users and roles [A49] | code: marketview-portal features/settings/pages/UsersAndRoles | As Org Admin, invite the analyst test user with role "Risk Analyst - External" and portfolio Atlas Testing | User listed with that role and portfolio. If the role cannot be assigned, stop the run and tell the PM | |
| S2 | Invite and create password [A51] | code: marketview-portal components/pages/Auth/CreatePassword | Open the invite email, set a password, sign in | Signed in; Merchants list shows Atlas Testing merchants only | |
| RA1 | Merchants list, filters, sort [A23] | ui-alignments-merchants | Filter the list to status To Review, then search "Redbird" | List narrows each time; Redbird found | |
| RA2 | Findings list and detail [A10] | atlas-scan-batch-and-findings-behavior | Open Redbird, open one finding | Evidence opens inside the finding, with tabs Overview, Comments, Dispute, Logs | |
| RA3 | Finding decision and risk update [A42] | code: marketview-portal features/MerchantDetails/pendingRisk | On a Redbird finding, set decision Risk > Low; on a second finding, set No Risk | Each decision saved and shown after reload; Client Risk updates | |
| RA4 | Comments [A37] | existing-merchant-management | Add a comment on the RA3 finding | Comment shows the analyst's name and time; the manager test user can read it | |
| RA5 | Snooze a finding [A36] | finding-decision-across-scans | Snooze a Greenfox finding for 1 month with a reason, then un-snooze it | Snooze needs a reason; the finding shows snoozed, then open again | |
| RA6 | Finding disputes, submit and withdraw [A29] | disputes-plan.md D1, D17 | Dispute a Bluecat finding with reason "Not a violation", then withdraw it and keep the current decision | Stage Submitted with a Disputed badge, then Withdrawn; the ADISP ticket moves to Withdraw Dispute | |
| RA7 | Finding disputes, answer from G2RS [A29] | disputes-plan.md D15 | Dispute a Bluecat finding with reason "Need an explanation"; in ADISP, move it to In Progress, then Answer | Atlas shows Answered to the analyst; finding decision unchanged | |
| RA8 | Merchant status and actions [A24] | existing-merchant-management | Move Redbird from To Review to In Process, then Approved | Each status saved and shown on the merchant | |
| RA9 | Bulk assign and claim [A44] | code: marketview-portal features/merchantTab/components/BulkActions | Select Redbird and Greenfox, assign both to yourself | Assignee shows the analyst on both | |
| RA10 | Finding decision across scans [A11] | finding-decision-across-scans | After RA3, rescan Redbird with no site change | Both decisions carry to the new scan; the findings do not reopen | |
| RA11 | Logs [A38] | activity-log | Open the Logs tab of the RA3 finding, then the Redbird activity log | Each decision, comment, status and assignee change shows the analyst's name, time, and old and new value | |
| RA12 | Existing merchant management, role limit [A5] | existing-merchant-management | Open Greenfox and try to edit Merchant Details | No edit control, or the save is refused; no change saved | |
| RA13 | Role limits on Manager actions [A24, A44] | existing-merchant-management | Open a Terminated merchant and look for reactivate; select a merchant and look for bulk Remove; try to withdraw a dispute the manager submitted | None of the three is offered or allowed | |
| RA14 | Empty and error states [A47] | code: marketview-portal EmptyPortfolio, EmptyResults, Error, DisabledStrip | Filter the list to a combination with no match | "No results found" with Clear filters, no error | |

## Need each row tests

- S1, S2: the analyst works in Atlas under their own role, scoped to their client's portfolio.
- RA1: faster triage; reach the work fast (journey step 2).
- RA2: full context inside the finding (pain: context spread across tools).
- RA3: decide each finding (journey step 4).
- RA4: notes that colleagues and auditors can read.
- RA5: faster triage through snooze.
- RA6, RA7: disputes are slow to file and track; the answer comes back inside Atlas.
- RA8: set the merchant's status (journey step 5).
- RA9: claim merchants, one of the analyst's rights.
- RA10: findings come back after every scan and are reviewed again.
- RA11: history of each finding and merchant.
- RA12, RA13: the analyst's rights stop at the Manager-only actions (edit details, reactivate, bulk Remove, withdraw any dispute).
- RA14: empty state does not read as an error.

## Left out

- Findings page across all merchants, and violation or misclassified choices: not in Atlas (sanity run Dec 17 2026, A39 and A41).
- Change detection as new work: needs a mock-site change the PM approves first.
- Snooze by category, sort by oldest, attached documents on a finding, feedback to G2RS on missed risk, notices when work arrives: no matching capability in Atlas.
- Uncensoring evidence: a Manager right in the production roles, but no control was confirmed in Atlas.
