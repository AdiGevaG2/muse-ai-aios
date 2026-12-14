# Existing Merchant Management - Manage a Merchant Across Portfolios - Mini PRD

**Team:** Rocket

**TL;DR:**
Clients keep one record per merchant and handle it in as many portfolios as they need. Users add a merchant to more portfolios, or remove it from one when it is in more than one, without changing it in its other portfolios. A removed merchant stays in that portfolio as read only, labeled "Removed from portfolio". In each portfolio, users choose whether the merchant is monitored and see the next scan date for each service. The prompt at approval and the Turn On Monitoring button next to the Monitoring Off label promote monitoring, as part of our product-led growth (PLG) approach.

<br>

## Definitions

- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be in several portfolios, and has its own status and monitoring in each. Its legal name and URLs are the same in every portfolio.<br>
- **Scan results arrive**: a scan's results arrive when the client can see them on the merchant page.<br>

## Problem and Goal

**Problem:** Users choose a portfolio when they add a merchant, and the merchant stays in that portfolio. They cannot add it to another portfolio or remove it from one. A merchant is monitored as soon as it is added, and users cannot see when its next scan runs.

<br>

**Goal:** A merchant can be in several portfolios, with its own monitoring in each, and users see when its next scan runs.

<br>

**Why we need it:** Clients split their merchant base by risk appetite, jurisdiction, vertical, or product line, and the same merchant can fit several portfolios. They need one record per merchant, so they do not create duplicates or repeat the work in each portfolio. Each portfolio monitors and judges the merchant by its own rules, so the merchant needs its own status and monitoring in each. Monitoring is a paid service, and the prompt at approval and the Turn On Monitoring button let clients turn it on from inside the product, without a salesperson. This is product-led growth (PLG), and it is how we want Atlas to grow.

<br>

**Value for the client:** Clients work with one record per merchant across portfolios and control its monitoring in each.

<br>

## Key Requirements

1. Users add a merchant to more portfolios and send it to Onboarding, Monitoring, or both in each.
2. Users remove a merchant from a portfolio when it is in more than one, and its other portfolios do not change.
3. Users turn monitoring on or off for a merchant separately in each portfolio.
4. The merchant page shows the next scan date for each service while monitoring is on.

<br>

## Prototype

@Dana Fridman, once the prototype is done, attach it here.

Sandbox prototype for monitoring: download it, then open it in Chrome: [merchant-decisions-sandbox.html](../prototype/merchant-decisions-sandbox.html)

<br>

## Feature Behavior

### Prerequisites

- The merchant is in one or more of the client's portfolios.
- Parts 1 and 2: the user, a portfolio user or the org admin, has permission for the portfolio. Users see only the portfolios they have access to. Each action applies to one portfolio.
- Adding a merchant to a portfolio depends on the Adding Merchant Wizard offering Onboarding, Monitoring, or both.

### Requirements

- Part 1, Manage a merchant across portfolios: adding a merchant to more portfolios, and removing it from one.
- Part 2, Monitoring in a portfolio: turning monitoring on, the next scan date, and turning off monitoring.
- Part 3, Merchant Activity Log: the entries for Parts 1 and 2.
- Part 4, API: the same merchant, membership, and monitoring workflows through the Atlas API.

Merchant status is in the Merchant Status per Portfolio mini PRD. Ad-hoc scans and the merchant page tabs are in the Ad-hoc Scans and Merchant Page Tabs mini PRD.

#### Part 1: Manage a merchant across portfolios

**1.1 Add to portfolio**
1. On the merchant page, the user opens the three-dot menu, selects Manage in portfolios, and selects Add to another portfolio.

   <img src="../prototype/screenshots/across-02-menu-manage.png" alt="Manage in portfolios: Add to another portfolio and Remove from portfolio" width="412">

   > @Dana Fridman **Screenshot to fix:** Remove "Next scheduled scans" from the three-dot menu. The next scan dates show only when the user hovers over the next scan date in the header (2.3.1).

2. Atlas lists the portfolios the user has access to that the merchant is not in, including portfolios it was removed from, marked "Removed from this portfolio earlier". Inactive portfolios are listed, marked "Cannot be used - inactive", and cannot be selected. Each portfolio shows its services. Each Monitoring service shows its scan frequency, and Onboarding services show as one-time. The user selects one portfolio. No portfolio is selected when the list opens.

   <img src="../prototype/screenshots/across-03-add-open.png" alt="Add to another portfolio: the list, nothing selected" width="480">

   <img src="../prototype/screenshots/across-09-add-removed-from.png" alt="A portfolio the merchant was removed from" width="480">

   > @Dana Fridman **Screenshot to fix:** Portfolio C shows its Onboarding services greyed out with "disabled at account level". That state does not exist. Show them like the other portfolios.

3. The user selects Onboarding, Monitoring, or both for the selected portfolio. The buttons are Add to portfolio and Go back. Add to portfolio is unavailable until a portfolio is selected and Onboarding, Monitoring, or both are selected. The card shows no service counts, on Onboarding, Monitoring, or the link to see all services.

   <img src="../prototype/screenshots/across-04-add-selected.png" alt="A portfolio selected: choose Onboarding, Monitoring, or both" width="480">

4. The user selects Add to portfolio.
5. With Onboarding only, the Onboarding scan runs at once with that portfolio's Onboarding services. The merchant is Awaiting Results in the selected portfolio until the scan results arrive, then To Review. See the Merchant Status per Portfolio mini PRD, 1.1.

   <img src="../prototype/screenshots/across-05-add-onboarding.png" alt="Onboarding selected: its services" width="480">

