# Existing Merchant Management - Manage a Merchant Across Portfolios - Mini PRD

**Team:** Rocket

**TL;DR:**
Clients keep one record per merchant and handle it in as many portfolios as they need. Users add a merchant to more portfolios, or remove it from one when it is in more than one, without changing it in its other portfolios. In each portfolio, users choose whether the merchant is monitored and see the next scan date for each service. The prompt at approval and the Turn On Monitoring button next to the Monitoring Off label promote monitoring, as part of our product-led growth (PLG) approach. When a merchant is approved, rejected, or terminated in any portfolio, the org admin sees an indication on it.

<br>

## Definitions

- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be in several portfolios, and has its own status and monitoring in each. Its legal name and URL are the same in every portfolio.<br>

## Problem and Goal

**Problem:** Users choose a portfolio when they add a merchant, and the merchant stays in that portfolio. They cannot add it to another portfolio or remove it from one. A merchant is monitored as soon as it is added, and users cannot see when its next scan runs.

<br>

**Goal:** A merchant can be in several portfolios, with its own monitoring in each, and users see when its next scan runs. The org admin knows when the merchant is approved, rejected, or terminated in any portfolio.

<br>

**Why we need it:** Clients split their merchant base by risk appetite, jurisdiction, vertical, or product line, and the same merchant can fit several portfolios. They need one record per merchant, so they do not create duplicates or repeat the work in each portfolio. Each portfolio monitors and judges the merchant by its own rules, so the merchant needs its own status and monitoring in each. Once a merchant is in several portfolios, the org admin needs to know when another portfolio approves, rejects, or terminates it. Monitoring is a paid service, and the prompt at approval and the Turn On Monitoring button let clients turn it on from inside the product, without a salesperson. This is product-led growth (PLG), and it is how we want Atlas to grow.

<br>

**Value for the client:** Clients work with one record per merchant across portfolios and control its monitoring in each. The org admin sees approvals, rejections, and terminations in any portfolio.

<br>

## Key Requirements

1. Users add a merchant to more portfolios and send it to Onboarding or Monitoring in each.
2. Users remove a merchant from a portfolio when it is in more than one, and its other portfolios do not change.
3. Users turn monitoring on or off for a merchant separately in each portfolio.
4. The merchant page shows the next scan date for each service while monitoring is on.
5. The org admin sees an indication when a merchant is approved, rejected, or terminated in any portfolio.

<br>

## Prototype

@Dana Fridman, once the prototype is done, attach it here.

Sandbox prototype for monitoring: download it, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

<br>

## Feature Behavior

### Prerequisites

- The merchant is in one or more of the client's portfolios.
- Parts 1 and 2: the user, a portfolio user or the org admin, has permission for the portfolio. Users see only the portfolios they have access to. Each action applies to one portfolio.
- Part 3: the user is the org admin.
- Adding a merchant to a portfolio depends on the Adding Merchant Wizard offering Onboarding or Monitoring.

### Requirements

- Part 1, Manage a merchant across portfolios: adding a merchant to more portfolios, and removing it from one.
- Part 2, Monitoring in a portfolio: turning monitoring on, the next scan date, and turning off monitoring.
- Part 3, Status change indication for the org admin: what the org admin sees when a merchant's status changes in any portfolio.
- Part 4, API: the same merchant, membership, and monitoring workflows through the Atlas API.

Merchant status is in the Merchant Status per Portfolio mini PRD. Ad-hoc scans and the merchant page tabs are in the Ad-hoc Scans and Merchant Page Tabs mini PRD.

#### Part 1: Manage a merchant across portfolios

**1.1 Add to portfolio**
1. On the merchant page, the user opens the three-dot menu and selects Add to portfolio.
2. Atlas lists the portfolios the user has access to that the merchant is not in, including portfolios it was removed from. Each portfolio shows its services and each service's scan frequency. The user selects one portfolio. No portfolio is selected when the list opens.
3. The user chooses Onboarding or Monitoring for the selected portfolio. The buttons are Add to portfolio and Go back. Add to portfolio is unavailable until a portfolio is selected.
4. The user selects Add to portfolio.
5. With Onboarding, the Onboarding scan runs at once with that portfolio's Onboarding services. The merchant is Awaiting Results in the selected portfolio until the scan results arrive, then To Review. See the Merchant Status per Portfolio mini PRD, 1.1.
6. With Monitoring, monitoring turns on there and the first scan runs in that portfolio's next scan cycle. The merchant is Awaiting Results in the selected portfolio until the Monitoring scan results arrive, then To Review. See the Merchant Status per Portfolio mini PRD, 1.1.
7. Its status and monitoring in its other portfolios do not change.
8. If the user selects Go back, or closes the list with X or Escape, nothing changes.
9. When the selected portfolio has no monitoring services enabled, Monitoring is unavailable for it, and the merchant goes to Onboarding there.
10. Add to portfolio does not show when the merchant is in every portfolio the user has access to.
11. A merchant can also be added to a portfolio from the monitoring question after approval. It is then sent to Monitoring there. See 2.1.
12. A merchant already in the portfolio cannot be uploaded to it again. Atlas blocks the upload and the portfolio is unchanged. A merchant in another portfolio of the organization can be uploaded to this one, and the upload adds it. A merchant removed from the portfolio can be uploaded to it, and the upload adds it back. The upload flow decides whether it goes to Onboarding or Monitoring there.
13. Scans, findings, decisions, snoozes, ignores, disputes, and comments belong to one portfolio. None of them carry over to the selected portfolio. The merchant starts there with its own scans.

