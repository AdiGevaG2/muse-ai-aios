# User and roles management MVP acceptance plan

Acceptance test of AC-001 to AC-014 in outputs/user-roles-permissions/prd/user-and-roles-management-mvp-prd.md. Expected comes from the PRD only.

## Setup

- Atlas: https://app.g2rs.ai, org MLRC Playground, portfolio Atlas Testing, signed in as Org Admin.
- Test merchants only: Redbird, Greenfox, Silverwolf, Bluecat.
- Run only what the signed-in Org Admin session can do. Rows that need another role, another org, Platform Admin access, a new merchant upload, user deactivation or a fault in the authorization service are marked Blocked or Needs PM with the exact need. Never delete or deactivate a user, add a merchant, or change a portfolio's services.

## Tests

| # | Test | Source | Steps | Expected | Actual |
|---|---|---|---|---|---|
| AC1 | Organization isolation | AC-001 | Open a merchant or finding link from another organization, if the PM supplied one | Request denied; no Organization B data shown; denial audited | |
| AC2 | Portfolio scope | AC-002 | As a user assigned to one portfolio, open a merchant in another portfolio | Request denied; no data from the other portfolio shown | |
| AC3 | Platform Admin onboarding | AC-003 | As Platform Administrator, create an organization and portfolio, enable Monitoring, invite an external user | Organization and portfolio exist; Monitoring enabled; invitation recorded; action audited | |
| AC4 | Invitation flow | AC-004 | Accept an invitation within its validity period | Account active; user signs in within assigned scope | |
| AC5 | Deactivation | AC-005 | Deactivate an active user, then have that user make a new request | Access denied; change audited | |
| AC6 | Org Admin administration | AC-006 | As Org Admin, open Settings > users and roles; invite a user, assign an org role and a portfolio role, block the user | Each action succeeds, applies to this organization only, and appears in the audit log | |
| AC7 | Internal Risk Analyst override | AC-007 | As internal Risk Analyst, mark a Redbird finding a false positive | Finding updated; override recorded; action audited | |
| AC8 | External Risk Analyst resolution | AC-008 | As external Risk Analyst, set a Redbird finding to Risk, then No Risk | Each resolution saved; action audited | |
| AC9 | Internal Risk Manager batch release | AC-009 | As internal Risk Manager, release a batch of reviewed findings | Findings released; release audited | |
| AC10 | External Risk Manager workflow | AC-010 | As external Risk Manager, upload merchants, review findings, update a resolution, approve a high-risk action, download a report | Each action succeeds; report holds only authorized portfolios in the authorized organization; every action audited | |
| AC11 | Viewer read-only | AC-011 | As Viewer, view findings, download a permitted report, then try to change a finding | View and download succeed; the change is rejected | |
| AC12 | Monitoring permission | AC-012 | As a user without Monitoring permission on a portfolio, try to upload merchants and view findings | Access denied for both | |
| AC13 | Internal roles hidden | AC-013 | As an external user, open Settings > users and roles, the role picker, finding actions and logs | No internal-only role name or internal-only action appears | |
| AC14 | Fail closed | AC-014 | Make the authorization service unable to evaluate a request, then make a protected request | Request does not proceed; operational signal emitted | |
