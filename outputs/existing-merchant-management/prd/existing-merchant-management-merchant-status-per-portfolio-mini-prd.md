# Existing Merchant Management - Merchant Status per Portfolio - Mini PRD

**TL;DR:**
Users approve, reject, or terminate a merchant separately in each portfolio, and each decision now changes what Atlas does with the merchant there. A newly added merchant waits in Awaiting Results until its first scan results arrive. Users reject a merchant that came through Onboarding and terminate one that came through Monitoring. Both turn off monitoring and stop all work on the merchant's findings in that portfolio. When a user approves a merchant that has monitoring off, Atlas prompts them to turn monitoring on, as part of our product-led growth (PLG) approach. A later scan with a new risk finding sends the merchant back to To Review.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios, and has its own status in each.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **Scan type**: an attribute of each scan, Onboarding or Monitoring, set when the scan is requested and returned with its results. A merchant's scan type in a portfolio is the scan type of its latest Onboarding scan or Monitoring scan with results in that portfolio. An ad-hoc scan does not change it. It sets whether the status list shows Rejected or Terminated.
- **Ad-hoc scan**: a scan a user requests outside the schedule, for the services the user selects.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk level that a scan finds and that has no finding ID found in an earlier scan of the merchant in the portfolio. A finding with the same finding ID as an earlier finding is not new, including after the merchant moves from Onboarding to Monitoring, and the earlier decision on it carries to the new scan.

<br>

## Problem and Goal

**Problem:** Today, changing a merchant's status changes nothing else on it. A terminated merchant stays in monitoring, and users can still set decisions on its findings.

<br>

**Goal:** Each decision drives what happens next to the merchant in that portfolio. Rejecting or terminating stops monitoring and work on findings. Approving a merchant that has monitoring off leads the user to turn monitoring on.

<br>

**Why we need it:** Once a client rejects or terminates a merchant, Atlas should stop scanning it and users should stop working on it. Approval is also the right moment to offer monitoring, which is a paid service. Prompting the user at approval, and placing a Turn On Monitoring button next to the Monitoring Off label, lets clients turn on monitoring from inside the product, without a salesperson. This is product-led growth (PLG), and it is how we want Atlas to grow.

<br>

**Value for the client:** Rejected and terminated merchants are no longer scanned or worked on, and an approved merchant is one click away from monitoring.

<br>

## Key Requirements

1. Adding a merchant to a portfolio sets it to Awaiting Results until its first scan results arrive, then to To Review.
2. Users approve, reject, or terminate a merchant separately in each portfolio.
3. Rejecting a merchant that came through Onboarding, or terminating one that came through Monitoring, turns monitoring off and stops all actions on its findings in that portfolio.
4. Approving a merchant that has monitoring off asks the user whether to turn monitoring on, if the portfolio has monitoring services enabled.
5. A later scan with a new risk finding sends an Approved or Under Review merchant back to To Review.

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
- Part 3, API: reading and changing merchant status through the Atlas API.

#### Part 1: Merchant status per portfolio

**1.1 Wait for the scan results**
1. Atlas sets Awaiting Results when a user adds the merchant to the portfolio, with Onboarding or with Monitoring. The merchant is Awaiting Results in that portfolio until its first scan results arrive there. This applies whether the merchant is new to the organization or in another portfolio, and its status in its other portfolios does not change. An ad-hoc scan does not set Awaiting Results. See the Ad-hoc Scans and Merchant Page Tabs mini PRD.
2. With Onboarding, the Onboarding scan runs at once. With Monitoring, the Monitoring scan runs in the portfolio's next scan cycle.
3. Awaiting Results is a system status. Only Atlas sets it, and no user can select it.
4. While the merchant is Awaiting Results, the status list is disabled, and no user can change the status or turn off monitoring for this merchant in the current portfolio. If monitoring is off for this merchant in the current portfolio, the Turn On Monitoring link button is available.
5. When the first Onboarding scan or Monitoring scan results arrive, the status changes to To Review, with or without a finding. For a Monitoring scan in a portfolio with internal analyst review, the results arrive when they are released to the client, not when the scan finishes. Onboarding scans do not go to internal analyst review. Until the release, the merchant stays Awaiting Results. While Atlas retries a failed scan, the merchant stays Awaiting Results. If the scan fails and Atlas will not retry it, the status changes to To Review. A user then approves, rejects, or terminates the merchant. See 1.4 and 1.5.
6. A running scan does not change the status.
7. When a merchant removed from the portfolio is added back, it is Awaiting Results there, as for a merchant new to the organization added with Monitoring. It stays Awaiting Results until its first Monitoring scan results there arrive, then To Review.
8. While the merchant is Awaiting Results with Monitoring, the merchant page shows the date of the next scheduled scan. While that scan runs, the merchant page shows the label "Scan is running" until the results arrive.

   <img src="../prototype/screenshots/across-30-scan-running.png" alt="Awaiting Results with Monitoring: Scan is running" width="700">

