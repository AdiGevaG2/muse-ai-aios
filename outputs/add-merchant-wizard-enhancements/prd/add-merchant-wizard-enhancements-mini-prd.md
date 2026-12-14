# Add Merchant Wizard Enhancements - Mini PRD

**TL;DR:**
The Add Single Merchant wizard lets the user pick the portfolio, enroll a new merchant in Onboarding, Monitoring, or both, and see each Monitoring service's cadence. Bulk upload and the API can also enroll a merchant in Onboarding, Monitoring, or both.

<br>

## Definitions

- **Onboarding**: the first screening a merchant goes through before it is approved to process.
- **Monitoring**: the recurring screening of a merchant, where each service runs on its own cadence.
- **Merchant**: a business in the client's organization, identified by its client merchant key. A merchant can be in several portfolios, and has its own status, and Monitoring on or off, in each portfolio.
- **Scan type**: Onboarding, Monitoring, or both, chosen per merchant: on the Services step in the wizard, in the scan type column in bulk upload, and in the API request. The wizard and its messages call it lifecycle.
- **Awaiting Results**: the status of a merchant in a portfolio until its first scan results arrive there. It then changes to To Review.
- **Service**: one check a portfolio runs on its merchants, such as Content Categories or Merchant Category Code. Each service is enabled or disabled per portfolio for Onboarding and for Monitoring.
- **Cadence**: how often a Monitoring service scans a merchant. It is set per service on the portfolio settings page.
- **WebID**: the service that looks for a merchant's website when the merchant is added without one.

<br>

## Problem and Goal

**Problem:** When adding a merchant, the client needs to choose whether it gets Onboarding, Monitoring, or both, and to know how often Monitoring will scan it.

<br>

**Goal:** When adding a merchant, the user chooses Onboarding, Monitoring, or both, and sees how often each Monitoring service will scan it.

<br>

**Value for the client:** Each merchant gets only the screening the client chose for it.

<br>

**Why now:** Atlas's new packaging prices Onboarding and Monitoring separately. Some clients want Monitoring only and will use Onboarding less or not at all, so the user needs to choose the scan type for each merchant.

<br>

## Feature Behavior

