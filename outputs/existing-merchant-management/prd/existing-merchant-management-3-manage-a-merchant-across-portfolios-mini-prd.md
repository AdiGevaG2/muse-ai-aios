# Existing Merchant Management - 3. Manage a Merchant Across Portfolios - Mini PRD

**TL;DR:**
Users add a merchant to more of the client's portfolios, or remove it from one, without changing it in its other portfolios, and the Activity Log records each change.

<br>

## Definitions

- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be associated with one or more portfolios. A merchant removed from a portfolio is not associated with it. Its details, such as legal name and URL, are the same in every portfolio. Its status and monitoring are set separately in each portfolio.
- **Portfolio**: a group of the client's merchants. A client can have several portfolios.
- **Portfolio user**: a user with access to one or more of the organization's portfolios. They see and act only in those portfolios.
- **Org admin**: a user with access to every portfolio in the organization.
- **Merchant status**: the merchant's status in one portfolio. The statuses are Awaiting Results, To Review, Under Review, Approved, Rejected, and Terminated.
- **Awaiting Results**: a system status. Atlas sets it when a merchant is added to a portfolio, and keeps it until the first scan results arrive there. Users cannot select it, and cannot change the status while the merchant is Awaiting Results.
- **Service**: a G2 service the merchant is registered for, such as Content Compliance. Each service runs its own scans.
- **Onboarding**: a G2 service that runs a one-time scan when a merchant is added to a portfolio. When adding a merchant to a portfolio, the user sends it to Onboarding or to Monitoring. The two include different services.
- **Onboarding scan**: the one-time scan Onboarding runs with the portfolio's Onboarding services when a merchant is sent to Onboarding.
- **Monitoring**: recurring scans of a merchant in one portfolio, run on the portfolio's schedule for each service.
- **Removed from portfolio**: the state of a merchant after a user removes it from a portfolio. The merchant is no longer associated with that portfolio, but it stays listed there, marked as removed. Its last status, findings, and Activity Log stay visible there and cannot be changed. Merchant monitoring is off there, no scheduled scans run, and users cannot start a manual scan or change its status there. The Activity Log records the removal with the portfolio, the user, and the date.

<br>

## Problem and Goal

Clients cannot choose which of their portfolios a merchant is in.

Goal: Users associate a merchant with the portfolios they need and remove it from the ones they don't.

**Why we need it:** Atlas replaces MerchantView. Clients need to choose which portfolios a merchant is in.

**Value for the client:** A client with portfolios per jurisdiction, vertical, or product line can keep a merchant in several portfolios, each with its own status and monitoring.

**Why now:** All MerchantView clients must migrate to Atlas.

<br>

## Key Requirements

1. Users can add a merchant to more portfolios.
2. Users can remove a merchant from a portfolio when it is in more than one.
3. A removed merchant stays visible in that portfolio with its history, read-only.
4. Adding or removing a merchant does not change it in its other portfolios.
5. The Activity Log records each addition and removal.

<br>

## Prototype

