# Existing Merchant Management - Ad-hoc Scans and Merchant Page Tabs - Mini PRD

**TL;DR:**
Risk analysts, risk managers, and the org admin can scan a merchant at any time outside the monitoring schedule, with monitoring on or off, except while the merchant is Awaiting Results or an ad-hoc scan is running for it in that portfolio. They choose the services, the scan starts at once, and the results show in the Ad-hoc Scans tab. The merchant page now has three tabs, Onboarding, Monitoring, and Ad-hoc Scans, so users know which scan a result came from. Both ad-hoc scans and the tabs are part of our product-led growth (PLG) approach.

<br>

## Definitions

- **Ad-hoc scan**: a scan a user triggers outside the schedule, for the services the user selects. It starts at once, with no approval.

<br>

## Problem and Goal

**Problem:** Today, risk analysts, risk managers, and the org admin cannot scan a merchant outside the monitoring schedule, including a merchant with monitoring off.

<br>

**Goal:** Risk analysts, risk managers, and the org admin scan a merchant whenever they need to, with monitoring on or off, and find each result in the tab for its scan type.

<br>

**Why we need it:** Clients sometimes need a merchant checked at a specific time, outside the monitoring schedule. This includes a merchant with monitoring off, and a merchant they rejected or terminated and want to check again before working with it. Ad-hoc scans are a paid service, and offering them on the merchant page lets clients use them from inside the product, without a salesperson. The tabs show users every scan type Atlas offers. This is product-led growth (PLG), and it is how we want Atlas to grow. The tabs also sort results by scan type, so analysts know which scan they are working on.

<br>

**Value for the client:** Risk analysts, risk managers, and the org admin scan a merchant on demand, in any status except Awaiting Results, and find each result under its scan type.

<br>

## Key Requirements

1. Risk analysts, risk managers, and the org admin trigger an ad-hoc scan for the services they select, with monitoring on or off, except while the merchant is Awaiting Results. Only one ad-hoc scan runs at a time for a merchant in a portfolio: from the moment a scan is triggered until its results arrive, no other ad-hoc scan can be triggered for that merchant in that portfolio, even for different services.
2. The scan starts at once, and its results show in the Ad-hoc Scans tab.
3. The merchant page has three tabs, Onboarding, Monitoring, and Ad-hoc Scans, and each shows the scans of its type.
4. A finding has one decision, and users take the same actions on it, in every tab where it appears.
5. The merchant page opens on the Monitoring tab when the merchant has Monitoring scans, and on the Onboarding tab when it has none.

<br>

## Prototype

Download the prototype, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

<br>

## Feature Behavior

### Assumptions

- The merchant is in the portfolio. It was sent to Onboarding or Monitoring.
- The user is a risk analyst or risk manager with access to the portfolio, or the org admin. These roles can trigger an ad-hoc scan.

### Requirements

- Part 1, Ad-hoc scans: how a user triggers an ad-hoc scan and where the results show.
- Part 2, Merchant page tabs: the Onboarding, Monitoring, and Ad-hoc Scans tabs.
- Part 3, API: requesting and reading ad-hoc scans through the Atlas API.

#### Part 1: Ad-hoc scans

**1.1 Trigger an ad-hoc scan**

A user can trigger an ad-hoc scan for a merchant in any status except Awaiting Results, with monitoring on or off in the current portfolio. There is no quota. Only one ad-hoc scan runs at a time for a merchant in a portfolio. A running Monitoring scan or Onboarding scan does not block an ad-hoc scan, except while the merchant is Awaiting Results.
1. On the merchant page, the user selects **New Scan**. The button is unavailable while the merchant is Awaiting Results in the current portfolio. The button is also unavailable while an ad-hoc scan is running for the merchant in the current portfolio, whichever services that scan covers. For users other than a risk analyst, risk manager, or org admin, the button is unavailable. When the button is unavailable, hovering over it shows the reason:
   - Awaiting Results, Onboarding scan in progress: "An Onboarding scan is in progress. You can scan this merchant once its results arrive."
   - Awaiting Results, first scan results not yet in: "Available once this merchant's first scan results arrive."
   - A user who is not a risk analyst, risk manager, or org admin: "New Scan is available to risk analysts, risk managers and org admins."

   <img src="../prototype/screenshots/adhoc-10-approved.png" alt="1.1 Approved: New Scan available" width="700">

   <img src="../prototype/screenshots/adhoc-14-unavailable-awaiting.png" alt="1.1 New Scan unavailable while Awaiting Results" width="700">