**1.2 Remove from portfolio**
1. Remove from portfolio shows on the merchant page and row when the merchant is in more than one portfolio. A portfolio the merchant was removed from does not count. It shows in every status, including Awaiting Results.
2. A user selects Remove from portfolio.
3. Atlas asks to confirm and shows the buttons Remove from portfolio and Go back. The confirmation names the current portfolio. The user, including the org admin, removes the merchant from that portfolio only.
4. The user selects Remove from portfolio.
5. The merchant is removed from the current portfolio. See 1.3.
6. Its status and monitoring in every other portfolio do not change.
7. If the user selects Go back, nothing changes.

**1.3 After removal**
1. The merchant no longer shows in the portfolio it was removed from: not on any tab and not in any total.
2. If monitoring was on there, it turns off. No scheduled scan runs for it there.
3. Other portfolios do not show that the merchant was removed from this portfolio.
4. The merchant's scans in the portfolio are saved. When the merchant is added back to that portfolio, its earlier scans show again. A scan that completes after the merchant was removed is saved with its scans in that portfolio, and shows when the merchant is added back.
5. To work with it there again, a user adds it with Add to portfolio. Its status there is set as in 1.1.

#### Part 2: Monitoring in a portfolio

**2.1 Turn on monitoring after approval**

After a user approves a merchant with monitoring off in the current portfolio, Atlas prompts the user to turn on monitoring for this merchant if the portfolio has monitoring services enabled. The merchant stays Approved in the current portfolio regardless of the user's choice. When the merchant changes from Rejected or Terminated to Approved, this prompt does not show. The prompt in the Merchant Status per Portfolio mini PRD, 1.6, shows instead.
1. If the current portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Turn on monitoring for [merchant name]?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Turn On Monitoring and Not now.

   <img src="../prototype/screenshots/02-add-to-monitoring-after-approval.png" alt="2.1 Turn on monitoring after approval" width="480">

2. If the user selects Turn On Monitoring, monitoring turns on for this merchant in the current portfolio, and scheduled scans begin on the portfolio's schedule. The merchant page shows the Monitoring On label, and its row shows "Monitored". The merchant stays Approved.
3. If the user selects Not now, or closes the question with X or Escape, the merchant stays Approved in the current portfolio. Monitoring stays off for this merchant there, and the merchant page shows the Turn On Monitoring link button.
4. If the current portfolio has no monitoring services enabled, Atlas completes the approval without prompting to turn on monitoring. Monitoring stays off for this merchant in the current portfolio.

**2.2 Turn On Monitoring link button**
1. The merchant page shows a Turn On Monitoring link button next to the Monitoring Off label when monitoring is off for this merchant in the current portfolio and the status is Awaiting Results, To Review, Under Review, or Approved.

   <img src="../prototype/screenshots/01-to-review-merchant-page.png" alt="2.2 Merchant page with Turn On Monitoring link button" width="700">

2. The link does not show when monitoring is on for this merchant in the current portfolio or when the status is Rejected or Terminated.
3. When the current portfolio has monitoring services enabled, the link opens the dialog in 2.1 with this message: "Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review." If the current portfolio has no monitoring services enabled, Atlas shows "[Portfolio name] does not have monitoring services enabled." with a Close button.

   <img src="../prototype/screenshots/03-turn-on-monitoring.png" alt="2.2 Turn On Monitoring dialog" width="480">

4. Turning on monitoring from the link does not change the status.

**2.3 Next scheduled scan**
1. When monitoring is on for this merchant in the current portfolio, the merchant page shows the date of the next scheduled scan for each service there.

   <img src="../prototype/screenshots/18-next-scan-dates.png" alt="2.3 Next scan dates" width="700">

2. When monitoring is off for this merchant in the current portfolio, the merchant page shows no next scan date.

**2.4 Turn Off Monitoring**
1. The three-dot menu on the merchant page has Turn Off Monitoring. It moves there from Manage merchant, and Manage merchant no longer shows it.

   <img src="../prototype/screenshots/19-merchant-actions-menu.png" alt="2.4 Three-dot menu" width="700">