6. With Monitoring, alone or with Onboarding:
   - With Monitoring only, monitoring turns on there and the first scan runs in that portfolio's next scan cycle. The merchant is Awaiting Results in the selected portfolio until the Monitoring scan results arrive, then To Review. See the Merchant Status per Portfolio mini PRD, 1.1.
   - With both, the Onboarding scan runs at once and monitoring turns on there. The merchant is Awaiting Results in the selected portfolio until the Onboarding scan results arrive, then To Review. Scheduled scans run on that portfolio's schedule.

   <img src="../prototype/screenshots/across-06-add-both.png" alt="Onboarding and Monitoring selected: services and scan frequency" width="480">

   > @Dana Fridman **Screenshot to fix:** Remove the service counts from the card: "6 services" and "7 services" under Onboarding and Monitoring, and the number in "View all 11 services" and "View all 12 services".

7. Its status and monitoring in its other portfolios do not change. Atlas confirms with "[Merchant name] was added to [portfolio name] for [Onboarding, Monitoring, or Onboarding and Monitoring]. Its status and monitoring in its other portfolios do not change."

   <img src="../prototype/screenshots/across-11-add-done.png" alt="Notification after Add to portfolio" width="442">

8. If the user selects Go back, or closes the list with X or Escape, nothing changes.
9. When the selected portfolio has no monitoring services enabled, Monitoring cannot be selected for it, alone or with Onboarding, and the merchant goes to Onboarding there. Atlas shows "[Portfolio name] has no enabled Monitoring services, so [merchant name] goes to Onboarding." When the selected portfolio has no Onboarding services enabled, Onboarding cannot be selected for it, and the merchant goes to Monitoring there. Atlas shows "[Portfolio name] has no enabled Onboarding services, so [merchant name] goes to Monitoring."

   <img src="../prototype/screenshots/across-07-add-no-monitoring.png" alt="A portfolio without monitoring services" width="480">

   <img src="../prototype/screenshots/across-08-add-monitoring-only.png" alt="A portfolio without Onboarding services" width="480">

10. Add to another portfolio does not show when the merchant is in every portfolio the user has access to.
11. Uploading a merchant to a portfolio:
   - A merchant already in the portfolio cannot be uploaded to it again. Atlas blocks the upload and the portfolio is unchanged.
   - The exception: when monitoring is off for the merchant in the portfolio and the upload chooses Monitoring, the upload turns monitoring on there. The status does not change, as with the Turn On Monitoring link in 2.2.
   - When the merchant is Rejected or Terminated there, Atlas blocks the upload and monitoring stays off.
   - A merchant in another portfolio of the organization can be uploaded to this one, and the upload adds it.
   - A merchant removed from the portfolio can be uploaded to it, and the upload adds it back. Its status there is set as in 1.1.
   - The upload flow decides whether it goes to Onboarding, Monitoring, or both there.
12. Scans, the URLs Graph finds connected to the merchant, findings, decisions, snoozes, ignores, disputes, and comments belong to one portfolio. None of them carry over to the selected portfolio. The merchant starts there with its own scans, except in a portfolio it was removed from. See 1.3.4. The merchant's own URLs are shared across portfolios. See 1.4.
13. A merchant can have no URL when it was added to a portfolio with the Website Identification service enabled. Such a merchant can be added only to portfolios with Website Identification enabled. When the user selects a portfolio without it, Atlas shows "[Portfolio name] does not have Website Identification enabled. Add at least one URL to [merchant name] to add it to this portfolio.", and the Add to portfolio button is unavailable.

   <img src="../prototype/screenshots/across-10-add-no-url.png" alt="A merchant with no URL and a portfolio without Website Identification" width="480">

14. If adding the merchant fails, Atlas shows "Adding [merchant name] to [portfolio name] failed. Try again." and nothing changes.

   > @Dana Fridman **Screen to add:** adding the merchant to a portfolio fails: "Adding [merchant name] to [portfolio name] failed. Try again."
15. Website Identification is per merchant. Adding the merchant to another portfolio does not run it again, and removing it from a portfolio does not change it.
16. The merchant's assignee and its analyst review are per portfolio. Neither is copied to the selected portfolio.

**1.2 Remove from portfolio**
1. Remove from portfolio shows on the merchant page, under Manage in portfolios in the three-dot menu, and on the row when the merchant is in more than one portfolio. A portfolio the merchant was removed from does not count. It shows in every status, including Awaiting Results. It counts every portfolio the merchant is in, including portfolios the user has no access to, and Atlas does not show the names of those portfolios.

   > @Dana Fridman **Screen to add:** in the portfolio's merchants list, Remove from portfolio in the row's actions. It shows when the merchant is in more than one portfolio.
2. A user selects Remove from portfolio.
3. Atlas asks to confirm and shows the buttons Remove from portfolio and Go back. The confirmation names the current portfolio: "Remove [merchant name] from [portfolio name]? Monitoring and billing stop in this portfolio only, and all actions on this merchant are turned off. You can re-add it later." The user, including the org admin, removes the merchant from that portfolio only.

   <img src="../prototype/screenshots/across-12-remove-confirm.png" alt="Remove from portfolio confirmation" width="458">

4. The user selects Remove from portfolio.
5. The merchant is removed from the current portfolio. See 1.3.
6. Its status and monitoring in every other portfolio do not change.
7. If the user selects Go back, nothing changes.
8. If removing the merchant fails, Atlas shows "Removing [merchant name] from [portfolio name] failed. Try again." and nothing changes.

   > @Dana Fridman **Screen to add:** removing the merchant from a portfolio fails: "Removing [merchant name] from [portfolio name] failed. Try again."