2. Atlas shows the heading "Ad-hoc scan for [merchant name]", the portfolio name under it, the text "Select the services to scan now. The results show in the Ad-hoc Scans tab.", and a list of services. The list shows every service enabled in the current portfolio, in Onboarding or in Monitoring, each listed once. Watchlist, Sanctions & Legal, Consumer Ratings, and Adverse Media services show under their group names, and each group has a control that selects or clears all of its services. No service is selected when the list opens.

   <img src="../prototype/screenshots/04-rescan-services.png" alt="1.1 Service selection for a scan" width="560">

   Screenshot for service layout. The labels are specified above and below.

3. The user selects one or more services. Atlas shows the count of selected services, "[N] service(s) selected". The **Scan** button is unavailable until at least one service is selected. The buttons are **Scan** and **Go Back**.
4. The user selects **Scan**. The scan starts at once. For a service the merchant lacks the required data for, the scan does not run, and the service shows "Scan didn't finish on this URL" in the **Ad-hoc Scans** tab.

   <img src="../prototype/screenshots/adhoc-03-scan-running.png" alt="1.1 Scan running, merchant status unchanged" width="700">

   <img src="../prototype/screenshots/adhoc-07-failed-service.png" alt="1.1 A service that did not run" width="700">
5. When the scan is complete, the results show in the **Ad-hoc Scans** tab. An ad-hoc scan does not go to internal analyst review, as with an Onboarding scan, so its results show to the client as soon as the scan completes. This applies in a portfolio with internal analyst review too.

   <img src="../prototype/screenshots/adhoc-05-tab-results.png" alt="1.1 Ad-hoc Scans tab with the finished scan" width="700">
6. The status stays as it is while the scan runs. When the results arrive, the status follows the rules for a later scan in the Merchant Status per Portfolio mini PRD. Monitoring does not change.

   <img src="../prototype/screenshots/adhoc-13-status-after-scan.png" alt="1.1 Approved merchant moved to To Review after a scan with a new risk finding" width="700">
7. From the moment the user selects **Scan** until the results arrive, **New Scan** stays unavailable for the merchant in the current portfolio, including for services the running scan does not cover. It becomes available again when the results arrive. A scan running in another portfolio does not block it.
8. If the user selects Go Back, or closes the list with X or Escape, no scan starts.
9. If no service is enabled in the current portfolio, Atlas shows the heading "Ad-hoc scan for [merchant name]" and, in place of the list, the message "No services are enabled in [portfolio name]. To enable services, go to Settings." The only button is Close.

   <img src="../prototype/screenshots/adhoc-16-no-services.png" alt="1.1 No services enabled" width="560">

#### Part 2: Merchant page tabs

**2.1 Merchant page tabs**
1. The merchant page has three tabs: **Onboarding**, **Monitoring**, and **Ad-hoc Scans**.
2. The **Onboarding** tab shows the merchant's Onboarding scan in the current portfolio and its results.

   <img src="../prototype/screenshots/adhoc-17-tab-onboarding.png" alt="2.1 Onboarding tab" width="700">
3. The **Monitoring** tab shows the merchant's latest Monitoring scan in the current portfolio and its results. Earlier Monitoring scans do not show in the tab.

   <img src="../prototype/screenshots/adhoc-18-tab-monitoring.png" alt="2.1 Monitoring tab" width="700">
4. The **Ad-hoc Scans** tab shows every ad-hoc scan for the merchant in the current portfolio and its results. Before any ad-hoc scan, the tab shows "No ad-hoc scans yet", with the text "Scan this merchant with the services enabled in [portfolio name]. Results show here." and a **New Scan** button. While the merchant is Awaiting Results, the text is "You can scan this merchant once its first scan results arrive." with no button. For a user who cannot trigger an ad-hoc scan, the text is "Ad-hoc scans run on this merchant show here."

   <img src="../prototype/screenshots/adhoc-32-adhoc-empty.png" alt="2.1 Ad-hoc Scans tab before any ad-hoc scan" width="700">

   <img src="../prototype/screenshots/adhoc-33-adhoc-awaiting.png" alt="2.1 Ad-hoc Scans tab of an Awaiting Results merchant" width="700">
