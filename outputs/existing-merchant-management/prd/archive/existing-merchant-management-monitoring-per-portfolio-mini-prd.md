# Existing Merchant Management - Monitoring per Portfolio - Mini PRD

**TL;DR:**
After approval, users turn monitoring on for a merchant in a portfolio, see the next scan date for each service, and pause monitoring.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own monitoring in each.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk level that a scan finds.

<br>

## Problem and Goal

A merchant is monitored as soon as it is added, and users need control over whether it is monitored in the current portfolio. Users cannot see the next scan date.

Goal: Users choose whether monitoring is on for the merchant in the current portfolio, and see its next scan date.

**Why we need it:** Clients need to decide which merchants are monitored in each portfolio.

**Value for the client:** Users can control a merchant's monitoring in the current portfolio.
<br>

## Key Requirements

1. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, approval prompts users to turn it on. Users can also turn it on later from the merchant page. The answer to the monitoring question does not change the Approved status.
2. The merchant page shows the next scan date for each service when monitoring is on.
3. Rejecting or terminating turns monitoring off for this merchant in the current portfolio.
4. Users can pause monitoring for this merchant in the current portfolio once its Onboarding scan or Monitoring scan results arrive. While the status is Awaiting Results, users cannot turn monitoring off.
5. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it.
6. The Merchant Activity Log records every pause and resume of monitoring with the user and the date and time.

<br>

## Prototype

Download the prototype, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

<br>

## Feature Behavior

### Assumptions

- The merchant is in the portfolio. It was sent to Onboarding or Monitoring.
- The user is a risk analyst or risk manager with access to the portfolio, or the org admin. These users can turn monitoring on and off.

### Requirements

- Part 1, Turn on monitoring: how a user adds a merchant to monitoring in a portfolio.
- Part 2, Scheduled scans and pause: what the merchant page shows for scheduled scans, and how a user pauses monitoring.

Merchant status is in the Merchant Status per Portfolio mini PRD. Ad-hoc scans and the merchant page tabs are in the Ad-hoc Scans and Merchant Page Tabs mini PRD.

#### Part 1: Turn on monitoring

1. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, approval prompts the user to turn it on.
2. The user can turn on monitoring later with the Turn On monitoring link button on the merchant page.
3. Turning on monitoring does not change the status.

**1.1 Add to monitoring after approval**

After a user approves a merchant with monitoring off in the current portfolio, Atlas prompts the user to turn on monitoring for this merchant if the portfolio has monitoring services enabled. The merchant stays Approved in the current portfolio regardless of the user's choice.
1. If the current portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Add [merchant name] to monitoring?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Add to monitoring and Not now.

   <img src="../prototype/screenshots/02-add-to-monitoring-after-approval.png" alt="1.1 Add to monitoring after approval" width="480">

2. If the user selects Add to monitoring, monitoring turns on for this merchant in the current portfolio, and scheduled scans begin on the portfolio's schedule. The merchant page shows a Monitoring on label, and its row shows "Monitored". The merchant stays Approved.
3. If the user selects Not now, or closes the question with X or Escape, the merchant stays Approved in the current portfolio. Monitoring stays off for this merchant there, and the merchant page shows the Turn On monitoring link button.
4. If the current portfolio has no monitoring services enabled, Atlas completes the approval without prompting to add the merchant to monitoring. Monitoring stays off for this merchant in the current portfolio.

**1.2 Turn On monitoring link button**
1. The merchant page shows a Turn On monitoring link button next to the Monitoring off label when monitoring is off for this merchant in the current portfolio and the status is Awaiting Results, To Review, Under Review, or Approved.

   <img src="../prototype/screenshots/01-to-review-merchant-page.png" alt="1.2 Merchant page with Turn On monitoring link button" width="700">

2. The link does not show when monitoring is on for this merchant in the current portfolio or when the status is Rejected or Terminated.
3. When the current portfolio has monitoring services enabled, the link opens the dialog in 1.1 with this message: "Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review." If the current portfolio has no monitoring services enabled, Atlas shows "[Portfolio name] does not have monitoring services enabled." with a Close button.

   <img src="../prototype/screenshots/03-turn-on-monitoring.png" alt="1.2 Turn On Monitoring dialog" width="480">

4. Turning on monitoring from the link does not change the status.

#### Part 2: Scheduled scans and pause

1. The merchant shows the date of the next scheduled scan for each service.
2. A user can pause monitoring from the three-dot menu on the merchant page when monitoring is on for this merchant in the current portfolio and the merchant is in any status other than Awaiting Results.
3. Rejecting or terminating a merchant turns monitoring off for this merchant in the current portfolio. See the Merchant Status per Portfolio mini PRD.

**2.1 Next scheduled scan**
1. When monitoring is on for this merchant in the current portfolio, the merchant page shows the date of the next scheduled scan for each service there.

   <img src="../prototype/screenshots/18-next-scan-dates.png" alt="2.1 Next scan dates" width="700">
2. When monitoring is off for this merchant in the current portfolio, the merchant page shows no next scan date.

**2.2 Pause monitoring**
1. The three-dot menu on the merchant page has Pause monitoring. It moves there from Manage merchant, and Manage merchant no longer shows it.

   <img src="../prototype/screenshots/19-merchant-actions-menu.png" alt="2.2 Three-dot menu" width="700">
2. When a user selects Pause monitoring, monitoring turns off for this merchant in the current portfolio. Earlier scans and their results stay on the merchant page. Scheduled scans for this merchant in the current portfolio resume when the user turns monitoring back on.
3. The merchant page shows the Monitoring off label and the Turn On monitoring link button. The user resumes monitoring with that link. See 1.2. After resume, the next scan for each service is the next date in the portfolio's schedule for that service.

   <img src="../prototype/screenshots/22-monitoring-paused.png" alt="2.2 Monitoring paused" width="700">
