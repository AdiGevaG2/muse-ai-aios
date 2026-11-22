# Existing Merchant Management - Merchant Status and Monitoring per Portfolio - Mini PRD

**TL;DR:**
Users approve or reject each new merchant in each portfolio after its first scan results arrive. After approval, they can turn on monitoring for the merchant in that portfolio. Users see the next scan date, request a rescan, and terminate a merchant in a portfolio that stops working with it.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own status and monitoring in each.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **First scan**: the first scan that runs for the merchant in a portfolio, from Onboarding or Monitoring.
- **Rescan**: a scan a user requests outside the schedule, for the services the user selects.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk level that a scan finds.

<br>

## Problem and Goal

Users cannot record a decision on a merchant in each portfolio after its scan results arrive. A merchant is monitored as soon as it is added, and clients cannot choose the portfolios where it is monitored. Users cannot see the next scan date, and ask support to rescan a merchant.

Goal: Users decide on each merchant in each portfolio, choose where it is monitored, see its next scan date, and rescan it.

**Why we need it:** Clients need a decision step between scan results and Monitoring.

**Value for the client:** A merchant can be monitored or terminated in one portfolio and stay Approved in another.
<br>

## Key Requirements

1. A merchant in a portfolio is in "Awaiting Results" status until its first scan results arrive, from Onboarding or Monitoring, then To Review.
2. Users approve or reject a merchant separately in each portfolio.
3. Approving asks whether to start monitoring when monitoring is off. Users can also turn it on later from the merchant page.
4. The merchant page shows the next scan date for each service, and users can request a rescan for the services they select.
5. A scan with a new risk finding sets an Approved or Under Review merchant back to To Review.
6. Rejecting or terminating stops monitoring in that portfolio. The rejection or termination stays on record when the status changes later.
7. The merchant list shows To Review merchants first, then Awaiting Results, then Under Review. To Review and Under Review are each sorted by risk level, Critical first.
8. The Merchant Activity Log records every status change, and every pause and resume of monitoring, with the user and the date and time. Rejections and terminations also show the notes.
9. Turning monitoring on, off, or pausing it never changes the merchant's status. A user's selection or a scan's results change it.

<br>

## Prototype

@Dana Fridman, once the prototype is done, attach it here.

<br>

## Feature Behavior

### Prerequisites

- The merchant is in the portfolio. It was sent to Onboarding or Monitoring.
- The user is a risk analyst or risk manager with access to the portfolio, or the org admin. Users see only the portfolios they have access to. These users can change the merchant's status, turn on monitoring, and request a rescan.

### Requirements

- Part 1, Decide on the merchant: the user's decision on the merchant, from its first scan results to approval, rejection, or termination.
- Part 2, Scan the merchant: how the merchant is scanned after that.
- Part 3, Merchant status: how each status applies in one portfolio, and what changes from Atlas today.

#### Part 1: Decide on the merchant

1. The merchant is in "Awaiting Results" status until its first scan results arrive, from an Onboarding scan or a scheduled scan. Then the status changes to To Review.
2. The user can select Under Review.
3. The user approves the merchant. If monitoring is off in the current portfolio, Atlas asks whether to add the merchant to monitoring. If the user skips this, the user can turn it on later with the Turn On Monitoring link.
4. The user can reject a merchant that was never Approved in the portfolio. Monitoring turns off in this portfolio.
5. When the portfolio stops working with a merchant that was Approved there, the user terminates it. Monitoring turns off in this portfolio.
6. A user can change a Rejected or Terminated status after a confirmation.
7. The Merchant Activity Log records every status change.

**1.1 Wait for the first scan results**
1. The merchant is Awaiting Results in the portfolio until its first scan results arrive.
2. With Onboarding, the first scan is the Onboarding scan, which runs at once. With Monitoring, the first scan is the scheduled scan in the portfolio's next scan cycle.
3. Awaiting Results is a system status. Only Atlas sets it, and no user can select it.
4. While the merchant is Awaiting Results, the status list is disabled, and no user can change the status. The Turn On Monitoring link stays available.
5. When the first scan results arrive, from either scan, the status changes to To Review, with or without a finding. A user then decides whether to approve or reject the merchant.
6. A running scan does not change the status.

