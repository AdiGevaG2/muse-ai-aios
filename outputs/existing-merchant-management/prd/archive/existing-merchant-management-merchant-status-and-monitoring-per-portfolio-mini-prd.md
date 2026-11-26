# Existing Merchant Management - Merchant Status and Monitoring per Portfolio - Mini PRD

**TL;DR:**
Users approve, reject, or terminate each merchant in each portfolio after its scan results arrive. After approval, they can turn on monitoring for the merchant in that portfolio. Users see the next scan date and request a scan.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own status and monitoring in each.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **Scan type**: an attribute of each scan, Onboarding or Monitoring, set when the scan is requested and returned with its results. A merchant's scan type in a portfolio is the scan type of its current scan there, the scan whose results the merchant page shows. It sets whether the status list shows Rejected or Terminated.
- **Ad-hoc scan**: a scan a user requests outside the schedule, for the services the user selects.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk level that a scan finds.

<br>

## Problem and Goal

Users cannot record a decision on a merchant in each portfolio after its scan results arrive. A merchant is monitored as soon as it is added, and users need control over whether it is monitored in the current portfolio. Users cannot see the next scan date, and ask support to scan a merchant.

Goal: Users decide on each merchant in each portfolio, choose whether monitoring is on for the merchant in the current portfolio, see its next scan date, and request a scan.

**Why we need it:** Clients need a decision step between scan results and Monitoring.

**Value for the client:** Users can control a merchant’s status and monitoring in the current portfolio.
<br>

## Key Requirements

1. A merchant added to the organization for the first time is in "Awaiting Results" status until its Onboarding scan or Monitoring scan results arrive, then To Review.
2. Users approve, reject, or terminate a merchant separately in each portfolio. Rejected applies to a merchant with the Onboarding scan type, and Terminated to a merchant with the Monitoring scan type.
3. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, approval prompts users to turn it on. Users can also turn it on later from the merchant page. The answer to the monitoring question does not change the Approved status.
4. The merchant page shows the next scan date for each service, and users can request a scan for the services they select, except while the merchant is Awaiting Results.
5. A scan with a new risk finding sets an Approved or Under Review merchant back to To Review.
6. Rejecting or terminating turns monitoring off for this merchant in the current portfolio. The rejection or termination stays on record when the status changes later.
7. The merchant list shows To Review merchants first, then Awaiting Results, then Under Review. To Review and Under Review are each sorted by risk level, Critical first.
8. The Merchant Activity Log records every status change, and every pause and resume of monitoring, with the user and the date and time. Rejections and terminations also show the notes.
9. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it.
10. Users can pause monitoring for this merchant in the current portfolio once its Onboarding scan or Monitoring scan results arrive. While the status is Awaiting Results, users cannot turn monitoring off.

<br>

## Prototype

Download the prototype, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

<br>

## Feature Behavior

### Assumptions

- The merchant is in the portfolio. It was sent to Onboarding or Monitoring.
- The user is a risk analyst or risk manager with access to the portfolio, or the org admin. These users can change the merchant's status, turn on monitoring, and request a scan.

### Requirements

- Part 1, Merchant status per portfolio: the user's decision on the merchant in a portfolio, from its Onboarding scan or Monitoring scan results to approval, rejection, or termination.
- Part 2, Monitoring per portfolio: how the merchant is scanned and monitored in a portfolio after that.
- Part 3, Status definitions: how each status applies in one portfolio, and what changes from Atlas today.
- Part 4, Merchant list tabs: how the Onboarding and Monitoring tabs filter the merchant list.

#### Part 1: Merchant status per portfolio

1. A merchant added to the organization for the first time is in "Awaiting Results" status until its Onboarding scan or Monitoring scan results arrive. Then the status changes to To Review.
2. The user can select Under Review.
3. The user approves the merchant. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, Atlas asks whether to add the merchant to monitoring. The user can also use the Turn On monitoring link button later.
4. The user can reject a merchant with the Onboarding scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio.
5. The user can terminate a merchant with the Monitoring scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio.
6. A user can change a Rejected or Terminated status after a confirmation.
7. The Merchant Activity Log records every status change.