**1.2 Start the review**
1. For a merchant with the Onboarding scan type in the current portfolio, the status list shows To Review, Under Review, Approved, and Rejected.

   <img src="../prototype/screenshots/06-status-list.png" alt="1.2 Status list" width="700">
2. Users can select To Review or Under Review when the status is not Awaiting Results. Under Review shows others in the portfolio that the merchant is being reviewed. It does not show who is reviewing it.
3. The merchant list shows To Review merchants first, then Under Review merchants, then Awaiting Results merchants, then Approved merchants, then Rejected and Terminated merchants. The merchant list shows Rejected and Terminated merchants by default, and they count in the list total. No default filter hides them.

   <img src="../prototype/screenshots/05-merchant-list-statuses.png" alt="1.2 Merchant list by status" width="700">
4. Within To Review, and within Under Review, merchants are sorted by their risk level in the current portfolio: Critical, High, Medium, Low, then No Risk. The risk level counts findings from Onboarding scans and Monitoring scans in the current portfolio, including findings no user made a decision on.

**1.3 Approve**
1. A user selects Approved.
2. The status changes to Approved in the current portfolio.

   <img src="../prototype/screenshots/10-approved-monitoring-off.png" alt="1.3 Approved merchant" width="700">
3. If monitoring is off for this merchant in the current portfolio and the portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Turn on monitoring for [merchant name]?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Turn On Monitoring and Not now.

   <img src="../prototype/screenshots/across-25-after-approval.png" alt="Turn on monitoring after approval" width="480">

   When the merchant changes from Rejected or Terminated to Approved, this prompt does not show. The prompt in 1.6 shows instead.
4. If the user selects Turn On Monitoring, monitoring turns on for this merchant in the current portfolio, and scheduled scans begin on the portfolio's schedule. The merchant page shows the Monitoring On label, and its row shows "Monitored". The merchant stays Approved.
5. If the user selects Not now, or closes the question with X or Escape, monitoring stays off for this merchant in the current portfolio, and the merchant page shows the Turn On Monitoring link button.
6. If the current portfolio has no monitoring services enabled, Atlas completes the approval without asking. Monitoring stays off for this merchant in the current portfolio.
7. Approval and monitoring are separate. The status changes to Approved when the user selects it, before Atlas asks about monitoring. The user's answer determines whether monitoring turns on or stays off for this merchant in the current portfolio. The merchant stays Approved either way.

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
5. If the current portfolio has monitoring services enabled, Atlas then asks whether to turn on monitoring for the merchant, whatever the new status is. Atlas shows:
   - Heading: "Turn on monitoring for [merchant name]?"
   - Message: "[Merchant name] is [new status] in [portfolio name]. Monitoring is off for this merchant. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Turn On Monitoring and Not now.

   *Screenshot will be added.*
6. If the user selects Turn On Monitoring, monitoring turns on for this merchant in the current portfolio, and the status stays as the user selected. If the user selects Not now, or closes the question with X or Escape, monitoring stays off for this merchant there.
7. If the current portfolio has no monitoring services enabled, Atlas does not ask.
8. While monitoring is off, the merchant page shows the Turn On Monitoring link button next to the Monitoring Off label.
9. If the user selects Go back on the confirmation, nothing changes.

**1.7 Status after a later scan**
1. A scheduled or ad-hoc scan that finds a new risk finding sets the status to To Review in the portfolio where it ran, when the status there is Approved or Under Review.
2. Atlas sets To Review only when users in the portfolio can review the new risk finding. For a Monitoring scan in a portfolio with internal analyst review, that is when the scan's findings are released to the client, not when the scan finishes. Until the release, the status stays as it is.
3. Atlas does not send a notification when a scan finds a new risk finding. The status change to To Review is the signal.
4. A scheduled or ad-hoc scan with no new risk finding leaves the status as it is. This includes scans with no findings, scans with No Risk findings only, and scans whose findings all have the same finding ID as earlier findings.
5. Each scan's findings list shows only the new risk findings of that scan. Findings from earlier scans do not show in it. The exception: when a Monitoring scan finds the same finding as an Onboarding scan, the finding shows in that Monitoring scan's findings list with the Onboarding decision, once the Monitoring scan completes.
6. A scan that finishes after the merchant was Rejected or Terminated in a portfolio does not change its status there.

