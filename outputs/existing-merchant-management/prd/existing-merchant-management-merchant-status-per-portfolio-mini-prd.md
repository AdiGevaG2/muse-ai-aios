# Existing Merchant Management - Merchant Status per Portfolio - Mini PRD

**TL;DR:**
Users approve, reject, or terminate each merchant in each portfolio after its scan results arrive. A later scan with a new risk finding sets the merchant back to To Review.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own status in each.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **Scan type**: an attribute of each scan, Onboarding or Monitoring, set when the scan is requested and returned with its results. A merchant's scan type in a portfolio is the scan type of its current scan there, the scan whose results the merchant page shows. It sets whether the status list shows Rejected or Terminated.
- **Ad-hoc scan**: a scan a user requests outside the schedule, for the services the user selects.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk level that a scan finds.

<br>

## Problem and Goal

Users cannot record a decision on a merchant in each portfolio after its scan results arrive.

Goal: Users decide on each merchant in each portfolio, and the merchant returns to To Review when a later scan finds a new risk.

**Why we need it:** Clients need a decision step between scan results and Monitoring.

**Value for the client:** Users control a merchant's status in the current portfolio.
<br>

## Key Requirements

1. A merchant added to the organization for the first time is in "Awaiting Results" status until its Onboarding scan or Monitoring scan results arrive, then To Review.
2. Users approve, reject, or terminate a merchant separately in each portfolio. Rejected applies to a merchant with the Onboarding scan type, and Terminated to a merchant with the Monitoring scan type.
3. A scan with a new risk finding sets an Approved or Under Review merchant back to To Review.
4. Rejecting or terminating turns monitoring off for this merchant in the current portfolio. The rejection or termination stays on record when the status changes later.
5. The merchant list shows To Review merchants first, then Awaiting Results, then Under Review. To Review and Under Review are each sorted by risk level, Critical first.
6. The Merchant Activity Log records every status change with the user and the date and time. Rejections and terminations also show the notes.
7. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it.

<br>

## Prototype

Download the prototype, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