9. A Remove row in a bulk upload turns off monitoring for the merchant in that portfolio, as today. It does not remove the merchant from the portfolio. Removing a merchant from a portfolio is done in the UI or the API.
10. Removing a merchant is not a status change and is separate from Terminated. Terminated is a status, in the Merchant Status per Portfolio mini PRD. A merchant can be Terminated and also removed from the portfolio.

**1.3 After removal**
1. The merchant stays in the portfolio it was removed from, labeled "Removed from portfolio". It is read only there:
   - It shows in that portfolio's merchants list with the label "Removed from portfolio".
   - Users see its merchant page, and cannot change its status or monitoring, act on its findings, request a scan, or add a comment.
   - The merchant page shows the notice "Actions on this merchant are turned off" with "Removed from this portfolio by [user name] on [date]. Monitoring and billing are stopped in this portfolio only. Re-add it to turn actions and monitoring back on." When monitoring was off at removal, the notice ends "Re-add it to turn actions back on."
   - In the three-dot menu, View Logs, Re-add to portfolio, and Add to another portfolio stay available, and every other item is unavailable.
   - The Comments tab shows the past comments. When there are none, it shows "No comments yet" and "Comments can't be added to this merchant."

   > @Dana Fridman **Screen to add:** the portfolio's merchants list, with a merchant that was removed from the portfolio labeled "Removed from portfolio".

   <img src="../prototype/screenshots/across-14-removed-page.png" alt="A removed merchant: notice and read-only page" width="700">

   <img src="../prototype/screenshots/across-35-removed-page-monitoring-off.png" alt="A removed merchant whose monitoring was off at removal: notice" width="700">

   <img src="../prototype/screenshots/across-15-removed-menu.png" alt="A removed merchant: three-dot menu" width="412">

   <img src="../prototype/screenshots/across-16-removed-menu-manage.png" alt="A removed merchant: Manage in portfolios" width="412">

   > @Dana Fridman **Screenshot to fix:** On a removed merchant, "Next scheduled scans" and "Turn Off Monitoring" are hidden. Show them greyed out, like "Merchant info". Only View Logs, Re-add to portfolio and Add to another portfolio stay active.

   <img src="../prototype/screenshots/across-18-removed-comments.png" alt="A removed merchant: Comments tab" width="700">

   <img src="../prototype/screenshots/across-19-removed-logs.png" alt="A removed merchant: Merchant Activity Log" width="480">

2. If monitoring was on there, it turns off. No scheduled scan runs for it there. Billing for the merchant stops in that portfolio, and billing in its other portfolios does not change.
3. Other portfolios do not show that the merchant was removed from this portfolio.
4. The merchant's scans in the portfolio are saved, with their findings, decisions, ignores, disputes, and comments, and show on the read-only merchant page there. When the merchant is added back to that portfolio, users can act on them again. A dispute that was open at removal stays open, and Client Success keeps working it. The read-only merchant page shows the dispute and its status, and users cannot edit or change either.

   <img src="../prototype/screenshots/across-17-removed-evidence.png" alt="A removed merchant: evidence, read-only" width="700">

5. When the merchant is removed from a portfolio, its snoozes there are removed, and snooze is unavailable while it is removed. A scan whose results arrive after the merchant was removed is saved with its scans in that portfolio, and shows when the merchant is added back.
6. To work with it there again, a user selects Re-add to Portfolio on the merchant page, or Re-add to portfolio under Manage in portfolios in the three-dot menu. Atlas asks to confirm and shows the buttons Re-add and Go back, with this message:

   > **Re-add [merchant name] to this portfolio?**
   > Actions on this merchant are turned back on. Monitoring turns back on in this portfolio, and future scans are billed. It returns to the merchants list with its Review Status.

   <img src="../prototype/screenshots/across-20-readd-confirm.png" alt="Re-add confirmation" width="458">

   <img src="../prototype/screenshots/across-36-readd-confirm-monitoring-off.png" alt="Re-add confirmation when monitoring was off at removal" width="458">

   When monitoring was off for the merchant in that portfolio at removal, the message leaves out "Monitoring turns back on in this portfolio, and future scans are billed."

   When the user selects Re-add, actions on the merchant are on again there. If monitoring was on at removal, it turns back on there and future scans there are billed. If monitoring was off at removal, including for a Rejected or Terminated merchant, it stays off. The merchant returns to the merchants list with the status it had before the removal. When the user selects Go back, nothing changes. From another portfolio, a user can add it back with Add to another portfolio. Its status there is then set as in 1.1.
7. Re-add when the portfolio changed during removal:
   - If the merchant was removed while Awaiting Results and its scan results arrived during removal, Re-add brings it back as To Review.
   - While the portfolio is inactive, Re-add to Portfolio and Re-add to portfolio are unavailable.
   - If the portfolio no longer has monitoring services enabled, Re-add turns actions back on and monitoring stays off. The Re-add message leaves out "Monitoring turns back on in this portfolio, and future scans are billed."

   > @Dana Fridman **Screen to add:** the merchant page of a removed merchant when its portfolio is inactive, with the Re-add to Portfolio button and the Re-add to portfolio menu item greyed out. When the portfolio has no monitoring services enabled, the Re-add dialog is the same as when monitoring was off at removal.
8. A new finding from a scan saved after removal does not change the merchant's status there, and no user is notified. A removed merchant does not count in that portfolio's dashboards or exports.
9. A scan running at removal, including an ad-hoc scan, finishes, is billed, and is saved as in 1.3.5.