2. When a user selects Turn Off Monitoring, Atlas asks to confirm and shows the buttons Turn Off Monitoring and Go back. The dialog shows this message:

   > **Turn off monitoring?**
   > Atlas will stop scheduled scans for {merchant} in {portfolio}. While monitoring is off, G2RS does not monitor this merchant as your Merchant Monitoring Service Provider (MMSP), so MMSP protection from Mastercard assessments does not apply to this merchant.

   When the user selects Go back, nothing changes. When the user confirms, monitoring turns off for this merchant in the current portfolio. Earlier scans and their results stay on the merchant page. Scheduled scans for this merchant in the current portfolio restart when the user turns monitoring back on.
3. The merchant page shows the Monitoring Off label and the Turn On Monitoring link button. The user turns monitoring on with that link. See 2.2. After monitoring is turned on again, the next scan for each service is the next date in the portfolio's schedule for that service.

   <img src="../prototype/screenshots/22-monitoring-paused.png" alt="2.4 Monitoring paused" width="700">

4. Turn Off Monitoring does not show when monitoring is off for the merchant in the current portfolio.
5. While the merchant is Awaiting Results, Turn Off Monitoring is hidden and Atlas blocks requests to turn monitoring off for this merchant in the current portfolio. Once the Onboarding scan or Monitoring scan results arrive and the status changes to To Review, the user can turn off monitoring if it is on for this merchant in the current portfolio. The same option is available in every other status when monitoring is on.

#### Part 3: Status change indication for the org admin

This indication is in this mini PRD and not in the Merchant Status per Portfolio mini PRD because it shows when a merchant is handled in more than one portfolio, which that mini PRD does not introduce.

**3.1 Status change indication**
1. When a merchant's status changes to Approved, Rejected, or Terminated in any portfolio, the org admin sees an indication on the merchant.
2. The indication shows the new status and the portfolio where it changed.
3. Only the org admin sees the indication.
4. The indication shows on the merchant for 7 days after the status change, then disappears. Opening the merchant does not clear it.
5. When the status changes again within the 7 days, the indication shows each change, with its new status and portfolio. The 7 days restart from the newest change.
6. For Rejected and Terminated, the org admin also gets an email. See the Org Admin Email on Rejected or Terminated mini PRD.

**3.2 Merchant Activity Log**

This section applies to Parts 1 and 2.
1. Each addition to a portfolio, removal from a portfolio, turning monitoring off, and turning monitoring on is its own entry: the portfolio, the action, the user, and the date and time.
2. Entries are listed newest first, and no user can edit or delete an entry. See the Merchant Status per Portfolio mini PRD, 1.8.
3. Users see entries only for portfolios they have access to.

<br>

## Terms Alignment Across the UI

Atlas uses the same words for monitoring everywhere: monitoring is turned on or turned off. Every label, menu item, dialog, notification, and Merchant Activity Log entry across the Atlas UI uses the terms below, including screens that belong to other features.

| Action | Term in Atlas |
|---|---|
| Stop scheduled scans for a merchant in a portfolio | Turn Off Monitoring |
| Start scheduled scans, or start them again after they were turned off | Turn On Monitoring |
| State label on the merchant page | Monitoring On / Monitoring Off |
| Merchant Activity Log entries | Monitoring turned off / Monitoring turned on |

Current UI wording that changes to these terms:

| Where | Today | Becomes |
|---|---|---|
| Merchant page three-dot menu | Stop Monitoring | Turn Off Monitoring |
| Merchant page three-dot menu | Resume Monitoring | Turn On Monitoring |
| Confirmation dialog button when monitoring is turned on again | Resume Monitoring | Turn On Monitoring |
| Merchant Activity Log | Monitoring paused | Monitoring turned off |
| Merchant Activity Log | Monitoring resumed | Monitoring turned on |
| Question after approval: heading and button | Add [merchant name] to monitoring? and Add to monitoring | Turn on monitoring for [merchant name]? and Turn On Monitoring |
| Notification after turning monitoring off | Stopping monitoring will take effect starting with next month's monitoring cycle. | Turning off monitoring will take effect starting with next month's monitoring cycle. From then, MMSP protection from Mastercard assessments does not apply to this merchant. |
| Notification after turning monitoring on | Resuming monitoring will take effect starting with next month's monitoring cycle. | Turning on monitoring will take effect starting with next month's monitoring cycle. |
| Confirmation dialog text | Resuming monitoring will resume the billing for the re-scan of this merchant. | Turning on monitoring will resume the billing for the re-scan of this merchant. |
| Tooltip on the Monitoring Off label | Monitoring stopped effectively with the {date} monitoring cycle. | Monitoring is turned off from the {date} monitoring cycle. |
| Merchant Activity Log | Added to Monitoring / Removed from Monitoring / Monitoring suspended | Monitoring turned on / Monitoring turned off / Monitoring turned off |
| Website Identification card, button | Add to Monitoring | Turn On Monitoring |
| Website Identification card, status text | Not in monitoring. This website isn't risk-scanned. | Monitoring is off. This website isn't risk-scanned. |
| Website Identification card, status text | Added to monitoring {date}, scanned on the portfolio's cadence. | Monitoring turned on {date}, scanned on the portfolio's cadence. |
| Website Identification card, status text without a date | Added to monitoring, scanned on the portfolio's cadence. | Monitoring turned on, scanned on the portfolio's cadence. |
| Website approval question: heading | Add Website to Monitoring? | Turn on monitoring for this website? |
| Website approval question: message | is approved. Add it to monitoring so it is scanned on the portfolio's cadence? | is approved. Turn on monitoring so it is scanned on the portfolio's cadence? |
| Website approved without monitoring | Not added to monitoring yet. Add it from the Website Identification card. | Monitoring is off. Turn it on from the Website Identification card. |
| Website confirmation | {url} added to monitoring | Monitoring turned on for {url} |
| Bulk upload result | Added to monitoring / Removed from monitoring | Monitoring turned on / Monitoring turned off |