**1.1 Wait for the scan results**
1. Atlas sets Awaiting Results only when a merchant is added to the organization for the first time. The merchant is Awaiting Results in the portfolio until its Onboarding scan or Monitoring scan results arrive. An ad-hoc scan does not set Awaiting Results. See 2.2.
2. With Onboarding, the Onboarding scan runs at once. With Monitoring, the Monitoring scan runs in the portfolio's next scan cycle.
3. Awaiting Results is a system status. Only Atlas sets it, and no user can select it.
4. While the merchant is Awaiting Results, the status list is disabled, and no user can change the status or turn off monitoring for this merchant in the current portfolio. If monitoring is off for this merchant in the current portfolio, the Turn On monitoring link button is available.
5. When the Onboarding scan or Monitoring scan results arrive, the status changes to To Review, with or without a finding. A user then approves, rejects, or terminates the merchant. See 1.6 and 1.7.
6. A running scan does not change the status.

**1.2 Start the review**
1. For a merchant with the Onboarding scan type in the current portfolio, the status list shows To Review, Under Review, Approved, and Rejected.

   <img src="../prototype/screenshots/06-status-list.png" alt="1.2 Status list" width="700">
2. Users can select To Review or Under Review when the status is not Awaiting Results. Under Review shows others in the portfolio that the merchant is being reviewed. It does not show who is reviewing it.
3. The merchant list shows To Review merchants first, then Awaiting Results merchants, then Under Review merchants, then merchants in every other status.

   <img src="../prototype/screenshots/05-merchant-list-statuses.png" alt="1.2 Merchant list by status" width="700">
4. Within To Review, and within Under Review, merchants are sorted by risk level: Critical, High, Medium, Low, then No Risk.

**1.3 Approve**
1. A user selects Approved.
2. The status changes to Approved in the current portfolio.

   <img src="../prototype/screenshots/10-approved-monitoring-off.png" alt="1.3 Approved merchant" width="700">
3. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, Atlas asks whether to add the merchant to monitoring. See 1.4.
4. Approval and monitoring are separate. The status changes to Approved when the user selects it, before Atlas asks about monitoring. The user's answer determines whether monitoring turns on or stays off for this merchant in the current portfolio. The merchant stays Approved either way.

**1.4 Add to monitoring after approval**

After a user approves a merchant with monitoring off in the current portfolio, Atlas prompts the user to turn on monitoring for this merchant if the portfolio has monitoring services enabled. The merchant stays Approved in the current portfolio regardless of the user's choice.
1. If the current portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Add [merchant name] to monitoring?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Add to monitoring and Not now.

   <img src="../prototype/screenshots/02-add-to-monitoring-after-approval.png" alt="1.4 Add to monitoring after approval" width="480">

2. If the user selects Add to monitoring, monitoring turns on for this merchant in the current portfolio, and scheduled scans begin on the portfolio's schedule. The merchant moves to the Monitoring tab of the current portfolio. The merchant page shows a Monitoring on label, and its row shows "Monitored". The merchant stays Approved.
3. If the user selects Not now, or closes the question with X or Escape, the merchant stays Approved in the current portfolio. Monitoring stays off for this merchant there, and the merchant page shows the Turn On monitoring link button.
4. If the current portfolio has no monitoring services enabled, Atlas completes the approval without prompting to add the merchant to monitoring. Monitoring stays off for this merchant in the current portfolio.

**1.5 Turn On monitoring link button**
1. The merchant page shows a Turn On monitoring link button next to the Monitoring off label when monitoring is off for this merchant in the current portfolio and the status is Awaiting Results, To Review, Under Review, or Approved.

   <img src="../prototype/screenshots/01-to-review-merchant-page.png" alt="1.5 Merchant page with Turn On monitoring link button" width="700">

2. The link does not show when monitoring is on for this merchant in the current portfolio or when the status is Rejected or Terminated.
3. When the current portfolio has monitoring services enabled, the link opens the dialog in 1.4 with this message: "Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review." If the current portfolio has no monitoring services enabled, Atlas shows "[Portfolio name] does not have monitoring services enabled." with a Close button.

   <img src="../prototype/screenshots/03-turn-on-monitoring.png" alt="1.5 Turn On Monitoring dialog" width="480">

4. Turning on monitoring from the link does not change the status.

**1.6 Reject**