This doc changes the wizard defined in [Wizard for Add Merchant to Onboarding or Monitoring - MVP](https://g2rs.atlassian.net/wiki/spaces/UP/pages/4340219917). Every behavior not stated here stays as the MVP defines it.

### Prerequisites

- The MVP wizard is live before this ships.
- Monitoring cadence is stored per service on the portfolio (RT-1550).

### Requirements

Screens are from the [prototype](../prototype/risk-decision-prototype%20(19).html). The prototype is for review. The final design comes from Figma.

- Part 1, Choose the portfolio: the portfolios the user can pick, and what shows when none can be used.
- Part 2, Choose the scan type: Onboarding, Monitoring, or both, with the services and cadence shown.
- Part 3, Enter the merchant details: the fields, store URLs, and existing merchants.
- Part 4, Review and create: Review, what runs after Create Merchant, the Activity Log, and the confirmation.
- Part 5, Add in bulk: the portfolio picker and the scan type column in bulk upload.

#### Part 1: Choose the portfolio

1. User selects Manage Merchants, then Add single merchant.
2. On the Portfolio step, Atlas lists the portfolios the user has access to. The user selects one.
3. A portfolio without Active status shows "Cannot be used" with the reason "inactive". A portfolio with no enabled services shows "Cannot be used" with the reason "no enabled services". The user cannot select either.

    ![Portfolio step listing active portfolios with their services, and an inactive portfolio that cannot be used](screenshots/01-portfolio-step.png)

4. If the user has no portfolio, or every portfolio shows "Cannot be used", the step shows "No portfolio can be used. Ask your Org Admin to activate a portfolio or enable its services." and Continue stays disabled.

#### Part 2: Choose the scan type

1. On the Services step, the user checks Onboarding, Monitoring, or both. Onboarding and Monitoring start unchecked.
2. If the portfolio has no enabled services for Onboarding or for Monitoring, that option shows "No services enabled for this lifecycle" and cannot be checked.
3. Onboarding lists the portfolio's enabled Onboarding services. The list is read-only.
4. Monitoring lists the portfolio's enabled Monitoring services, each with its cadence. The list is read-only, and the step says that services and their cadence are managed on the portfolio settings page.

    ![Services step with Onboarding and Monitoring checked and the cadence of each Monitoring service](screenshots/02-services-monitoring-cadence.png)

    > **@Dana, new design needed by Dec 14:** this screen will change. The user chooses Onboarding, Monitoring, or both, and cannot choose which Onboarding services run. Onboarding lists the portfolio's Onboarding services, read-only. This screenshot will be replaced with the new design.

5. User selects Continue. Continue stays disabled until Onboarding or Monitoring is checked.

#### Part 3: Enter the merchant details

1. On the Merchant details step, the user enters:
    - Legal name. Mandatory.
    - Client merchant key. Mandatory, and unique across all merchants in the organization.
    - Primary store URL. Mandatory, unless Onboarding is checked and Website Identification (WebID) is enabled for Onboarding on the portfolio. Without a URL, WebID looks for the merchant's website. If WebID finds no website, the merchant moves to To Review with a "No website found" result, and a user can add a store URL on the merchant page.
    - Additional store URLs. Optional. The user selects Add store URL to add each one.
    - Merchant category code. Optional. It becomes the reported MCC for each of the merchant's stores.
    - Contact name, email, and phone. Optional.

    ![Merchant details step with legal name, client merchant key, MCC, primary store URL, and contact](screenshots/03-merchant-details.png)

    > **@Dana, please create a new screen:** the current prototype has no way to add a store URL on Merchant details. Add an Add store URL control that adds one more store URL field, as in step 1.

2. User selects Continue.

**Existing merchants**
- The wizard, bulk upload, and the API create new merchants only. Each blocks a client merchant key already in use in the organization, including a key of a merchant in another portfolio or of a merchant removed from this portfolio.
- To add a merchant that is in another portfolio, a user uses Add to portfolio on the merchant page, as the Manage a Merchant Across Portfolios mini PRD, 1.1, defines.
- This replaces the Manage a Merchant Across Portfolios mini PRD, 1.1 step 12 and 4.4, where bulk upload and the API add a merchant that is in another portfolio or was removed. That PRD is not changed by this doc.

**Errors**
- A blank legal name shows "Enter the merchant's legal name." A blank client merchant key shows "Enter a client merchant key."
- A client merchant key blocked under Existing merchants shows "This client merchant key is already in use. Enter a different key." and blocks Continue.
- A blank primary store URL, when WebID does not apply, shows "Enter the merchant's primary store URL." An invalid URL shows "Enter a valid URL, e.g. example.com."

#### Part 4: Review and create

1. The Review step shows the portfolio, the scan types, and the services that will run. For Monitoring, it shows each Monitoring service with its cadence.

    ![Review step with the portfolio, Onboarding and Monitoring, and the services included](screenshots/05-review.png)

    > **@Dana, please update:** the subtitle says "pick the services that will run", and the Onboarding services show check marks. The user does not choose Onboarding services.

2. User selects Create Merchant.
3. Atlas creates the merchant in the selected portfolio. It is Awaiting Results until its first scan results arrive, then To Review.
4. With Onboarding, the Onboarding scan runs instantly with every Onboarding service enabled on the portfolio. With Monitoring, Monitoring turns on for the merchant in the portfolio, and each Monitoring service scans the merchant on its cadence. With both, the Onboarding scan runs instantly and Monitoring turns on.
5. The Merchant Activity Log records the add to the portfolio and, for Monitoring, that Monitoring turned on. Each entry shows the portfolio, the user, and the date and time. For a bulk upload, the user is the one who uploaded the file. The log does not record the change from Awaiting Results to To Review.
6. The confirmation screen shows "Merchant created", the portfolio, the scan types, and the number of services that will run for each scan type. For Monitoring, it lists each Monitoring service with its cadence. The user can select View merchant or Add another merchant.

    ![Confirmation screen: merchant created with Onboarding and Monitoring services running](screenshots/06-confirmation.png)

    > **@Dana, please update:** the confirmation lists each Monitoring service with its cadence.

**Onboarding only**
- A merchant added to Onboarding only stays in Onboarding. When the Onboarding scan results arrive, the status changes to To Review, with or without a finding, and the merchant is ready for review.
- Onboarding never moves a merchant to Monitoring. A user turns on Monitoring when they approve the merchant, as the Merchant Status per Portfolio mini PRD defines.

**After the merchant is added**
- Approving, rejecting, and turning on Monitoring follow the Merchant Status per Portfolio mini PRD and the Manage a Merchant Across Portfolios mini PRD, 2.1. This doc does not change them.

**Errors**
- A change to the portfolio's services after the user reached the Review step shows the "Portfolio configuration changed" banner with the refreshed services. Create Merchant stays disabled until the user checks "I've reviewed the updated services". If the change leaves Onboarding or Monitoring with no services, the user can still create the merchant with that scan type, and no scan of that type runs. The merchant stays Awaiting Results until its first scan results arrive from a scan type that has services, then moves to To Review. While it waits, a user can do what the Merchant Status per Portfolio mini PRD allows for Awaiting Results.
- If Create Merchant fails, Atlas shows "Merchant creation failed" with Retry, and the user's entries are kept.
- If two users enter the same client merchant key, the first to select Create Merchant gets it. The other user sees "This client merchant key is already in use. Enter a different key.", no merchant is created for them, and their entries are kept.
- If the selected portfolio becomes inactive before Create Merchant, Atlas shows "This portfolio can no longer be used. Choose another portfolio." and returns the user to the Portfolio step with their entries kept.

#### Part 5: Add in bulk

- Before uploading the file, the user selects one portfolio. The list follows the Portfolio step rules in Part 1, steps 2 to 4. Every row in the file is added to that portfolio. The file has no portfolio column. Upload stays disabled until a portfolio is selected.
- Each row has a scan type column with the value Onboarding, Monitoring, or Both. Rows in one file can have different scan types.
- A row with a blank or invalid scan type fails with "Enter Onboarding, Monitoring, or Both as the scan type."
- An Onboarding or Monitoring row whose scan type has no enabled services on the portfolio fails with "No services enabled for this lifecycle." A Both row fails with that message only when neither scan type has enabled services.
- A Both row, when the portfolio has services for only one of the two scan types, creates the merchant with that scan type. The results list the row with "Created with [scan type] only. [Other scan type] has no enabled services in this portfolio."
- Each row is checked by itself. A row with a client merchant key blocked under Existing merchants fails with "This client merchant key is already in use."
- A row with a blank legal name, a blank client merchant key, or a blank or invalid primary store URL fails with the wizard's message for that case: "Enter the merchant's legal name.", "Enter a client merchant key.", "Enter the merchant's primary store URL.", or "Enter a valid URL, e.g. example.com." A blank URL is allowed on an Onboarding or Both row when WebID is enabled for Onboarding on the portfolio.
- A row can carry the primary store URL and additional store URLs.
- Valid rows are created when other rows fail. The results list each created row, and each failed row with its reason.

![Bulk upload results with one created row and two failed rows](screenshots/07-bulk-results.png)

> **@Dana, please update:** this screen is from the earlier prototype. Add the portfolio picker before upload. Add the scan type column (Onboarding, Monitoring, or Both). Show the primary store URL as required unless WebID applies. Show the result for a Both row created with one scan type only.

#### Permissions

- Risk Analyst, Risk Manager, and Org Admin can use every control in this doc. All other roles cannot open the wizard.
- Only Risk Analyst, Risk Manager, and Org Admin can add merchants through bulk upload and the API.

<br>

## API

The add requests are defined in the Manage a Merchant Across Portfolios mini PRD, 4.4. This doc adds one field to the Onboarding request, blocks a client merchant key already in use, and adds the error codes below.

`POST /api/v1/portfolios/{portfolioId}/onboarding/merchants`. The field also applies to each merchant in the bulk Onboarding request. Each merchant in a bulk request is checked by itself: a merchant that fails gets its error code, and the others are added.

| Request field | Exists or new | Mandatory | Values |
| --- | --- | --- | --- |
| enableMonitoring | New | No | true or false. Default false. When true, the merchant is added for both Onboarding and Monitoring in one request. |

1. The Onboarding scan runs every Onboarding service enabled on the portfolio. The request does not accept a list of services.
2. With `enableMonitoring` true, the Onboarding scan runs instantly and each Monitoring service scans the merchant on its cadence, as in the wizard. The portfolio must have Monitoring services enabled.
3. `POST /api/v1/portfolios/{portfolioId}/monitoring/merchants` does not accept `enableMonitoring`. The portfolio's Monitoring services always run.

| Error | Code |
| --- | --- |
| The client merchant key is blocked under Existing merchants | MERCHANT_ALREADY_EXISTS (Exists) |
| `enableMonitoring` is sent to the Monitoring request | FIELD_NOT_ALLOWED (New) |
| The Monitoring request, or the Onboarding request with `enableMonitoring` true, is sent for a portfolio with no Monitoring services enabled | MONITORING_NOT_AVAILABLE (New) |
| The Onboarding request is sent for a portfolio with no Onboarding services enabled | ONBOARDING_NOT_AVAILABLE (New) |

<br>

## Acceptance Criteria

**Scenario: Onboarding runs the portfolio's services**
- Given the selected portfolio has three enabled Onboarding services
- When the user checks Onboarding on the Services step
- Then the step lists the three services with no option to uncheck them
- When the user creates the merchant
- Then the Onboarding scan runs all three services

**Scenario: Services step defaults**
- Given the user selected a portfolio
- When the user opens the Services step
- Then Onboarding and Monitoring are unchecked and Continue is disabled

**Scenario: Monitoring shows cadence per service**
- Given the portfolio has Content Categories on a weekly cadence and Merchant Category Code on a monthly cadence
- When the user selects Monitoring
- Then the step lists Content Categories as Weekly and Merchant Category Code as Monthly
- And the user cannot change either cadence
- And the step says that services and their cadence are managed on the portfolio settings page

**Scenario: Review and confirmation**
- Given the user checked Onboarding and Monitoring in portfolio A
- When the user reaches Review
- Then Review shows portfolio A, both scan types, the services that will run, and each Monitoring service with its cadence
- When the user selects Create Merchant
- Then the confirmation shows "Merchant created", portfolio A, both scan types, the number of Onboarding services and the number of Monitoring services that will run, and each Monitoring service with its cadence
- And the user can select View merchant or Add another merchant

**Scenario: Add a merchant to Monitoring**
- Given the user checked Monitoring and entered valid merchant details
- When the user selects Create Merchant
- Then the merchant is created with status Awaiting Results, and it changes to To Review when its first scan results arrive
- And the confirmation screen lists each Monitoring service with its cadence

**Scenario: Add a merchant to Onboarding and Monitoring**
- Given the user checked Onboarding and Monitoring
- When the user selects Create Merchant
- Then the Onboarding scan runs instantly with the portfolio's Onboarding services
- And Monitoring is on for the merchant, and each Monitoring service scans it on its cadence

**Scenario: Portfolio that cannot be used**
- Given portfolio A is inactive and portfolio B has no enabled services
- When the user opens the Portfolio step
- Then both show as "Cannot be used" with their reason, and neither can be selected

**Scenario: Scan type with no services**
- Given the selected portfolio has no enabled Monitoring services
- When the user opens the Services step
- Then Monitoring shows "No services enabled for this lifecycle" and cannot be checked

**Scenario: Blank client merchant key**
- Given the client merchant key field is blank
- When the user selects Continue on Merchant details
- Then "Enter a client merchant key." is shown and the wizard stays on Merchant details

**Scenario: Client merchant key already in use**
- Given a merchant with client merchant key CMK-1 is in any portfolio of the organization
- When the user enters CMK-1 and selects Continue on Merchant details
- Then "This client merchant key is already in use. Enter a different key." is shown and the wizard stays on Merchant details

**Scenario: Key of a merchant removed from this portfolio**
- Given merchant CMK-4 was removed from portfolio A and is still in portfolio B
- When the user enters CMK-4 for portfolio A and selects Continue on Merchant details
- Then "This client merchant key is already in use. Enter a different key." is shown

**Scenario: Invalid store URL**
- Given the user entered "harbor tea" as the primary store URL
- When the user selects Continue on Merchant details
- Then "Enter a valid URL, e.g. example.com." is shown and the wizard stays on Merchant details

**Scenario: Add a second store URL**
- Given the user entered a primary store URL
- When the user selects Add store URL, enters a second store URL, and creates the merchant
- Then the merchant is created with both store URLs

**Scenario: MCC applies to each store**
- Given the user entered MCC 5999 and two store URLs
- When the user creates the merchant
- Then the reported MCC of each store is 5999

**Scenario: Two users enter the same key**
- Given two users are on Review with client merchant key CMK-3, which is not in use
- When the first user selects Create Merchant, and then the second user selects Create Merchant
- Then the first user's merchant is created
- And the second user sees "This client merchant key is already in use. Enter a different key.", no merchant is created for them, and their entries are kept

**Scenario: Create Merchant fails**
- Given the user is on Review with valid entries
- When the user selects Create Merchant and the merchant cannot be created
- Then "Merchant creation failed" is shown with Retry
- And the user's entries are kept

**Scenario: Portfolio becomes inactive before Create Merchant**
- Given the user selected portfolio A and is on Review
- When portfolio A becomes inactive and the user selects Create Merchant
- Then "This portfolio can no longer be used. Choose another portfolio." is shown
- And the user returns to the Portfolio step with their entries kept, and no merchant is created

**Scenario: No store URL with WebID**
- Given Onboarding is checked and WebID is enabled for Onboarding on the portfolio
- When the user leaves the primary store URL blank and selects Continue
- Then the wizard moves to Review, and WebID looks for the merchant's website after the merchant is created

**Scenario: WebID finds no website**
- Given a merchant was created without a store URL
- When WebID finds no website
- Then the merchant moves to To Review with a "No website found" result
- And a user can add a store URL on the merchant page

**Scenario: No portfolio can be used**
- Given every portfolio the user has access to shows "Cannot be used"
- When the user opens the Portfolio step
- Then "No portfolio can be used. Ask your Org Admin to activate a portfolio or enable its services." is shown and Continue is disabled

**Scenario: No store URL without WebID**
- Given WebID is not enabled for Onboarding on the portfolio
- When the user leaves the primary store URL blank and selects Continue
- Then "Enter the merchant's primary store URL." is shown

**Scenario: Bulk add is logged with the uploader**
- Given user X uploads a bulk file that adds a merchant to portfolio A
- When a user opens the merchant's Activity Log
- Then the bulk add shows user X

**Scenario: Add a merchant is logged**
- Given the user added a merchant to Monitoring in portfolio A
- When a user opens the Merchant Activity Log
- Then it shows the add to portfolio A and that Monitoring turned on, each with the user and the date and time
- And it has no entry for the change from Awaiting Results to To Review

**Scenario: Onboarding does not move a merchant to Monitoring**
- Given a merchant was created in Onboarding
- When the Onboarding scan results arrive, with or without a finding
- Then the merchant's status is To Review
- And the merchant is not enrolled in Monitoring

**Scenario: Portfolio services change before Create Merchant**
- Given the user is on Review
- When a service is turned off on the portfolio
- Then the "Portfolio configuration changed" banner shows the refreshed services
- And Create Merchant stays disabled until the user checks "I've reviewed the updated services"

**Scenario: Portfolio change leaves Monitoring with no services**
- Given the user checked Monitoring only and is on Review
- When every Monitoring service is turned off on the portfolio, and the user checks "I've reviewed the updated services" and selects Create Merchant
- Then the merchant is created with Monitoring
- And no Monitoring scan runs for the merchant
- And the merchant stays Awaiting Results

**Scenario: Bulk Both row with no services for either scan type**
- Given the portfolio has no enabled Onboarding or Monitoring services
- And a bulk file row has the scan type Both
- When the file is uploaded
- Then that row fails with "No services enabled for this lifecycle."

**Scenario: Bulk Both row with services for one scan type**
- Given the portfolio has Onboarding services and no Monitoring services
- And a bulk file row has the scan type Both
- When the file is uploaded
- Then the merchant is created with Onboarding only
- And the results list the row with "Created with Onboarding only. Monitoring has no enabled services in this portfolio."

**Scenario: Bulk upload to a chosen portfolio**
- Given the user has access to portfolio A and portfolio B, and portfolio C is inactive
- When the user opens bulk upload
- Then the user can select portfolio A or portfolio B, and portfolio C shows "Cannot be used" with the reason "inactive"
- When the user selects portfolio B and uploads a file with two valid rows
- Then both merchants are added to portfolio B

**Scenario: Bulk file with mixed scan types**
- Given a bulk file has one Onboarding row and one Monitoring row
- When the file is uploaded
- Then the first merchant is enrolled in Onboarding and the second in Monitoring

**Scenario: Bulk row with an invalid scan type**
- Given a bulk file row has the scan type "Weekly"
- When the file is uploaded
- Then that row fails with "Enter Onboarding, Monitoring, or Both as the scan type."

**Scenario: Bulk row with a scan type that has no services**
- Given the portfolio has no enabled Monitoring services
- And a bulk file row has the scan type Monitoring
- When the file is uploaded
- Then that row fails with "No services enabled for this lifecycle."

**Scenario: Valid bulk rows are created when other rows fail**
- Given a bulk file has three rows, and one has a blank legal name
- When the file is uploaded
- Then the merchants in the two valid rows are created
- And the results list the failed row with "Enter the merchant's legal name."

**Scenario: Bulk row with a key in another portfolio**
- Given merchant CMK-5 is in portfolio B
- And a bulk file for portfolio A has a row with CMK-5
- When the file is uploaded
- Then that row fails with "This client merchant key is already in use."

**Scenario Outline: Bulk row with a missing or invalid field**
- Given a bulk file row has <field>
- When the file is uploaded
- Then that row fails with <message>

| field | message |
| --- | --- |
| a blank client merchant key | "Enter a client merchant key." |
| an invalid primary store URL | "Enter a valid URL, e.g. example.com." |
| a blank primary store URL, and WebID is not enabled for Onboarding on the portfolio | "Enter the merchant's primary store URL." |

**Scenario: Bulk row without a store URL and with WebID**
- Given WebID is enabled for Onboarding on the portfolio
- And an Onboarding row has a blank primary store URL
- When the file is uploaded
- Then the merchant is created and WebID looks for its website

**Scenario: API Onboarding request without enableMonitoring**
- When a client sends the Onboarding request without `enableMonitoring`
- Then the merchant is added to Onboarding only, and Monitoring is off for it

**Scenario: API request for both scan types**
- Given portfolio A has Onboarding and Monitoring services enabled
- When a client sends the Onboarding request with `enableMonitoring` set to true
- Then one merchant is added with Onboarding and Monitoring, the Onboarding scan runs instantly, and each Monitoring service scans the merchant on its cadence

**Scenario: API request with a key already in use**
- Given merchant key M-100 belongs to a merchant in portfolio B
- When a client sends the Onboarding or Monitoring request for portfolio A with key M-100
- Then the request fails with MERCHANT_ALREADY_EXISTS and no merchant is added or changed

**Scenario: API Monitoring request with enableMonitoring**
- When a client sends the Monitoring request with `enableMonitoring`
- Then the request fails with FIELD_NOT_ALLOWED and no merchant is added

**Scenario: Bulk API request with a merchant that fails**
- Given portfolio A has Onboarding and Monitoring services enabled
- And a bulk Onboarding request has two merchants with `enableMonitoring` true, and the second has a key already in use
- When a client sends the request
- Then the first merchant is added with Onboarding and Monitoring
- And the second fails with MERCHANT_ALREADY_EXISTS

**Scenario: API request for both scan types without Monitoring services**
- Given portfolio A has no Monitoring services enabled
- When a client sends the Onboarding request with `enableMonitoring` set to true
- Then the request fails with MONITORING_NOT_AVAILABLE and no merchant is added

**Scenario: API Monitoring request without Monitoring services**
- Given portfolio A has no Monitoring services enabled
- When a client sends the Monitoring request for portfolio A
- Then the request fails with MONITORING_NOT_AVAILABLE and no merchant is added

**Scenario: API Onboarding request without Onboarding services**
- Given portfolio A has no Onboarding services enabled
- When a client sends the Onboarding request for portfolio A
- Then the request fails with ONBOARDING_NOT_AVAILABLE and no merchant is added

**Scenario: Role without access**
- Given the user has a role other than Risk Analyst, Risk Manager, or Org Admin
- When the user selects Add single merchant
- Then the user cannot open the wizard

**Scenario: Bulk upload from a role without access**
- Given the user has a role other than Risk Analyst, Risk Manager, or Org Admin
- When the user tries to upload a bulk file of merchants
- Then the upload is refused and no merchant is added

<br>

## Data

**Baseline**
- Wizard use: no baseline. The MVP wizard is not live.
- Average time to add a merchant in the wizard: no baseline. It needs an event when the wizard starts and when the merchant is created.
- Support tickets asking when or how often a merchant will be scanned: no baseline. Support needs a ticket tag for this question.

**Success measure**
- Decrease average time to add a merchant in the wizard: target TBD.
- Decrease support tickets asking when or how often a merchant will be scanned, per month: target TBD.

<br>

## Open Questions / Assumptions

- Confirm with Core the bulk file layout: the column name for scan type.
- Decide how an API client adds a merchant that is in another portfolio, now that the add requests block a key already in use.
- ASSUMED: the error codes MONITORING_NOT_AVAILABLE, ONBOARDING_NOT_AVAILABLE, and FIELD_NOT_ALLOWED, and the field name `enableMonitoring`.
