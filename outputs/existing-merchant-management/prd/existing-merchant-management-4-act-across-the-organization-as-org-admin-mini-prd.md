# Existing Merchant Management - 4. Act Across the Organization as Org Admin - Mini PRD

**Team:** Horizon

**TL;DR:**
The org admin sees every status change on a merchant across portfolios, changes its status in one or every portfolio, removes it from several portfolios at once, and deactivates it in the whole organization. A deactivated merchant is Inactive: it stays visible, grayed out and read-only, and is not deleted.

<br>

## Definitions

Terms, statuses, and the actions available in each state are in the Overview.

<br>

## Problem and Goal

The org admin cannot act on a merchant in several portfolios at once, and does not see changes made to it across portfolios. The org admin cannot stop the whole organization from working with a merchant.

Goal: The org admin changes a merchant's status in one or every portfolio, removes it from several portfolios at once, deactivates it in the whole organization, and sees each status change across portfolios.

**Why we need it:** Atlas replaces MerchantView. A merchant can be in several of the client's portfolios, with its own status in each.

**Value for the client:** The org admin can terminate a bad actor in every portfolio at once, or deactivate it so no one in the organization works with it again, while its history stays visible.

**Why now:** All MerchantView clients must migrate to Atlas.

<br>

## The Journey

1. A merchant's status changes in a portfolio. The org admin sees an indication on the merchant. When it is Rejected or Terminated, the org admin also gets an email that names every portfolio the merchant is associated with.
2. The org admin changes the merchant's status in one selected portfolio or in every portfolio it is associated with.
3. The org admin removes the merchant from several portfolios at once.
4. The org admin deactivates the merchant. It becomes Inactive in every portfolio.

<br>

## Prototype