**1.8 Merchant Activity Log**
1. On the merchant page, select View Logs in the three-dot menu to open the Merchant Activity Log. The log shows the merchant's activity: status changes, monitoring changes, adds to a portfolio, removals from a portfolio, and scan requests. It does not record the change from Awaiting Results to To Review when the first scan results arrive.

   <img src="../prototype/screenshots/merchant-activity-log-menu.png" alt="View Logs in the merchant page's three-dot menu" width="160">

   <img src="../prototype/screenshots/merchant-activity-log-dialog.png" alt="Merchant Activity Log showing a status change and findings, with timestamps" width="568">
2. Each status change is its own entry: the portfolio, the previous status, the new status, the user, and the date and time. For Rejected and Terminated, the entry also shows the notes, when the user entered notes. Each monitoring change, add, removal, and scan request is its own entry: the portfolio, the activity, the user, and the date and time. When a scan changes the status, the entry shows "Scan" in place of the user.
3. Changing a Rejected or Terminated status does not overwrite or delete the rejection or termination entry. The record of the client's decision stays for monitoring and resolution history, including MMP reporting.
4. Entries are listed newest first.
5. No user can edit or delete an entry.

**1.9 A Rejected or Terminated merchant**
1. In the portfolio where the merchant is Rejected or Terminated, no user can change a finding's decision, ignore a URL in connected sites, open a dispute, or snooze a finding or URL. Users can still add comments. Changing the status stays available. See 1.6. Users can trigger an ad-hoc scan. See the Ad-hoc Scans and Merchant Page Tabs mini PRD.
2. Existing snoozes, comments, and disputes stay on the merchant's findings and URLs in that portfolio, including disputes in progress.
3. A snooze does not alert while the merchant is Rejected or Terminated. When its end date passes, the finding does not return to To Review, and no user is notified.
4. The merchant's other portfolios do not change.

**1.10 Next scheduled scan**
1. When monitoring is on for this merchant in the current portfolio, the merchant page shows the date of the next scheduled scan for each service there.

   <img src="../prototype/screenshots/across-29-next-scan.png" alt="Next scan date per service in the tooltip" width="700">

2. When monitoring is off for this merchant in the current portfolio, the merchant page shows no next scan date.

Development of this feature will be done by December 4, 2026.

#### Part 2: Status definitions

1. A change to the merchant's status in the current portfolio applies only to that merchant in that portfolio.
2. Turning monitoring on or off for this merchant in the current portfolio never changes its status. A user's selection or a scan's results change it, as described in 1.2 to 1.7.

**Status descriptions**
- **Awaiting Results**: the merchant was added to the portfolio, with Onboarding or with Monitoring, and its first scan results there have not arrived. For a Monitoring scan in a portfolio with internal analyst review, the results arrive when they are released to the client. Only Atlas sets this status, and no user can change it.
- **To Review**: the Onboarding scan or Monitoring scan results arrived, or a later scan found a new risk finding. A user needs to decide on the merchant. Atlas sets this status when scan results arrive, and a user can also select it.
- **Under Review**: a user is reviewing the merchant. Others in the portfolio see that a review is in progress. A user sets this status.
- **Approved**: the portfolio works with the merchant. A user sets this status.
- **Rejected**: the portfolio decided not to work with a merchant with the Onboarding scan type. Monitoring turns off for this merchant in the current portfolio. A user sets this status.
- **Terminated**: the portfolio stopped working with a merchant with the Monitoring scan type. Monitoring turns off for this merchant in the current portfolio. A user sets this status.

| Status | Current behavior in Atlas | Change |
| --- | --- | --- |
| Awaiting Results | Does not exist. | New system status, for a merchant added to the portfolio whose first scan results have not arrived. |
| To Review | Default when the merchant has no status in the portfolio. A scan with a new risk finding sets it. | The Onboarding scan or Monitoring scan results set it. A later scan sets it again when it finds a new risk finding and the status is Approved or Under Review. |
| Under Review | Named In Process. | Renamed. |
| Approved | A user selects it. | Approval asks whether to turn on monitoring for the merchant. |
| Rejected | Does not exist. | New status, for a merchant with the Onboarding scan type in the portfolio. |
| Terminated | A user selects it. Reactivate returns the merchant to To Review. | Available only for a merchant with the Monitoring scan type in the portfolio. Monitoring turns off for this merchant in the current portfolio. Changing the status after a confirmation replaces Reactivate. |