**1.4 Shared URLs**
1. A merchant's URLs are the same in every portfolio it is in.
2. When a user adds or deletes a URL for the merchant in one portfolio, the change applies in every portfolio the merchant is in. The next scans in each portfolio use the new list of URLs. This includes portfolios the user has no access to.

**1.5 Existing merchants at launch**
1. Every existing merchant stays in its one portfolio. Nothing changes for it until a user adds it to another portfolio.
2. A merchant whose monitoring is paused today shows the Monitoring Off label and the Turn On Monitoring link button. See 2.2.
3. Existing Merchant Activity Log entries show the new terms in the Terms Alignment section.
4. A business loaded today as two merchants in two portfolios stays two merchants. Atlas does not merge them.

**1.6 Changes at the same time**
1. When two users change the same merchant in the same portfolio at the same time, the first change saved applies. The second user sees "This merchant changed. Refresh and try again." and the second change is not saved.

   > @Dana Fridman **Screen to add:** another user changed the merchant while this user was working on it: "This merchant changed. Refresh and try again."

#### Part 2: Monitoring in a portfolio

**2.1 Turn on monitoring after approval**

After a user approves a merchant with monitoring off in the current portfolio, Atlas prompts the user to turn on monitoring for this merchant if the portfolio has monitoring services enabled. When the merchant changes from Rejected or Terminated to Approved, this prompt does not show. The prompt in the Merchant Status per Portfolio mini PRD, 1.6, shows instead.
1. If the current portfolio has monitoring services enabled, Atlas shows:
   - Heading: "Turn on monitoring for [merchant name]?"
   - Message: "[Merchant name] is Approved. Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review."
   - The buttons Turn On Monitoring and Not now.

   <img src="../prototype/screenshots/across-25-after-approval.png" alt="Turn on monitoring after approval" width="480">

2. If the user selects Turn On Monitoring, monitoring turns on for this merchant in the current portfolio, and scheduled scans begin on the portfolio's schedule. The merchant page shows the Monitoring On label, and its row shows "Monitored". The merchant stays Approved.
3. If the user selects Not now, or closes the question with X or Escape, the merchant stays Approved in the current portfolio. Monitoring stays off for this merchant there, and the merchant page shows the Turn On Monitoring link button.
4. If the current portfolio has no monitoring services enabled, Atlas completes the approval without prompting to turn on monitoring. Monitoring stays off for this merchant in the current portfolio.

**2.2 Turn On Monitoring link button**
1. The merchant page shows a Turn On Monitoring link button next to the Monitoring Off label when monitoring is off for this merchant in the current portfolio and the status is Awaiting Results, To Review, Under Review, or Approved.

   <img src="../prototype/screenshots/across-21-monitoring-off-page.png" alt="Monitoring Off with the Turn On Monitoring link button" width="700">

2. The link does not show when monitoring is on for this merchant in the current portfolio or when the status is Rejected or Terminated.
3. When the current portfolio has monitoring services enabled, the link opens the dialog in 2.1 with this message: "Monitoring scans this merchant on a schedule. When a scan finds a new risk finding, the merchant's status changes to To Review." For a merchant whose monitoring in the current portfolio was turned off before, the message adds "Turning on monitoring will resume the billing for the re-scan of this merchant." If the current portfolio has no monitoring services enabled, Atlas shows "[Portfolio name] does not have monitoring services enabled." with a Close button.

   <img src="../prototype/screenshots/across-22-turn-on-dialog.png" alt="Turn On Monitoring dialog" width="480">

   <img src="../prototype/screenshots/across-23-turn-on-dialog-billing.png" alt="Turn On Monitoring after it was turned off: billing sentence" width="480">

   <img src="../prototype/screenshots/across-24-turn-on-no-services.png" alt="Turn On Monitoring in a portfolio without monitoring services" width="480">

   <img src="../prototype/screenshots/across-28-turn-on-done.png" alt="Notification after turning monitoring on" width="442">

**2.3 Next scheduled scan**
1. When monitoring is on for this merchant in the current portfolio, the merchant page shows the date of the next scheduled scan for each service there.

   <img src="../prototype/screenshots/across-29-next-scan.png" alt="Next scan date per service in the tooltip" width="700">

2. When monitoring is off for this merchant in the current portfolio, the merchant page shows no next scan date.
3. While the merchant is Awaiting Results with Monitoring in the current portfolio, the merchant page shows the date of the next scheduled scan. While that scan runs, it shows the label "Scan is running" until the results arrive. This includes a merchant added back to a portfolio it was removed from.

   <img src="../prototype/screenshots/across-30-scan-running.png" alt="Awaiting Results with Monitoring: Scan is running" width="700">

**2.4 Turn Off Monitoring**
1. The three-dot menu on the merchant page has Turn Off Monitoring. It moves there from Manage merchant, and Manage merchant no longer shows it.

   <img src="../prototype/screenshots/across-01-menu.png" alt="Merchant three-dot menu" width="412">

2. When a user selects Turn Off Monitoring, Atlas asks to confirm and shows the buttons Turn Off Monitoring and Go back. The dialog shows this message:

   > **Turn off monitoring?**
   > Atlas will stop scheduled scans for {merchant} in {portfolio}. While monitoring is off, G2RS does not monitor this merchant as your Merchant Monitoring Service Provider (MMSP), so MMSP protection from Mastercard assessments does not apply to this merchant.

   When the user selects Go back, nothing changes. When the user confirms, monitoring turns off for this merchant in the current portfolio: the Monitoring Off label shows at once, and the next scheduled scan for this merchant there does not run. Earlier scans and their results stay on the merchant page. Scheduled scans for this merchant in the current portfolio restart when the user turns monitoring back on.

   <img src="../prototype/screenshots/across-26-turn-off-confirm.png" alt="Turn Off Monitoring confirmation" width="458">