5. In the **Ad-hoc Scans** tab, the latest scan shows first. Older ad-hoc scans show below it with their dates.

   <img src="../prototype/screenshots/adhoc-21-history.png" alt="2.1 Latest ad-hoc scan first, older scans below with their dates" width="700">
6. A finding in the **Ad-hoc Scans** tab has the same actions as a finding in the **Onboarding** and **Monitoring** tabs: the Decision dropdown, comments, snooze, and dispute. This applies to findings from older ad-hoc scans as well. Each finding shows under the scan that found it, with the evidence from that scan. In a portfolio where the merchant is Rejected or Terminated, these actions are unavailable in every tab. See the Merchant Status per Portfolio mini PRD, 1.9.

   <img src="../prototype/screenshots/adhoc-22-finding-actions.png" alt="2.1 Finding actions in the Ad-hoc Scans tab" width="700">

   <img src="../prototype/screenshots/adhoc-23-decision-menu.png" alt="2.1 Decision dropdown" width="700">

   <img src="../prototype/screenshots/adhoc-24-row-menu.png" alt="2.1 Finding menu" width="700">

   <img src="../prototype/screenshots/adhoc-25-url-menu.png" alt="2.1 URL menu in the Ad-hoc Scans tab" width="700">

   <img src="../prototype/screenshots/adhoc-26-monitoring-row-menu.png" alt="2.1 The same finding menu in the Monitoring tab" width="700">

   <img src="../prototype/screenshots/adhoc-27-terminated-onboarding.png" alt="2.1 Terminated merchant, Onboarding tab" width="700">

   <img src="../prototype/screenshots/adhoc-28-terminated-monitoring.png" alt="2.1 Terminated merchant, Monitoring tab" width="700">
7. Two findings with the same finding ID are the same finding. It has one decision, shown in every tab where it appears, and a change in one tab shows in the others. A decision, a snooze, and a dispute belong to the portfolio, so a decision, snooze, or dispute in one portfolio does not show in another. Comments belong to the portfolio, store, and category: findings in the same store and category in a portfolio share one comment thread, shown in every tab where they appear. A redirect finding has its own thread. A comment in one portfolio does not show in another portfolio.
8. A new scan never overwrites the existing state of a finding. A finding that a new scan finds again keeps its decision, snooze, and dispute. The comment thread stays as it was. Under the new scan, the finding shows the evidence from the new scan. Under the older scan, it shows the evidence from the older scan.
9. Until the first Monitoring scan completes, the **Monitoring** tab shows an empty state waiting for Monitoring scans.

   <img src="../prototype/screenshots/adhoc-30-monitoring-empty.png" alt="2.1 Monitoring tab empty state" width="700">
10. Onboarding findings stay in the **Onboarding** tab, including findings no user acted on. A Monitoring scan does not move, close, or remove them.
11. A decision carries across the **Onboarding**, **Monitoring**, and **Ad-hoc Scans** tabs. When a scan of one type finds a finding that a scan of another type already found in the portfolio, the finding in the new scan's tab shows the finding's current decision, snooze, dispute, and comments once that scan completes. The finding in the other tab stays there. If a user changes the decision in either tab, the change shows in both, as in 2.1.7.
12. Findings from Onboarding, Monitoring, and ad-hoc scans all count toward the merchant's risk. The merchant's risk level is the highest risk level found across all of its scans in the portfolio, whichever scan type found it.
13. The merchant page opens on the **Onboarding** tab when the merchant has no Monitoring scan, and on the **Monitoring** tab when it has Monitoring scans.

   <img src="../prototype/screenshots/adhoc-19-default-onboarding.png" alt="2.1 Opens on Onboarding when there is no Monitoring scan" width="700">

   <img src="../prototype/screenshots/adhoc-20-default-monitoring.png" alt="2.1 Opens on Monitoring when there is a Monitoring scan" width="700">

#### Part 3: API