The Monitoring On and Monitoring Off labels do not change.

#### Part 4: API

An authorized caller can read a merchant, manage its portfolios, and manage monitoring through the Atlas API. The API follows the same permissions and business rules as Parts 1 and 2. Every request applies to one portfolio, for any caller, including the org admin. Part 3 is not in the API.

Each API below states what the request must contain and what the response must contain. In each field table, "Exists" means the field is in the current Atlas API specification, and "New requirement" means this feature adds it. When an API refuses a request, nothing changes, and the response gives the reason code in the table.

**4.1 Common to all requests**
1. Authentication: OAuth 2.0 client credentials (Today). A caller sees and changes only the portfolios its credentials have access to. A caller without the required scope is refused (Today).
2. Identifiers: `merchantId` and `portfolioId` are UUIDs. `clientMerchantKey` is the client's own merchant key. It is unique within the organization and cannot be changed.
3. Errors use the problem format (Today): `title`, `status`, `detail`, `instance`. Today only the add-merchant conflict also returns `code`. This feature adds `code`, the reason code, to the refusals below.
4. The merchant status values and Set merchant status are in the Merchant Status per Portfolio mini PRD, Part 3.

**4.2 Get a merchant: fields added by this part**

The request and the base response are in the Merchant Status per Portfolio mini PRD, 3.1. This part adds three New fields to the response.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| riskLevel | New requirement | Yes | The merchant's risk level in this portfolio, never one level across portfolios: CRITICAL, HIGH, MEDIUM, LOW, NO_RISK. These are the levels in 1.2. |
| scanProgress | New requirement | Yes | NOT_STARTED, RUNNING, COMPLETED |
| nextScheduledScan | New requirement | Only when `monitoringStatus` is ACTIVE | A list with one entry per service: `service` (CC, MCC, GRAPH) and `scheduledAt` (date and time, ISO-8601 UTC) |

**4.3 Get portfolios**

Request: `GET /api/v1/portfolios`, `GET /api/v1/portfolios/{portfolioId}`, and `GET /api/v1/portfolios/{portfolioId}/cadences`. The request has no fields beyond `portfolioId` where it is in the path.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| portfolioId, name, description, enabled | Exists | Yes | UUID, text, text, true or false |
| products | Exists | Yes | A list. Each entry has `productType` (ONBOARDING, MONITORING), `ccEnabled`, `mccEnabled`, `graphEnabled` (true or false), and `cadences`. |
| cadences | Exists | Yes, in each product | A list. Each entry has `service` (CC, MCC, GRAPH), `frequency` (DAILY, WEEKLY, MONTHLY, CUSTOM), `dayOfWeek` (WEEKLY only), `dayOfMonth` (MONTHLY only), `hour` (0 to 23, UTC), `minute` (0 to 59). |

The response covers the service settings the Add to portfolio list shows in 1.1. The portfolios a merchant can be added to are the caller's portfolios that are not among the portfolios Get a merchant returns for its `clientMerchantKey`. A portfolio the merchant was removed from is not returned for it, so it counts as one it can be added to, as in 1.1.

**4.4 Add a merchant to Onboarding or Monitoring**

Request: `POST /api/v1/portfolios/{portfolioId}/onboarding/merchants` starts with an Onboarding scan. `POST /api/v1/portfolios/{portfolioId}/monitoring/merchants` starts with Monitoring. The bulk requests (Today) apply the same rules to each merchant.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| portfolioId | Exists | Yes | The portfolio's ID. The onboarding request needs the ONBOARDING product. |
| clientMerchantKey | Exists | Yes | Text. If a merchant with this key exists in the organization, Atlas adds that merchant to the portfolio. If not, Atlas creates it. |
| legalName | Exists | Yes when the merchant is new | Text |
| stores | Exists | Yes when the merchant is new | A list with at least one store, one per URL, as today |
| mccs, mids, dbas | Exists | No | Lists of text |
| productsServicesDescription, billingDescriptor | Exists | No | Text |
| mastercardIca | Exists | No | 4 to 6 digits |
| visaBin | Exists | No | 6 or 8 digits |
| contacts | Exists | No | A list of contacts, as today |