3. The merchant page shows the Monitoring Off label and the Turn On Monitoring link button. The user turns monitoring on with that link. See 2.2. After monitoring is turned on again, the next scan for each service is the next date in the portfolio's schedule for that service.

   <img src="../prototype/screenshots/across-27-turn-off-done.png" alt="After turning off: notification and Monitoring Off tooltip" width="700">

4. Turn Off Monitoring does not show when monitoring is off for the merchant in the current portfolio.
5. While the merchant is Awaiting Results, Turn Off Monitoring is hidden. See the Merchant Status per Portfolio mini PRD, 1.1.4.

   <img src="../prototype/screenshots/across-31-awaiting-menu.png" alt="Awaiting Results: no Turn Off Monitoring in the menu" width="412">

#### Part 3: Merchant Activity Log

**3.1 Entries**

This section applies to Parts 1 and 2.
1. Each addition to a portfolio, removal from a portfolio, turning monitoring off, and turning monitoring on is its own entry: the portfolio, the action, the user, and the date and time. The removal entry adds "Monitoring and billing stopped in this portfolio".

   <img src="../prototype/screenshots/across-34-logs-monitoring.png" alt="Merchant Activity Log: monitoring turned off and on" width="480">

2. Entries are listed newest first, and no user can edit or delete an entry. See the Merchant Status per Portfolio mini PRD, 1.8.
3. The Merchant Activity Log is per portfolio. Each portfolio shows only its own entries.
4. Re-add (1.3.6) is an addition to the portfolio and gets its own entry. When removal turns monitoring off, or Re-add turns it back on, the removal or addition entry is the only entry: no separate Monitoring turned off or Monitoring turned on entry is added.

#### Part 4: API

An authorized caller can read a merchant, manage its portfolios, and manage monitoring through the Atlas API. The API follows the same permissions and business rules as Parts 1 and 2. Every request applies to one portfolio, for any caller, including the org admin. Part 3 is not in the API.

Each API below states what the request must contain and what the response must contain. In each field table, "Exists" means the field is in the current Atlas API specification, and "New requirement" means this feature adds it. When an API refuses a request, nothing changes, and the response gives the reason code in the table.

Endpoint paths, field names, and whether the scan type and turning monitoring on or off go in the path or the request body follow the current Atlas API and REST conventions. Engineering sets them. This part states the behavior and the reason codes.

**4.1 Common to all requests**
1. Authentication: OAuth 2.0 client credentials (Today). A caller sees and changes only the portfolios its credentials have access to. A caller without the required scope is refused (Today).
2. Identifiers: `merchantId` and `portfolioId` are UUIDs. `clientMerchantKey` is the client's own merchant key. It is unique within the organization and cannot be changed.
3. Errors use the problem format (Today): `title`, `status`, `detail`, `instance`. Today only the add-merchant conflict also returns `code`. This feature adds `code`, the reason code, to the refusals below.
4. The merchant status values and Set merchant status are in the Merchant Status per Portfolio mini PRD, Part 3.

**4.2 Get a merchant: fields added by this part**

The request and the base response are in the Merchant Status per Portfolio mini PRD, 3.1. This part adds four New fields to the response. `riskLevel` and `scanProgress` give the merchant's risk level and scan state in each portfolio, since both differ by portfolio. Get a merchant also returns the merchant for a portfolio it was removed from, with `removedFromPortfolio` true.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| riskLevel | New requirement | Yes | The merchant's risk level in this portfolio, never one level across portfolios: CRITICAL, HIGH, MEDIUM, LOW, NO_RISK. |
| scanProgress | New requirement | Yes | NOT_STARTED, RUNNING, COMPLETED |
| nextScheduledScan | New requirement | Only when `monitoringStatus` is ACTIVE | A list with one entry per service: `service` (CC, MCC, GRAPH) and `scheduledAt` (date and time, ISO-8601 UTC) |
| removedFromPortfolio | New requirement | Yes | true when the merchant was removed from this portfolio, otherwise false. A removed merchant is read only in this portfolio. |

**4.3 Get portfolios**

Request: `GET /api/v1/portfolios`, `GET /api/v1/portfolios/{portfolioId}`, and `GET /api/v1/portfolios/{portfolioId}/cadences`. The request has no fields beyond `portfolioId` where it is in the path.

| Response field | Exists or new | Always returned | Values |
| --- | --- | --- | --- |
| portfolioId, name, description, enabled | Exists | Yes | UUID, text, text, true or false |
| products | Exists | Yes | A list. Each entry has `productType` (ONBOARDING, MONITORING), `ccEnabled`, `mccEnabled`, `graphEnabled` (true or false), and `cadences`. |
| cadences | Exists | Yes, in each product | A list. Each entry has `service` (CC, MCC, GRAPH), `frequency` (DAILY, WEEKLY, MONTHLY, CUSTOM), `dayOfWeek` (WEEKLY only), `dayOfMonth` (MONTHLY only), `hour` (0 to 23, UTC), `minute` (0 to 59). |