**1.2 Start the review**
1. For a merchant never Approved in the current portfolio, the status list shows To Review, Under Review, Approved, and Rejected.
2. Users can select To Review or Under Review when the status is not Awaiting Results. Under Review shows others in the portfolio that the merchant is being reviewed. It does not show who is reviewing it.
3. The merchant list shows To Review merchants first, then Awaiting Results merchants, then Under Review merchants, then merchants in every other status.
4. Within To Review, and within Under Review, merchants are sorted by risk level: Critical, High, Medium, Low, then No Risk.

**1.3 Approve**
1. A user selects Approved.
2. The status changes to Approved in the current portfolio.
3. If monitoring is off in the current portfolio, Atlas asks whether to add the merchant to monitoring. See 1.4.

**1.4 Add to monitoring after approval**

After a user approves a merchant, and monitoring is off in the current portfolio, Atlas asks whether to turn it on. When the current portfolio has monitoring services enabled, Atlas asks about the current portfolio only. When it has none, Atlas shows the user's other portfolios that have monitoring services enabled.
1. If the current portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Add [merchant name] to monitoring?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Add to monitoring and Not now.

2. If the user selects Add to monitoring, monitoring turns on in the current portfolio, and its schedule starts. The merchant moves to the Monitoring tab of the current portfolio. The merchant page shows a Monitoring on label, and its row shows "Monitored". Monitoring in its other portfolios does not change.
3. If the user selects Not now, or closes the question with X or Escape, the merchant stays Approved with monitoring off, and the merchant page shows the Turn On Monitoring link.
4. If the current portfolio has no monitoring services enabled, Atlas shows:
   - Heading: "Add [merchant name] to monitoring in another portfolio?"
   - Message: "[Portfolio name] does not have monitoring services enabled. Select the portfolios where you want to monitor [merchant name]."
   - A list of the other portfolios the user has access to that have monitoring services enabled. Portfolios where the merchant is already monitored, or where it is Rejected or Terminated, are not listed. Each portfolio shows its services and each service's scan frequency. The user can select more than one. No portfolio is selected when the list opens.
   - The buttons Add to monitoring and Not now. Add to monitoring is unavailable until at least one portfolio is selected.
5. If the user selects portfolios and then Add to monitoring, monitoring turns on in each selected portfolio, and that portfolio's monitoring services apply to the merchant. The user does not select services. In a selected portfolio the merchant is not in, Atlas adds it there and sends it to Monitoring, as described in the Manage a Merchant Across Portfolios mini PRD. In the current portfolio, the merchant stays Approved with monitoring off.
6. If the user selects Not now, or closes the list with X or Escape, the merchant stays Approved with monitoring off in the current portfolio.
7. If no other portfolio the user has access to has monitoring services enabled, Atlas shows "None of your portfolios have monitoring services enabled." in place of the list, and the only button is Close.

**1.5 Turn On Monitoring link**
1. When monitoring is off, the status is Awaiting Results, To Review, Under Review, or Approved, the merchant page shows a Turn On Monitoring link next to the Monitoring off label.
2. The link does not show when monitoring is on, or when the status is Rejected or Terminated.
3. The link opens the same screens as 1.4. When the current portfolio has monitoring services enabled, the message is "Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review." When it has none, Atlas shows that the current portfolio has no monitoring services enabled and lists the other portfolios, as in 1.4 items 4 to 7.
4. Turning on monitoring from the link does not change the status.

**1.6 Reject**

Rejected shows only for a merchant that was never Approved in the current portfolio.
1. A user selects Rejected.
2. Atlas shows a warning with an optional text box named "Merchant rejection notes" and the buttons Reject and Go back. The warning says:
   - The merchant will be rejected in the current portfolio, named in the warning.
   - Monitoring turns off in this portfolio, and no more scheduled scans run here.
   - A user can change the status later, after a confirmation.
   - The merchant's status in its other portfolios does not change.

3. The user selects Reject.
4. The status changes to Rejected, and monitoring turns off, in the current portfolio. No scheduled scan runs there.
5. If the user selects Go back, nothing changes.

**1.7 Terminate**