For an existing merchant, Atlas ignores the profile fields in the request. The client changes them with `PATCH /api/v1/merchants/{merchantId}` (Today).

Response when the merchant is in the portfolio: the merchant, as today, with these fields.

| Response field | Exists or new | Values |
| --- | --- | --- |
| The merchant profile fields | Exists | As today |
| portfolioId | New requirement | The portfolio's ID |
| merchantStatus | New requirement | AWAITING_RESULTS, or the status that 1.1.7 of the Merchant Status per Portfolio mini PRD sets for a merchant added back |
| scanType | New requirement | ONBOARDING, MONITORING |

Rules:
1. The merchant is AWAITING_RESULTS in the portfolio until its first scan results arrive there, then TO_REVIEW. For a merchant added back to a portfolio it was removed from, the Merchant Status per Portfolio mini PRD, 1.1.7, sets the status.
2. Onboarding starts a one-time scan at once. Monitoring turns on and the first scan runs in the portfolio's next scheduled cycle. Where the portfolio has no monitoring services enabled, a monitoring request adds the merchant to Onboarding, as in 1.1.9, and `scanType` is ONBOARDING.
3. A merchant removed from the portfolio comes back with its earlier scans in that portfolio. Its scans, findings, and comments from other portfolios do not carry over.

| Refused when | Reason code |
| --- | --- |
| A mandatory field is missing, or a value is not valid | INVALID_REQUEST |
| The caller has no access to the portfolio | FORBIDDEN |
| The merchant is already in this portfolio. The response carries `existingMerchantId`, as today. | MERCHANT_ALREADY_EXISTS (Today) |
| The onboarding request is for a portfolio without the ONBOARDING product | PRODUCT_NOT_ENABLED |
| A store of a new merchant cannot be added. Nothing is saved. | STORE_REJECTED |

New requirements on this existing API:
1. A request with an existing `clientMerchantKey` adds the merchant to the portfolio unless it is already in it. Today it is refused.
2. `legalName` and `stores` are mandatory only for a new merchant. Today they are always mandatory.
3. A monitoring request for a portfolio without monitoring services adds the merchant to Onboarding. Today it is refused.
4. The response adds `portfolioId`, `merchantStatus`, and `scanType`.

**4.5 Remove a merchant from a portfolio**

Request: `DELETE /api/v1/portfolios/{portfolioId}/merchants/{merchantId}`.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| portfolioId | New requirement | Yes | The portfolio's ID, a UUID |
| merchantId | New requirement | Yes | The merchant's ID, a UUID |

Response when the merchant is removed: no content. Get a merchant then no longer returns the merchant for this portfolio.

Rules:
1. Monitoring stops in this portfolio. Its scans there are saved.
2. The merchant's status and monitoring in its other portfolios do not change.
3. The org admin email is not sent.

| Refused when | Reason code |
| --- | --- |
| The caller has no access to the portfolio | FORBIDDEN |
| The merchant is not in this portfolio | MERCHANT_NOT_IN_PORTFOLIO |
| This is the merchant's last portfolio | LAST_PORTFOLIO |

**4.6 Set monitoring**

Request: Set merchant status, with `monitoringStatus`. The request fields are in the Merchant Status per Portfolio mini PRD, 3.2. `monitoringStatus` is ACTIVE to turn monitoring on and PAUSED to turn it off.

Response when monitoring changes: no content. Get a merchant then shows the new `monitoringStatus`. Sending the value the merchant already has changes nothing and is not refused (Today).

Rules:
1. ACTIVE is accepted where the portfolio has the MONITORING product and the merchant is not REJECTED or TERMINATED in it. Monitoring uses the portfolio's next scheduled cycle for each service.
2. PAUSED is accepted after the merchant's first scan results arrive.
3. A monitoring change keeps the merchant status and earlier scan results.

| Refused when | Reason code |
| --- | --- |
| ACTIVE is sent and the portfolio has no MONITORING product | PRODUCT_NOT_ENABLED |
| ACTIVE is sent and the merchant is REJECTED or TERMINATED | MERCHANT_REJECTED_OR_TERMINATED |
| PAUSED is sent before the first scan results arrive | MERCHANT_AWAITING_RESULTS |
| The merchant is not in this portfolio, or the caller has no access | MERCHANT_NOT_IN_PORTFOLIO, FORBIDDEN |