Rejected shows only for a merchant with the Onboarding scan type in the current portfolio, whether or not it was Approved before.
1. A user selects Rejected.
2. Atlas shows a warning with an optional text box named "Merchant rejection notes" and the buttons Reject and Go back. The warning says:
   - The merchant will be rejected in the current portfolio, named in the warning.
   - Monitoring turns off for this merchant in the current portfolio, and scheduled scans stop for the merchant there.
   - A user can change the status later, after a confirmation.
   - The merchant's status in its other portfolios does not change.

   <img src="../prototype/screenshots/16-reject-warning.png" alt="1.6 Reject warning" width="480">

3. The user selects Reject.
4. In the current portfolio, the status changes to Rejected and monitoring turns off for this merchant. Scheduled scans stop for the merchant there.

   <img src="../prototype/screenshots/12-rejected.png" alt="1.6 Rejected merchant" width="700">
5. If the user selects Go back, nothing changes.

**1.7 Terminate**

For a merchant with the Monitoring scan type in the current portfolio, Terminated replaces Rejected in the status list, whether or not it was Approved before. The list shows To Review, Under Review, Approved, and Terminated. Rejected and Terminated never show together.

   <img src="../prototype/screenshots/11-status-list-after-approval.png" alt="1.7 Status list for the Monitoring scan type" width="700">
1. A user selects Terminated.
2. Atlas shows a warning with an optional text box named "Merchant termination notes" and the buttons Terminate merchant and Go back. The warning says the same as in 1.6, for termination.

   <img src="../prototype/screenshots/21-terminate-warning.png" alt="1.7 Terminate warning" width="480">

3. The user selects Terminate merchant.
4. In the current portfolio, the status changes to Terminated and monitoring turns off for this merchant. Scheduled scans stop for the merchant there.

   <img src="../prototype/screenshots/14-terminated.png" alt="1.7 Terminated merchant" width="700">
5. If the user selects Go back, nothing changes.

**1.8 Change a Rejected or Terminated status**
1. A user opens the status list of a Rejected or Terminated merchant. It shows To Review, Under Review, and Approved.

   <img src="../prototype/screenshots/13-status-list-rejected.png" alt="1.8 Status list of a Rejected merchant" width="700">
2. The user selects a status.
3. Atlas asks to confirm: "Change [merchant name] from [Rejected / Terminated] to [new status] in [portfolio name]? Monitoring stays off for this merchant in this portfolio." The buttons are Change status and Go back.

   <img src="../prototype/screenshots/17-change-rejected-status-confirm.png" alt="1.8 Confirm status change" width="440">
4. The user selects Change status. The status changes in the current portfolio, and monitoring stays off for this merchant there. The rejection or termination stays on record. See 1.9.
5. If the new status is Approved and the current portfolio has monitoring services enabled, Atlas asks whether to add the merchant to monitoring. See 1.4.
6. The merchant page shows the Turn On monitoring link button button next to the Monitoring off label.
7. If the user selects Go back, nothing changes.

**1.9 Merchant Activity Log**
1. On the merchant page, select View Logs in the three-dot menu to open the Merchant Activity Log. The log shows the merchant's activity, including every status change.

   <img src="../prototype/screenshots/merchant-activity-log-menu.png" alt="View Logs in the merchant page's three-dot menu" width="160">

   <img src="../prototype/screenshots/merchant-activity-log-dialog.png" alt="Merchant Activity Log showing a status change and findings, with timestamps" width="568">
2. Each status change is its own entry: the portfolio, the previous status, the new status, the user, and the date and time. For Rejected and Terminated, the entry also shows the notes, when the user entered notes.
3. Each pause and resume of monitoring is its own entry: the portfolio, the action, the user, and the date and time.
4. Changing a Rejected or Terminated status does not overwrite or delete the rejection or termination entry. The record of the client's decision stays for monitoring and resolution history, including MMP reporting.
5. Entries are listed newest first.
6. No user can edit or delete an entry.

#### Part 2: Monitoring per portfolio

1. The merchant shows the date of the next scheduled scan for each service.
2. A user can request a scan for selected services, except while the merchant is Awaiting Results. While an ad-hoc scan is running for a service, it is marked "Scan in progress" and cannot be selected for another scan.
3. A scan with a new risk finding sets an Approved or Under Review merchant to To Review. The user reviews the merchant again.
4. A user can pause monitoring from the three-dot menu on the merchant page when monitoring is on for this merchant in the current portfolio and the merchant is in any status other than Awaiting Results.

