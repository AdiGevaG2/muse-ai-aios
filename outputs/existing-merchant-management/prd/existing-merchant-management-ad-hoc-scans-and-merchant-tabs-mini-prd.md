# Existing Merchant Management - Ad-hoc Scans and Merchant Page Tabs - Mini PRD

**TL;DR:**
Risk analysts, risk managers, and the org admin can scan a merchant at any time outside the monitoring schedule, with monitoring on or off, except while the merchant is Awaiting Results. They choose the services, the scan starts at once, and the results show in the Ad-hoc Scans tab. The merchant page now has three tabs, Onboarding, Monitoring, and Ad-hoc Scans, so users know which scan a result came from. Both ad-hoc scans and the tabs are part of our product-led growth (PLG) approach.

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

1. Risk analysts, risk managers, and the org admin trigger an ad-hoc scan for the services they select, with monitoring on or off, except while the merchant is Awaiting Results.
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

#### Part 1: Ad-hoc scans

**1.1 Trigger an ad-hoc scan**

A user can trigger an ad-hoc scan for a merchant in any status except Awaiting Results, with monitoring on or off in the current portfolio. There is no quota.
1. On the merchant page, the user selects **New Scan**. The button is unavailable while the merchant is Awaiting Results in the current portfolio. For users other than a risk analyst, risk manager, or org admin, the button is unavailable.

   <img src="../prototype/screenshots/adhoc-10-approved.png" alt="1.1 Approved: New Scan available" width="700">

   <img src="../prototype/screenshots/adhoc-14-unavailable-awaiting.png" alt="1.1 New Scan unavailable while Awaiting Results" width="700">
2. Atlas shows the heading "Ad-hoc scan for [merchant name]" and a list of services. The list shows every service enabled in the current portfolio, in Onboarding or in Monitoring, each listed once. No service is selected when the list opens.

   <img src="../prototype/screenshots/04-rescan-services.png" alt="1.1 Service selection for a scan" width="560">

   Screenshot for service layout. The labels are specified above and below.

3. The user selects one or more services. The **Scan** button is unavailable until at least one service is selected. The buttons are **Scan** and **Go Back**.
4. The user selects **Scan**. The scan starts at once. For a service the merchant lacks the required data for, the scan does not run, and the service shows "Scan didn't finish on this URL" in the **Ad-hoc Scans** tab.

   <img src="../prototype/screenshots/adhoc-03-scan-running.png" alt="1.1 Scan running, merchant status unchanged" width="700">

   <img src="../prototype/screenshots/adhoc-07-failed-service.png" alt="1.1 A service that did not run" width="700">
5. When the scan is complete, the results show in the **Ad-hoc Scans** tab.

   <img src="../prototype/screenshots/adhoc-05-tab-results.png" alt="1.1 Ad-hoc Scans tab with the finished scan" width="700">
6. The status stays as it is while the scan runs. When the results arrive, the status follows the rules for a later scan in the Merchant Status per Portfolio mini PRD. Monitoring does not change.

   <img src="../prototype/screenshots/adhoc-13-status-after-scan.png" alt="1.1 Approved merchant moved to To Review after a scan with a new risk finding" width="700">
7. While a scan is running for a service, the service list marks it "Scan in progress".

   <img src="../prototype/screenshots/adhoc-06-in-progress.png" alt="1.1 Services marked Scan in progress" width="560">
8. If the user selects Go Back, or closes the list with X or Escape, no scan starts.
9. If no service is enabled in the current portfolio, Atlas shows the heading "Ad-hoc scan for [merchant name]" and, in place of the list, the message "No services are enabled in [portfolio name]. To enable services, go to Settings." The only button is Close.

   <img src="../prototype/screenshots/adhoc-16-no-services.png" alt="1.1 No services enabled" width="560">

#### Part 2: Merchant page tabs

**2.1 Merchant page tabs**
1. The merchant page has three tabs: **Onboarding**, **Monitoring**, and **Ad-hoc Scans**.
2. The **Onboarding** tab shows the merchant's Onboarding scans in the current portfolio and their results.

   <img src="../prototype/screenshots/adhoc-17-tab-onboarding.png" alt="2.1 Onboarding tab" width="700">
