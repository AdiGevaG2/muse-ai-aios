# Existing Merchant Management - 0. Overview

**TL;DR:**
The terms, statuses, and actions per state that the four Existing Merchant Management mini PRDs share.

<br>

Existing Merchant Management is split into four mini PRDs, one for each user journey. This overview holds what every journey uses: the terms, the statuses, and what a user can do with a merchant in each state. Read it first. The requirements are in the journey PRDs.

<br>

## The Journeys

| # | Journey | Who | Starts when | Ends when |
| --- | --- | --- | --- | --- |
| 1 | Decide on and Monitor a Merchant | Risk analyst, risk manager | The merchant is in a portfolio, sent to Onboarding or Monitoring | The merchant is Rejected or Terminated in that portfolio |
| 3 | Manage a Merchant Across Portfolios | Risk analyst, risk manager | Another portfolio needs the merchant, or a portfolio no longer needs it | The merchant is added to or removed from the portfolio |
| 4 | Act Across the Organization as Org Admin | Org admin | The org admin needs to act on a merchant in several portfolios | The change applies in each selected portfolio |

<br>

## The Flow in One Portfolio

```
Added to portfolio
   -> Awaiting Results                   Journey 1. Atlas sets it until the first scan results arrive.
   -> To Review                          Journey 1
   -> Under Review                       Journey 1
   -> Approved            or  Rejected   Journey 1. A user can change Rejected after confirming.
   -> Monitoring on                      Journey 1
   -> New risk finding -> To Review      Journey 1. The analyst reviews the merchant again.
   -> Terminated                         Journey 1. A user can change Terminated after confirming.
```

Monitoring can also start before approval: when the merchant is added and sent to Monitoring, or with the Turn On Monitoring link. See Journeys 1 and 2.

At any point, a user can add the merchant to another portfolio or remove it from this one. See Journey 3. The org admin can do each of these in several portfolios at once. See Journey 4.

<br>

## Definitions

- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be associated with one or more portfolios. A merchant removed from a portfolio is not associated with it. Its details, such as legal name and URL, are the same in every portfolio. Its status and monitoring are set separately in each portfolio.
- **Portfolio**: a group of the client's merchants. A client can have several portfolios.
- **Portfolio user**: a user with access to one or more of the organization's portfolios. They see and act only in those portfolios.
- **Risk analyst** and **Risk manager**: roles a portfolio user can have. Both can change a merchant's status in the portfolios they have access to.
- **Org admin**: a user with access to every portfolio in the organization.
- **Merchant status**: the merchant's status in one portfolio. The statuses are Awaiting Results, To Review, Under Review, Approved, Rejected, and Terminated.
- **Awaiting Results**: a system status. Atlas sets it when a merchant is added to a portfolio, and keeps it until the first scan results arrive there. Users cannot select it, and cannot change the status while the merchant is Awaiting Results.
- **New risk finding**: a finding at Low, Medium, High, or Critical risk that a scan of the merchant in one portfolio finds. It belongs to that scan and to that portfolio, including a finding that an earlier scan also found. The risk level decides this, not the severity.
- **Monitoring**: recurring scans of a merchant in one portfolio, run on the portfolio's schedule for each service.
- **Service**: a G2 service the merchant is registered for, such as Content Compliance. Each service runs its own scans.
- **Onboarding**: a G2 service that runs a one-time scan when a merchant is added to a portfolio. When adding a merchant to a portfolio, the user sends it to Onboarding or to Monitoring. The two include different services.
- **Onboarding scan**: the one-time scan Onboarding runs with the portfolio's Onboarding services when a merchant is sent to Onboarding.
- **Scheduled scan**: a scan Monitoring runs for one service on the portfolio's schedule.
- **Manual scan**: a scan a user starts with Scan now, outside the schedule.
- **Inactive merchant**: a merchant the org admin deactivated. It stays visible, grayed out and read-only, in every portfolio it was associated with. No user can change it. See Journey 4.
- **Removed from portfolio**: the state of a merchant after a user removes it from a portfolio. The merchant is no longer associated with that portfolio, but it stays listed there, marked as removed. Its last status, findings, and Activity Log stay visible there and cannot be changed. Monitoring is off, no scheduled scans run, and users cannot start a manual scan or change its status there. The Activity Log records the removal with the portfolio, the user, and the date. See Journey 3.

<br>

## Merchant Status

Each status applies to one portfolio. Changing it in one portfolio does not change the merchant's status or monitoring in its other portfolios. The exception is the org admin changing it across the organization. See Journey 4.

