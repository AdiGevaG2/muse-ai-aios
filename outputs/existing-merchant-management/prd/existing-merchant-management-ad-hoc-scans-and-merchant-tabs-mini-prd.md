# Existing Merchant Management - Ad-hoc Scans and Merchant Page Tabs - Mini PRD

**TL;DR:**
Risk analysts, risk managers, and the org admin trigger an ad-hoc scan for a merchant and choose its services. The scan starts at once. Results show in the Ad-hoc Scans tab of the merchant page. The merchant page has an Onboarding tab, a Monitoring tab, and an Ad-hoc Scans tab, one per scan type.

<br>

## Definitions

- **Merchant**: a business in the client's organization. A merchant can be in several portfolios.
- **Onboarding**: a one-time scan that runs when a merchant is added to a portfolio and sent to Onboarding.
- **Monitoring**: a merchant has monitoring on or off in each portfolio. When monitoring is on, the merchant is scanned in that portfolio on the portfolio's schedule.
- **Ad-hoc scan**: a scan a user triggers outside the schedule, for the services the user selects. It starts at once, with no approval.

<br>

## Problem and Goal

Risk analysts, risk managers, and the org admin cannot trigger an ad-hoc scan for a merchant, and ask support to scan it.

Goal: Risk analysts, risk managers, and the org admin trigger an ad-hoc scan for a merchant and see its results in the Ad-hoc Scans tab, apart from the Onboarding and Monitoring results.

**Why we need it:** Clients need to check a merchant when they choose, without support. This includes a merchant they rejected or terminated, which they check again before deciding to work with it.

**Value for the client:** Risk analysts, risk managers, and the org admin scan a merchant on demand, in any status except Awaiting Results.
<br>

## Key Requirements

1. Risk analysts, risk managers, and the org admin trigger an ad-hoc scan for the services they select, except while the merchant is Awaiting Results. The scan starts at once.
2. A service with a scan running is marked "Scan in progress" and cannot be selected for another scan.
3. Risk analysts, risk managers, and the org admin can trigger an ad-hoc scan for Rejected and Terminated merchants.
4. There is no quota for ad-hoc scans.
5. The merchant page has three tabs: Onboarding shows Onboarding scans, Monitoring shows Monitoring scans, and Ad-hoc Scans shows ad-hoc scans. Ad-hoc Scans replaces the Underwriting tab. Results from the Underwriting tab show in the Ad-hoc Scans tab, below the latest scan, with their dates.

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

Merchant status, including what a scan does to the status, is in the Merchant Status per Portfolio mini PRD. Monitoring is in the Manage a Merchant Across Portfolios mini PRD, Part 2.

#### Part 1: Ad-hoc scans

**1.1 Trigger an ad-hoc scan**

A user can trigger an ad-hoc scan for a merchant in any status except Awaiting Results, with monitoring on or off in the current portfolio. There is no quota.
1. On the merchant page, the user selects **New Scan**. The button is unavailable while the merchant is Awaiting Results in the current portfolio. For users other than a risk analyst, risk manager, or org admin, the button is unavailable.
2. Atlas shows the heading "Ad-hoc scan for [merchant name]" and a list of services. The list shows every service enabled in the current portfolio, in Onboarding or in Monitoring, each listed once. No service is selected when the list opens.

   <img src="../prototype/screenshots/04-rescan-services.png" alt="1.1 Service selection for a scan" width="560">

   Screenshot for service layout. The labels are specified above and below.

3. The user selects one or more services. The **Scan** button is unavailable until at least one service is selected. The buttons are **Scan** and **Go Back**.
4. The user selects **Scan**. The scan starts at once.
5. When the scan is complete, the results show in the **Ad-hoc Scans** tab.
6. The status stays as it is while the scan runs. When the results arrive, the status follows the rules for a later scan in the Merchant Status per Portfolio mini PRD. Monitoring does not change.
7. While an Onboarding scan or an ad-hoc scan is running for a service, the service list marks it "Scan in progress", and the user cannot select it. The user can select the other services. When the scan for that service is complete, the user can select it again.
8. If the user selects Go Back, or closes the list with X or Escape, no scan starts.
9. If a scheduled scan is running for the merchant, Atlas does not start the scan and shows "A scan is already running for this merchant."
10. If no service is enabled in the current portfolio, Atlas shows the heading "Ad-hoc scan for [merchant name]" and, in place of the list, the message "No services are enabled in [portfolio name]. To enable services, go to Settings." The only button is Close.

#### Part 2: Merchant page tabs

**2.1 Merchant page tabs**
1. The merchant page has three tabs: **Onboarding**, **Monitoring**, and **Ad-hoc Scans**.
2. The **Onboarding** tab shows the merchant's Onboarding scans in the current portfolio and their results.
3. The **Monitoring** tab shows the merchant's Monitoring scans in the current portfolio and their results.
4. The **Ad-hoc Scans** tab shows every ad-hoc scan for the merchant in the current portfolio and its results. It replaces the Underwriting tab.
5. In the **Ad-hoc Scans** tab, the latest scan shows first. Older scans, ad-hoc or from the Underwriting tab, show below it with their dates.

<br>

## Acceptance Criteria

**Part 1: Ad-hoc scans**

**Scenario: Trigger an ad-hoc scan**
- Given a merchant that is Approved in portfolio A, with no scan running, where portfolio A has two services in Onboarding and one other service in Monitoring
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas lists the three services, with none selected, and the **Scan** button is unavailable
- And when the user selects two services and then selects **Scan**, the scan starts and the two services are marked "Scan in progress"
- And the merchant stays Approved in portfolio A while the scan runs
- And when the scan is complete, the "Scan in progress" mark no longer shows, and the scan and its results show in the merchant page's **Ad-hoc Scans** tab