3. The **Monitoring** tab shows the merchant's Monitoring scans in the current portfolio and their results.

   <img src="../prototype/screenshots/adhoc-18-tab-monitoring.png" alt="2.1 Monitoring tab" width="700">
4. The **Ad-hoc Scans** tab shows every ad-hoc scan for the merchant in the current portfolio and its results.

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
11. When a Monitoring scan finds the same finding as an Onboarding scan, the Onboarding decision carries over to the finding in the **Monitoring** tab once that scan completes.
12. Findings from Onboarding scans and from Monitoring scans both count toward the merchant's risk.
13. The merchant page opens on the **Onboarding** tab when the merchant has no Monitoring scan, and on the **Monitoring** tab when it has Monitoring scans.

   <img src="../prototype/screenshots/adhoc-19-default-onboarding.png" alt="2.1 Opens on Onboarding when there is no Monitoring scan" width="700">

   <img src="../prototype/screenshots/adhoc-20-default-monitoring.png" alt="2.1 Opens on Monitoring when there is a Monitoring scan" width="700">

<br>

## Acceptance Criteria

**Part 1: Ad-hoc scans**

**Rule: 1.1 Trigger an ad-hoc scan**

**Scenario: Trigger an ad-hoc scan**
- Given a merchant that is Approved in portfolio A, with no scan running, where portfolio A has two services in Onboarding and one other service in Monitoring
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas lists the three services, with none selected, and the **Scan** button is unavailable
- And when the user selects two services and then selects **Scan**, the scan starts and the two services are marked "Scan in progress"
- And the merchant stays Approved in portfolio A while the scan runs
- And when the scan is complete, the "Scan in progress" mark no longer shows, and the scan and its results show in the merchant page's **Ad-hoc Scans** tab

**Scenario: Scan in progress for a service**
- Given a merchant in portfolio A with an ad-hoc scan running for service 1
- When a user selects **New Scan** on the merchant page
- Then service 1 is marked "Scan in progress"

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
| a user with access to portfolio A who is not a risk analyst, risk manager, or org admin |

**Scenario: Trigger an ad-hoc scan with no services enabled**
- Given portfolio A has no services enabled
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas shows "No services are enabled in A. To enable services, go to Settings." with no service list, and the only button is Close

**Part 2: Merchant page tabs**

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

**Scenario: No finding actions in any tab for a Terminated merchant**
- Given a merchant Terminated in portfolio A, with a finding in each of the **Onboarding**, **Monitoring**, and **Ad-hoc Scans** tabs
- When a user opens each tab in portfolio A
- Then the user cannot set a decision, add a comment, snooze, or dispute any of the findings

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

**Scenario: Onboarding decision carries over to Monitoring**
- Given an Onboarding finding with the decision Approved in portfolio A
- When a Monitoring scan finds the same finding and completes
- Then the finding in the **Monitoring** tab shows the decision Approved
- And before that scan completes, the **Monitoring** tab does not show the finding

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

- Atlas matches findings by finding ID, and the finding ID includes the product (sort key `S#{storeId}#PRD#{productId}#EVH#{evidenceHash}#CAT#{categoryId}`). Onboarding and Monitoring are different products in the portfolio, so the same evidence gets a different finding ID in each, and the Onboarding decision never carries over. Can Atlas match the Onboarding finding to the Monitoring finding on store, evidence URL, and category, without the product? How much work is it? Step 2.1.11 and the scenario "Onboarding decision carries over to Monitoring" depend on the answer. Owner: dev team.
- The prototype's merchant page has no Merchant Details tab. Where does the Merchant Details tab sit next to the Onboarding, Monitoring, and Ad-hoc Scans tabs, and what does it show? Owner: @dana.fridman@g2risksolutions.com.
- What does the **Monitoring** tab's empty state show before the first Monitoring scan completes? Step 2.1.9 depends on the answer. Owner: @dana.fridman@g2risksolutions.com.