<br>

## Acceptance Criteria

**Part 1: Manage a merchant across portfolios**

**Rule: 1.1 Add to portfolio**

**Scenario Outline: Add a merchant to another portfolio**
- Given a merchant Approved and monitored in portfolio A
- When a user selects Add to portfolio on the merchant page, selects portfolio B, chooses \<scan type\>, and selects Add to portfolio
- Then it is Awaiting Results in portfolio B until its \<scan type\> scan results arrive, then To Review
- And \<start\> in portfolio B
- And its status and monitoring in portfolio A do not change

| scan type | start |
| --- | --- |
| Monitoring | monitoring is on |
| Onboarding | the Onboarding scan starts at once |

**Scenario: Portfolio without monitoring services enabled**
- Given portfolio B has no monitoring services enabled
- When a user adds a merchant to portfolio B with Add to portfolio
- Then Monitoring is unavailable for portfolio B
- And the merchant is Awaiting Results in portfolio B and its Onboarding scan runs at once

**Scenario: Add to portfolio list**
- Given a merchant in portfolio A and removed from portfolio C, and a user with access to portfolios A, B, and C
- When the user selects Add to portfolio from the three-dot menu on the merchant page
- Then Atlas lists portfolios B and C, each with its services and each service's scan frequency, and no portfolio is selected
- And the Add to portfolio button is unavailable until the user selects a portfolio

**Scenario: Merchant in every accessible portfolio**
- Given a merchant in portfolios A and B, and a user with access to portfolios A and B only
- When the user opens the three-dot menu on the merchant page
- Then Add to portfolio does not show

**Scenario: Nothing carries over from another portfolio**
- Given a merchant in portfolio A with a scan, a decision on a finding, a snooze, an ignore, a dispute, and a comment
- When a user adds it to portfolio B
- Then portfolio B shows no scans, findings, decisions, snoozes, ignores, disputes, or comments from portfolio A
- And the merchant's scans, findings, and actions in portfolio A do not change

**Scenario Outline: Upload a merchant to a portfolio**
- Given a merchant \<membership\>
- When a user uploads it to portfolio A
- Then \<result\>

| membership | result |
| --- | --- |
| in portfolio A | Atlas blocks the upload, and the merchant's status and monitoring in portfolio A do not change |
| removed from portfolio A | the upload adds the merchant back to portfolio A, and the upload flow decides whether it goes to Onboarding or Monitoring there |
| in portfolio B and not in portfolio A | the upload adds the merchant to portfolio A, and its status and monitoring in portfolio B do not change |

**Rule: 1.2 Remove from portfolio**

**Scenario Outline: Remove a merchant from one portfolio**
- Given a merchant \<status\> in portfolios A and B, with monitoring on in both, and \<user\> with permission for portfolio A
- When the user selects Remove from portfolio in portfolio A
- Then the confirmation names portfolio A only
- And after the user confirms, the merchant no longer shows in portfolio A, monitoring is off there, and no scheduled scan runs for it there
- And its status and monitoring in portfolio B do not change

| status | user |
| --- | --- |
| Approved | a portfolio user |
| Awaiting Results | a portfolio user |
| Approved | the org admin |

**Scenario Outline: Remove from portfolio does not show**
- Given a merchant \<membership\>
- When a portfolio user opens the merchant page in portfolio A
- Then Remove from portfolio does not show

| membership |
| --- |
| in portfolio A only |
| in portfolio A and removed from portfolio B |

**Rule: 1.3 After removal**

**Scenario: A removed merchant does not show**
- Given a merchant removed from portfolio A and still in portfolio B
- When a user opens portfolio A, or opens the merchant page in portfolio B
- Then portfolio A does not list the merchant on any tab or in any total
- And portfolio B does not show that the merchant was removed from portfolio A

**Scenario: Add a removed merchant back**
- Given a merchant removed from portfolio A
- When a user adds it to portfolio A with Add to portfolio and chooses Monitoring
- Then it is Awaiting Results in portfolio A until its Monitoring scan results arrive, then To Review
- And its scans from before the removal show in portfolio A

**Part 2: Monitoring in a portfolio**

**Rule: 2.1 Turn on monitoring after approval**

**Scenario Outline: Answer the monitoring question after approval**
- Given a merchant with monitoring off in portfolios A and B, where portfolio A has monitoring services enabled
- When a user in portfolio A selects Approved, and then selects \<answer\> when Atlas asks "Turn on monitoring for [merchant name]?"
- Then it is Approved in portfolio A, and monitoring is \<monitoring\> there
- And the merchant page shows \<page\>
- And monitoring stays off in portfolio B

| answer | monitoring | page |
| --- | --- | --- |
| Turn On Monitoring | on | the Monitoring On label |
| Not now | off | the Turn On Monitoring link button next to the Monitoring Off label |