Once the merchant has been Approved in the current portfolio, Terminated replaces Rejected in the status list. The list shows To Review, Under Review, Approved, and Terminated. Rejected and Terminated never show together.
1. A user selects Terminated.
2. Atlas shows a warning with an optional text box named "Merchant termination notes" and the buttons Terminate merchant and Go back. The warning says the same as in 1.6, for termination.

3. The user selects Terminate merchant.
4. The status changes to Terminated, and monitoring turns off, in the current portfolio. No scheduled scan runs there.
5. If the user selects Go back, nothing changes.

**1.8 Change a Rejected or Terminated status**
1. A user opens the status list of a Rejected or Terminated merchant. It shows To Review, Under Review, and Approved.
2. The user selects a status.
3. Atlas asks to confirm: "Change [merchant name] from [Rejected / Terminated] to [new status] in [portfolio name]? Monitoring stays off in this portfolio." The buttons are Change status and Go back.
4. The user selects Change status. The status changes in the current portfolio, and monitoring stays off. The rejection or termination stays on record. See 1.9.
5. If the new status is Approved, Atlas asks whether to add the merchant to monitoring. See 1.4.
6. The merchant page shows the Turn On Monitoring link next to the Monitoring off label.
7. If the user selects Go back, nothing changes.

**1.9 Merchant Activity Log**
1. The merchant page has a Merchant Activity Log link. It opens the merchant's activity, including every status change.
2. Each status change is its own entry: the portfolio, the previous status, the new status, the user, and the date and time. For Rejected and Terminated, the entry also shows the notes, when the user entered notes.
3. Each pause and resume of monitoring is its own entry: the portfolio, the action, the user, and the date and time.
4. Changing a Rejected or Terminated status does not overwrite or delete the rejection or termination entry. The record of the client's decision stays for monitoring and resolution history, including MMP reporting.
5. Entries are listed newest first.
6. No user can edit or delete an entry.

#### Part 2: Scan the merchant

1. The merchant shows the date of the next scheduled scan for each service.
2. A user can rescan the merchant for the services the user selects.
3. A scan with a new risk finding sets an Approved or Under Review merchant to To Review. The user reviews the merchant again.
4. A user can pause monitoring from the three-dot menu on the merchant page.

**2.1 Next scheduled scan**
1. When monitoring is on, the merchant shows the date of the next scheduled scan for each service in the current portfolio.
2. When monitoring is off, it shows no date.

**2.2 Rescan**

A user can request a rescan for a merchant in every status, with monitoring on or off. Rescans have no quota.
1. The merchant page shows a Scan option. The user selects Scan, then selects Rescan. The merchant list row does not show Scan.
2. Atlas shows the heading "Rescan [merchant name]" and a list of services. The list shows every service enabled in the current portfolio, in Onboarding or in Monitoring, each listed once. No service is selected when the list opens.
3. The user selects one or more services. The Request scan button is unavailable until at least one service is selected. The buttons are Request scan and Cancel.
4. The user selects Request scan.
5. Atlas shows: "Rescan requested. The results show in the Ad hoc scans tab when the scan is complete."
6. The status stays as it is until the scan is complete. See 2.3.
7. If the user selects Cancel, or closes the list with X or Escape, no scan is requested.
8. If a rescan or scheduled scan is running for the merchant, Atlas blocks the request and shows "A scan is already running for this merchant."
9. The merchant page's Underwriting tab is renamed Ad hoc scans. Every rescan of the merchant in the current portfolio, and its results, shows in this tab.
10. If no service is enabled in the current portfolio, Atlas shows the heading "Rescan [merchant name]" and, in place of the list, the message "No services are enabled in [portfolio name]. To enable services, go to Settings." The only button is Close.

**2.3 Status after a later scan**
1. A scheduled scan or rescan that finds a new risk finding sets the status to To Review in the portfolio where it ran, when the status there is Approved or Under Review.
2. Atlas does not send a notification when a scan finds a new risk finding. The status change to To Review is the signal.
3. A scheduled scan or rescan with no new risk finding leaves the status as it is. This includes scans with no findings, and scans with No Risk findings only.
4. Each scan's findings list shows only the new risk findings of that scan. Findings from earlier scans do not show in it.
5. A scan that finishes after the merchant was Rejected or Terminated in a portfolio does not change its status there.