[Open prototype](https://claude.ai/artifact/Qnp3LHzsJHEtwJUmcmLZtq)

The role switch in the prototype's settings menu exists only in the prototype. The prototype shows Permanently delete. That option is now Deactivate merchant.

**1. Org admin status change in the merchant menu, step 2**

<img src="../prototype/screenshots/1-04-org-admin-menu.png" alt="1. Org admin status change in the merchant menu" width="402">

**2. Org admin status change, step 2, placeholder until Dana's design**

<img src="../prototype/screenshots/1-05-org-admin-status-change.png" alt="2. Org admin status change, placeholder until Dana's design" width="562">

<br>

## Feature Behavior

### Prerequisites

- The user is the org admin.

### Requirements

**Step 1. Status change indication**
- When a merchant's status changes to Approved, Rejected, or Terminated in any portfolio, the merchant shows the org admin an indication that its status changed.
- The indication shows the new status and the portfolio where it changed.
- Only the org admin sees the indication.
- The indication does not clear. It stays on the merchant.

**Step 1. Org admin emails**
- In this phase, the org admin gets an email when a merchant is Rejected or Terminated. Each email is described in the journey that sends it. See the Overview, under Emails.
- Each of these emails has one more body line: "Associated portfolios: [portfolio names]". It names every portfolio the merchant is associated with after the change.

**Step 2. Org admin status change**
- The org admin has an option to change a merchant's status that is separate from the status list.
- The org admin chooses the new status and where it applies: one selected portfolio, or every portfolio the merchant is associated with.
- The rules for each status are the same as for a change in one portfolio. See Journeys 1 and 2.
- Before the change, Atlas shows a warning that names the new status and each portfolio it applies to, and says that the merchant's status in its other portfolios does not change. For Rejected and Terminated, the warning also says that monitoring turns off in those portfolios, no more scans run there, and a user can change the status there later, after a confirmation.
- The status changes in each portfolio it applies to. For Rejected and Terminated, Atlas sends an email, as described in Journeys 1 and 2.
- The design of this option is pending. See Open Questions.

**Step 3. Remove from several portfolios**
- Remove from portfolio works as described in Journey 3, with one difference in the confirmation.
- The org admin sees every portfolio the merchant is associated with, with the current one selected. The org admin can select several, but must leave at least one unselected.
- To stop the whole organization from working with the merchant, the org admin uses Deactivate merchant.
**Step 4. Deactivate merchant**
- Deactivate merchant shows to the org admin only, on the merchant page and row. It is available in every status, including when the merchant is in one portfolio.
1. The org admin selects Deactivate merchant.
2. Atlas shows a warning with the buttons Deactivate merchant and Go back. The warning says:
   - The merchant will be deactivated in every portfolio it is associated with. The warning names each one.
   - Monitoring turns off, and no more scans run.
   - The merchant becomes read-only. No user can change its status, add it to a portfolio, remove it from one, or scan it.
   - Its details and history stay visible.
3. The org admin selects Deactivate merchant.
4. The merchant is Inactive in every portfolio it is associated with:
   - It stays on the tab it was on, grayed out, and shows as Inactive.
   - Its merchant page is read-only. Every action is unavailable, including the status list, the org admin status change, Turn On Monitoring, Scan now, Add to portfolio, and Remove from portfolio.
   - Monitoring is off, and no scans run for it.
   - It shows when the merchant list is filtered for inactive merchants. The filter is designed by Dana.
- If the org admin selects Go back, nothing changes.
- No merchant is deleted.

<br>

## Acceptance Criteria

**Scenario: Org admin sees a status change**
- Given a merchant in portfolios A and B
- When a user in portfolio A changes its status to Rejected
- Then the org admin sees an indication on the merchant that it was Rejected in portfolio A
- And a portfolio user sees no indication

**Scenario: Org admin email names associated portfolios**
- Given a merchant in portfolios A, B, and C
- When a user in portfolio A terminates it
- Then the org admin's email names portfolio A as the portfolio where it was terminated, and names portfolios A, B, and C as the portfolios the merchant is associated with

**Scenario: Org admin terminates across the organization**
- Given a merchant Approved in portfolios A, B, and C
- When the org admin opens the org admin status change, chooses Terminated, chooses every portfolio the merchant is associated with, and confirms
- Then it is Terminated with monitoring off in portfolios A, B, and C

**Scenario: Org admin removes from several portfolios**
- Given a merchant associated with portfolios A, B, and C, and the org admin in portfolio A
- When the org admin selects Remove from portfolio
- Then the confirmation lists portfolios A, B, and C, with A selected
- And the org admin cannot select all three
- And after the org admin selects A and B and confirms, the merchant shows as removed in portfolios A and B, and its status and monitoring in portfolio C do not change

**Scenario: Deactivate a merchant**
- Given a monitored merchant associated with portfolios A, B, and C
- When the org admin selects Deactivate merchant
- Then the warning names portfolios A, B, and C, says the merchant becomes read-only, and shows Deactivate merchant and Go back
- And after the org admin selects Deactivate merchant, the merchant shows as Inactive and grayed out in portfolios A, B, and C, monitoring is off, and no scans run for it

**Scenario: Inactive merchant is read-only**
- Given an Inactive merchant
- When any user, including the org admin, opens its merchant page
- Then its details and history show
- And the status list, Turn On Monitoring, Scan now, Add to portfolio, and Remove from portfolio are unavailable

**Scenario: Portfolio user cannot deactivate**
- Given a portfolio user
- When the user opens a merchant page
- Then Deactivate merchant does not show

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- For each org admin status change: the new status, the portfolios, the user, and the date.
- For each deactivation: the portfolios, the user, and the date.

<br>

## Open Questions / Assumptions

- Design the org admin status change option, separate from the status list. Owner: Dana.
- Decide what the org admin status change does in a portfolio where the chosen status is not allowed, such as Terminated where the merchant was never Approved, or a portfolio where it is Rejected or Terminated.
- Design the status change indication and where it shows on the merchant.
- Decide whether an Inactive merchant can ever be made active again, and what happens when a user adds a merchant with the same client merchant key by single add or bulk upload.