The response covers the service settings the Add to another portfolio list shows in 1.1. The portfolios a merchant can be added to are the caller's portfolios that Get a merchant does not return for its `clientMerchantKey`, and the portfolios it returns with `removedFromPortfolio` true, as in 1.1.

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
| merchantStatus | New requirement | AWAITING_RESULTS |
| scanType | New requirement | ONBOARDING, MONITORING |

Rules:
1. The merchant is AWAITING_RESULTS in the portfolio until its first scan results arrive there, then TO_REVIEW. This includes a merchant added back to a portfolio it was removed from.
2. A request sends the merchant to Onboarding, Monitoring, or both, with the outcomes in 1.1.5, 1.1.6, and 1.1.9. Engineering sets how a request asks for both. `scanType` is ONBOARDING whenever the Onboarding scan runs.
3. A merchant removed from the portfolio comes back with its earlier scans in that portfolio, as in 1.3.4 and 1.3.5. The API has no Re-add: adding a removed merchant back through the API sets its status as in 1.1, not the status it had before the removal.

| Refused when | Reason code |
| --- | --- |
| A mandatory field is missing, or a value is not valid | INVALID_REQUEST |
| The caller has no access to the portfolio | FORBIDDEN |
| The merchant is already in this portfolio and was not removed from it. The response carries `existingMerchantId`, as today. | MERCHANT_ALREADY_EXISTS (Today) |
| The onboarding request is for a portfolio without the ONBOARDING product | PRODUCT_NOT_ENABLED |
| A store of a new merchant cannot be added. Nothing is saved. | STORE_REJECTED |
| The merchant has no URL and the portfolio does not have Website Identification enabled | URL_REQUIRED |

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

Response when the merchant is removed: no content. Get a merchant then returns the merchant for this portfolio with `removedFromPortfolio` true.

Rules:
1. Monitoring and billing stop in this portfolio, and the merchant's snoozes there are removed. Its scans there are saved. See 1.3.
2. The merchant's status and monitoring in its other portfolios do not change.
3. The org admin email is not sent.

| Refused when | Reason code |
| --- | --- |
| The caller has no access to the portfolio | FORBIDDEN |
| The merchant is not in this portfolio, or was removed from it | MERCHANT_NOT_IN_PORTFOLIO |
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
| The merchant is not in this portfolio or was removed from it, or the caller has no access | MERCHANT_NOT_IN_PORTFOLIO, FORBIDDEN |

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
| Notification after turning monitoring off | Stopping monitoring will take effect starting with next month's monitoring cycle. | Turning off monitoring takes effect from the next scheduled scan. From then, MMSP protection from Mastercard assessments does not apply to this merchant. |
| Notification after turning monitoring on | Resuming monitoring will take effect starting with next month's monitoring cycle. | Turning on monitoring takes effect from the next scheduled scan. |
| Confirmation dialog text | Resuming monitoring will resume the billing for the re-scan of this merchant. | Turning on monitoring will resume the billing for the re-scan of this merchant. |
| Tooltip on the Monitoring Off label | Monitoring stopped effectively with the {date} monitoring cycle. | Monitoring is turned off from {date}. |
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

The Monitoring On and Monitoring Off labels do not change. In the tooltip on the Monitoring Off label, {date} is the date of the first scheduled scan that does not run.

   <img src="../prototype/screenshots/across-32-webid-card-off.png" alt="Website Identification card: monitoring off" width="700">

   <img src="../prototype/screenshots/across-33-webid-card-on.png" alt="Website Identification card: monitoring on" width="700">

   > @Dana Fridman **Screenshot to fix:** Hide the "Prototype only" dropdowns on the Website Identification card and the cut-off "Prototype only: WebID" label next to the menu.

<br>

## Acceptance Criteria

**Part 1: Manage a merchant across portfolios**

**Rule: 1.1 Add to portfolio**

**Scenario Outline: Add a merchant to another portfolio**
- Given a merchant Approved and monitored in portfolio A
- When a user selects Add to another portfolio on the merchant page, selects portfolio B, chooses \<scan type\>, and selects Add to portfolio
- Then it is Awaiting Results in portfolio B until its \<scan type\> scan results arrive, then To Review
- And \<start\> in portfolio B
- And its status and monitoring in portfolio A do not change

| scan type | start |
| --- | --- |
| Monitoring | monitoring is on |
| Onboarding | the Onboarding scan starts at once |

**Scenario: Add to both Onboarding and Monitoring**
- Given a merchant in portfolio A, and portfolio B with monitoring services enabled
- When a user adds it to portfolio B with Add to another portfolio and selects both Onboarding and Monitoring
- Then the Onboarding scan runs at once in portfolio B, and monitoring is on there
- And it is Awaiting Results in portfolio B until the Onboarding scan results arrive, then To Review

**Scenario: Portfolio without monitoring services enabled**
- Given portfolio B has no monitoring services enabled
- When a user adds a merchant to portfolio B with Add to another portfolio
- Then Monitoring is unavailable for portfolio B
- And the merchant is Awaiting Results in portfolio B and its Onboarding scan runs at once

**Scenario: Portfolio without Onboarding services enabled**
- Given portfolio B has no Onboarding services enabled
- When a user selects portfolio B in the Add to another portfolio list
- Then Onboarding is unavailable for portfolio B
- And Atlas shows that portfolio B has no enabled Onboarding services, so the merchant goes to Monitoring

