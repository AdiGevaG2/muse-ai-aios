# Existing Merchant Management - Manage a Merchant Across Portfolios - Mini PRD

**Team:** Rocket

**TL;DR:**
Users add a merchant to more portfolios or remove it from one, without changing it in its other portfolios. The org admin changes a merchant's status in one or every portfolio, removes it from several portfolios at once, and deactivates it in the whole organization.

<br>

## Definitions

- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be in several portfolios, and has its own status and monitoring in each. Its details, such as legal name and URL, are the same in every portfolio.
- **Portfolio user**: a user with access to one or more of the organization's portfolios. A portfolio user sees and acts only in those portfolios.
- **Org admin**: a user with access to every portfolio in the organization.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **Removed**: a merchant a user removed from a portfolio. It stays listed there, read-only, with its history.
- **Inactive**: a merchant the org admin deactivated. It stays listed, grayed out and read-only, in every portfolio it is in.

<br>

## Problem and Goal

Users cannot choose which portfolios a merchant is in. The org admin cannot act on a merchant in several portfolios at once. The org admin cannot stop the whole organization from working with a merchant.

Goal: Users choose the portfolios a merchant is in, and the org admin acts on it across the organization.

**Why we need it:** Clients keep a merchant in several portfolios, and a decision in one portfolio can apply to the whole organization.

**Value for the client:** The org admin can terminate a bad actor in every portfolio at once, or deactivate it so no one in the organization works with it again, while its history stays visible.

<br>

## Key Requirements

1. Users can add a merchant to more portfolios, and send it to Onboarding or Monitoring there.
2. Users can remove a merchant from a portfolio when it is in more than one. It stays visible there with its history, read-only.
3. Adding or removing a merchant does not change its status or monitoring in its other portfolios.
4. The org admin can change a merchant's status in one portfolio or in every portfolio it is in.
5. The org admin can remove a merchant from several portfolios at once.
6. The org admin can deactivate a merchant. It becomes read-only in every portfolio, and is not deleted.
7. The org admin sees an indication on the merchant when its status changes to Approved, Rejected, or Terminated in any portfolio.
8. The Merchant Activity Log records each addition, removal, and deactivation.

<br>

## Prototype

