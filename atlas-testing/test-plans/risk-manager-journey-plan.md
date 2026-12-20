# Risk Manager journey test plan (basic)

Checks whether Atlas supports the Risk Manager's journey and needs, signed in as a client user with the Risk Manager role. Rows come from the persona page (domains/atlas/second-brain/context/personas-risk-analyst-and-risk-manager.md). Rights come from the production role setup (evercompliant/terraform, marketview/permit.io-resources/prod/permit-roles.tf, read Dec 17 2026). What Atlas shows comes from the platform sanity run of Dec 17 2026 (atlas-testing/test-results/atlas-platform-sanity-plan-2026-12-17-test-results.md). Features not live in production are left out. Record the actual result in the last column.

## Setup

- Atlas: https://app.g2rs.ai, org MLRC Playground Prod, portfolio Atlas Testing.
- Test merchants only: Redbird, Greenfox, Silverwolf, Bluecat.
- Test users: one with the role "Risk Manager - External" (created in S1 and S2) and one with "Risk Analyst - External" (created in the Risk Analyst plan). Both use email addresses the PM owns and have access to Atlas Testing only.
- Disputes go to Jira service desk project ADISP. Start each rationale with "[Atlas test]". The full dispute flow is in disputes-plan.md.
- After the run, set every changed detail, status and assignee back to its value before the run. Keep both test users for later runs.

## Tests

| # | Capability | Feature folder | Sanity check | Expected | Actual |
|---|---|---|---|---|---|
| S1 | Settings: users and roles [A49] | code: marketview-portal features/settings/pages/UsersAndRoles | As Org Admin, invite the manager test user with role "Risk Manager - External" and portfolio Atlas Testing | User listed with that role and portfolio. If the role cannot be assigned, stop the run and tell the PM | |
| S2 | Invite and create password [A51] | code: marketview-portal components/pages/Auth/CreatePassword | Open the invite email, set a password, sign in | Signed in; Merchants list shows Atlas Testing merchants only | |
| RM1 | Merchants list, filters, sort [A23] | ui-alignments-merchants | Filter the list to status To Review, then by assignee | List narrows each time, and the count matches the rows | |
| RM2 | Bulk assign [A44] | code: marketview-portal features/merchantTab/components/BulkActions | Select Redbird and Greenfox, assign both to the analyst test user | Assignee shows the analyst on both | |
| RM3 | Reassign another user's merchant [A44] | code: marketview-portal features/merchantTab/components/BulkActions | Reassign Greenfox from the analyst to yourself | Allowed; assignee shows the manager | |
| RM4 | Existing merchant management [A5] | existing-merchant-management | Edit Greenfox's contact name and save | "Changes saved and will take effect from the next scheduled scan."; change kept after reload | |
| RM5 | Merchant status, terminate and reactivate [A24] | existing-merchant-management | Set Bluecat to Terminated, then reactivate it | Both changes accepted; record which status Bluecat gets after reactivation | |
| RM6 | Finding disputes, withdraw any [A29] | disputes-plan.md D1, D17 | The analyst test user disputes a Redbird finding; as manager, withdraw it | Stage Withdrawn; the ADISP ticket moves to Withdraw Dispute | |
| RM7 | Add merchant and bulk Remove [A3, A44] | add-single-merchant | Add a merchant "Silverwolf Electronics Outlet" with the Silverwolf site URL, then remove it with bulk Remove | Merchant added, then shown as Not Monitored after Remove | |
| RM8 | Activity log [A25] | activity-log | Open the Greenfox activity log after RM3 and RM4 | Entries show who, when, field, old and new value; no control to edit or delete an entry | |
| RM9 | Logs [A38] | activity-log | Open the Bluecat log after RM5 and the Redbird finding Logs tab after RM6 | Status changes and the withdrawal are logged with user and time; record whether a reason is captured | |
| RM10 | Portfolio page and download reports [A40] | code: marketview-portal components/pages/Portfolio, DownloadReportsModal | Download the Merchant Summary Report and one finding-level report | Both download; record which of MCC, notes and country appear | |
| RM11 | Settings: scans and portfolio config [A48] | code: marketview-portal features/settings (MLRCPage, /settings/scans) | Open Settings > Scans Configuration for Atlas Testing | Read only: the Risk Manager role has no portfolio configuration right | |
| RM12 | Empty and error states [A47] | code: marketview-portal EmptyPortfolio, EmptyResults, Error, DisabledStrip | Filter the list to a combination with no match | "No results found" with Clear filters, no error | |

The analyst side of the Manager-only actions (edit details, reactivate, bulk Remove, withdraw any dispute) is tested in the Risk Analyst plan, rows RA12 and RA13.

## Need each row tests

- S1, S2: the manager works in Atlas under their own role, scoped to their client's portfolio.
- RM1: portfolio control; reach the merchants that need action.
- RM2, RM3: assign work and move it between people (journey step 2).
- RM4: Manager right to edit merchant details (journey step 3).
- RM5: Manager right to reactivate Terminated merchants (journey step 3).
- RM6: Manager right to withdraw any dispute (journey step 3).
- RM7: Manager right to remove merchants in bulk.
- RM8, RM9: a record of who, when, what changed and why, never edited.
- RM10: reports they send on to card network programs, auditors and internal use (journey step 5).
- RM11: portfolio setup control. The persona needs it; the production role does not grant it (PM question).
- RM12: empty state does not read as an error when reporting on a portfolio.

## Left out

- "Results released" email, card network case handling, Mastercard MMP report with resolution dates, portfolio dashboard, a view of work per analyst, locked risk matrix: no matching capability in Atlas.
- 7-year retention of the audit record: cannot be seen in a test run.
- Uncensoring evidence: a Manager right in the production roles, but no control was confirmed in Atlas.