**Scenario Outline: No monitoring question after approval**
- Given a merchant Under Review in portfolio A with \<setup\>
- When a user in portfolio A selects Approved
- Then it is Approved in portfolio A, monitoring stays \<monitoring\> there, and Atlas does not ask about monitoring

| setup | monitoring |
| --- | --- |
| monitoring on | on |
| monitoring off, where portfolio A has no monitoring services enabled | off |

**Rule: 2.2 Turn On Monitoring link button**

**Scenario Outline: Turn On Monitoring link button on the merchant page**
- Given a merchant \<status\> in portfolio A with monitoring \<monitoring\>
- When a user opens the merchant page in portfolio A
- Then the Turn On Monitoring link button \<link\>

| status | monitoring | link |
| --- | --- | --- |
| Awaiting Results | off | shows, and the status list is disabled |
| Under Review | off | shows next to the Monitoring Off label |
| Under Review | on | does not show |
| Rejected | off | does not show |
| Terminated | off | does not show |

**Scenario: Turn on monitoring from the link**
- Given a To Review merchant with monitoring off in portfolio A, where portfolio A has monitoring services enabled
- When the user selects the Turn On Monitoring link, and then the Turn On Monitoring button in the confirmation dialog
- Then monitoring is on in portfolio A
- And the merchant stays To Review

**Scenario: Turn On Monitoring link button without monitoring services enabled**
- Given a To Review merchant with monitoring off in portfolio A, where no monitoring services are enabled
- When the user selects Turn On Monitoring on the merchant page in portfolio A
- Then Atlas shows that portfolio A has no monitoring services enabled, with a Close button
- And monitoring stays off for this merchant in portfolio A

**Rule: 2.3 Next scheduled scan**

**Scenario Outline: Next scan date**
- Given a merchant with monitoring \<monitoring\> in portfolio A
- When a user opens the merchant page in portfolio A
- Then it shows \<dates\>

| monitoring | dates |
| --- | --- |
| on | the next scheduled scan date for each service in portfolio A |
| off | no next scheduled scan date |

**Rule: 2.4 Turn Off Monitoring**

**Scenario Outline: Turn Off Monitoring in the three-dot menu**
- Given a merchant \<status\> in portfolio A with monitoring \<monitoring\>
- When a user opens the three-dot menu on the merchant page in portfolio A
- Then the menu \<menu\>

| status | monitoring | menu |
| --- | --- | --- |
| Approved | on | shows Turn Off Monitoring, and Manage merchant does not show it |
| Awaiting Results | on | does not show Turn Off Monitoring, and monitoring stays on |
| Approved | off | does not show Turn Off Monitoring |

**Scenario: Turn Off Monitoring after the first scan results**
- Given a merchant Awaiting Results in portfolio A with monitoring on
- When its Onboarding scan or Monitoring scan results arrive
- Then it is To Review, and the three-dot menu shows Turn Off Monitoring

**Scenario: Turn off and turn on monitoring**
- Given an Approved merchant with monitoring on in portfolio A and two earlier scans
- When a user selects Turn Off Monitoring
- Then the confirmation dialog names the merchant and portfolio A, and states that MMSP protection from Mastercard assessments does not apply while monitoring is off
- And when the user selects Go back, monitoring stays on in portfolio A
- And when the user selects Turn Off Monitoring again, and then the Turn Off Monitoring button in the confirmation dialog, monitoring is off for this merchant in portfolio A, the two earlier scans and their results still show, and scheduled scans stop for this merchant there
- And the merchant stays Approved, and the merchant page shows the Monitoring Off label and the Turn On Monitoring link button
- And when the user selects the Turn On Monitoring link, and then the Turn On Monitoring button in the confirmation dialog, monitoring is on in portfolio A, and the next scan date for each service is the next date in portfolio A's schedule for that service

**Part 3: Status change indication for the org admin**

**Rule: 3.1 Status change indication**

**Scenario Outline: Org admin sees a status change**
- Given a merchant in portfolios A and B
- When a user in portfolio A changes its status to \<status\>
- Then the org admin sees an indication on the merchant that it was \<status\> in portfolio A
- And a portfolio user sees no indication

| status |
| --- |
| Approved |
| Rejected |
| Terminated |

**Scenario: No indication for other statuses**
- Given a merchant To Review in portfolio A
- When a user in portfolio A selects Under Review
- Then the org admin sees no indication on the merchant

**Scenario: Indication stays after the org admin opens the merchant**
- Given the org admin sees an indication that a merchant was Rejected in portfolio A
- When the org admin opens the merchant page and then returns to the merchant list
- Then the indication still shows on the merchant

**Scenario: Indication disappears after 7 days**
- Given a merchant whose status changed to Rejected in portfolio A
- When 7 days pass after the status change
- Then the org admin no longer sees the indication on the merchant