**2.4 Pause monitoring**
1. The three-dot menu on the merchant page has Pause monitoring. It moves there from Manage merchant, and Manage merchant no longer shows it.
2. When a user selects Pause monitoring, monitoring turns off in the current portfolio. Earlier scans and their results stay on the merchant page. No scheduled scan runs there until monitoring is turned on again. The merchant stays on the Monitoring tab.
3. The merchant page shows the Monitoring off label and the Turn On Monitoring link. The user resumes monitoring with that link. See 1.5. After resume, the next scan for each service is the next date in the portfolio's schedule for that service.
4. Pause monitoring does not show when monitoring is off for the merchant in the current portfolio.
5. Pause monitoring shows for a merchant in Awaiting Results. The status stays Awaiting Results until monitoring is turned on and the first scheduled scan results arrive.

#### Part 3: Merchant status

1. Each status applies to one portfolio. Changing it in one portfolio does not change the merchant's status or monitoring in its other portfolios.
2. The org admin can also change it in several portfolios at once. See the Manage a Merchant Across Portfolios mini PRD, 2.2.
3. Turning monitoring on, off, or pausing it never changes the merchant's status. A user's selection or a scan's results change it, as described in 1.2 to 1.8 and 2.3.

**Status descriptions**
- **Awaiting Results**: the merchant's first scan results have not arrived in this portfolio. Only Atlas sets this status, and no user can change it.
- **To Review**: the first scan results arrived, or a later scan found a new risk finding. A user needs to decide on the merchant. Atlas sets this status when scan results arrive, and a user can also select it.
- **Under Review**: a user is reviewing the merchant. Others in the portfolio see that a review is in progress. A user sets this status.
- **Approved**: the portfolio works with the merchant. A user sets this status.
- **Rejected**: the portfolio decided not to work with a merchant it never approved. Monitoring turns off. A user sets this status.
- **Terminated**: the portfolio stopped working with a merchant it approved before. Monitoring turns off. A user sets this status.

| Status | Current behavior in Atlas | Change |
| --- | --- | --- |
| Awaiting Results | Does not exist. | New system status. |
| To Review | Default when the merchant has no status in the portfolio. A scan with a new risk finding sets it. | The first scan results set it. A later scan sets it again when it finds a new risk finding and the status is Approved or Under Review. |
| Under Review | Named In Process. | Renamed. |
| Approved | A user selects it. | Approval asks whether to add the merchant to monitoring. |
| Rejected | Does not exist. | New status, for a merchant never Approved in the portfolio. |
| Terminated | A user selects it. Reactivate returns the merchant to To Review. | Available only after Approved. Monitoring turns off. Changing the status after a confirmation replaces Reactivate. |

<br>

## Acceptance Criteria

**Part 1: Decide on the merchant**

**Scenario: First scan from Onboarding**
- Given a merchant in portfolio A, sent to Onboarding
- When its Onboarding scan has not finished
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when the Onboarding scan results arrive, its status is To Review, with or without a finding

**Scenario: First scan from Monitoring**
- Given a merchant in portfolio A, sent to Monitoring
- When portfolio A's next scan cycle has not run
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when the first scheduled scan results arrive, its status is To Review, with or without a finding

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
- Then it is Approved in portfolio A, monitoring stays on, and Atlas does not ask about monitoring

**Scenario: Add to monitoring after approval**
- Given a merchant with monitoring off in portfolios A and B, where portfolio A has monitoring services enabled
- When a user in portfolio A approves it and selects Add to monitoring
- Then monitoring is on in portfolio A and the merchant is on the Monitoring tab there
- And monitoring stays off in portfolio B

**Scenario: Portfolio without monitoring services enabled**
- Given portfolio A has no monitoring services enabled, and the user has access to portfolios B and C, which have monitoring services enabled
- And the merchant is in portfolio B with monitoring off, and is not in portfolio C
- When a user in portfolio A approves the merchant
- Then Atlas lists portfolios B and C, with none selected
- And after the user selects B and C and then Add to monitoring, monitoring is on in portfolios B and C, the merchant is in portfolio C, and it stays Approved with monitoring off in portfolio A