An authorized caller can request and read ad-hoc scans through the Atlas API. The API follows the same permissions and business rules as Part 1. Every request applies to one portfolio, for any caller, including the org admin. Identifiers, authentication, and errors are in the Manage a Merchant Across Portfolios mini PRD, 4.1.

Each API below states what the request must contain and what the response must contain. In each field table, "Exists" means the field is in the current Atlas API specification, and "New requirement" means this feature adds it. When an API refuses a request, nothing changes, and the response gives the reason code in the table.

**3.1 Request an ad-hoc scan**

Request: `POST /api/v1/portfolios/{portfolioId}/merchants/{merchantId}/scans`.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| portfolioId | New requirement | Yes | The portfolio's ID, a UUID |
| merchantId | New requirement | Yes | The merchant's ID, a UUID |
| services | New requirement | Yes | A list with at least one service, each listed once. Values: CC, MCC, GRAPH. Every value must be enabled in this portfolio, in Onboarding or in Monitoring. Other services in the UI list: TBD. |

Response when the scan starts: the scan, with the fields in 3.2. `status` is RUNNING.

Rules:
1. The caller must be allowed to trigger a scan in the portfolio. In the UI these are risk analysts, risk managers, and org admins.
2. The request is accepted in any merchant status except AWAITING_RESULTS, with monitoring on or off, including for a REJECTED or TERMINATED merchant. There is no quota.
3. Only one ad-hoc scan runs at a time for a merchant in a portfolio. A scan in another portfolio does not block it.
4. The merchant status and `monitoringStatus` do not change while the scan runs. When the results arrive, the status follows the later-scan rules in the Merchant Status per Portfolio mini PRD.

| Refused when | Reason code |
| --- | --- |
| `services` is empty, has a value not in the list, or lists a service twice | INVALID_REQUEST |
| The caller has no access to the portfolio, or may not trigger a scan | FORBIDDEN |
| The merchant is not in this portfolio | MERCHANT_NOT_IN_PORTFOLIO |
| The merchant is AWAITING_RESULTS | MERCHANT_AWAITING_RESULTS |
| An ad-hoc scan is running for the merchant in this portfolio | SCAN_ALREADY_RUNNING |
| A requested service is not enabled in this portfolio, or the portfolio has no service enabled | SERVICE_NOT_ENABLED |

**3.2 Get ad-hoc scans**

Request: `GET /api/v1/portfolios/{portfolioId}/merchants/{merchantId}/scans` lists the merchant's ad-hoc scans in the portfolio, newest first. `GET /api/v1/portfolios/{portfolioId}/merchants/{merchantId}/scans/{scanId}` returns one scan.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| portfolioId, merchantId | New requirement | Yes | UUIDs |
| scanId, in Get one scan | New requirement | Yes | The scan's ID, a UUID |
| cursor, size, in the list | New requirement | No | The `nextCursor` of the previous page. Size 1 to 100, default 20. |

Response: the scan, or a page of scans with `nextCursor` when there is another page. The API returns a scan only for the portfolio where it ran.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| scanId | New requirement | Yes | A UUID |
| portfolioId | New requirement | Yes | A UUID. The portfolio where the scan ran. |
| status | New requirement | Yes | RUNNING, COMPLETED |
| requestedBy | New requirement | Yes | The user's name, or the integration name |
| requestedAt | New requirement | Yes | Date and time, ISO-8601 UTC |
| completedAt | New requirement | Only when COMPLETED | Date and time, ISO-8601 UTC |
| services | New requirement | Yes | A list. Each entry has `service` (CC, MCC, GRAPH) and `status` (RUNNING, COMPLETED, DID_NOT_FINISH). DID_NOT_FINISH means the merchant lacks the data the service needs, so the service did not run. |

| Refused when | Reason code |
| --- | --- |
| The caller has no access to the portfolio | FORBIDDEN |
| The merchant or the scan is not in this portfolio | MERCHANT_NOT_IN_PORTFOLIO, SCAN_NOT_FOUND |

**3.3 Get findings and the scanCompleted webhook**

The scan's findings come from `GET /api/v1/findings/{portfolioId}/{merchantId}`, and the scanCompleted webhook is sent when a scan completes. Neither changes. A finding whose finding ID was found in an earlier scan is not new.

<br>

## Acceptance Criteria

**Part 1: Ad-hoc scans**