**2.1 Next scheduled scan**
1. When monitoring is on for this merchant in the current portfolio, the merchant page shows the date of the next scheduled scan for each service there.

   <img src="../prototype/screenshots/18-next-scan-dates.png" alt="2.1 Next scan dates" width="700">
2. When monitoring is off for this merchant in the current portfolio, the merchant page shows no next scan date.

**2.2 Request a scan**

A user can request a scan for a merchant in any status except Awaiting Results, whether monitoring is on or off for this merchant in the current portfolio. There is no quota for ad-hoc scans. Users can also request a scan for Rejected and Terminated merchants so that a client who rejected or terminated a merchant can check it again before deciding to work with it.
1. On the merchant page, the user selects **Scan** to request a scan. The button is unavailable while the merchant is Awaiting Results in the current portfolio.
2. Atlas shows the heading "Request a scan for [merchant name]" and a list of services. The list shows every service enabled in the current portfolio, in Onboarding or in Monitoring, each listed once. No service is selected when the list opens.

   <img src="../prototype/screenshots/04-rescan-services.png" alt="2.2 Service selection for a scan request" width="560">

   Screenshot for service layout. The labels are specified above and below.

3. The user selects one or more services. The **Scan** button is unavailable until at least one service is selected. The buttons are **Scan** and **Cancel**.
4. The user selects **Scan**.
5. Each selected service is marked "Scan in progress" until its scan is complete. The results then show in the **Ad-hoc** tab.
6. The status stays as it is while the scan runs. When the results arrive, the status follows 2.3. Monitoring does not change.
7. While an ad-hoc scan is running for a service, the service list marks it "Scan in progress", and the user cannot select it. The user can select the other services. When the scan for that service is complete, the user can select it again.
8. If the user selects Cancel, or closes the list with X or Escape, no scan is requested.
9. If a scheduled scan is running for the merchant, Atlas blocks the request and shows "A scan is already running for this merchant."
10. The merchant page's Underwriting tab is renamed **Ad-hoc**. This tab shows every ad-hoc scan for the merchant in the current portfolio and its results.
11. If no service is enabled in the current portfolio, Atlas shows the heading "Request a scan for [merchant name]" and, in place of the list, the message "No services are enabled in [portfolio name]. To enable services, go to Settings." The only button is Close.


**2.3 Status after a later scan**
1. A scheduled or ad-hoc scan that finds a new risk finding sets the status to To Review in the portfolio where it ran, when the status there is Approved or Under Review.
2. Atlas does not send a notification when a scan finds a new risk finding. The status change to To Review is the signal.
3. A scheduled or ad-hoc scan with no new risk finding leaves the status as it is. This includes scans with no findings, and scans with No Risk findings only.
4. Each scan's findings list shows only the new risk findings of that scan. Findings from earlier scans do not show in it.
5. A scan that finishes after the merchant was Rejected or Terminated in a portfolio does not change its status there.

**2.4 Pause monitoring**
1. The three-dot menu on the merchant page has Pause monitoring. It moves there from Manage merchant, and Manage merchant no longer shows it.

   <img src="../prototype/screenshots/19-merchant-actions-menu.png" alt="2.4 Three-dot menu" width="700">
2. When a user selects Pause monitoring, monitoring turns off for this merchant in the current portfolio. Earlier scans and their results stay on the merchant page. Scheduled scans for this merchant in the current portfolio resume when the user turns monitoring back on. The merchant stays on the Monitoring tab.
3. The merchant page shows the Monitoring off label and the Turn On monitoring link button. The user resumes monitoring with that link. See 1.5. After resume, the next scan for each service is the next date in the portfolio's schedule for that service.

   <img src="../prototype/screenshots/22-monitoring-paused.png" alt="2.4 Monitoring paused" width="700">
4. Pause monitoring does not show when monitoring is off for the merchant in the current portfolio.
5. While the merchant is Awaiting Results, Pause monitoring is hidden and Atlas blocks requests to turn monitoring off for this merchant in the current portfolio. Once the Onboarding scan or Monitoring scan results arrive and the status changes to To Review, the user can pause monitoring if it is on for this merchant in the current portfolio. The same option is available in every other status when monitoring is on.

#### Part 3: Status definitions

1. A change to the merchant's status or monitoring in the current portfolio applies only to that merchant in that portfolio.
2. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it, as described in 1.2 to 1.8 and 2.3.