**Scenario: No portfolio with monitoring services enabled**
- Given the user has access to portfolios A and B, and neither has monitoring services enabled
- When a user in portfolio A approves a merchant
- Then Atlas shows "None of your portfolios have monitoring services enabled." with only the Close button
- And after the user selects Close, the merchant is Approved with monitoring off in portfolio A

**Scenario: Not now after approval**
- Given a merchant with monitoring off in portfolio A
- When a user in portfolio A approves it and selects Not now
- Then the merchant is Approved with monitoring off
- And the merchant page shows the Turn On Monitoring link next to the Monitoring off label

**Scenario: Turn on monitoring from the link**
- Given a To Review merchant with monitoring off in portfolio A, where portfolio A has monitoring services enabled
- When the user selects Turn On Monitoring and then Add to monitoring
- Then monitoring is on in portfolio A
- And the merchant stays To Review

**Scenario: Reject a merchant in one portfolio**
- Given a merchant that is To Review in portfolios A and B and was never approved
- When a user in portfolio A selects Rejected
- Then the warning names portfolio A and says that monitoring turns off in portfolio A, that a user can change the status later after a confirmation, and that its status in other portfolios does not change
- And after the user selects Reject, it is Rejected with monitoring off in portfolio A, and To Review in portfolio B

**Scenario: Terminated replaces Rejected**
- Given a merchant that was Approved in portfolio A and is now To Review there
- When a user in portfolio A opens the status list
- Then the list shows Terminated and not Rejected

**Scenario: Terminate in one portfolio**
- Given a monitored merchant Approved in portfolios A, B, and C, and a user in portfolio A
- When the user selects Terminated and then Terminate merchant
- Then it is Terminated with monitoring off in portfolio A
- And it stays Approved and monitored in portfolios B and C

**Scenario: Change a Rejected merchant to Approved**
- Given a merchant Rejected in portfolio A, with monitoring off
- When a user in portfolio A selects Approved and then Change status
- Then it is Approved in portfolio A, and monitoring stays off
- And Atlas asks whether to add it to monitoring
- And the Merchant Activity Log shows the rejection entry, with its user, date and time, and notes, and a new entry for the change from Rejected to Approved, with its user and date and time

**Scenario: Change a Terminated merchant to To Review**
- Given a merchant Terminated in portfolio A, with monitoring off
- When a user in portfolio A selects To Review and then Change status
- Then it is To Review in portfolio A, and monitoring stays off
- And the merchant page shows the Turn On Monitoring link next to the Monitoring off label
- And the Merchant Activity Log shows the termination entry, with its user, date and time, and notes, and a new entry for the change from Terminated to To Review, with its user and date and time

**Scenario: Merchant list order**
- Given merchants in portfolio A: one Approved at Critical risk, one Under Review at High risk, one Awaiting Results, one To Review at Low risk, and one To Review at Critical risk
- When a user opens the merchant list of portfolio A
- Then the list shows the To Review merchant at Critical risk, then the To Review merchant at Low risk, then the Awaiting Results merchant, then the Under Review merchant, then the Approved merchant

**Scenario: Status change in the Merchant Activity Log**
- Given a merchant that is To Review in portfolio A
- When a user in portfolio A rejects it with notes
- Then the Merchant Activity Log shows an entry with portfolio A, To Review, Rejected, the user, the date and time, and the notes

**Part 2: Scan the merchant**

**Scenario: Next scheduled scan after monitoring turns on**
- Given monitoring turned on for a merchant in portfolio A
- When a user opens the merchant in portfolio A
- Then it shows the next scheduled scan date for each service in portfolio A

**Scenario: Request a rescan**
- Given a merchant that is Approved in portfolio A, with no scan running, where portfolio A has two services in Onboarding and one other service in Monitoring
- When a user in portfolio A selects Scan and then Rescan on the merchant page
- Then Atlas lists the three services, with none selected, and Request scan is unavailable
- And when the user selects two services and then Request scan, Atlas shows "Rescan requested. The results show in the Ad hoc scans tab when the scan is complete."
- And the merchant stays Approved in portfolio A while the scan runs
- And when the scan is complete, the rescan and its results show in the merchant page's Ad hoc scans tab