#### Part 3: API

An authorized caller can read and change a merchant's status in a portfolio through the Atlas API. The API follows the same permissions and business rules as Parts 1 and 2. Every request applies to one portfolio, for any caller, including the org admin. Authentication, identifiers, paging, and errors are in the Manage a Merchant Across Portfolios mini PRD, 4.1.

Each API below states what the request must contain and what the response must contain. In each field table, "Exists" means the field is in the current Atlas API specification, and "New requirement" means this feature adds it. When an API refuses a request, nothing changes, and the response gives the reason code in the table.

The API merchant status values are AWAITING_RESULTS, TO_REVIEW, UNDER_REVIEW, APPROVED, REJECTED, and TERMINATED. AWAITING_RESULTS is new and no request can set it. UNDER_REVIEW replaces IN_PROCESS.

**3.1 Get a merchant and List merchants**

Request: `GET /api/v1/merchants/{merchantId}` returns one merchant. `GET /api/v1/merchants` returns a page of merchants.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| merchantId, in Get a merchant | Exists | Yes | The merchant's ID, a UUID |
| clientMerchantKey, in List merchants | Exists | No | The client's own merchant key. Exact match. |
| portfolioId, in List merchants | Exists | No | A portfolio ID. Limits the result to that portfolio. |
| merchantStatus, in List merchants | Exists, new values | No | Any status value above |
| cursor, size, in List merchants | Exists | No | The `nextCursor` of the previous page. Size 1 to 100, default 20. |

Response: the merchant object that exists today, one item for each portfolio the merchant is in and the caller has access to. A portfolio the merchant was removed from is not returned. List merchants also returns `nextCursor` when there is another page.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| The merchant profile fields: id, legalName, clientMerchantKey, dateCreated, lastUpdated, mids, dbas, mccs, storesAmount, contacts, productsServicesDescription, mastercardIca, visaBin, billingDescriptor, bulkId | Exists | As today | As today |
| portfolioId | Exists | Yes | A UUID |
| merchantStatus | Exists, new values | Yes | AWAITING_RESULTS, TO_REVIEW, UNDER_REVIEW, APPROVED, REJECTED, TERMINATED |
| monitoringStatus | Exists | Yes | ACTIVE, PAUSED |
| scanType | New requirement | Yes | ONBOARDING, MONITORING. The scan type the merchant came through in this portfolio. |
| allowedActions | New requirement | Yes | A list of any of: SET_TO_REVIEW, SET_UNDER_REVIEW, APPROVE, REJECT, TERMINATE, TURN_MONITORING_ON, TURN_MONITORING_OFF, REQUEST_SCAN, REMOVE. It lists what the caller can do now in this portfolio. An empty list is valid. |

The response also carries the new fields in the Manage a Merchant Across Portfolios mini PRD, 4.2.

| Refused when | Reason code |
| --- | --- |
| The merchant does not exist, or the caller has no access to any portfolio it is in | MERCHANT_NOT_FOUND |
| A value in the request is not valid | INVALID_REQUEST |

**3.2 Set merchant status**

Request: `PATCH /api/v1/portfolios/{portfolioId}/merchants/{merchantId}`. The same API sets monitoring. See the Manage a Merchant Across Portfolios mini PRD, 4.6.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| portfolioId | Exists | Yes | The portfolio's ID, a UUID |
| merchantId | Exists | Yes | The merchant's ID, a UUID |
| merchantStatus | Exists, new values | One of merchantStatus or monitoringStatus is mandatory | TO_REVIEW, UNDER_REVIEW, APPROVED, REJECTED, TERMINATED |
| notes | New requirement | No | Text. Accepted only with REJECTED or TERMINATED. Maximum length: TBD. |
| monitoringStatus | Exists | See above | ACTIVE, PAUSED |

Response when the status changes: no content. The merchant then shows the new `merchantStatus` in Get a merchant, and the history has the change.

Rules:
1. REJECTED is accepted only where `scanType` in this portfolio is ONBOARDING. TERMINATED is accepted only where it is MONITORING.
2. REJECTED and TERMINATED set `monitoringStatus` to PAUSED for this portfolio. APPROVED keeps the current `monitoringStatus`.
3. Changing a REJECTED or TERMINATED merchant to TO_REVIEW, UNDER_REVIEW, or APPROVED keeps the earlier status in the history and leaves `monitoringStatus` PAUSED.
4. While a merchant is REJECTED or TERMINATED in a portfolio, the existing requests that set a finding status, or add or change a snooze, are refused. The comment requests are unchanged. Ad-hoc scans are accepted.
5. Each accepted change to REJECTED or TERMINATED sends the org admin email in the Org Admin Email mini PRD.
6. A scan that finishes after the merchant was REJECTED or TERMINATED in a portfolio does not change its status there. A scan with a new risk finding returns an APPROVED or UNDER_REVIEW merchant to TO_REVIEW, as in 1.7.