**Scenario: Scan in progress for a service**
- Given a merchant in portfolio A with an ad-hoc scan running for service 1, and no scan running for service 2
- When a user selects **New Scan** on the merchant page
- Then service 1 is marked "Scan in progress", and the user cannot select it
- And the user can select service 2 and trigger an ad-hoc scan for it
- And when the scan for service 1 is complete, the user can select service 1 again

**Scenario: Onboarding scan in progress for a service**
- Given a merchant in portfolio A with an Onboarding scan running for service 1, and no scan running for service 2
- When a user selects **New Scan** on the merchant page
- Then service 1 is marked "Scan in progress", and the user cannot select it
- And the user can select service 2 and trigger an ad-hoc scan for it

**Scenario: Every service has a scan in progress**
- Given a merchant in portfolio A with an ad-hoc scan running for every service enabled in portfolio A
- When a user selects **New Scan** on the merchant page
- Then every service is marked "Scan in progress", and the **Scan** button is unavailable

**Scenario: Go back from the service list**
- Given a merchant that is Approved in portfolio A, with no scan running
- When a user selects **New Scan** on the merchant page, selects a service, and then selects **Go Back**
- Then no scan starts

**Scenario: Close the service list with X or Escape**
- Given a merchant that is Approved in portfolio A, with no scan running
- When a user selects **New Scan** on the merchant page, selects a service, and then closes the list with X or Escape
- Then no scan starts

**Scenario: Status after an ad-hoc scan**
- Given a merchant that is Approved in portfolio A
- When an ad-hoc scan for the merchant finds a new risk finding
- Then the merchant's status in portfolio A changes to To Review
- And when an ad-hoc scan finds no new risk finding, the merchant stays Approved

**Scenario: Trigger an ad-hoc scan in every status except Awaiting Results**
- Given merchants in portfolio A that are To Review, Under Review, Approved, Rejected, and Terminated, with no scan running
- When a user opens each merchant's page in portfolio A
- Then the user can trigger an ad-hoc scan for each merchant

**Scenario: Trigger an ad-hoc scan for a Rejected merchant**
- Given a merchant Rejected in portfolio A, with monitoring off and no scan running
- When a user in portfolio A triggers an ad-hoc scan for the merchant
- Then the scan runs, and its results show in the **Ad-hoc Scans** tab
- And the merchant stays Rejected with monitoring off until a user changes the status

**Scenario: New Scan is unavailable while Awaiting Results**
- Given a merchant that is Awaiting Results in portfolio A
- When a user opens the merchant page in portfolio A
- Then the **New Scan** button is unavailable

**Scenario: New Scan is unavailable for other roles**
- Given a user with access to portfolio A who is not a risk analyst, risk manager, or org admin
- When the user opens a merchant page in portfolio A
- Then the **New Scan** button is unavailable

**Scenario: Trigger an ad-hoc scan with no services enabled**
- Given portfolio A has no services enabled
- When a user in portfolio A selects **New Scan** on the merchant page
- Then Atlas shows "No services are enabled in A. To enable services, go to Settings." with no service list, and the only button is Close

**Scenario: Scan blocked during a scheduled scan**
- Given a merchant with a scheduled scan running
- When a user selects **New Scan** on the merchant page
- Then no ad-hoc scan starts
- And Atlas shows "A scan is already running for this merchant."

**Part 2: Merchant page tabs**

**Scenario: Merchant page tabs**
- Given a merchant in portfolio A with an Onboarding scan, a Monitoring scan, and an ad-hoc scan
- When a user opens the merchant page in portfolio A
- Then the page shows the tabs Onboarding, Monitoring, and Ad-hoc Scans, and no Underwriting tab
- And the Onboarding tab shows the Onboarding scan and its results, and not the other two scans
- And the Monitoring tab shows the Monitoring scan and its results, and not the other two scans
- And the Ad-hoc Scans tab shows the ad-hoc scan and its results, and not the other two scans

**Scenario: Older results in the Ad-hoc Scans tab**
- Given a merchant in portfolio A with results from the Underwriting tab, an older ad-hoc scan, and a new ad-hoc scan
- When a user opens the **Ad-hoc Scans** tab in portfolio A
- Then the new ad-hoc scan shows first
- And the older ad-hoc scan and the Underwriting tab results show below it, each with its date

**Scenario: Tabs show scans of the current portfolio only**
- Given a merchant with an ad-hoc scan in portfolio A and an ad-hoc scan in portfolio B
- When a user opens the merchant page in portfolio A
- Then the Ad-hoc Scans tab shows the scan from portfolio A and not the scan from portfolio B

<br>

## Data

Owner: @doron.muravnik@g2risksolutions.com

**Baseline**
- Number of support requests to scan a merchant: TBD. Source: support tickets.

**Success measure**
- Decrease support requests to scan a merchant: target TBD, owner BI.
- Decrease the number of users who open **New Scan** and close the service list without triggering a scan: target TBD, owner BI.

**Recorded data**
- For each ad-hoc scan: the merchant, the portfolio, the user, the services selected, and the date.
- Each time a user opens **New Scan**: the merchant, the portfolio, the user, the date, and whether the user triggered a scan or closed the list without one.

<br>

## Open Questions / Assumptions

- Can Atlas tell that a scan is running for a specific merchant and service, for scheduled, Onboarding, and ad-hoc scans? If not, how much work is it to add? What happens today if a second scan starts for the same merchant and service while one is running? Requirement 2, steps 1.1.7 and 1.1.9, and their scenarios depend on the answer. Owner: dev team.