**Rule: 1.1 Trigger an ad-hoc scan**

**Scenario: Trigger an ad-hoc scan**
- Given a merchant that is Approved in portfolio A, with no scan running, where portfolio A has two services in Onboarding and one other service in Monitoring
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas lists the three services, with none selected, and the **Scan** button is unavailable
- And when the user selects two services and then selects **Scan**, the scan starts and **New Scan** becomes unavailable
- And the merchant stays Approved in portfolio A while the scan runs
- And when the scan is complete, **New Scan** is available again, and the scan and its results show in the merchant page's **Ad-hoc Scans** tab

**Scenario: A running Monitoring scan does not block an ad-hoc scan**
- Given a merchant Approved in portfolio A with a Monitoring scan running
- When a user triggers an ad-hoc scan in portfolio A
- Then the ad-hoc scan starts at once, and the Monitoring scan keeps running

**Scenario: No second ad-hoc scan while one is running**
- Given a merchant in portfolio A with an ad-hoc scan running for service 1, and service 2 enabled in portfolio A
- When a user opens the merchant page in portfolio A
- Then the **New Scan** button is unavailable, so the user cannot trigger a scan for service 2 or for service 1
- And when the scan's results arrive, the **New Scan** button is available

**Scenario: Scan running in another portfolio**
- Given a merchant with an ad-hoc scan running in portfolio B and no scan running in portfolio A
- When a user opens the merchant page in portfolio A
- Then the **New Scan** button is available

**Scenario: Service without the required data**
- Given a merchant in portfolio A without the data a service requires, such as a URL for WebID
- When a user selects that service and selects **Scan**
- Then the scan does not run for that service, and the service shows "Scan didn't finish on this URL" in the **Ad-hoc Scans** tab

**Scenario Outline: Leave the service list without scanning**
- Given a merchant that is Approved in portfolio A, with no scan running
- When a user selects **New Scan** on the merchant page, selects a service, and then \<exit\>
- Then no scan starts

| exit |
| --- |
| selects **Go Back** |
| closes the list with X |
| closes the list with Escape |

**Scenario Outline: Trigger an ad-hoc scan in every status except Awaiting Results**
- Given a merchant \<status\> in portfolio A, with no scan running
- When a user opens the merchant page in portfolio A
- Then the user can trigger an ad-hoc scan for the merchant

| status |
| --- |
| To Review |
| Under Review |
| Approved |
| Rejected |
| Terminated |

**Scenario Outline: An ad-hoc scan keeps the status and monitoring**
- Given a merchant \<status\> in portfolio A with monitoring \<monitoring\>, and no scan running
- When a user in portfolio A triggers an ad-hoc scan for the merchant
- Then the scan runs, and its results show in the **Ad-hoc Scans** tab
- And the merchant stays \<status\>, and monitoring stays \<monitoring\> in portfolio A

| status | monitoring |
| --- | --- |
| Rejected | off |
| Approved | on |

**Scenario: Status after an ad-hoc scan**
- Given a merchant that is Approved in portfolio A
- When an ad-hoc scan for the merchant finds a new risk finding
- Then the merchant's status in portfolio A changes to To Review
- And when an ad-hoc scan finds no new risk finding, the merchant stays Approved

**Scenario Outline: New Scan is unavailable**
- Given \<case\>
- When a user opens the merchant page in portfolio A
- Then the **New Scan** button is unavailable

| case |
| --- |
| a merchant that is Awaiting Results in portfolio A |
| a merchant with an ad-hoc scan running in portfolio A |
| a user with access to portfolio A who is not a risk analyst, risk manager, or org admin |

**Scenario: Trigger an ad-hoc scan with no services enabled**
- Given portfolio A has no services enabled
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas shows "No services are enabled in A. To enable services, go to Settings." with no service list, and the only button is Close

**Part 2: Merchant page tabs**

**Scenario: Ad-hoc scan results skip internal analyst review**
- Given a merchant in portfolio A, which has internal analyst review
- When a user triggers an ad-hoc scan and the scan completes
- Then the results show in the Ad-hoc Scans tab at once, without a release
- And New Scan is available again

**Rule: 2.1 Merchant page tabs**