Machine state: [https://claude.ai/artifact/ToKBpHuWK78XECuHvteixL?sk=X-79eJUqx57S3T6zX3H32w](https://claude.ai/artifact/ToKBpHuWK78XECuHvteixL?sk=X-79eJUqx57S3T6zX3H32w)

<br>

## Feature Behavior

### Assumptions

- The merchant is in the portfolio. It was sent to Onboarding or Monitoring.
- The user is a risk analyst or risk manager with access to the portfolio, or the org admin. These users can change the merchant's status.

### Requirements

- Part 1, Merchant status per portfolio: the user's decision on the merchant in a portfolio, from its Onboarding scan or Monitoring scan results to approval, rejection, or termination, and what a later scan does to the status.
- Part 2, Status definitions: how each status applies in one portfolio, and what changes from Atlas today.

Monitoring is in the Manage a Merchant Across Portfolios mini PRD, Part 2. Ad-hoc scans and the merchant page tabs are in the Ad-hoc Scans and Merchant Page Tabs mini PRD.

#### Part 1: Merchant status per portfolio

1. A merchant added to the organization for the first time is in "Awaiting Results" status until its Onboarding scan or Monitoring scan results arrive. Then the status changes to To Review.
2. The user can select Under Review.
3. The user approves the merchant. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, Atlas asks whether to add the merchant to monitoring. See the Manage a Merchant Across Portfolios mini PRD, 2.1.
4. The user can reject a merchant with the Onboarding scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio.
5. The user can terminate a merchant with the Monitoring scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio.
6. A user can change a Rejected or Terminated status after a confirmation.
7. A scan with a new risk finding sets an Approved or Under Review merchant back to To Review.
8. The Merchant Activity Log records every status change.

**1.1 Wait for the scan results**
1. Atlas sets Awaiting Results only when a merchant is added to the organization for the first time. The merchant is Awaiting Results in the portfolio until its Onboarding scan or Monitoring scan results arrive. An ad-hoc scan does not set Awaiting Results. See the Ad-hoc Scans and Merchant Page Tabs mini PRD.
2. With Onboarding, the Onboarding scan runs at once. With Monitoring, the Monitoring scan runs in the portfolio's next scan cycle.
3. Awaiting Results is a system status. Only Atlas sets it, and no user can select it.
4. While the merchant is Awaiting Results, the status list is disabled, and no user can change the status or turn off monitoring for this merchant in the current portfolio. If monitoring is off for this merchant in the current portfolio, the Turn On monitoring link button is available.
5. When the Onboarding scan or Monitoring scan results arrive, the status changes to To Review, with or without a finding. A user then approves, rejects, or terminates the merchant. See 1.4 and 1.5.
6. A running scan does not change the status.

**1.2 Start the review**
1. For a merchant with the Onboarding scan type in the current portfolio, the status list shows To Review, Under Review, Approved, and Rejected.

   <img src="../prototype/screenshots/06-status-list.png" alt="1.2 Status list" width="700">
2. Users can select To Review or Under Review when the status is not Awaiting Results. Under Review shows others in the portfolio that the merchant is being reviewed. It does not show who is reviewing it.
3. The merchant list shows To Review merchants first, then Awaiting Results merchants, then Under Review merchants, then merchants in every other status.

   <img src="../prototype/screenshots/05-merchant-list-statuses.png" alt="1.2 Merchant list by status" width="700">
4. Within To Review, and within Under Review, merchants are sorted by their risk level in the current portfolio: Critical, High, Medium, Low, then No Risk.

**1.3 Approve**
1. A user selects Approved.
2. The status changes to Approved in the current portfolio.

   <img src="../prototype/screenshots/10-approved-monitoring-off.png" alt="1.3 Approved merchant" width="700">
3. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, Atlas asks whether to add the merchant to monitoring. See the Manage a Merchant Across Portfolios mini PRD, 2.1.
4. Approval and monitoring are separate. The status changes to Approved when the user selects it, before Atlas asks about monitoring. The user's answer determines whether monitoring turns on or stays off for this merchant in the current portfolio. The merchant stays Approved either way.

**1.4 Reject**

Rejected shows only for a merchant with the Onboarding scan type in the current portfolio, whether or not it was Approved before.
1. A user selects Rejected.
2. Atlas shows a warning with an optional text box named "Merchant rejection notes" and the buttons Reject and Go back. The warning says:
   - The merchant will be rejected in the current portfolio, named in the warning.
   - Monitoring turns off for this merchant in the current portfolio, and scheduled scans stop for the merchant there.
   - A user can change the status later, after a confirmation.
   - The merchant's status in its other portfolios does not change.

   <img src="../prototype/screenshots/16-reject-warning.png" alt="1.4 Reject warning" width="480">

3. The user selects Reject.
4. In the current portfolio, the status changes to Rejected and monitoring turns off for this merchant. Scheduled scans stop for the merchant there.

   <img src="../prototype/screenshots/12-rejected.png" alt="1.4 Rejected merchant" width="700">
5. If the user selects Go back, nothing changes.

**1.5 Terminate**

For a merchant with the Monitoring scan type in the current portfolio, Terminated replaces Rejected in the status list, whether or not it was Approved before. The list shows To Review, Under Review, Approved, and Terminated. Rejected and Terminated never show together.

   <img src="../prototype/screenshots/11-status-list-after-approval.png" alt="1.5 Status list for the Monitoring scan type" width="700">
1. A user selects Terminated.
2. Atlas shows a warning with an optional text box named "Merchant termination notes" and the buttons Terminate merchant and Go back. The warning says the same as in 1.4, for termination.

   <img src="../prototype/screenshots/21-terminate-warning.png" alt="1.5 Terminate warning" width="480">

3. The user selects Terminate merchant.
4. In the current portfolio, the status changes to Terminated and monitoring turns off for this merchant. Scheduled scans stop for the merchant there.

   <img src="../prototype/screenshots/14-terminated.png" alt="1.5 Terminated merchant" width="700">
5. If the user selects Go back, nothing changes.

**1.6 Change a Rejected or Terminated status**
1. A user opens the status list of a Rejected or Terminated merchant. It shows To Review, Under Review, and Approved.

   <img src="../prototype/screenshots/13-status-list-rejected.png" alt="1.6 Status list of a Rejected merchant" width="700">
2. The user selects a status.
3. Atlas asks to confirm: "Change [merchant name] from [Rejected / Terminated] to [new status] in [portfolio name]? Monitoring stays off for this merchant in this portfolio." The buttons are Change status and Go back.

   <img src="../prototype/screenshots/17-change-rejected-status-confirm.png" alt="1.6 Confirm status change" width="440">
4. The user selects Change status. The status changes in the current portfolio, and monitoring stays off for this merchant there. The rejection or termination stays on record. See 1.8.
5. If the current portfolio has monitoring services enabled, Atlas then asks whether to add the merchant back to monitoring, whatever the new status is. Atlas shows:
   - Heading: "Add [merchant name] back to monitoring?"
   - Message: "[Merchant name] is [new status] in [portfolio name]. Monitoring is off for this merchant. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Add to monitoring and Not now.

   *Screenshot will be added.*
6. If the user selects Add to monitoring, monitoring turns on for this merchant in the current portfolio, and the status stays as the user selected. If the user selects Not now, or closes the question with X or Escape, monitoring stays off for this merchant there.
7. If the current portfolio has no monitoring services enabled, Atlas does not ask.
8. While monitoring is off, the merchant page shows the Turn On monitoring link button next to the Monitoring off label.
9. If the user selects Go back on the confirmation, nothing changes.

**1.7 Status after a later scan**
1. A scheduled or ad-hoc scan that finds a new risk finding sets the status to To Review in the portfolio where it ran, when the status there is Approved or Under Review.
2. Atlas does not send a notification when a scan finds a new risk finding. The status change to To Review is the signal.
3. A scheduled or ad-hoc scan with no new risk finding leaves the status as it is. This includes scans with no findings, and scans with No Risk findings only.
4. Each scan's findings list shows only the new risk findings of that scan. Findings from earlier scans do not show in it.
5. A scan that finishes after the merchant was Rejected or Terminated in a portfolio does not change its status there.

**1.8 Merchant Activity Log**
1. On the merchant page, select View Logs in the three-dot menu to open the Merchant Activity Log. The log shows the merchant's activity, including every status change.

   <img src="../prototype/screenshots/merchant-activity-log-menu.png" alt="View Logs in the merchant page's three-dot menu" width="160">

   <img src="../prototype/screenshots/merchant-activity-log-dialog.png" alt="Merchant Activity Log showing a status change and findings, with timestamps" width="568">
2. Each status change is its own entry: the portfolio, the previous status, the new status, the user, and the date and time. For Rejected and Terminated, the entry also shows the notes, when the user entered notes.
3. Changing a Rejected or Terminated status does not overwrite or delete the rejection or termination entry. The record of the client's decision stays for monitoring and resolution history, including MMP reporting.
4. Entries are listed newest first.
5. No user can edit or delete an entry.

Development of this feature will be done by December 4, 2026.

#### Part 2: Status definitions

1. A change to the merchant's status in the current portfolio applies only to that merchant in that portfolio.
2. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it, as described in 1.2 to 1.7.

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
- And Atlas asks "Add [merchant name] back to monitoring?" with the buttons Add to monitoring and Not now, when portfolio A has monitoring services enabled
- And after the user selects Not now, the merchant page shows the Turn On monitoring link button next to the Monitoring off label
- And the Merchant Activity Log shows the termination entry, with its user, date and time, and notes, and a new entry for the change from Terminated to To Review, with its user and date and time

**Scenario: Merchant list order**
- Given merchants in portfolio A: one Approved at Critical risk, one Under Review at High risk, one Awaiting Results, one To Review at Low risk, and one To Review at Critical risk
- When a user opens the merchant list of portfolio A
- Then the list shows the To Review merchant at Critical risk, then the To Review merchant at Low risk, then the Awaiting Results merchant, then the Under Review merchant, then the Approved merchant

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

**Scenario: Status change in the Merchant Activity Log**
- Given a merchant that is To Review with the Onboarding scan type in portfolio A
- When a user in portfolio A rejects it with notes
- Then the Merchant Activity Log shows an entry with portfolio A, To Review, Rejected, the user, the date and time, and the notes

**Scenario: Merchant Activity Log order and edits**
- Given a merchant with three status changes in portfolio A
- When a user selects View Logs from the three-dot menu on the merchant page
- Then the entries are listed newest first
- And no user can edit or delete an entry

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Time from To Review to an Approved, Rejected, or Terminated decision: TBD, measured in the first month after Atlas launch. Source: Atlas status change records.

**Success measure**
- Decrease the time from To Review to an Approved, Rejected, or Terminated decision: target set by BI.

**Recorded data**
- The merchant's status in each portfolio, the user who set it, and the date and time of each change.
- For each rejection and termination: the portfolio and the notes.

<br>

## Open Questions / Assumptions

- None.