- Part 1: [Open prototype](https://claude.ai/artifact/LsZrgU3Gfy8S3SG5BGw6VF)
- Part 2: [Open prototype](https://claude.ai/artifact/Qnp3LHzsJHEtwJUmcmLZtq)

The role switch in the prototypes' settings menu exists only in the prototypes. The Part 2 prototype shows Permanently delete. That option is now Deactivate merchant.

<br>

## Feature Behavior

### Prerequisites

- The merchant is in one or more of the client's portfolios.
- Part 1: the user is a risk analyst or risk manager with access to the portfolio, or the org admin. Users see only the portfolios they have access to.
- Part 2: the user is the org admin.

### Requirements

- Part 1, Manage a merchant across portfolios: adding a merchant to more portfolios, and removing it from one.
- Part 2, Act across the organization as org admin: what the org admin sees and does for a merchant across every portfolio it is in.

#### Part 1: Manage a merchant across portfolios

1. The user selects Add to portfolio on the merchant page.
2. The user selects portfolios and sends the merchant to Onboarding or Monitoring there. The merchant is Awaiting Results there until its first scan results arrive, then To Review.
3. When a portfolio no longer needs the merchant, the user removes it from that portfolio.
4. The removed merchant stays visible in that portfolio with its history. To work with it there again, the user adds it with Add to portfolio.
5. The Merchant Activity Log records each addition and removal.

**1.1 Add to portfolio**
1. On the merchant page, the user opens the three-dot menu and selects Add to portfolio.
2. Atlas lists the portfolios the user has access to that the merchant is not in, including portfolios it was removed from. Each portfolio shows its services and each service's scan frequency. The user can select more than one. No portfolio is selected when the list opens.
3. The user chooses Onboarding or Monitoring for the selected portfolios. The buttons are Add to portfolio and Go back. Add to portfolio is unavailable until at least one portfolio is selected.
4. The user selects Add to portfolio.
5. In each selected portfolio, the merchant is Awaiting Results until its first scan results arrive there, then To Review. See the Merchant Status and Monitoring per Portfolio mini PRD, 1.1.
6. With Onboarding, the Onboarding scan runs at once with that portfolio's Onboarding services, and the merchant shows on the Onboarding tab there.
7. With Monitoring, monitoring turns on there, the first scan runs in that portfolio's next scan cycle, and the merchant shows on the Monitoring tab there.
8. Its status and monitoring in its other portfolios do not change.
9. If the user selects Go back, or closes the list with X or Escape, nothing changes.
10. When a selected portfolio has no monitoring services enabled, Monitoring is unavailable for it, and the merchant goes to Onboarding there.
11. Add to portfolio does not show when the merchant is in every portfolio the user has access to.
12. A merchant can also be added to a portfolio from the monitoring question after approval. It is then sent to Monitoring there. See the Merchant Status and Monitoring per Portfolio mini PRD, 1.4.

**1.2 Remove from portfolio**
1. Remove from portfolio shows on the merchant page and row when the merchant is in more than one portfolio. It shows in every status. It does not show for a merchant removed from the current portfolio.
2. A user selects Remove from portfolio.
3. Atlas asks to confirm and shows the buttons Remove from portfolio and Go back. For a portfolio user, the confirmation names the current portfolio, and the user removes the merchant from it only. The org admin can remove it from several portfolios at once. See 2.3.
4. The user selects Remove from portfolio.
5. The merchant is removed from the current portfolio, or from each portfolio the org admin selected. See 1.3.
6. Its status and monitoring in every other portfolio do not change.
7. If the user selects Go back, nothing changes.

**1.3 A removed merchant**
1. In the portfolio it was removed from, the merchant stays listed and shows as Removed.
2. If monitoring was on there, it turns off. No scheduled scan runs for it there.
3. It stays on the tab it was on, and counts in that tab's total.
4. Its last status, its findings, and its Merchant Activity Log stay visible there.
5. No user can act on it there. The status list, the Turn On Monitoring link, Pause monitoring, and Scan are unavailable.
6. To work with it there again, a user adds it with Add to portfolio. It is then Awaiting Results there, as in 1.1.

**1.4 Merchant Activity Log**
1. Each addition to a portfolio and each removal from a portfolio is its own entry: the portfolio, the action, the user, and the date and time.
2. After a merchant is removed from a portfolio, its Merchant Activity Log stays visible to users with access to that portfolio.
3. Users see entries only for portfolios they have access to.

#### Part 2: Act across the organization as org admin

1. A merchant's status changes to Approved, Rejected, or Terminated in a portfolio. The org admin sees an indication on the merchant.
2. The org admin changes the merchant's status in one selected portfolio or in every portfolio it is in.
3. The org admin removes the merchant from several portfolios at once.
4. The org admin deactivates the merchant. It becomes Inactive in every portfolio.

**2.1 Status change indication**
1. When a merchant's status changes to Approved, Rejected, or Terminated in any portfolio, the org admin sees an indication on the merchant.
2. The indication shows the new status and the portfolio where it changed.
3. Only the org admin sees the indication.
4. The indication stays on the merchant. It does not clear.
5. For Rejected and Terminated, the org admin also gets an email. See the Org Admin Email on Rejected or Terminated mini PRD.

**2.2 Org admin status change**
1. The org admin has an option on the merchant page to change its status, separate from the status list.
2. The org admin chooses the new status and where it applies: one selected portfolio, or every portfolio the merchant is in.
3. The rules for each status are the same as for a change in one portfolio. See the Merchant Status and Monitoring per Portfolio mini PRD, 1.2 to 1.8.
4. Atlas shows a warning with the buttons Change status and Go back. The warning names the new status and each portfolio it applies to. It says that the merchant's status in its other portfolios does not change.
5. For Rejected and Terminated, the warning also says that monitoring turns off in those portfolios, that no more scheduled scans run there, and that a user can change the status there later, after a confirmation. It shows the optional text box "Merchant rejection notes" or "Merchant termination notes".
6. The org admin selects Change status. The status changes in each portfolio it applies to. For Rejected and Terminated, monitoring turns off there.
7. The Merchant Activity Log records one entry for each portfolio, as in the Merchant Status and Monitoring per Portfolio mini PRD, 1.9.
8. If the org admin selects Go back, nothing changes.

**2.3 Remove from several portfolios**
1. Remove from portfolio works as in 1.2, with one difference in the confirmation.
2. The confirmation lists every portfolio the merchant is in, with the current one selected. The org admin can select several, and must leave at least one unselected.
3. To stop the whole organization from working with the merchant, the org admin uses Deactivate merchant. See 2.4.

**2.4 Deactivate merchant**
1. Deactivate merchant shows to the org admin only, on the merchant page and row. It shows in every status, including when the merchant is in one portfolio.
2. The org admin selects Deactivate merchant.
3. Atlas shows a warning with the buttons Deactivate merchant and Go back. The warning says:
   - The merchant will be deactivated in every portfolio it is in. The warning names each one.
   - Monitoring turns off in every portfolio, and no more scans run.
   - The merchant becomes read-only. No user can change its status, add it to a portfolio, remove it from one, or scan it.
   - Its details and history stay visible.
4. The org admin selects Deactivate merchant.
5. The merchant is Inactive in every portfolio it is in:
   - It stays on the tab it was on, grayed out, and shows as Inactive.
   - Its merchant page is read-only. The status list, the org admin status change option, the Turn On Monitoring link, Pause monitoring, Scan, Add to portfolio, Remove from portfolio, and Deactivate merchant are unavailable.
   - Monitoring is off in every portfolio, and no scans run for it.
   - It shows when the merchant list is filtered for inactive merchants.
6. The Merchant Activity Log records the deactivation with the portfolios, the user, and the date and time.
7. If the org admin selects Go back, nothing changes.
8. No merchant is deleted.

<br>

## Acceptance Criteria

**Part 1: Manage a merchant across portfolios**

**Scenario: Add a merchant to another portfolio with Monitoring**
- Given a merchant Approved and monitored in portfolio A
- When a user selects Add to portfolio on the merchant page, selects portfolio B, chooses Monitoring, and selects Add to portfolio
- Then it is Awaiting Results in portfolio B, monitoring is on there, and it shows on the Monitoring tab of portfolio B
- And its status and monitoring in portfolio A do not change

**Scenario: Add a merchant to another portfolio with Onboarding**
- Given a merchant in portfolio A
- When a user adds it to portfolio B and chooses Onboarding
- Then its Onboarding scan runs at once in portfolio B, it is Awaiting Results there, and it shows on the Onboarding tab of portfolio B
- And when the Onboarding scan results arrive, it is To Review in portfolio B

**Scenario: Portfolio without monitoring services enabled**
- Given portfolio B has no monitoring services enabled
- When a user adds a merchant to portfolio B with Add to portfolio
- Then Monitoring is unavailable for portfolio B
- And the merchant is Awaiting Results in portfolio B, its Onboarding scan runs at once, and it shows on the Onboarding tab there

**Scenario: Merchant in every accessible portfolio**
- Given a merchant in portfolios A and B, and a user with access to portfolios A and B only
- When the user opens the three-dot menu on the merchant page
- Then Add to portfolio does not show

**Scenario: Portfolio user removes a merchant from one portfolio**
- Given a merchant monitored in portfolios A and B, and a portfolio user in portfolio A
- When the user selects Remove from portfolio and then Remove from portfolio in the confirmation
- Then the merchant shows in portfolio A as Removed, monitoring is off there, and no scheduled scan runs for it there
- And its status and monitoring in portfolio B do not change

**Scenario: A removed merchant is read-only**
- Given a merchant removed from portfolio A
- When a user opens its merchant page in portfolio A
- Then its last status, findings, and Merchant Activity Log show
- And the status list, the Turn On Monitoring link, Pause monitoring, and Scan are unavailable

**Scenario: Add a removed merchant back**
- Given a merchant removed from portfolio A
- When a user adds it to portfolio A with Add to portfolio
- Then it is Awaiting Results in portfolio A

**Scenario: Merchant in one portfolio only**
- Given a merchant in portfolio A only
- When a portfolio user opens the merchant page
- Then Remove from portfolio does not show

**Scenario: History after removal**
- Given a merchant added to portfolio A by user X
- When user Y removes it from portfolio A
- Then a user with access to portfolio A sees both entries in its Merchant Activity Log, each with the portfolio, the user, and the date and time

**Part 2: Act across the organization as org admin**

**Scenario: Org admin sees a status change**
- Given a merchant in portfolios A and B
- When a user in portfolio A changes its status to Rejected
- Then the org admin sees an indication on the merchant that it was Rejected in portfolio A
- And a portfolio user sees no indication

**Scenario: Indication stays after the org admin opens the merchant**
- Given the org admin sees an indication that a merchant was Rejected in portfolio A
- When the org admin opens the merchant page and then returns to the merchant list
- Then the indication still shows on the merchant

**Scenario: No indication for other statuses**
- Given a merchant To Review in portfolio A
- When a user in portfolio A selects Under Review
- Then the org admin sees no indication on the merchant

**Scenario: Org admin terminates across the organization**
- Given a merchant Approved and monitored in portfolios A, B, and C
- When the org admin chooses Terminated for every portfolio the merchant is in, enters notes, and selects Change status
- Then it is Terminated with monitoring off in portfolios A, B, and C
- And the Merchant Activity Log shows one entry for each of portfolios A, B, and C, each with the notes

**Scenario: Org admin changes the status in one portfolio**
- Given a merchant Under Review in portfolios A and B
- When the org admin chooses Approved for portfolio A only and selects Change status
- Then it is Approved in portfolio A and Under Review in portfolio B

**Scenario: Org admin removes from several portfolios**
- Given a merchant in portfolios A, B, and C, and the org admin in portfolio A
- When the org admin selects Remove from portfolio
- Then the confirmation lists portfolios A, B, and C, with A selected
- And the org admin cannot select all three
- And after the org admin selects A and B and confirms, the merchant shows as Removed in portfolios A and B, and its status and monitoring in portfolio C do not change

**Scenario: Deactivate a merchant**
- Given a monitored merchant in portfolios A, B, and C
- When the org admin selects Deactivate merchant
- Then the warning names portfolios A, B, and C, says the merchant becomes read-only, and shows Deactivate merchant and Go back
- And after the org admin selects Deactivate merchant, the merchant shows as Inactive and grayed out in portfolios A, B, and C, monitoring is off, and no scans run for it

**Scenario: Inactive merchant is read-only**
- Given an Inactive merchant
- When any user, including the org admin, opens its merchant page
- Then its details and history show
- And the status list, the org admin status change option, the Turn On Monitoring link, Pause monitoring, Scan, Add to portfolio, and Remove from portfolio are unavailable

**Scenario: Portfolio user cannot deactivate or use the org admin status change**
- Given a portfolio user
- When the user opens a merchant page
- Then Deactivate merchant and the org admin status change option do not show

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- For each addition to a portfolio and removal from a portfolio: the portfolio, the user, and the date and time.
- For each org admin status change: the new status, the portfolios, the notes, the user, and the date and time.
- For each deactivation: the portfolios, the user, and the date and time.

<br>

## Open Questions / Assumptions

- Decide the success measure and its baseline for this mini PRD. Owner: @doron.muravnik@g2risksolutions.com
- Design how a removed merchant shows in the portfolio and on its merchant page, and the Add to portfolio list. Owner: Dana.
- Design the org admin status change option, the status change indication, and the merchant list filter for inactive merchants. Owner: Dana.
- Decide what the org admin status change does in a portfolio where the chosen status is not allowed: Terminated where the merchant was never Approved, Rejected where it was Approved, or a portfolio where it is Awaiting Results.
- Decide what the status change indication shows after a second status change, such as Rejected in portfolio A on one day and Approved in portfolio B on a later day: the newest change only, every change, or the first change.
- Decide whether Atlas asks about monitoring when the org admin approves a merchant in several portfolios at once.
- Decide whether an Inactive merchant can be made active again, and what happens when a user adds a merchant with the same client merchant key by single add or bulk upload.
- Check with Franz and CompOps whether a merchant can have different MIDs in different portfolios, and whether users of one portfolio may see MIDs from another.