| Refused when | Reason code |
| --- | --- |
| Neither `merchantStatus` nor `monitoringStatus` is sent, a value is not in the list, `notes` is sent without REJECTED or TERMINATED, or REJECTED or TERMINATED is sent with `monitoringStatus` ACTIVE | INVALID_REQUEST |
| The caller has no access to the portfolio, or may not change status | FORBIDDEN |
| The merchant is not in this portfolio, including after removal | MERCHANT_NOT_IN_PORTFOLIO |
| `merchantStatus` equals the current status | STATUS_UNCHANGED |
| The merchant is AWAITING_RESULTS in this portfolio | MERCHANT_AWAITING_RESULTS |
| REJECTED is sent and `scanType` is MONITORING | REJECT_NEEDS_ONBOARDING |
| TERMINATED is sent and `scanType` is ONBOARDING | TERMINATE_NEEDS_MONITORING |
| A finding status, snooze add, or snooze change is requested for a REJECTED or TERMINATED merchant in the portfolio | MERCHANT_REJECTED_OR_TERMINATED |

New requirements on this existing API:
1. REJECTED and TERMINATED set `monitoringStatus` to PAUSED. Today neither changes it.
2. A TERMINATED merchant's status can be changed. Today the request is refused.
3. TERMINATED no longer cancels the merchant's snoozes. Existing snoozes, comments, and disputes stay, as in 1.9. Today it cancels the snoozes in the portfolio.
4. IN_PROCESS becomes UNDER_REVIEW.
5. `notes`, the refusals by scan type, the AWAITING_RESULTS refusal, and the refusals for finding status and snooze requests are new. Today only the add-merchant conflict returns a reason code.

**3.3 Get merchant history**

Request: `GET /api/v1/merchants/{merchantId}/history`.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| merchantId | New requirement | Yes | The merchant's ID, a UUID |
| portfolioId | New requirement | No | A portfolio ID. Without it, the response covers every portfolio the caller has access to. |
| cursor, size | New requirement | No | As in 3.1 |

Response: a page of entries, newest first, and `nextCursor` when there is another page. It never includes a portfolio the caller has no access to.

| Response field, in each entry | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| entryId | New requirement | Yes | A UUID |
| portfolioId, portfolioName | New requirement | Yes | A UUID, text |
| action | New requirement | Yes | STATUS_CHANGED, MONITORING_CHANGED, MERCHANT_ADDED, MERCHANT_REMOVED, SCAN_REQUESTED. The API does not return the change from AWAITING_RESULTS to TO_REVIEW when the first scan results arrive. |
| previousStatus, newStatus | New requirement | Only for STATUS_CHANGED | A merchant status value |
| notes | New requirement | Only for REJECTED or TERMINATED, when notes were entered | Text |
| actor | New requirement | Yes | The user's name, the integration name when the change came through the API, or "Scan" when a scan changed the status |
| occurredAt | New requirement | Yes | Date and time, ISO-8601 UTC |

Entries cannot be edited or deleted.

| Refused when | Reason code |
| --- | --- |
| The merchant does not exist, or the caller has no access to any portfolio it is in | MERCHANT_NOT_FOUND |

<br>

## Acceptance Criteria

**Part 1: Merchant status per portfolio**

**Rule: 1.1 Wait for the scan results**

**Scenario Outline: Awaiting Results until the first scan results arrive**
- Given a merchant To Review in portfolio B, added to portfolio A with \<scan type\>
- When \<pending\>
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And its status in portfolio B stays To Review
- And when the first \<scan type\> scan results arrive, its status in portfolio A is To Review, with or without a finding

| scan type | pending |
| --- | --- |
| Onboarding | the Onboarding scan has not finished |
| Monitoring | portfolio A's next scan cycle has not run |

**Scenario: Awaiting Results until internal analyst review releases the results**
- Given a merchant added with Monitoring to portfolio A, which has internal analyst review
- When its first Monitoring scan finishes and its results are not yet released to the client
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when the results are released to the client, its status in portfolio A is To Review, with or without a finding