**Scenario: Second status change within 7 days**
- Given a merchant whose status changed to Rejected in portfolio A
- When its status changes to Approved in portfolio B 2 days later
- Then the indication shows both changes: Rejected in portfolio A and Approved in portfolio B
- And the indication disappears 7 days after the change in portfolio B

**Rule: 3.2 Merchant Activity Log**

**Scenario Outline: Merchant Activity Log entries**
- Given \<setup\>
- When \<action\>
- Then the Merchant Activity Log records \<entries\>, each with the portfolio, the user, and the date and time

| setup | action | entries |
| --- | --- | --- |
| a merchant added to portfolio A by user X | user Y removes it from portfolio A | the addition and the removal |
| an Approved merchant with monitoring on in portfolio A | a user turns off monitoring and then turns it on | a Monitoring turned off entry and a Monitoring turned on entry |

**Scenario: API add, scan, and remove**
- Given an existing merchant in portfolio A and a caller with access to A and B
- When the caller adds it to B, requests an eligible ad-hoc scan in B, reads its results, and removes it from B through the API
- Then the API does not return the merchant for B
- And the caller cannot request a scan in B until the merchant is added again

**Scenario: API add to a portfolio that already has the merchant**
- Given a merchant in portfolio A
- When a caller adds it to A through the API
- Then the API refuses the request

**Scenario: Add an existing merchant to a second portfolio**
- Given a merchant in portfolio A and a portfolio B with the ONBOARDING product
- When a caller posts only `clientMerchantKey` of that merchant to B's onboarding endpoint
- Then the API returns 201 with merchantStatus AWAITING_RESULTS for B
- And the merchant's status in A does not change

**Scenario: Add a new merchant without a legal name**
- Given a `clientMerchantKey` that no merchant in the organization has
- When a caller posts it without `legalName`
- Then the API returns 400 with code INVALID_REQUEST and no merchant is created

**Scenario: Monitoring add to a portfolio without monitoring services**
- Given a portfolio B with the ONBOARDING product and no monitoring services enabled
- When a caller posts an existing merchant to B's monitoring endpoint
- Then the API returns 201 with `scanType` ONBOARDING
- And the Onboarding scan runs at once

**Scenario: Add back a removed merchant**
- Given a merchant removed from portfolio B, with an earlier scan there that completed with no new risk finding
- When a caller adds it to B
- Then its earlier scans in B are returned
- And its status follows 1.1.7 of the Merchant Status per Portfolio mini PRD

**Scenario: Eligible portfolios**
- Given a merchant in portfolio A and removed from portfolio B, and a caller with access to A, B, and C
- When the caller lists portfolios and lists merchants with the merchant's `clientMerchantKey`
- Then the merchants response has an item for A only
- And B and C are the portfolios it can be added to

**Scenario: Remove the last portfolio**
- Given a merchant in portfolio A only
- When a caller removes it from A
- Then the API returns 409 with code LAST_PORTFOLIO

**Scenario: Turn monitoring on for a Rejected merchant**
- Given a merchant REJECTED in portfolio A
- When a caller sends monitoringStatus ACTIVE in A
- Then the API returns 409 with code MERCHANT_REJECTED_OR_TERMINATED

**Scenario: Next scheduled scan**
- Given a merchant with monitoring ACTIVE in portfolio A with CC and MCC enabled
- When a caller reads the merchant
- Then the merchant item for A has `nextScheduledScan` with one date for CC and one for MCC

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Recorded data**
- The user who added each merchant to Monitoring.
- For each addition to a portfolio and removal from a portfolio: the portfolio, the user, and the date and time.
- For each time monitoring is turned off or on: the portfolio, the user, and the date and time.

<br>

## Open Questions / Assumptions

- When does turning monitoring on or off take effect? Step 2.1 says scheduled scans begin on the portfolio's schedule. The Terms Alignment notifications say the change takes effect with next month's monitoring cycle. Owner: @adi.geva@g2risksolutions.com
- Decide the success measure and its baseline for this mini PRD. Owner: @doron.muravnik@g2risksolutions.com
- Check with Core whether the platform can show the next scheduled scan date for each service of each merchant.
- Design the Add to portfolio list. Owner: Dana.
- Design the status change indication. Owner: Dana.
- Is there a business need to implement both Deactivate merchant and Turn Off Monitoring in Atlas? Both lead to the same result for the client: the merchant is no longer monitored and its history is saved. If there is no distinct client need for each, implement only one. Waiting for Sarah or Mary.
- Check with Franz and CompOps whether a merchant can have different MIDs in different portfolios, and whether users of one portfolio may see MIDs from another.
- Can Atlas return the next scheduled scan date per service through the API?
- Can Atlas return `nextScheduledScan` per service? Owner: Core.
- For an existing merchant, does the request ignore profile fields (assumed), or refuse a request that sends them?