| Status | Current behavior in Atlas | Proposed behavior | Change |
| --- | --- | --- | --- |
| Awaiting Results | Does not exist. | Atlas sets it when the merchant is added to the portfolio, by Onboarding or Monitoring. It stays until the first scan results arrive in the portfolio. With Onboarding, the scan runs at once. With Monitoring, it runs in the portfolio's next scan cycle. Only Atlas sets it. The status list is disabled, and users cannot select it from another status. | New system status. |
| To Review | Default when the merchant has no status in the portfolio. A scan with a risk-increasing finding sets it. | Atlas sets it when the first scan results arrive in the portfolio, with or without findings, and when an Onboarding scan, scheduled scan, or manual scan in the portfolio finds a new risk finding. Users can select it at any time. | New logic: the first scan results set it, and the risk level of a new finding decides. |
| Under Review | Named In Process. | A user selects it to show others in the portfolio that someone is reviewing the merchant. Users can select it at any time. | Renamed from In Process. |
| Approved | A user selects it. | A user approved the merchant in this portfolio. If monitoring is off there, Atlas asks whether to add the merchant to monitoring. | New logic: approval asks about monitoring. |
| Rejected | Does not exist. | A user rejected a merchant that was never Approved in this portfolio. Monitoring turns off there. A user can change the status after confirming. Monitoring stays off. | New status. |
| Terminated | A user selects it. Reactivate returns the merchant to To Review. | A user terminated a merchant that was Approved before in this portfolio. Monitoring turns off there. A user can change the status after confirming. Monitoring stays off. | New logic: available only after Approved, and monitoring turns off. Changing the status after a confirmation replaces Reactivate. Monitoring stays off. |

Current behavior sources: Atlas status code, read in this feature's current-state reverse engineering, and the Confluence page "HLD: Reopen Merchant Review on New Risk-Increasing Finding", RT-1657.

**Who can change a status**
- Risk analysts, risk managers, and the org admin can change a status.
- No user can change the status while the merchant is Awaiting Results.
- Risk analysts and risk managers change it in one portfolio at a time.
- The org admin can also change it in one selected portfolio, or in every portfolio the merchant is associated with. See Journey 4.

<br>

## What a User Can Do in Each State

The state is the merchant's state in the current portfolio.

| State | Status list shows | Turn On Monitoring link | Manual scan | Remove from portfolio | Scheduled scans |
| --- | --- | --- | --- | --- | --- |
| Awaiting Results | Disabled | When monitoring is off | No | When the merchant is in more than one portfolio | When monitoring is on |
| To Review or Under Review, never Approved in this portfolio | To Review, Under Review, Approved, Rejected | When monitoring is off | Yes | When the merchant is in more than one portfolio | When monitoring is on |
| To Review, Under Review, or Approved, Approved before in this portfolio | To Review, Under Review, Approved, Terminated | When monitoring is off | Yes | When the merchant is in more than one portfolio | When monitoring is on |
| Rejected or Terminated | To Review, Under Review, Approved, after a confirmation | No | No | When the merchant is in more than one portfolio | None |
| Removed from portfolio | No status list | No | No | No | None |
| Inactive | No status list | No | No | No | None |

- A user can change a Rejected or Terminated merchant's status after a confirmation. Monitoring stays off until a user turns it on with the Turn On Monitoring link. See Journeys 1 and 2.
- A user can also add a Rejected or Terminated merchant to that portfolio again by single add or bulk upload. Its status there becomes Awaiting Results, then To Review when the first scan results arrive. See Journey 1.
- To work with a removed merchant again in a portfolio, a user adds it with Add to portfolio. See Journey 3.
- Deactivate merchant shows to the org admin only, in every status, until the merchant is Inactive. It makes the merchant Inactive in every portfolio. See Journey 4.

<br>

## Rules for Every Journey

**Portfolio access**
- Users see only the portfolios they have access to, in every message, list, and email.

**Emails**
- In this phase, notifications are emails. Atlas sends an email only when a merchant is Rejected or Terminated.
- The email goes to the org admin only. No other user gets an email.
- When one action covers several portfolios, the org admin gets one email that names each of them.
- The org admin's email has one more line. See Journey 4.

| Email | Sent in |
| --- | --- |
| Merchant rejected | Journey 1 |
| Merchant terminated | Journey 2 |

<br>

## Open Questions / Assumptions

- Decide which roles, other than the org admin, can manage Monitoring, start a manual scan, and add or remove merchants.