**Scenario: Add a removed merchant back**
- Given a merchant removed from portfolio A, with an earlier scan there
- When a user adds it back to portfolio A
- Then its status in portfolio A is Awaiting Results, and the status list is disabled
- And when its first Monitoring scan results there arrive, its status in portfolio A is To Review

**Scenario: Next scheduled scan and Scan is running while Awaiting Results**
- Given a merchant Awaiting Results with Monitoring in portfolio A
- When a user opens the merchant page in portfolio A before the scan starts
- Then the page shows the date of the next scheduled scan
- And while the scan runs, the page shows the label "Scan is running" until the results arrive

**Scenario Outline: First scan fails while Awaiting Results**
- Given a merchant Awaiting Results in portfolio A
- When its first scan fails and Atlas \<retry\>
- Then its status in portfolio A is \<status\>

| retry | status |
| --- | --- |
| retries the scan | Awaiting Results |
| will not retry the scan | To Review |

**Scenario: Awaiting Results cannot be selected**
- Given a merchant that is To Review in portfolio A
- When a user opens the status list
- Then Awaiting Results is not an option

**Rule: 1.2 Start the review**

**Scenario: Under Review stays in one portfolio**
- Given a merchant that is To Review in portfolios A and B
- When a user in portfolio A selects Under Review
- Then it is Under Review in portfolio A and To Review in portfolio B

**Scenario Outline: Status list by scan type**
- Given a merchant in portfolio A that \<history\>
- When a user in portfolio A opens the status list
- Then the list shows \<shown\> and not \<hidden\>

| history | shown | hidden |
| --- | --- | --- |
| was Approved after its Onboarding scan, with monitoring off | Rejected | Terminated |
| is To Review after its first Monitoring scan and was never Approved | Terminated | Rejected |
| had an Onboarding scan, then a Monitoring scan with results | Terminated | Rejected |

**Scenario: Merchant list order**
- Given merchants in portfolio A: one Approved at Critical risk, one Under Review at High risk, one Awaiting Results, one To Review at Low risk, one To Review at Critical risk, one Rejected, and one Terminated
- When a user opens the merchant list of portfolio A with no filter selected
- Then the list shows the To Review merchant at Critical risk, then the To Review merchant at Low risk, then the Under Review merchant, then the Awaiting Results merchant, then the Approved merchant, then the Rejected and Terminated merchants
- And the list total counts all seven merchants

**Rule: 1.3 Approve**

**Scenario: Approve a merchant in one portfolio**
- Given a merchant that is Under Review in portfolio A and To Review in portfolio B
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A and To Review in portfolio B, with no confirmation step

**Scenario Outline: Answer the monitoring question after approval**
- Given a merchant Under Review in portfolio A with monitoring off, where portfolio A has monitoring services enabled
- When a user in portfolio A selects Approved, and then selects \<answer\> when Atlas asks whether to turn on monitoring for the merchant
- Then it is Approved in portfolio A, and monitoring is \<monitoring\> there

| answer | monitoring |
| --- | --- |
| Turn On Monitoring | on |
| Not now | off |

**Scenario Outline: No monitoring question after approval**
- Given a merchant Under Review in portfolio A with \<setup\>
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A, monitoring stays \<monitoring\> there, and Atlas does not ask about monitoring

| setup | monitoring |
| --- | --- |
| monitoring on | on |
| monitoring off, where portfolio A has no monitoring services enabled | off |

**Rule: 1.4 Reject**

**Scenario: Reject a merchant in one portfolio**
- Given a merchant that is To Review with the Onboarding scan type in portfolios A and B
- When a user in portfolio A selects Rejected
- Then the warning names portfolio A and says that monitoring turns off for this merchant in portfolio A, that a user can change the status later after a confirmation, and that its status in other portfolios does not change
- And after the user selects Reject, it is Rejected with monitoring off in portfolio A, and To Review in portfolio B

**Scenario: Go back from the rejection warning**
- Given a merchant that is To Review in portfolio A
- When a user selects Rejected and then Go back
- Then it stays To Review in portfolio A, and monitoring does not change

**Rule: 1.5 Terminate**

**Scenario: Terminate in one portfolio**
- Given a monitored merchant Approved in portfolios A, B, and C, and a user in portfolio A
- When the user selects Terminated and then Terminate merchant
- Then it is Terminated with monitoring off in portfolio A
- And it stays Approved and monitored in portfolios B and C

**Rule: 1.6 Change a Rejected or Terminated status**