4. Pause monitoring does not show when monitoring is off for the merchant in the current portfolio.
5. While the merchant is Awaiting Results, Pause monitoring is hidden and Atlas blocks requests to turn monitoring off for this merchant in the current portfolio. Once the Onboarding scan or Monitoring scan results arrive and the status changes to To Review, the user can pause monitoring if it is on for this merchant in the current portfolio. The same option is available in every other status when monitoring is on.

**2.3 Merchant Activity Log**
1. Each pause and resume of monitoring is its own entry in the Merchant Activity Log: the portfolio, the action, the user, and the date and time.
2. Entries are listed newest first, and no user can edit or delete an entry. See the Merchant Status per Portfolio mini PRD.

<br>

## Acceptance Criteria

**Part 1: Turn on monitoring**

**Scenario: Approve with monitoring on**
- Given a merchant with monitoring on that is Under Review in portfolio A
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A, monitoring stays on for this merchant in portfolio A, and Atlas does not ask about monitoring

**Scenario: Add to monitoring after approval**
- Given a merchant with monitoring off in portfolios A and B, where portfolio A has monitoring services enabled
- When a user in portfolio A approves it and selects Add to monitoring
- Then the status is Approved in portfolio A before Atlas asks about monitoring
- And after the user selects Add to monitoring, monitoring is on in portfolio A, and it stays Approved
- And monitoring stays off in portfolio B

**Scenario: Approve in a portfolio without monitoring services enabled**
- Given a merchant with monitoring off in portfolio A, where no monitoring services are enabled
- When the user approves the merchant in portfolio A
- Then it is Approved, monitoring stays off for this merchant in portfolio A, and Atlas skips the monitoring prompt

**Scenario: Turn On monitoring link button without monitoring services enabled**
- Given a To Review merchant with monitoring off in portfolio A, where no monitoring services are enabled
- When the user selects Turn On Monitoring on the merchant page in portfolio A
- Then Atlas shows that portfolio A has no monitoring services enabled, with a Close button
- And monitoring stays off for this merchant in portfolio A

**Scenario: Not now after approval**
- Given a merchant with monitoring off in portfolio A, where monitoring services are enabled
- When a user in portfolio A approves it and selects Not now
- Then the merchant is Approved, and monitoring stays off for this merchant in portfolio A
- And the merchant page shows the Turn On monitoring link button next to the Monitoring off label

**Scenario: Turn on monitoring from the link**
- Given a To Review merchant with monitoring off in portfolio A, where portfolio A has monitoring services enabled
- When the user selects Turn On Monitoring and then Add to monitoring
- Then monitoring is on in portfolio A
- And the merchant stays To Review

**Scenario: Turn On monitoring link button while Awaiting Results**
- Given a merchant that is Awaiting Results with monitoring off in portfolio A
- When a user opens the merchant page in portfolio A
- Then the status list is disabled, and the Turn On monitoring link button shows

**Scenario: No Turn On monitoring link button for Rejected or Terminated**
- Given a merchant Rejected in portfolio A and Terminated in portfolio B
- When a user opens the merchant page in portfolio A, then in portfolio B
- Then the Turn On monitoring link button does not show in either portfolio

**Part 2: Scheduled scans and pause**

**Scenario: Next scheduled scan after monitoring turns on**
- Given monitoring turned on for a merchant in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows the next scheduled scan date for each service in portfolio A

**Scenario: No scan date when monitoring is off**
- Given a merchant with monitoring off in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows no next scheduled scan date

**Scenario: Pause monitoring from the three-dot menu**
- Given monitoring is on for a merchant in portfolio A and the merchant is in any status other than Awaiting Results
- When a user opens the three-dot menu on the merchant page
- Then the menu shows Pause monitoring
- And Manage merchant does not show Pause monitoring

**Scenario: Pause and resume monitoring**
- Given an Approved merchant with monitoring on in portfolio A and two earlier scans
- When a user selects Pause monitoring
- Then monitoring is off for this merchant in portfolio A, the two earlier scans and their results still show, and scheduled scans stop for this merchant there
- And the merchant stays Approved, and the merchant page shows the Monitoring off label and the Turn On monitoring link button
- And when the user selects Turn On Monitoring and then Add to monitoring, monitoring is on in portfolio A, and the next scan date for each service is the next date in portfolio A's schedule for that service
- And the Merchant Activity Log shows a pause entry and a resume entry, each with the user and the date and time

**Scenario: Pause monitoring is unavailable while Awaiting Results**
- Given monitoring is on for a merchant in portfolio A and its status is Awaiting Results
- When a user opens the three-dot menu on the merchant page in portfolio A
- Then Pause monitoring does not show, any request to turn monitoring off is blocked, and monitoring stays on for this merchant in portfolio A
- And when the Onboarding scan or Monitoring scan results arrive, the merchant moves to To Review and Pause monitoring becomes available

**Scenario: No Pause monitoring when monitoring is off**
- Given a merchant with monitoring off in portfolio A
- When a user opens the three-dot menu on the merchant page in portfolio A
- Then the menu does not show Pause monitoring

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- The user who added each merchant to Monitoring.
- For each pause and resume of monitoring: the portfolio, the user, and the date and time.

<br>

## Open Questions / Assumptions

- Check with Core whether the platform can show the next scheduled scan date for each service of each merchant.
