# Atlas test plan: Monitoring services cadence

Expected results come from the monitoring-services-cadence mini PRD (outputs/monitoring-services-cadence/prd). They are not verified against a running Atlas. Record the actual result in the last column. Use a test portfolio with Monitoring enabled; restore its settings at the end.

## Setup

| # | Check | Expected | Actual |
|---|---|---|---|
| S1 | Portfolio has Monitoring enabled; open its Monitoring Services screen | Two services only: Content Categories and Connected URLs (Graph); no MCC | |

## Set cadence

| # | Test | Expected | Actual |
|---|---|---|---|
| C1 | Open each service's Cadence dropdown | Daily, Weekly, Biweekly, Monthly, Quarterly | |
| C7 | Set Content Categories to Monthly and Connected URLs to Weekly, save, reopen | Each keeps its own values; changing one never changes the other | |

## Save behavior

| # | Test | Expected | Actual |
|---|---|---|---|
| V1 | Change a cadence, do not save, reload | Change not saved | |
| V2 | Change a cadence, select Cancel or close | Prompt "You have unsaved changes. Save them before leaving, or your changes will not apply." with Save Changes and Leave Without Saving | |
| V3 | Prompt: Save Changes | Saves and closes | |
| V4 | Prompt: Leave Without Saving | Discards and closes | |
| V5 | Force a save failure (if possible) | Toast "Changes not saved. Try again."; values stay on screen | |

## On/off

| # | Test | Expected | Actual |
|---|---|---|---|
| T1 | Turn a service off, before saving | Cadence dropdown disabled; note "This service stops from the next scan cycle. A scan in progress will complete." | |
| T2 | Turn it back on before saving | Stop note disappears | |
| T3 | Turn off and save | Stop note disappears; other service unchanged | |
| T4 | Service saved as Weekly, turn off, save, turn on | Cadence Monthly | |
| T5 | Save after T4 | Service saved as Monthly | |

## Last-scanned date

| # | Test | Expected | Actual |
|---|---|---|---|
| L1 | Open a merchant's Findings screen | Findings grouped under one header per service: Content Categories, Connected URLs (Graph), MCC | |
| L2 | Read each header | Each shows its own last-scanned date | |

## Not testable from the UI

Biweekly run dates, a scan in progress at save time, and API overwrite behavior need scheduler or API access. Mark Blocked.