**Scenario: Add to another portfolio list**
- Given a merchant in portfolio A and removed from portfolio C, and a user with access to portfolios A, B, C, and inactive portfolio D
- When the user selects Add to another portfolio under Manage in portfolios in the three-dot menu on the merchant page
- Then Atlas lists portfolios B, C, and D, each with its services and each service's scan frequency, and no portfolio is selected
- And portfolio C is marked "Removed from this portfolio earlier"
- And portfolio D is marked "Cannot be used - inactive" and cannot be selected
- And the Add to portfolio button is unavailable until the user selects a portfolio and Onboarding, Monitoring, or both

**Scenario: Merchant in every accessible portfolio**
- Given a merchant in portfolios A and B, and a user with access to portfolios A and B only
- When the user opens the three-dot menu on the merchant page
- Then Add to another portfolio does not show

**Scenario: Nothing carries over from another portfolio**
- Given a merchant in portfolio A with a scan, a decision on a finding, a snooze, an ignore, a dispute, and a comment
- When a user adds it to portfolio B
- Then portfolio B shows no scans, findings, decisions, snoozes, ignores, disputes, or comments from portfolio A
- And the merchant's scans, findings, and actions in portfolio A do not change

**Scenario: Merchant without a URL**
- Given a merchant with no URL, and portfolio B without Website Identification enabled
- When a user selects portfolio B in the Add to another portfolio list
- Then Atlas shows that portfolio B does not have Website Identification enabled and that the merchant needs at least one URL
- And the Add to portfolio button is unavailable

**Scenario Outline: Upload a merchant to a portfolio**
- Given a merchant \<membership\>
- When a user uploads it to portfolio A
- Then \<result\>

| membership | result |
| --- | --- |
| in portfolio A with monitoring on | Atlas blocks the upload, and the merchant's status and monitoring in portfolio A do not change |
| in portfolio A with monitoring off, and the upload chooses Onboarding | Atlas blocks the upload, and the merchant's status and monitoring in portfolio A do not change |
| in portfolio A with monitoring off, and the upload chooses Monitoring | the upload turns monitoring on in portfolio A, and the status does not change |
| Rejected or Terminated in portfolio A, and the upload chooses Monitoring | Atlas blocks the upload, and monitoring stays off |
| removed from portfolio A | the upload adds the merchant back to portfolio A, and the upload flow decides whether it goes to Onboarding or Monitoring there |
| in portfolio B and not in portfolio A | the upload adds the merchant to portfolio A, and its status and monitoring in portfolio B do not change |

**Rule: 1.2 Remove from portfolio**

**Scenario Outline: Remove a merchant from one portfolio**
- Given a merchant \<status\> in portfolios A and B, with monitoring on in both, and \<user\> with permission for portfolio A
- When the user selects Remove from portfolio in portfolio A
- Then the confirmation names portfolio A only
- And after the user confirms, the merchant is labeled "Removed from portfolio" and read only in portfolio A, monitoring and billing stop there, and no scheduled scan runs for it there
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

**Scenario: A removed merchant is read only**
- Given a merchant removed from portfolio A and still in portfolio B
- When a user opens the merchant in portfolio A, or opens the merchant page in portfolio B
- Then portfolio A shows the merchant labeled "Removed from portfolio", and users cannot change its status or monitoring, act on its findings, request a scan, or add a comment there
- And portfolio A shows the notice that actions on this merchant are turned off
- And in portfolio A, View Logs, Re-add to portfolio, and Add to another portfolio are the only available items in the three-dot menu
- And portfolio B does not show that the merchant was removed from portfolio A

**Scenario: Re-add a removed merchant**
- Given a merchant Approved with monitoring on in portfolio A, then removed from portfolio A
- When a user selects Re-add to Portfolio on the merchant page in portfolio A and selects Re-add
- Then actions on the merchant are on again in portfolio A, monitoring is on there, and it is Approved there
- And the Merchant Activity Log in portfolio A records the re-add as one entry
- And its scans, findings, decisions, ignores, disputes, and comments from before the removal show in portfolio A

**Scenario: Re-add a merchant whose monitoring was off**
- Given a merchant Rejected with monitoring off in portfolio A, then removed from portfolio A
- When a user selects Re-add to Portfolio on the merchant page in portfolio A and selects Re-add
- Then actions on the merchant are on again in portfolio A, monitoring stays off there, and it is Rejected there
- And the Re-add message does not say that monitoring turns back on

**Scenario: Add a removed merchant back from another portfolio**
- Given a merchant removed from portfolio A and still in portfolio B
- When a user adds it to portfolio A with Add to another portfolio from portfolio B and chooses Monitoring
- Then it is Awaiting Results in portfolio A until its Monitoring scan results arrive, then To Review
- And its scans, findings, decisions, ignores, disputes, and comments from before the removal show in portfolio A
- And it has no snoozes in portfolio A

**Rule: 1.4 Shared URLs**

**Scenario: A URL change applies in every portfolio**
- Given a merchant in portfolios A and B
- When a user adds a URL to the merchant in portfolio A
- Then the merchant shows the new URL in portfolio B
- And the next scan in portfolio B includes the new URL

**Rule: Failures, uploads, launch, and changes at the same time**

**Scenario Outline: Add or remove fails**
- Given a merchant in portfolios A and B
- When a user \<action\> and the request fails
- Then Atlas shows "\<message\>"
- And the merchant's portfolios, status, and monitoring do not change

| action | message |
| --- | --- |
| adds it to portfolio C | Adding [merchant name] to portfolio C failed. Try again. |
| removes it from portfolio A | Removing [merchant name] from portfolio A failed. Try again. |

**Scenario: Bulk upload Remove row**
- Given a merchant in portfolio A with monitoring on
- When a bulk upload to portfolio A has a Remove row for the merchant
- Then monitoring is off for the merchant in portfolio A
- And the merchant is still in portfolio A and is not labeled "Removed from portfolio"

