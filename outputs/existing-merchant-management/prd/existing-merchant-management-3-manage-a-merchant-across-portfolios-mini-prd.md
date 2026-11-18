# Existing Merchant Management - 3. Manage a Merchant Across Portfolios - Mini PRD

**TL;DR:**
The analyst adds a merchant to more of the client's portfolios, or removes it from one, without changing it in its other portfolios. A removed merchant stays visible in the portfolio with its history. The merchant's Activity Log shows each addition and removal.

<br>

## Definitions

Terms, statuses, and the actions available in each state are in the Overview.

<br>

## Problem and Goal

Clients cannot choose which of their portfolios a merchant is in.

Goal: Users associate a merchant with the portfolios they need and remove it from the ones they don't.
**Why we need it:** Atlas replaces MerchantView. Clients need to choose which portfolios a merchant is in.

**Value for the client:** A client with portfolios per jurisdiction, vertical, or product line can keep a merchant in several portfolios, each with its own status and monitoring.

**Why now:** All MerchantView clients must migrate to Atlas.

<br>

## The Journey

1. The analyst opens the merchant details page and selects Add to portfolio.
2. The analyst selects portfolios and sends the merchant to Onboarding or Monitoring there. The merchant is To Review there. With Onboarding, it is scanned now. With Monitoring, it is scanned in the portfolio's next scheduled cycle.
3. When a portfolio no longer needs the merchant, the analyst removes it from that portfolio.
4. The removed merchant stays visible in that portfolio with its history. To work with it there again, the analyst adds it with Add to portfolio.
5. The merchant's Activity Log shows each addition and removal.

<br>

## Prototype

[Open prototype](https://claude.ai/artifact/LsZrgU3Gfy8S3SG5BGw6VF)

The role switch in the prototype's settings menu exists only in the prototype.

**1. Add to portfolio, steps 1 and 2**

<img src="../prototype/screenshots/2-03-add-to-portfolio.png" alt="1. Add to portfolio" width="562">

**2. Remove from portfolio confirmation, step 3**

<img src="../prototype/screenshots/2-04-remove-confirm.png" alt="2. Remove from portfolio confirmation" width="482">

**3. Merchant page after removal, step 4, placeholder until Dana's design**

<img src="../prototype/screenshots/2-05-removed-merchant-page.png" alt="3. Merchant page after removal, placeholder until Dana's design" width="1442">

**4. Merchant list after removal, step 4, placeholder until Dana's design**

<img src="../prototype/screenshots/2-06-removed-in-list.png" alt="4. Merchant list after removal, placeholder until Dana's design" width="1442">

<br>

## Feature Behavior

### Prerequisites

- The merchant is associated with one or more of the client's portfolios.

### Requirements

**Steps 1 and 2. Add to portfolio**
1. On the merchant details page, the user opens the three-dot menu and selects Add to portfolio.
2. Atlas opens a modal that lists the portfolios the user has access to that the merchant is not associated with, including portfolios it was removed from. Each portfolio shows its services and each service's scan frequency. The user can select more than one.
3. The user chooses to send the merchant to Onboarding or to Monitoring in the selected portfolios. The buttons are Add to portfolio and Go back.
4. The user selects Add to portfolio.
5. In each selected portfolio, the merchant is To Review. With Onboarding, the Onboarding scan runs now with that portfolio's services. With Monitoring, the first scan runs in that portfolio's next scheduled cycle.
6. With Onboarding, the merchant shows on the Onboarding tab. With Monitoring, monitoring turns on, scans continue on the portfolio's schedule, and the merchant shows on the Monitoring tab.
7. Its status and monitoring in its other portfolios do not change.
- If the user selects Go back, nothing changes.
- Add to portfolio is unavailable when the merchant is associated with every portfolio the user has access to.
- When a selected portfolio has no services with monitoring, Monitoring is unavailable, and the merchant goes to Onboarding.

**Step 3. Remove from portfolio**
- Remove from portfolio shows on the merchant page and row when the merchant is associated with more than one portfolio. It is available in every status. It does not show when the merchant is removed from the current portfolio.
1. A user selects Remove from portfolio.
2. Atlas asks to confirm, names the current portfolio, and shows the buttons Remove from portfolio and Go back. A portfolio user removes the merchant from the current portfolio only. The org admin can remove it from several portfolios at once. See Journey 4.
3. The user selects Remove from portfolio.
4. The merchant is removed from the current portfolio. See Step 4.
5. Its status and monitoring in its other portfolios do not change.
- If the user selects Go back, nothing changes.

**Step 4. A removed merchant**
- In the portfolio it was removed from, the merchant stays visible and shows as removed from portfolio.
- If monitoring was on there, it turns off, and no scans run for it there.
- It stays on the tab it was on, and counts in that tab's total.
- Its history stays visible there. See Step 5.
- Users cannot act on it there, such as changing its status or starting a manual scan.
- To work with it there again, a user adds it with Add to portfolio.
- The design of a removed merchant is pending. See Open Questions.

**Step 5. Portfolio history in the Activity Log**
- The merchant's Activity Log, described in Activity Log - PRD, gets two events: added to a portfolio, and removed from a portfolio. Each event shows the portfolio, the user, and the date.
- After a merchant is removed from a portfolio, its Activity Log stays visible to users with access to that portfolio.
- Users see these events only for portfolios they have access to.

<br>

## Acceptance Criteria

**Scenario: Add a merchant to another portfolio**
- Given a merchant Approved and monitored in portfolio A
- When a user opens the three-dot menu on the merchant details page, selects Add to portfolio, selects portfolio B, chooses Monitoring, and selects Add to portfolio
- Then it is To Review in portfolio B, monitoring is on there, its first scan runs in portfolio B's next scheduled cycle, and it shows on the Monitoring tab of portfolio B
- And its status and monitoring in portfolio A do not change

**Scenario: Portfolio user removes a merchant from one portfolio**
- Given a merchant monitored in portfolios A and B, and a portfolio user in portfolio A
- When the user selects Remove from portfolio and confirms
- Then the merchant shows in portfolio A as removed from portfolio, monitoring is off there, and no scans run for it there
- And its history is visible in portfolio A, and users cannot change its status or start a manual scan there
- And its status and monitoring in portfolio B do not change

**Scenario: Portfolio without monitoring services**
- Given portfolio B has no services with monitoring
- When a user adds a merchant to portfolio B with Add to portfolio
- Then Monitoring is unavailable for portfolio B
- And the merchant is To Review in portfolio B, its Onboarding scan runs now, and it shows on the Onboarding tab there

**Scenario: Merchant in one portfolio only**
- Given a merchant associated with portfolio A only
- When a portfolio user opens the merchant page
- Then Remove from portfolio does not show

**Scenario: History after removal**
- Given a merchant added to portfolio A by user X
- When user Y removes it from portfolio A
- Then a user with access to portfolio A sees both events in its Activity Log, with the portfolio, the user, and the date

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- For each addition to a portfolio and removal from a portfolio: the portfolios, the user, and the date.

<br>

## Open Questions / Assumptions

- Decide the success measure and its baseline for this journey. Owner: @doron.muravnik@g2risksolutions.com- Design how a removed merchant shows in the portfolio and on its merchant page, with its history visible and its actions unavailable, and the Add to portfolio option on the merchant details page. Owner: Dana.
- Check with Franz and CompOps whether a merchant can have different MIDs in different portfolios, and whether users of one portfolio may see MIDs from another.
