# Add Merchant Wizard Enhancements - Mini PRD

**TL;DR:**
The Add Single Merchant wizard lets the user choose Onboarding services, shows each Monitoring service's cadence, approves no-risk Onboarding merchants into Monitoring automatically, and takes login credentials for password-protected store URLs in single and bulk add.

<br>

## Definitions

- **Onboarding**: the first screening a merchant goes through before it is approved to process.
- **Monitoring**: the recurring screening of a merchant, where each service runs on its own cadence.
- **Service**: one of the scan types a portfolio runs against its merchants, enabled or disabled per portfolio for Onboarding and for Monitoring.
- **Cadence**: how often a Monitoring service scans a merchant. It is set per service on the portfolio's Monitoring Services screen.
- **No-risk result**: an Onboarding screening that ends with no risk findings from any service that ran.
- **Auto approval**: a choice made in the wizard for an Onboarding merchant. If Onboarding ends with a no-risk result, the merchant is approved and moved to Monitoring with no user action. Without auto approval, a merchant added to Onboarding is never moved to Monitoring automatically.
- **Password-protected store URL**: a store URL whose content needs a username and password to view.

<br>

## Problem and Goal

The MVP wizard enrolls a merchant in Onboarding or Monitoring with the portfolio's services, and the user cannot change them. Add Single Merchant shows one cadence per portfolio instead of the cadence of each service. Every Onboarding merchant waits for a manual approval, even with no risk found. Screening cannot reach store content that sits behind a login.

Goal: From one wizard, the user sets which Onboarding services run, sees each Monitoring service's cadence, and sends no-risk merchants to Monitoring without a manual step. The user can also supply credentials so screening can reach password-protected store URLs.

**Why we need it:** Analysts spend review time on merchants with no risk found, and a store behind a login returns a Password Protected finding instead of its content.

**Value for the client:** The client runs only the Onboarding services a merchant needs. No-risk merchants reach Monitoring without waiting for an analyst. Password-protected stores are screened on their content.

<br>

## Feature Behavior