**Scenario: Scan option placement**
- Given a merchant that is To Review in portfolio A
- When a user opens the merchant list and the merchant page in portfolio A
- Then the merchant page shows Scan, and selecting it shows Rescan
- And the merchant's row in the list does not show Scan

**Scenario: Rescan in every status**
- Given merchants in portfolio A that are Awaiting Results, To Review, Under Review, Approved, Rejected, and Terminated, with no scan running
- When a user opens each merchant's page in portfolio A
- Then each page shows Scan, and the user can request a rescan from it

**Scenario: Pause monitoring from the three-dot menu**
- Given a monitored merchant in portfolio A
- When a user opens the three-dot menu on the merchant page
- Then the menu shows Pause monitoring
- And Manage merchant does not show Pause monitoring

**Scenario: Pause and resume monitoring**
- Given an Approved merchant with monitoring on in portfolio A and two earlier scans
- When a user selects Pause monitoring
- Then monitoring is off in portfolio A, the two earlier scans and their results still show, and no scheduled scan runs there
- And the merchant stays Approved and stays on the Monitoring tab, and the merchant page shows the Monitoring off label and the Turn On Monitoring link
- And when the user selects Turn On Monitoring and then Add to monitoring, monitoring is on in portfolio A, and the next scan date for each service is the next date in portfolio A's schedule for that service
- And the Merchant Activity Log shows a pause entry and a resume entry, each with the user and the date and time

**Scenario: Pause while Awaiting Results**
- Given a merchant sent to Monitoring in portfolio A that is Awaiting Results
- When a user selects Pause monitoring
- Then monitoring is off in portfolio A and the status stays Awaiting Results
- And when the user turns monitoring on and the first scheduled scan results arrive, the status is To Review

**Scenario: No Pause monitoring when monitoring is off**
- Given a merchant with monitoring off in portfolio A
- When a user opens the three-dot menu on the merchant page in portfolio A
- Then the menu does not show Pause monitoring

**Scenario: Rescan with no services enabled**
- Given portfolio A has no services enabled
- When a user in portfolio A selects Scan and then Rescan on the merchant page
- Then Atlas shows "No services are enabled in A. To enable services, go to Settings." with no service list, and the only button is Close

**Scenario: Rescan blocked during a running scan**
- Given a merchant with a scheduled scan running
- When a user requests a rescan of it
- Then no scan starts
- And Atlas shows "A scan is already running for this merchant."

**Scenario: New risk finding in one portfolio**
- Given a merchant Approved in portfolios A and B
- When a scan in portfolio A finds a new risk finding at Low risk
- Then it is To Review in portfolio A and Approved in portfolio B

**Scenario: New risk finding while Under Review**
- Given a merchant that is Under Review in portfolio A
- When a scan in portfolio A finds a new risk finding at Medium risk
- Then it is To Review in portfolio A

**Scenario: Findings list shows only the scan's new risk findings**
- Given a merchant Approved in portfolio A after an earlier scan found finding X at High risk
- When a later scan in portfolio A finds finding Y at Medium risk
- Then the later scan's findings list shows finding Y and does not show finding X
- And the merchant is To Review in portfolio A

**Scenario: No risk finding**
- Given an Approved merchant
- When a scan finds No Risk findings only
- Then it stays Approved

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Time from To Review to an Approved, Rejected, or Terminated decision: TBD, measured in the first month after Atlas launch. Source: Atlas status change records.
- Number of support requests for on-demand rescans: TBD. Source: support tickets.

**Success measure**
- Decrease the time from To Review to an Approved, Rejected, or Terminated decision: target set by BI.
- Decrease support requests for on-demand rescans: target set by BI.

**Recorded data**
- The merchant's status in each portfolio, the user who set it, and the date and time of each change.
- For each rejection and termination: the portfolio and the notes.
- The user who added each merchant to Monitoring.
- For each pause and resume of monitoring: the portfolio, the user, and the date and time.
- For each rescan: the merchant, the portfolio, the user, the services selected, and the date.

<br>

## Open Questions / Assumptions

- Check with Core whether the platform can show the next scheduled scan date for each service of each merchant.