**Scenario: Confirm the change**
- Given a merchant Rejected in portfolio A
- When a user in portfolio A selects Approved
- Then Atlas asks "Change [merchant name] from Rejected to Approved in A? Monitoring stays off for this merchant in this portfolio." with the buttons Change status and Go back

**Scenario Outline: Change a Rejected or Terminated status**
- Given a merchant \<old status\> in portfolio A with monitoring off, where portfolio A has monitoring services enabled
- When a user in portfolio A selects \<new status\> and then Change status
- Then it is \<new status\> in portfolio A, and monitoring stays off there
- And Atlas asks "Turn on monitoring for [merchant name]?" with the buttons Turn On Monitoring and Not now
- And the Merchant Activity Log keeps the \<old status\> entry, with its user, date and time, and notes, and adds an entry for the change to \<new status\>, with its user and date and time

| old status | new status |
| --- | --- |
| Rejected | Approved |
| Terminated | To Review |

**Scenario Outline: Answer the monitoring question after a status change**
- Given a merchant changed from \<old status\> to \<new status\> in portfolio A, where portfolio A has monitoring services enabled
- When the user selects \<answer\> when Atlas asks whether to turn on monitoring for the merchant
- Then monitoring is \<monitoring\> in portfolio A, and the merchant stays \<new status\>
- And the Turn On Monitoring link button \<link\>

| old status | new status | answer | monitoring | link |
| --- | --- | --- | --- | --- |
| Rejected | Approved | Turn On Monitoring | on | does not show |
| Terminated | To Review | Not now | off | shows next to the Monitoring Off label |

**Scenario: No monitoring question without monitoring services**
- Given a merchant Terminated in portfolio A, where portfolio A has no monitoring services enabled
- When a user in portfolio A changes it to To Review
- Then it is To Review in portfolio A, monitoring stays off, and Atlas does not ask whether to turn on monitoring

**Rule: 1.7 Status after a later scan**

**Scenario Outline: New risk finding sets To Review in one portfolio**
- Given a merchant \<status\> in portfolios A and B
- When \<scan\> in portfolio A finds a new risk finding at \<risk level\> risk
- Then it is To Review in portfolio A, and it stays \<status\> in portfolio B

| status | scan | risk level |
| --- | --- | --- |
| Approved | a scheduled scan | Low |
| Under Review | a scheduled scan | Medium |
| Approved | an ad-hoc scan | Low |

**Scenario Outline: No status change without a new risk finding**
- Given a merchant \<status\> in portfolio A
- When \<scan result\>
- Then it stays \<status\> in portfolio A

| status | scan result |
| --- | --- |
| Approved | a scheduled scan finds No Risk findings only |
| Terminated | a scheduled scan that was running when a user terminated the merchant finds a new risk finding |

**Scenario: Findings list shows only the scan's new risk findings**
- Given a merchant Approved in portfolio A after an earlier scan found finding X at High risk
- When a later scheduled scan in portfolio A finds finding Y at Medium risk
- Then that scan's findings list shows finding Y and does not show finding X
- And the merchant is To Review in portfolio A

**Scenario: Same finding after moving from Onboarding to Monitoring**
- Given a merchant Approved in portfolio A, with a finding from its Onboarding scan
- When a Monitoring scan in portfolio A finds the same finding
- Then the finding is not new, the earlier decision carries to the new scan, and the merchant stays Approved
- And once the Monitoring scan completes, the finding shows in that Monitoring scan's findings list with the earlier decision

**Scenario: New risk finding held for internal analyst review**
- Given a merchant Approved in portfolio A, which has internal analyst review
- When a scheduled scan finds a new risk finding and its findings are not yet released to the client
- Then the merchant stays Approved in portfolio A
- And when the findings are released to the client, its status in portfolio A is To Review

**Rule: 1.8 Merchant Activity Log**

**Scenario: Status change in the Merchant Activity Log**
- Given a merchant that is To Review with the Onboarding scan type in portfolio A
- When a user in portfolio A rejects it with notes
- Then the Merchant Activity Log shows an entry with portfolio A, To Review, Rejected, the user, the date and time, and the notes

**Scenario: Merchant Activity Log order and edits**
- Given a merchant with three status changes in portfolio A
- When a user selects View Logs from the three-dot menu on the merchant page
- Then the entries are listed newest first
- And no user can edit or delete an entry

**Rule: 1.9 A Rejected or Terminated merchant**