**Status descriptions**
- **Awaiting Results**: the merchant was added to the organization for the first time, and its Onboarding scan or Monitoring scan results have not arrived. Only Atlas sets this status, and no user can change it.
- **To Review**: the Onboarding scan or Monitoring scan results arrived, or a later scan found a new risk finding. A user needs to decide on the merchant. Atlas sets this status when scan results arrive, and a user can also select it.
- **Under Review**: a user is reviewing the merchant. Others in the portfolio see that a review is in progress. A user sets this status.
- **Approved**: the portfolio works with the merchant. A user sets this status.
- **Rejected**: the portfolio decided not to work with a merchant with the Onboarding scan type. Monitoring turns off for this merchant in the current portfolio. A user sets this status.
- **Terminated**: the portfolio stopped working with a merchant with the Monitoring scan type. Monitoring turns off for this merchant in the current portfolio. A user sets this status.

| Status | Current behavior in Atlas | Change |
| --- | --- | --- |
| Awaiting Results | Does not exist. | New system status, for a merchant added to the organization for the first time. |
| To Review | Default when the merchant has no status in the portfolio. A scan with a new risk finding sets it. | The Onboarding scan or Monitoring scan results set it. A later scan sets it again when it finds a new risk finding and the status is Approved or Under Review. |
| Under Review | Named In Process. | Renamed. |
| Approved | A user selects it. | Approval asks whether to add the merchant to monitoring. |
| Rejected | Does not exist. | New status, for a merchant with the Onboarding scan type in the portfolio. |
| Terminated | A user selects it. Reactivate returns the merchant to To Review. | Available only for a merchant with the Monitoring scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio. Changing the status after a confirmation replaces Reactivate. |

#### Part 4: Merchant list tabs

1. The Onboarding and Monitoring tabs filter the portfolio's merchant list.
2. A merchant's tab does not affect its status, or whether its status list shows Rejected or Terminated. The scan type sets that. See 1.6 and 1.7.

<br>

## Acceptance Criteria

**Part 1: Merchant status per portfolio**

**Scenario: Onboarding scan**
- Given a merchant added to the organization for the first time, in portfolio A, sent to Onboarding
- When its Onboarding scan has not finished
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when the Onboarding scan results arrive, its status is To Review, with or without a finding

**Scenario: Monitoring scan**
- Given a merchant added to the organization for the first time, in portfolio A, sent to Monitoring
- When portfolio A's next scan cycle has not run
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when the Monitoring scan results arrive, its status is To Review, with or without a finding

**Scenario: Awaiting Results cannot be selected**
- Given a merchant that is To Review in portfolio A
- When a user opens the status list
- Then Awaiting Results is not an option

**Scenario: Under Review stays in one portfolio**
- Given a merchant that is To Review in portfolios A and B
- When a user in portfolio A selects Under Review
- Then it is Under Review in portfolio A and To Review in portfolio B

**Scenario: Approve a merchant in one portfolio**
- Given a merchant that is Under Review in portfolio A and To Review in portfolio B
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A and To Review in portfolio B, with no confirmation step

**Scenario: Approve with monitoring on**
- Given a merchant with monitoring on that is Under Review in portfolio A
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A, monitoring stays on for this merchant in portfolio A, and Atlas does not ask about monitoring

**Scenario: Add to monitoring after approval**
- Given a merchant with monitoring off in portfolios A and B, where portfolio A has monitoring services enabled
- When a user in portfolio A approves it and selects Add to monitoring
- Then the status is Approved in portfolio A before Atlas asks about monitoring
- And after the user selects Add to monitoring, monitoring is on in portfolio A, the merchant is on the Monitoring tab there, and it stays Approved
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

**Scenario: Reject a merchant in one portfolio**
- Given a merchant that is To Review with the Onboarding scan type in portfolios A and B
- When a user in portfolio A selects Rejected
- Then the warning names portfolio A and says that monitoring turns off for this merchant in portfolio A, that a user can change the status later after a confirmation, and that its status in other portfolios does not change
- And after the user selects Reject, it is Rejected with monitoring off in portfolio A, and To Review in portfolio B

**Scenario: Go back from the rejection warning**
- Given a merchant that is To Review in portfolio A
- When a user selects Rejected and then Go back
- Then it stays To Review in portfolio A, and monitoring does not change