This doc changes the wizard defined in [Wizard for Add Merchant to Onboarding or Monitoring - MVP](https://g2rs.atlassian.net/wiki/spaces/UP/pages/4340219917). Every behavior not stated here stays as the MVP defines it.

### Prerequisites

- The MVP wizard is live (RT-1661).
- Monitoring cadence is stored per service on the portfolio (RT-1550).
- The current portfolio has Active status.

### Requirements

1. User selects Manage Merchants, then Add Single Merchant.
2. On the Scan type step, the user selects Onboarding or Monitoring. Only one can be selected.
3. If the user selects Onboarding, the step lists the Onboarding services enabled for the current portfolio. Each service has a checkbox, and all are checked by default.
4. The user can uncheck services for this merchant. At least one service stays checked. The change applies to this merchant only and does not change the portfolio's services.
5. If the user selects Onboarding and the portfolio has enabled Monitoring services, the step shows the option "Auto approve and move to Monitoring when no risk is found". The option is off by default.
6. When the user turns the option on, the step lists the portfolio's enabled Monitoring services, each with its cadence. The list is read-only.
7. If the user selects Monitoring, the step lists the portfolio's enabled Monitoring services, each with its cadence. The list is read-only.
8. User selects Continue.
9. On the Merchant details step, each store URL row has two optional fields: Username and Password. The password is masked as the user types.
10. User selects Continue.
11. The Review step shows the scan type and the services that will run. For Monitoring, and for Onboarding with auto approval on, it shows each Monitoring service with its cadence. It shows whether auto approval is on. For each store URL with credentials, it shows the username and "Password provided". It never shows the password.
12. User selects Create Merchant.
13. The merchant is created under the current portfolio and enrolled in the selected scan type. For Onboarding, only the checked services run.
14. The confirmation screen names the portfolio, the scan type, and the number of services that will run. For Monitoring, and for Onboarding with auto approval on, it lists each Monitoring service with its cadence. For Onboarding with auto approval off, it lists no Monitoring services.

**Auto approval**
- When Onboarding ends with a no-risk result, the merchant's status changes to Approved.
- The merchant is enrolled in Monitoring on the current portfolio. Each Monitoring service enabled on the portfolio at that moment picks it up on its next scheduled cycle, on its cadence.
- The merchant's activity history records "Approved automatically: no risk found" with the date and time.
- When Onboarding ends with one or more risk findings, the status stays To Review and the merchant is not moved. An analyst reviews it as today.

**Onboarding without auto approval**
- The user selects Onboarding and leaves auto approval off. The user did not ask for Monitoring, so the merchant is enrolled in Onboarding only.
- When Onboarding ends with no risk findings, the merchant is not approved automatically and is not moved to Monitoring.
- When Onboarding ends with one or more risk findings, the merchant is not moved to Monitoring.
- In both cases, the status stays To Review and an analyst reviews the merchant.
- The Review step shows "Auto approval: Off". The confirmation screen and the merchant record list no Monitoring services.

**Credentials**
- Username and password are given together or not at all, per store URL.
- Screening uses them to sign in to that store URL only.
- The password is stored encrypted. After the user selects Create Merchant, the password is never shown in the UI, exports, logs, or events.

**Bulk**
- The bulk upload file has two optional columns for each store URL: username and password.
- Each row follows the same credential rules as the wizard.

**Errors**
1. Unchecking the last Onboarding service disables Continue and shows "Select at least one service."
2. A username with a blank password shows "Enter the password for this store URL." and blocks Continue.
3. A password with a blank username shows "Enter the username for this store URL." and blocks Continue.
4. A bulk row with a username and no password fails with "Enter the password for this store URL.", and a bulk row with a password and no username fails with "Enter the username for this store URL."
5. A change to the portfolio's Monitoring services while the user is on Review with auto approval on shows the MVP "Portfolio configuration changed" banner and keeps Create Merchant disabled until the user acknowledges the change.

**Permissions**
- Risk Analyst, Risk Manager, and Org Admin can use every control in this doc. All other roles cannot open the wizard.

<br>

## Screens

Screens are from the [prototype](../prototype/add-merchant-wizard-enhancements.html). The prototype is for review. The final design comes from Figma.

**Scan type: Onboarding with auto approval on**

![Scan type step with Onboarding selected, three services checked, and auto approval on](screenshots/01-scan-type-onboarding-auto-approval.png)

**Scan type: Monitoring with the cadence of each service**

![Scan type step with Monitoring selected and each service's cadence](screenshots/03-scan-type-monitoring-cadence.png)

**Merchant details: login for a store URL**

![Merchant details step with two store URLs and the missing password error](screenshots/04-details-credentials-error.png)

**Confirmation: merchant approved automatically**

![Confirmation screen with Monitoring services, store login, and Approved status](screenshots/06-confirmation-auto-approved.png)

**Bulk: rows with login columns**

![Bulk upload results with one created row and two failed rows](screenshots/07-bulk-results.png)

<br>

## Acceptance Criteria

**Scenario: Onboarding services start checked**
- Given the current portfolio has three enabled Onboarding services
- When the user selects Onboarding on the Scan type step
- Then all three services are listed and checked

**Scenario: Run a subset of Onboarding services**
- Given the user selected Onboarding and unchecked one of three services
- When the user selects Create Merchant
- Then Onboarding runs the two checked services on the merchant
- And the portfolio still has all three Onboarding services enabled
- And the next merchant added to the portfolio starts with all three services checked

**Scenario: Last Onboarding service cannot be unchecked**
- Given one Onboarding service is checked
- When the user unchecks it
- Then Continue is disabled and "Select at least one service." is shown

**Scenario: Monitoring shows cadence per service**
- Given the portfolio has Content Categories on a weekly cadence and Merchant Category Code on a monthly cadence
- When the user selects Monitoring
- Then the step lists Content Categories as Weekly and Merchant Category Code as Monthly
- And the user cannot change either cadence

**Scenario: Add a merchant to Monitoring**
- Given the user selected Monitoring and entered valid merchant details
- When the user selects Create Merchant
- Then the merchant is created with status To Review
- And the confirmation screen lists each Monitoring service with its cadence

**Scenario: Only one scan type**
- Given the user selected Onboarding
- When the user selects Monitoring
- Then only Monitoring is selected and the auto approval option is hidden

**Scenario: Auto approval not offered without Monitoring**
- Given the portfolio has no enabled Monitoring services
- When the user selects Onboarding
- Then the auto approval option is not shown

**Scenario: Auto approval with a no-risk result**
- Given a merchant was created in Onboarding with auto approval on
- When Onboarding ends with no risk findings
- Then the merchant's status is Approved
- And each enabled Monitoring service on the portfolio schedules the merchant on its next cycle at its cadence
- And the activity history shows "Approved automatically: no risk found"

**Scenario: Auto approval with a risk finding**
- Given a merchant was created in Onboarding with auto approval on
- When Onboarding ends with one risk finding
- Then the merchant's status is To Review
- And the merchant is not enrolled in Monitoring

**Scenario: Auto approval off with a no-risk result**
- Given a merchant was created in Onboarding with auto approval off
- When Onboarding ends with no risk findings
- Then the merchant's status is To Review
- And the merchant is not enrolled in Monitoring
- And the activity history has no "Approved automatically" entry

**Scenario: Auto approval off with a risk finding**
- Given a merchant was created in Onboarding with auto approval off
- When Onboarding ends with one risk finding
- Then the merchant's status is To Review
- And the merchant is not enrolled in Monitoring

**Scenario: Monitoring services change on Review**
- Given the user is on Review with auto approval on
- When a Monitoring service is turned off on the portfolio
- Then the "Portfolio configuration changed" banner is shown and the Monitoring list no longer shows that service
- And Create Merchant stays disabled until the user acknowledges the change

**Scenario: Credentials on one store URL**
- Given a merchant has two store URLs
- When the user enters a username and password for the second store URL only and creates the merchant
- Then screening signs in to the second store URL with those credentials
- And screening does not use them on the first store URL

**Scenario: Password is never shown**
- Given the user entered a password for a store URL
- When the user views Review, the confirmation screen, and the merchant record
- Then each shows the username and "Password provided", and none shows the password

**Scenario: Username without password**
- Given the user entered a username for a store URL
- And the password field is blank
- When the user selects Continue
- Then "Enter the password for this store URL." is shown and the wizard stays on Merchant details

**Scenario: Password without username**
- Given the user entered a password for a store URL
- And the username field is blank
- When the user selects Continue
- Then "Enter the username for this store URL." is shown and the wizard stays on Merchant details

**Scenario: Bulk row with credentials**
- Given a bulk file row has a store URL with a username and password
- When the file is uploaded
- Then the merchant is created and screening signs in to that store URL with those credentials

**Scenario: Bulk row with username and no password**
- Given a bulk file row has a username and no password for a store URL
- When the file is uploaded
- Then that row fails with "Enter the password for this store URL."

**Scenario: Bulk row with password and no username**
- Given a bulk file row has a password and no username for a store URL
- When the file is uploaded
- Then that row fails with "Enter the username for this store URL."

**Scenario: Role without access**
- Given the user has a role other than Risk Analyst, Risk Manager, or Org Admin
- When the user opens Manage Merchants
- Then the user cannot open the wizard

<br>

## Data

**Baseline**
- Onboarding merchants that end with no risk findings, per month: TBD. Source: Atlas merchant and findings data.
- Password Protected findings, per month: TBD. Source: Atlas findings data.
- Wizard use: no baseline. The MVP wizard is not live (RT-1665 In Progress).

**Success measure**
- Decrease time from Onboarding creation to Monitoring enrollment for no-risk merchants: target TBD.
- Decrease Password Protected findings on store URLs that have credentials: target TBD.
- Tracking needs events for unchecked Onboarding services, auto approval turned on, auto approval outcome, and credentials supplied, without credential values.

**Recorded data**
- Per merchant: the Onboarding services checked, auto approval on or off, and the auto approval outcome with date and time.
- Per store URL: username and encrypted password, when supplied.

<br>

## Open Questions / Assumptions

- Add a Why now line to the Goal: no trigger, such as a client requirement or deadline, is known.
- Decide what auto approval does when the portfolio has no enabled Monitoring services at the moment Onboarding ends.
- Confirm with Core whether a site-status finding, such as Offline or Password Protected, counts as a risk finding that blocks auto approval.
- Check with K9 and Core whether Atlas screening can sign in with supplied credentials, and what the merchant shows when sign-in fails. G2ENG-25156 plans sign-in for Underwriting as a Service only.
- Confirm with Core the bulk file layout for per-store-URL credential columns.
- Decide whether users can view or change credentials on an existing merchant.
- ASSUMED: the auto approval option is off by default.
