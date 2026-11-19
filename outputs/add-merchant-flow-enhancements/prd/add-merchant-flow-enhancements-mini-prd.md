# Add Merchant Flow - Enhancements - Mini PRD

**TL;DR:**
Users add merchants from the organization level, pick the portfolio and the Onboarding or Monitoring path in one flow, and move approved merchants into Monitoring.

<br>

## Definitions

- **Portfolio**: a group of merchants in a client's organization that shares one set of configured products and services.
- **Onboarding**: the product that scans a new merchant once so the user can approve or reject it.
- **Monitoring**: the product that scans an approved merchant on an ongoing basis.
- **Service**: one check that runs on a merchant inside Onboarding or Monitoring, for example CC or MCC.
- **Auto-move to Monitoring**: a portfolio setting that moves an approved merchant into Monitoring without a user action.

<br>

## Problem and Goal

Today a user adds a merchant only from inside an open portfolio, and every merchant enters both Onboarding and Monitoring. Users cannot skip a service that does not apply to one merchant, and nothing moves an approved merchant into Monitoring.

Goal: One Add Merchant flow, started from the organization level, sets the portfolio, the product, and the services for each merchant. Approved merchants move into Monitoring from the same flow.

**Why we need it:** Clients whose product mix varies per merchant handle the Onboarding-to-Monitoring handoff by hand or through back-office moves.

**Value for the client:** The user adds a merchant from anywhere in the organization, runs only the services that apply to it, and moves it into Monitoring when they approve it.

**Why now:** Clients migrating from MerchantView to Atlas need this flow to manage merchants without back-office help.

<br>

## Feature Behavior

### Prerequisites

- The user has the Risk Analyst or Platform Admin role.
- At least one portfolio in the organization has Onboarding or Monitoring configured.

### Requirements

**Add a merchant**

1. User selects **Add Merchant** at the organization level. No portfolio needs to be open.
2. User chooses **Single** or **Bulk**.
3. User selects the target portfolio.
4. The flow offers only the products the selected portfolio has configured: Onboarding, Monitoring, or both.
5. User selects **Onboarding** or **Monitoring**.
6. The flow shows the services the portfolio has configured for that product.
7. User enters merchant details. Fields, validation, and save behavior follow the Add Single Merchant PRD.
8. User submits.
9. The system creates the merchant in the selected portfolio and starts the selected product with the merchant's service set.
10. A confirmation shows the merchant, the portfolio, and the product.

**Services by product**
- Onboarding: the user can remove one or more services. The removal applies to this merchant's current Onboarding run only. The portfolio configuration and other merchants do not change.
- Monitoring: services are read-only. The portfolio's configured services always run.

**Approve and move to Monitoring**

1. The Onboarding scan completes.
2. User approves or rejects the merchant.
3. If the user rejects the merchant, its status changes to Rejected. The system does not offer a move to Monitoring.
4. If the user approves the merchant, its status changes to Approved. The system offers to move it to Monitoring.
5. If the merchant's portfolio has Monitoring configured, that portfolio is pre-selected as the destination.
6. If the merchant's portfolio has no Monitoring configured, the destination has no pre-selection. The user must choose a portfolio.
7. User confirms the move. The merchant enters Monitoring in the chosen portfolio.

**Auto-move to Monitoring**
- A Platform Admin turns the setting on or off per portfolio.
- If the setting is on and the portfolio has Monitoring configured, approval moves the merchant into that portfolio's Monitoring. The user takes no further action.
- If the setting is on and the portfolio has no Monitoring configured, approval prompts the user to choose a destination portfolio.

**Move between portfolios**
- User selects **Move to portfolio** on any merchant and chooses a destination portfolio.
- The system reassigns the merchant to the destination portfolio.
- The action is available in every Onboarding, Monitoring, and approval state.

**Errors**
1. A selected portfolio with neither Onboarding nor Monitoring configured blocks progress and shows the existing ineligible-portfolio message.
2. Auto-move on a portfolio without Monitoring does not skip the move and shows the destination portfolio prompt.
3. Merchant field and save errors follow the Add Single Merchant PRD.

**Permissions**
- Risk Analyst and Platform Admin: start Add Merchant and remove Onboarding services.
- All other roles: do not see Add Merchant.
- Platform Admin: change the Auto-move to Monitoring setting.

<br>

## Acceptance Criteria

**Scenario: Start Add Merchant from the organization level**
- Given the user has the Risk Analyst or Platform Admin role
- And no portfolio is open
- When the user selects Add Merchant
- Then the flow opens on the Single or Bulk step

**Scenario: User without an allowed role**
- Given the user has a role other than Risk Analyst or Platform Admin
- When the user views the organization level
- Then the Add Merchant action is not shown

**Scenario: Portfolio with Monitoring only**
- Given the user selected a portfolio that has only Monitoring configured
- When the user reaches the product step
- Then only Monitoring is offered

**Scenario: Portfolio with Onboarding only**
- Given the user selected a portfolio that has only Onboarding configured
- When the user reaches the product step
- Then only Onboarding is offered