**Scenario: Terminated for a merchant in Monitoring**
- Given a merchant with the Monitoring scan type in portfolio A that was never Approved and is To Review there
- When a user in portfolio A opens the status list
- Then the list shows Terminated and not Rejected

**Scenario: Rejected for a merchant in Onboarding after approval**
- Given a merchant Approved with the Onboarding scan type in portfolio A, with monitoring off
- When a user in portfolio A opens the status list
- Then the list shows Rejected and not Terminated

**Scenario: Terminated after Onboarding moves to Monitoring**
- Given a merchant in portfolio A with an Onboarding scan, then added to monitoring, with a later Monitoring scan whose results the merchant page shows
- When a user in portfolio A opens the status list
- Then the list shows Terminated and not Rejected

**Scenario: Terminate in one portfolio**
- Given a monitored merchant Approved in portfolios A, B, and C, and a user in portfolio A
- When the user selects Terminated and then Terminate merchant
- Then it is Terminated with monitoring off in portfolio A
- And it stays Approved and monitored in portfolios B and C

**Scenario: Change a Rejected merchant to Approved**
- Given a merchant Rejected in portfolio A, with monitoring off there and monitoring services enabled for portfolio A
- When a user in portfolio A selects Approved
- Then Atlas asks "Change [merchant name] from Rejected to Approved in A? Monitoring stays off for this merchant in this portfolio." with the buttons Change status and Go back
- And after the user selects Change status, it is Approved in portfolio A, and monitoring stays off for this merchant there
- And Atlas asks whether to add it to monitoring
- And the Merchant Activity Log shows the rejection entry, with its user, date and time, and notes, and a new entry for the change from Rejected to Approved, with its user and date and time

**Scenario: Change a Terminated merchant to To Review**
- Given a merchant Terminated in portfolio A, with monitoring off
- When a user in portfolio A selects To Review and then Change status
- Then it is To Review in portfolio A, and monitoring stays off for this merchant there
- And the merchant page shows the Turn On monitoring link button next to the Monitoring off label
- And the Merchant Activity Log shows the termination entry, with its user, date and time, and notes, and a new entry for the change from Terminated to To Review, with its user and date and time

**Scenario: Merchant list order**
- Given merchants in portfolio A: one Approved at Critical risk, one Under Review at High risk, one Awaiting Results, one To Review at Low risk, and one To Review at Critical risk
- When a user opens the merchant list of portfolio A
- Then the list shows the To Review merchant at Critical risk, then the To Review merchant at Low risk, then the Awaiting Results merchant, then the Under Review merchant, then the Approved merchant

**Scenario: Status change in the Merchant Activity Log**
- Given a merchant that is To Review with the Onboarding scan type in portfolio A
- When a user in portfolio A rejects it with notes
- Then the Merchant Activity Log shows an entry with portfolio A, To Review, Rejected, the user, the date and time, and the notes

**Scenario: Merchant Activity Log order and edits**
- Given a merchant with three status changes in portfolio A
- When a user selects View Logs from the three-dot menu on the merchant page
- Then the entries are listed newest first
- And no user can edit or delete an entry

**Part 2: Monitoring per portfolio**

**Scenario: Next scheduled scan after monitoring turns on**
- Given monitoring turned on for a merchant in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows the next scheduled scan date for each service in portfolio A

**Scenario: No scan date when monitoring is off**
- Given a merchant with monitoring off in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows no next scheduled scan date

**Scenario: Request a scan**
- Given a merchant that is Approved in portfolio A, with no scan running, where portfolio A has two services in Onboarding and one other service in Monitoring
- When a user in portfolio A selects **Scan** on the merchant page
- Then Atlas lists the three services, with none selected, and the **Scan** button is unavailable
- And when the user selects two services and then selects **Scan**, the two services are marked "Scan in progress"
- And the merchant stays Approved in portfolio A while the scan runs
- And when the scan is complete, the "Scan in progress" mark no longer shows, and the scan and its results show in the merchant page's **Ad-hoc** tab

**Scenario: Scan in progress for a service**
- Given a merchant in portfolio A with an ad-hoc scan running for service 1, and no scan running for service 2
- When a user selects **Scan** on the merchant page
- Then service 1 is marked "Scan in progress", and the user cannot select it
- And the user can select service 2 and request a scan for it
- And when the scan for service 1 is complete, the user can select service 1 again