**Scenario: Merchant page tabs**
- Given a merchant in portfolio A with an Onboarding scan, a Monitoring scan, and an ad-hoc scan
- When a user opens the merchant page in portfolio A
- Then the page shows the tabs Onboarding, Monitoring, and Ad-hoc Scans
- And the Onboarding tab shows the Onboarding scan and its results, and not the other two scans
- And the Monitoring tab shows the Monitoring scan and its results, and not the other two scans
- And the Ad-hoc Scans tab shows the ad-hoc scan and its results, and not the other two scans

**Scenario Outline: Default tab**
- Given a merchant in portfolio A with an Onboarding scan and \<monitoring scans\>
- When a user opens the merchant page in portfolio A
- Then the \<tab\> tab is selected

| monitoring scans | tab |
| --- | --- |
| no Monitoring scan | **Onboarding** |
| a Monitoring scan | **Monitoring** |

**Scenario: Older results in the Ad-hoc Scans tab**
- Given a merchant in portfolio A with an older ad-hoc scan and a new ad-hoc scan
- When a user opens the **Ad-hoc Scans** tab in portfolio A
- Then the new ad-hoc scan shows first
- And the older ad-hoc scan shows below it, with its date

**Scenario: Merchant risk is the highest level across all scans**
- Given a merchant in portfolio A with an ad-hoc scan whose highest finding is Critical, and a Monitoring scan whose highest finding is High
- When a user opens the merchant page in portfolio A
- Then the merchant's risk level is Critical
- And when a later ad-hoc scan finds only Medium findings, the merchant's risk level stays Critical

**Scenario: Monitoring tab shows the latest Monitoring scan**
- Given a merchant in portfolio A with an older Monitoring scan and a newer Monitoring scan
- When a user opens the **Monitoring** tab in portfolio A
- Then the tab shows the newer Monitoring scan and its results
- And the older Monitoring scan does not show

**Scenario: Tabs show scans of the current portfolio only**
- Given a merchant with an ad-hoc scan in portfolio A and an ad-hoc scan in portfolio B
- When a user opens the merchant page in portfolio A
- Then the Ad-hoc Scans tab shows the scan from portfolio A and not the scan from portfolio B

**Scenario: Act on an ad-hoc scan finding**
- Given a merchant Approved in portfolio A with an ad-hoc scan that has a finding, and a user who can act on findings in the Onboarding and Monitoring tabs
- When the user opens the **Ad-hoc Scans** tab in portfolio A
- Then the finding has the Decision dropdown, comments, snooze, and dispute, and shows the evidence from its scan
- And when the user selects a decision, Atlas saves it and shows it on the finding
- And when the user adds a comment, it shows on the finding
- And the user can snooze and dispute the finding

**Scenario: No decision, snooze, or dispute in any tab for a Terminated merchant**
- Given a merchant Terminated in portfolio A, with a finding in each of the **Onboarding**, **Monitoring**, and **Ad-hoc Scans** tabs
- When a user opens each tab in portfolio A
- Then the user cannot set a decision, snooze, or dispute any of the findings
- And the user can add a comment on any of the findings

**Scenario Outline: Same finding in two tabs**
- Given a finding with the same finding ID in the **Monitoring** tab and in the **Ad-hoc Scans** tab of portfolio A
- When a user \<action\> in the **Ad-hoc Scans** tab
- Then the finding in the **Monitoring** tab shows \<result\>

| action | result |
| --- | --- |
| sets a decision and adds a comment on the finding | the same decision and comment |
| snoozes and disputes the finding | that it is snoozed and disputed |

**Scenario: Findings in the same store and category share comments**
- Given two findings with different finding IDs in the same store and category of portfolio A
- When a user adds a comment on one finding
- Then the other finding shows the comment
- And the same store and category in portfolio B does not show the comment

**Scenario: Redirect finding has its own comment thread**
- Given a redirect finding and another finding in the same store and category of portfolio A
- When a user adds a comment on the redirect finding
- Then the other finding does not show the comment

**Scenario: Same finding in two portfolios**
- Given a finding with the same finding ID in the Ad-hoc Scans tab of portfolio A and of portfolio B
- When a user sets a decision, snoozes, and disputes the finding in portfolio A
- Then the finding in portfolio B does not show the decision, is not snoozed, and is not disputed

