# Existing Merchant Management - Merchant History and Org Admin Alerts - Mini PRD

**Team:** Horizon

**Context:** A merchant can be in several of the client's portfolios, with its own status in each. Users add a merchant to a portfolio and remove it from one. A merchant removed from a portfolio is not associated with it. The org admin, a user with access to every portfolio in the organization, needs to see these changes across portfolios. Related PRDs: Review and Decide, and Portfolio Assignment and Monitoring.

<br>

## Requirements

**Status change indication for the org admin**
- When a merchant's status changes to Approved, Rejected, or Terminated in any portfolio, the merchant shows the org admin an indication that its status changed.
- The indication shows the new status and the portfolio where it changed.
- Only the org admin sees the indication.
- The indication does not clear. It stays on the merchant.

**Portfolio history in the Activity Log**
- The merchant's Activity Log, described in Activity Log - PRD, gets two events: added to a portfolio, and removed from a portfolio. Each event shows the portfolio, the user, and the date.
- After a merchant is removed from a portfolio, its Activity Log stays visible to users with access to that portfolio.
- Users see these events only for portfolios they have access to.

**Org admin emails**
- In this phase, the org admin gets an email when a merchant is Approved, Rejected, Terminated, removed from a portfolio, or permanently deleted.
- Each of these emails has one more body line: "Associated portfolios: [portfolio names]". It names every portfolio the merchant is associated with after the change.

<br>

## Acceptance Criteria

**Scenario: Org admin sees a status change**
- Given a merchant in portfolios A and B
- When a user in portfolio A changes its status to Rejected
- Then the org admin sees an indication on the merchant that it was Rejected in portfolio A
- And a portfolio user sees no indication

**Scenario: History after removal**
- Given a merchant added to portfolio A by user X
- When user Y removes it from portfolio A
- Then a user with access to portfolio A sees both events in its Activity Log, with the portfolio, the user, and the date

**Scenario: Org admin email names associated portfolios**
- Given a merchant in portfolios A, B, and C
- When a user in portfolio A terminates it
- Then the org admin's email names portfolio A as the portfolio where it was terminated, and names portfolios A, B, and C as the portfolios the merchant is associated with

<br>

## Open Questions / Assumptions

- Design the status change indication and where it shows on the merchant.