**Scenario Outline: No actions on a Rejected or Terminated merchant**
- Given a merchant \<status\> in portfolio A and Approved in portfolio B, with a snooze, a comment, and a dispute in progress in portfolio A
- When a user opens the merchant page in portfolio A
- Then the user cannot change a finding's decision, ignore a URL in connected sites, open a dispute, or snooze
- And the user can change the status, add a comment, and trigger an ad-hoc scan
- And the snooze, the comment, and the dispute in progress still show
- And when the snooze end date passes, the finding does not return to To Review, and no user is notified
- And in portfolio B, the user can take every action

| status |
| --- |
| Rejected |
| Terminated |

**Rule: 1.10 Next scheduled scan**

**Scenario Outline: Next scan date**
- Given a merchant with monitoring \<monitoring\> in portfolio A
- When a user opens the merchant page in portfolio A
- Then it shows \<dates\>

| monitoring | dates |
| --- | --- |
| on | the next scheduled scan date for each service in portfolio A |
| off | no next scheduled scan date |

**Part 2: Status definitions**

**Rule: Part 2 Status definitions**

**Scenario: Turning monitoring on or off keeps the status**
- Given a merchant Approved in portfolio A with monitoring on
- When a user turns off monitoring in portfolio A, and then turns it on again
- Then it stays Approved in portfolio A

**Scenario: API status change in one portfolio**
- Given a merchant To Review in portfolios A and B, and a caller with access to A only
- When the caller approves it in A through the API and turns monitoring on separately
- Then the status, monitoring, and history in B do not change
- And the caller cannot read or change B

**Scenario: API reject on a Monitoring merchant**
- Given a merchant Approved with scan type Monitoring in portfolio A
- When a caller rejects it in A through the API
- Then the API refuses the request and the status does not change

**Scenario: API status change while Awaiting Results**
- Given a merchant Awaiting Results in portfolio A
- When a caller changes the merchant status in A through the API
- Then the API refuses the request

**Scenario: Read the status in each portfolio**
- Given a merchant Approved in portfolio A and Rejected in portfolio B, and a caller with access to both
- When the caller lists merchants with the merchant's `clientMerchantKey`
- Then the response has one item for A with merchantStatus APPROVED, and one for B with merchantStatus REJECTED
- And each item shows `scanType`, `monitoringStatus`, and `allowedActions` for its own portfolio

**Scenario: Reject with notes**
- Given a merchant TO_REVIEW with `scanType` ONBOARDING in portfolio A
- When a caller sends merchantStatus REJECTED with notes in A
- Then the API returns 204
- And `monitoringStatus` is PAUSED in A
- And the history has a STATUS_CHANGED entry with the notes, the caller as actor, and previousStatus TO_REVIEW

**Scenario: Notes without a status that takes notes**
- Given a merchant TO_REVIEW in portfolio A
- When a caller sends merchantStatus APPROVED with notes
- Then the API returns 400 with code INVALID_REQUEST and nothing changes

**Scenario: Terminate an Onboarding merchant**
- Given a merchant with `scanType` ONBOARDING in portfolio A
- When a caller sends merchantStatus TERMINATED in A
- Then the API returns 409 with code TERMINATE_NEEDS_MONITORING and nothing changes

**Scenario: Leave Terminated**
- Given a merchant TERMINATED in portfolio A
- When a caller sends merchantStatus UNDER_REVIEW in A
- Then the API returns 204
- And `monitoringStatus` stays PAUSED
- And the history keeps the earlier TERMINATED entry

**Scenario: First scan results are not in the history**
- Given a merchant added to portfolio A and AWAITING_RESULTS
- When its first scan results arrive and the status changes to TO_REVIEW
- Then the history has a MERCHANT_ADDED entry and no STATUS_CHANGED entry for that change

**Scenario: Read the history of a portfolio the caller cannot access**
- Given a caller with access to portfolio A only
- When the caller reads the history of a merchant that is in A and B
- Then the entries are for A only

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

- When does Atlas stop retrying a first scan that fails or never returns, so the merchant changes from Awaiting Results to To Review (step 1.1.5)? The retry rule is taken from Atlas today. Owner: @adi.geva@g2risksolutions.com
- The definition of "new risk finding" and the scenario "Same finding after moving from Onboarding to Monitoring" depend on the open question on finding ID matching in the Ad-hoc Scans and Merchant Page Tabs mini PRD. Owner: dev team.
- Confirm whether the first API consumers are Atlas clients, customer integrations, or both. Define how integration credentials map to portfolio permissions and to the actor in the history.
- Does List merchants return one item for each portfolio a merchant is in today, and is `merchantId` the same across those portfolios? This part assumes yes to both. Owner: Core.
- Maximum length of `notes`.