**Scenario Outline: Re-add after the portfolio changed**
- Given a merchant removed from portfolio A, and \<change\>
- When a user opens the merchant page in portfolio A
- Then \<result\>

| change | result |
| --- | --- |
| it was removed while Awaiting Results and its scan results arrived during removal | after Re-add it is To Review in portfolio A |
| portfolio A is inactive | Re-add to Portfolio is unavailable |
| portfolio A no longer has monitoring services enabled | after Re-add, actions are on and monitoring is off in portfolio A |

**Scenario: New finding on a removed merchant**
- Given an Approved merchant removed from portfolio A
- When a scan saved after removal has a new finding
- Then the merchant is still Approved in portfolio A, and no user is notified
- And portfolio A's dashboards and exports do not count the merchant

**Scenario: Merchant paused before launch**
- Given a merchant whose monitoring was paused before launch
- When a user opens the merchant page
- Then it shows the Monitoring Off label and the Turn On Monitoring link button

**Scenario: Two users change the same merchant**
- Given two users with the same merchant page open in portfolio A
- When the first user removes the merchant from portfolio A and the second user then turns off monitoring
- Then the merchant is removed from portfolio A
- And the second user sees "This merchant changed. Refresh and try again." and monitoring is not changed by the second user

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
| Under Review | off | shows next to the Monitoring Off label |
| Under Review | on | does not show |
| Rejected | off | does not show |
| Terminated | off | does not show |

**Scenario: Turn on monitoring from the link**
- Given a To Review merchant with monitoring off in portfolio A, where portfolio A has monitoring services enabled
- When the user selects the Turn On Monitoring link, and then the Turn On Monitoring button in the confirmation dialog
- Then monitoring is on in portfolio A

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

**Scenario: Scan is running while Awaiting Results**
- Given a merchant Awaiting Results with Monitoring in portfolio A, and its first Monitoring scan running
- When a user opens the merchant page in portfolio A
- Then it shows the label "Scan is running"
- And when the scan results arrive, the label no longer shows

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

**Scenario: Turn off and turn on monitoring**
- Given an Approved merchant with monitoring on in portfolio A and two earlier scans
- When a user selects Turn Off Monitoring
- Then the confirmation dialog names the merchant and portfolio A, and states that MMSP protection from Mastercard assessments does not apply while monitoring is off
- And when the user selects Go back, monitoring stays on in portfolio A
- And when the user selects Turn Off Monitoring again, and then the Turn Off Monitoring button in the confirmation dialog, monitoring is off for this merchant in portfolio A, the two earlier scans and their results still show, and scheduled scans stop for this merchant there
- And the merchant page shows the Monitoring Off label and the Turn On Monitoring link button
- And when the user selects the Turn On Monitoring link, and then the Turn On Monitoring button in the confirmation dialog, monitoring is on in portfolio A, and the next scan date for each service is the next date in portfolio A's schedule for that service

**Part 3: Merchant Activity Log**

**Rule: 3.1 Entries**

**Scenario Outline: Merchant Activity Log entries**
- Given \<setup\>
- When \<action\>
- Then the Merchant Activity Log records \<entries\>, each with the portfolio, the user, and the date and time

| setup | action | entries |
| --- | --- | --- |
| a merchant added to portfolio A by user X | user Y removes it from portfolio A | the addition and the removal |
| an Approved merchant with monitoring on in portfolio A | a user turns off monitoring and then turns it on | a Monitoring turned off entry and a Monitoring turned on entry |

**Part 4: API**

**Scenario: API add, scan, and remove**
- Given an existing merchant in portfolio A and a caller with access to A and B
- When the caller adds it to B, requests an eligible ad-hoc scan in B (see the Ad-hoc Scans and Merchant Page Tabs mini PRD), reads its results, and removes it from B through the API
- Then the API returns the merchant for B with `removedFromPortfolio` true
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
- Given a merchant removed from portfolio B, with an earlier scan there
- When a caller adds it to B
- Then its earlier scans in B are returned
- And the API returns 201 with merchantStatus AWAITING_RESULTS for B

**Scenario: Eligible portfolios**
- Given a merchant in portfolio A and removed from portfolio B, and a caller with access to A, B, and C
- When the caller lists portfolios and lists merchants with the merchant's `clientMerchantKey`
- Then the merchants response has an item for A, and an item for B with `removedFromPortfolio` true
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

- Decide the success measure and its baseline for this mini PRD. Owner: @doron.muravnik@g2risksolutions.com
- Check with Core whether Atlas can show the next scheduled scan date for each service of each merchant, on the merchant page and through the API (`nextScheduledScan`). Owner: Core.
- Design the Add to another portfolio list. Owner: Dana.
- Is there a business need to implement both Deactivate merchant and Turn Off Monitoring in Atlas? Both lead to the same result for the client: the merchant is no longer monitored and its history is saved. If there is no distinct client need for each, implement only one. Waiting for Sarah or Mary.
- Check with Franz and CompOps whether a merchant can have different MIDs in different portfolios, and whether users of one portfolio may see MIDs from another.
- The Merchant Status per Portfolio mini PRD differs from this mini PRD on three points: the status of a merchant added back to a portfolio (its 1.1.7), the Merchant Activity Log and history API covering every portfolio (its 1.8 and 3.3), and the API not returning a removed merchant (its 3.1). Owner: @adi.geva@g2risksolutions.com
- For an existing merchant, does the request ignore profile fields (assumed), or refuse a request that sends them?