**Scenario: New scan finds the same finding again**
- Given a finding with the decision Approved from a previous scan of a merchant in portfolio A
- When an ad-hoc scan finds the same finding again, with the same finding ID
- Then the finding shows the decision Approved
- And the new scan does not change the finding's decision, snooze, dispute, or comment thread
- And under the new scan, the finding shows the evidence from the new scan
- And under the previous scan, the finding shows the evidence from the previous scan

**Scenario: Monitoring tab before the first Monitoring scan**
- Given a merchant in portfolio A with a completed Onboarding scan, and monitoring turned on with no Monitoring scan completed
- When a user opens the **Monitoring** tab in portfolio A
- Then the tab shows the empty state waiting for Monitoring scans
- And the Onboarding findings do not show in the **Monitoring** tab
- And the **Onboarding** tab shows the Onboarding scan and its findings

**Scenario: Onboarding finding not found by Monitoring**
- Given an Onboarding finding at High risk level in portfolio A that no user acted on
- When a Monitoring scan completes and does not find it
- Then the finding still shows in the **Onboarding** tab with its decision To Review
- And it counts toward the merchant's risk

**Scenario Outline: Decision carries across tabs**
- Given a finding in the \<first tab\> tab of portfolio A with the decision Approved, a snooze, an open dispute, and a comment
- When a \<scan type\> scan finds the same finding and completes
- Then the finding from that scan in the \<second tab\> tab shows the decision Approved, the snooze, the open dispute, and the comment
- And the finding stays in the \<first tab\> tab

| first tab | scan type | second tab |
| --- | --- | --- |
| Onboarding | Monitoring | Monitoring |
| Onboarding | ad-hoc | Ad-hoc Scans |
| Monitoring | ad-hoc | Ad-hoc Scans |
| Ad-hoc Scans | Monitoring | Monitoring |

**Scenario: API ad-hoc scan**
- Given a merchant To Review in portfolio A with an enabled Onboarding service
- When a caller requests an ad-hoc scan in A through the API
- Then the API returns the scan progress
- And the results are returned for A only when the scan completes

**Scenario: API scan while Awaiting Results**
- Given a merchant Awaiting Results in portfolio A
- When a caller requests an ad-hoc scan in A through the API
- Then the API refuses the request

**Scenario: Scan with no service**
- Given a merchant To Review in portfolio A
- When a caller requests a scan with an empty `services` list
- Then the API returns 400 with code INVALID_REQUEST and no scan starts

**Scenario: Scan while another scan runs**
- Given an ad-hoc scan running for a merchant in portfolio A
- When a caller requests another scan for it in A
- Then the API returns 409 with code SCAN_ALREADY_RUNNING

**Scenario: Scan in a Rejected portfolio**
- Given a merchant REJECTED in portfolio A with CC enabled
- When a caller requests a CC scan in A
- Then the API returns 202

**Scenario: Service not enabled**
- Given a portfolio A with GRAPH not enabled
- When a caller requests a GRAPH scan in A
- Then the API returns 422 with code SERVICE_NOT_ENABLED

**Scenario: A service that did not run**
- Given a merchant that lacks the data the MCC service needs
- When a caller requests an MCC scan and the scan completes
- Then the scan `status` is COMPLETED and the MCC entry in `services` is DID_NOT_FINISH

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Success measure**
- Decrease the number of users who open **New Scan** and close the service list without triggering a scan: target TBD, owner BI.

**Recorded data**
- For each ad-hoc scan: the merchant, the portfolio, the user, the services selected, and the date.
- Each time a user opens **New Scan**: the merchant, the portfolio, the user, the date, and whether the user triggered a scan or closed the list without one.

<br>

## Open Questions / Assumptions

- The prototype's merchant page has no Merchant Details tab. Where does the Merchant Details tab sit next to the Onboarding, Monitoring, and Ad-hoc Scans tabs, and what does it show? Owner: @dana.fridman@g2risksolutions.com.
- What does the **Monitoring** tab's empty state show before the first Monitoring scan completes? Step 2.1.9 depends on the answer. Owner: @dana.fridman@g2risksolutions.com.
- API identifiers for the Watchlist, Sanctions & Legal, Consumer Ratings, and Adverse Media services. Today the API names only CC, MCC, and GRAPH.