**Scenario: Portfolio with both products**
- Given the user selected a portfolio that has Onboarding and Monitoring configured
- When the user reaches the product step
- Then Onboarding and Monitoring are both offered

**Scenario: Portfolio with no product configured**
- Given the user selected a portfolio with neither Onboarding nor Monitoring configured
- When the user reaches the product step
- Then the Continue action is blocked
- And the ineligible-portfolio message is shown

**Scenario: Remove a service in Onboarding**
- Given the portfolio's Onboarding configuration includes CC and MCC
- And the user is adding a merchant to Onboarding
- When the user removes MCC and submits
- Then the merchant's Onboarding run includes CC and not MCC
- And the portfolio's Onboarding configuration still includes MCC

**Scenario: Removal does not affect the next merchant**
- Given the user removed MCC for one merchant in a portfolio
- When the user adds a second merchant to Onboarding in the same portfolio
- Then the services step for the second merchant includes MCC

**Scenario: Services are read-only in Monitoring**
- Given the user is adding a merchant to Monitoring
- When the user views the services step
- Then the services listed match the portfolio's Monitoring configuration
- And no service has a remove control

**Scenario: Approve with Monitoring on the same portfolio**
- Given a merchant's Onboarding scan completed in a portfolio with Monitoring configured
- And Auto-move to Monitoring is off
- When the user approves the merchant
- Then the merchant's status is Approved
- And the move to Monitoring offer shows that portfolio pre-selected

**Scenario: Approve without Monitoring on the same portfolio**
- Given a merchant's Onboarding scan completed in a portfolio with no Monitoring configured
- And Auto-move to Monitoring is off
- When the user approves the merchant
- Then the move to Monitoring offer shows no pre-selected portfolio
- And the user cannot confirm until a portfolio is chosen

**Scenario: Reject a merchant**
- Given a merchant's Onboarding scan completed
- When the user rejects the merchant
- Then the merchant's status is Rejected
- And no move to Monitoring offer is shown

**Scenario: Auto-move with Monitoring configured**
- Given Auto-move to Monitoring is on for the portfolio
- And the portfolio has Monitoring configured
- When the user approves the merchant
- Then the merchant is in that portfolio's Monitoring
- And no destination prompt is shown

**Scenario: Auto-move without Monitoring configured**
- Given Auto-move to Monitoring is on for the portfolio
- And the portfolio has no Monitoring configured
- When the user approves the merchant
- Then the destination portfolio prompt is shown
- And the merchant enters Monitoring only after the user chooses a portfolio

**Scenario: Move a merchant between portfolios**
- Given a merchant exists in portfolio A in any Onboarding, Monitoring, or approval state
- When the user selects Move to portfolio and chooses portfolio B
- Then the merchant is listed in portfolio B
- And the merchant is no longer listed in portfolio A

<br>

## Data

**Baseline**
- Legacy single-add usage, event `add_merchant_solo`: 3,664 events from 108 users across 95 accounts, 2026-04-30 to 2026-07-28. Figures include all accounts, not customers only. Source: Mixpanel, MerchantView Production project 2040581.
- Approval-to-Monitoring handoff rate: TBD. Legacy data does not isolate it.

**Success measure**
- Increase merchant adds started from the organization level: target TBD after 30 days of post-launch data.
- Increase the share of approved merchants that enter Monitoring: target TBD after 30 days of post-launch data.
- Tracking needs new events for flow start, portfolio and product selection, service removal, approve or reject, move to Monitoring, the auto-move prompt, and move between portfolios.

**Recorded data**
- The services removed for a merchant's Onboarding run, set by the user in the flow.
- The approve or reject decision per merchant, set by the user after the scan.
- The Auto-move to Monitoring setting per portfolio, set by a Platform Admin.
- Each move between portfolios, with source and destination, set by the user or by auto-move.

<br>

## Open Questions / Assumptions

- Decide which roles can approve or reject a merchant.
- Decide which roles can move a merchant between portfolios.
- Decide whether a service removal carries over when the same merchant runs Onboarding again, or resets to the portfolio configuration.
- Decide whether a move between portfolios applies the destination portfolio's services or keeps the merchant's current services.
- Decide whether the user can remove every Onboarding service for a merchant, or at least one must remain.
- Decide what happens when the user declines the move to Monitoring offer, and whether the offer can be reopened later.
- Decide how approval leads to Monitoring. This PRD has an Auto-move to Monitoring setting and lets the user choose a destination portfolio. The Existing Merchant Management mini PRD has no Auto-move setting. On approval, it asks whether to add the merchant to monitoring in the current portfolio. When the current portfolio has no monitoring services enabled, the user selects one or more other portfolios.
- Define the Bulk add mechanism: file format and per-row validation and errors.
- Decide whether Add Single Merchant v1 is retired or merged into this flow.
- ASSUMED: Risk Analyst and Platform Admin, the roles allowed in Add Single Merchant, are the roles allowed to start Add Merchant at the organization level.
- ASSUMED: the ineligible-portfolio message from Add Single Merchant covers both products, not Monitoring only.