[Open prototype](https://claude.ai/artifact/LsZrgU3Gfy8S3SG5BGw6VF)

The role switch in the prototype's settings menu exists only in the prototype.

<br>

## Feature Behavior

### Prerequisites

- The merchant is associated with one or more of the client's portfolios.

### Requirements

- Part 1, Manage a merchant across portfolios: adding a merchant to more portfolios, and removing it from a portfolio.

#### Part 1: Manage a merchant across portfolios

1. The user opens the merchant details page and selects Add to portfolio.
2. The user selects portfolios and sends the merchant to Onboarding or Monitoring there. The merchant is Awaiting Results there until its first scan results arrive, then To Review. With Onboarding, it is scanned now. With Monitoring, it is scanned in the portfolio's next scheduled cycle.
3. When a portfolio no longer needs the merchant, the user removes it from that portfolio.
4. The removed merchant stays visible in that portfolio with its history. To work with it there again, the user adds it with Add to portfolio.
5. The merchant's Activity Log shows each addition and removal.

**1.1 Add to portfolio**
1. On the merchant details page, the user opens the three-dot menu and selects Add to portfolio.
2. Atlas opens a modal that lists the portfolios the user has access to that the merchant is not associated with, including portfolios it was removed from. Each portfolio shows its services and each service's scan frequency. The user can select more than one.

3. The user chooses to send the merchant to Onboarding or to Monitoring in the selected portfolios. The buttons are Add to portfolio and Go back.
4. The user selects Add to portfolio.
5. In each selected portfolio, the merchant is Awaiting Results until its first scan results arrive there, then To Review. With Onboarding, the Onboarding scan runs now with that portfolio's services. With Monitoring, the first scan runs in that portfolio's next scheduled cycle.
6. With Onboarding, the merchant shows on the Onboarding tab. With Monitoring, merchant monitoring turns on there, scans continue on the portfolio's schedule, and the merchant shows on the Monitoring tab.
7. Its status and merchant monitoring in its other portfolios do not change.
- If the user selects Go back, nothing changes.
- Add to portfolio is unavailable when the merchant is associated with every portfolio the user has access to.
- When a selected portfolio has no services with monitoring, Monitoring is unavailable, and the merchant goes to Onboarding.

**1.2 Remove from portfolio**
1. Remove from portfolio shows on the merchant page and row when the merchant is associated with more than one portfolio. It is available in every status. It does not show when the merchant is removed from the current portfolio.
1. A user selects Remove from portfolio.
2. Atlas asks to confirm, names the current portfolio, and shows the buttons Remove from portfolio and Go back. A portfolio user removes the merchant from the current portfolio only. The org admin can remove it from several portfolios at once. See the Act Across the Organization as Org Admin mini PRD.

3. The user selects Remove from portfolio.
4. The merchant is removed from the current portfolio. See 1.3.
5. Its status and merchant monitoring in its other portfolios do not change.
- If the user selects Go back, nothing changes.

**1.3 A removed merchant**
1. In the portfolio it was removed from, the merchant stays visible and shows as removed from portfolio.
2. If monitoring was on there, it turns off, and no scans run for it there.
3. It stays on the tab it was on, and counts in that tab's total.
4. Its history stays visible there. See 1.4.
5. Users cannot act on it there, such as changing its status or starting a manual scan.
6. To work with it there again, a user adds it with Add to portfolio.


**1.4 Portfolio history in the Activity Log**
1. The merchant's Activity Log, described in Activity Log - PRD, gets two events: added to a portfolio, and removed from a portfolio. Each event shows the portfolio, the user, and the date.
2. After a merchant is removed from a portfolio, its Activity Log stays visible to users with access to that portfolio.
3. Users see these events only for portfolios they have access to.

<br>

## Acceptance Criteria

**Scenario: Add a merchant to another portfolio**
- Given a merchant Approved and monitored in portfolio A
- When a user opens the three-dot menu on the merchant details page, selects Add to portfolio, selects portfolio B, chooses Monitoring, and selects Add to portfolio
- Then it is Awaiting Results in portfolio B, merchant monitoring is on there, its first scan runs in portfolio B's next scheduled cycle, and it shows on the Monitoring tab of portfolio B
- And its status and monitoring in portfolio A do not change

**Scenario: Portfolio user removes a merchant from one portfolio**
- Given a merchant monitored in portfolios A and B, and a portfolio user in portfolio A
- When the user selects Remove from portfolio and confirms
- Then the merchant shows in portfolio A as removed from portfolio, merchant monitoring is off there, and no scans run for it there
- And its history is visible in portfolio A, and users cannot change its status or start a manual scan there
- And its status and monitoring in portfolio B do not change

**Scenario: Portfolio without monitoring services**
- Given portfolio B has no services with monitoring
- When a user adds a merchant to portfolio B with Add to portfolio
- Then Monitoring is unavailable for portfolio B
- And the merchant is Awaiting Results in portfolio B, its Onboarding scan runs now, and it shows on the Onboarding tab there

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

- Decide the success measure and its baseline for this mini PRD. Owner: @doron.muravnik@g2risksolutions.com
- Design how a removed merchant shows in the portfolio and on its merchant page, with its history visible and its actions unavailable, and the Add to portfolio option on the merchant details page. Owner: Dana.
- Check with Franz and CompOps whether a merchant can have different MIDs in different portfolios, and whether users of one portfolio may see MIDs from another.
