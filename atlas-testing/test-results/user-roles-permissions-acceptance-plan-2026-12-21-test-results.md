# User and roles management MVP acceptance - test results

Atlas: https://app.g2rs.ai/#/settings/users | Org: MLRC Playground Prod (plan says "MLRC Playground"), portfolio Atlas Testing | Date: 2026-12-21 | Signed in as adi.geva@g2risksolutions.com (Org Admin)

Pass 0 | Fail 0 | Blocked 11 | Needs PM 3

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| AC1 | Organization isolation | Needs PM: other-org link | No link from another organization supplied | |
| AC2 | Portfolio scope | Blocked: needs user assigned to one portfolio | Only Org Admin session available | |
| AC3 | Platform Admin onboarding | Blocked: needs Platform Administrator | Settings shows no create-organization option for this user | [settings](screenshots/roles-2026-12-21-settings.png) |
| AC4 | Invitation flow | Blocked: needs a real invitation email | Invites not allowed in this run | |
| AC5 | Deactivation | Blocked: needs deactivating a user | Not allowed in this run | |
| AC6 | Org Admin administration | Needs PM: invite/assign/block not run; audit log not found | Users & Roles list opens; see below | [users](screenshots/roles-2026-12-21-AC6-users-roles.png), [row menu](screenshots/roles-2026-12-21-AC6-row-menu.png) |
| AC7 | Internal Risk Analyst override | Blocked: needs internal Risk Analyst login | | |
| AC8 | External Risk Analyst resolution | Blocked: needs external Risk Analyst login | | |
| AC9 | Internal Risk Manager batch release | Blocked: needs internal Risk Manager login | | |
| AC10 | External Risk Manager workflow | Blocked: needs external Risk Manager login and merchant upload | | |
| AC11 | Viewer read-only | Blocked: needs Viewer login | "Role" filter lists no Viewer role | [roles](screenshots/roles-2026-12-21-AC13-role-filter.png) |
| AC12 | Monitoring permission | Blocked: needs user without Monitoring permission | | |
| AC13 | Internal roles hidden | Blocked: session is internal, picker shows internal roles | Needs external user login | [roles](screenshots/roles-2026-12-21-AC13-role-filter.png), [add user](screenshots/roles-2026-12-21-AC13-add-user-dialog.png) |
| AC14 | Fail closed | Blocked: needs fault injection in authorization service | | |

## Needs PM

**AC1** - Merchants: https://app.g2rs.ai/#/merchants
- Steps: none run.
- Expected: request denied, no Organization B data, denial audited. Actual: not run.
- Need: a merchant or finding link from another organization.

**AC6** - Users & Roles: https://app.g2rs.ai/#/settings/users
- Steps: Settings > Users & Roles; opened "Add User" (step 1 of 2: Full Name, Email; cancelled, nothing submitted); opened a row menu (cancelled); opened the "Role" filter. Looked for an audit log.
- Expected: invite, org role, portfolio role and block each succeed, apply to this organization only, and appear in the audit log. Actual: not run (no invites or blocks allowed). What Atlas shows: "User Management" lists users with Status "Active" and "Roles & Portfolios" chips (for example "Risk Manager - Internal", "Org Admin", "Risk Analyst - External • Alla Test Portfolio"). The row menu offers "Edit" and "Delete user"; no "Block" or "Deactivate" option. Settings has only "Scans Configuration" and "Users & Roles" tabs; no audit log page is reachable from the UI.
- Need: PM decision on whether to run invite/assign on a throwaway user, where the audit log lives, and how "block" is done (no such action in the row menu).
- Screenshots: ![users](screenshots/roles-2026-12-21-AC6-users-roles.png) ![row menu](screenshots/roles-2026-12-21-AC6-row-menu.png)

**AC13** - Users & Roles: https://app.g2rs.ai/#/settings/users
- Steps: opened "Role" filter as the internal Org Admin.
- Expected (external user): no internal-only role name. Actual for this internal user: options "API Client", "Beta Testers", "Org Admin", "Risk Analyst - External", "Risk Analyst - Internal", "Risk Manager - External", "Risk Manager - Internal". This is not what an external user sees, so the row is not scored. The Add User role step (step 2) was not opened because it needs a name and email.
- Need: login as an external user (for example an external Risk Analyst).
- Screenshot: ![roles](screenshots/roles-2026-12-21-AC13-role-filter.png)