**Scenario: Cancel a scan request**
- Given a merchant that is Approved in portfolio A, with no scan running
- When a user selects **Scan** on the merchant page, selects a service, and then Cancel
- Then no scan starts

**Scenario: Request a scan in every status except Awaiting Results**
- Given merchants in portfolio A that are To Review, Under Review, Approved, Rejected, and Terminated, with no scan running
- When a user opens each merchant's page in portfolio A
- Then the user can request a scan for each merchant

**Scenario: Request a scan for a Rejected merchant**
- Given a merchant Rejected in portfolio A, with monitoring off and no scan running
- When a user in portfolio A requests a scan for the merchant
- Then the scan runs, and its results show in the **Ad-hoc** tab
- And the merchant stays Rejected with monitoring off until a user changes the status

**Scenario: Scan requests are unavailable while Awaiting Results**
- Given a merchant that is Awaiting Results in portfolio A
- When a user opens the merchant page in portfolio A
- Then the **Scan** button is unavailable

**Scenario: Pause monitoring from the three-dot menu**
- Given monitoring is on for a merchant in portfolio A and the merchant is in any status other than Awaiting Results
- When a user opens the three-dot menu on the merchant page
- Then the menu shows Pause monitoring
- And Manage merchant does not show Pause monitoring

**Scenario: Pause and resume monitoring**
- Given an Approved merchant with monitoring on in portfolio A and two earlier scans
- When a user selects Pause monitoring
- Then monitoring is off for this merchant in portfolio A, the two earlier scans and their results still show, and scheduled scans stop for this merchant there
- And the merchant stays Approved and stays on the Monitoring tab, and the merchant page shows the Monitoring off label and the Turn On monitoring link button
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

**Scenario: Request a scan with no services enabled**
- Given portfolio A has no services enabled
- When a user in portfolio A selects **Scan** on the merchant page
- Then Atlas shows "No services are enabled in A. To enable services, go to Settings." with no service list, and the only button is Close

**Scenario: Scan request blocked during a scheduled scan**
- Given a merchant with a scheduled scan running
- When a user selects **Scan** on the merchant page
- Then no ad-hoc scan starts
- And Atlas shows "A scan is already running for this merchant."

**Scenario: New risk finding in one portfolio**
- Given a merchant Approved in portfolios A and B
- When a scheduled scan in portfolio A finds a new risk finding at Low risk
- Then it is To Review in portfolio A and Approved in portfolio B

**Scenario: New risk finding while Under Review**
- Given a merchant that is Under Review in portfolio A
- When a scheduled scan in portfolio A finds a new risk finding at Medium risk
- Then it is To Review in portfolio A

**Scenario: Findings list shows only the scan's new risk findings**
- Given a merchant Approved in portfolio A after an earlier scan found finding X at High risk
- When a later scheduled scan in portfolio A finds finding Y at Medium risk
- Then that scan's findings list shows finding Y and does not show finding X
- And the merchant is To Review in portfolio A

**Scenario: Scan finishes after termination**
- Given a merchant To Review with the Monitoring scan type in portfolio A, with a scheduled scan running
- When a user terminates it, and the scheduled scan then finds a new risk finding
- Then it stays Terminated in portfolio A

**Scenario: No risk finding**
- Given an Approved merchant
- When a scheduled scan finds No Risk findings only
- Then it stays Approved

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Time from To Review to an Approved, Rejected, or Terminated decision: TBD, measured in the first month after Atlas launch. Source: Atlas status change records.
- Number of support requests for on-demand scans: TBD. Source: support tickets.

**Success measure**
- Decrease the time from To Review to an Approved, Rejected, or Terminated decision: target set by BI.
- Decrease support requests for on-demand scans: target set by BI.

**Recorded data**
- The merchant's status in each portfolio, the user who set it, and the date and time of each change.
- For each rejection and termination: the portfolio and the notes.
- The user who added each merchant to Monitoring.
- For each pause and resume of monitoring: the portfolio, the user, and the date and time.
- For each ad-hoc scan: the merchant, the portfolio, the user, the services selected, and the date.

<br>

## Open Questions / Assumptions

- Check with Core whether the platform can show the next scheduled scan date for each service of each merchant.
