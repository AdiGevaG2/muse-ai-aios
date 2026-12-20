# Run: Monitoring services cadence

- Plan: atlas-testing/monitoring-services-cadence/testing.md
- Atlas URL: https://app.g2rs.ai/#/merchants
- Org: MLRC Playground Prod (PM approved; plan says "MLRC Playground"). Portfolio: Global Merchants (ID fee6f824-e399-411a-9357-5537f28208af), opened from Settings, Merchant Level.
- Date: 2026-12-16, 21:56 to about 22:04 IST. Stopped at the 10-minute limit.
- Run by: atlas-tester (Claude)

## Summary

Pass 2, Fail 6, Recorded 0, Blocked 10 (in the table), Needs PM 0.
Not run (time limit, no row-level result): none beyond those marked Blocked.
Nothing was saved in Atlas. The only change made was an unsaved Content Categories cadence edit (Weekly to Monthly), which I discarded with "Leave without saving". Original values, as seen: Content Categories Weekly, Connected URLs (Graph) Biweekly, Website Identification (WebID) Monthly.

Main finding: the Global Merchants Monitoring Services screen has no "On every" start-day control and none of the cadence notes, so the start-day, month-end, review-note and stop-note rows could not be run as written.

## Setup

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| S1 | Open Monitoring Services | Two services only: Content Categories and Connected URLs (Graph); no MCC | Four services under "Monitoring Services": Content Categories, Connected URLs (Graph), Website Identification (WebID), Consumer Reviews. No MCC. Intro text: "A cadence change takes effect immediately. It does not trigger a scan or affect a scan already in progress." | Fail |

## Set cadence and start day

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| C1 | Open each service's Cadence dropdown | Daily, Weekly, Biweekly, Monthly, Quarterly | Content Categories dropdown lists Daily, Weekly, Biweekly, Monthly, Quarterly. Other services' dropdowns not opened (time). | Pass (Content Categories only) |
| C2 | Weekly, open "On every" | Days of the week | No "On every" control shown with Weekly selected (Content Categories and as saved) | Fail |
| C3 | Biweekly | "On every" stays days of the week | Connected URLs shows Biweekly (saved value); no "On every" control | Fail |
| C4 | Monthly | Days of the month; month-end note | Content Categories set to Monthly: no "On every", no month-end note | Fail |
| C5 | Quarterly | No "On every"; month-end note | Not run (time) | Blocked: time limit |
| C6 | Daily | No "On every"; no month-end note | Not run (time) | Blocked: time limit |
| C7 | Monthly and Weekly, save, reopen | Each keeps its own values | Not run; would require saving in Prod portfolio before the start-day control exists | Blocked: time limit |

## Save behavior

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| V1 | Change a cadence, do not save, reload | Change not saved | Not reloaded. After Leave without saving, dialog closed with no save. | Blocked: time limit |
| V2 | Change cadence, Cancel | Prompt "You have unsaved changes. Save them before leaving, or your changes will not apply." with Save Changes and Leave Without Saving | Dialog titled "Leave without saving?", text "You've made changes in the portfolio which will be discarded if you leave without saving.", buttons "Cancel" and "Leave without saving". No Save Changes button. | Fail |
| V3 | Prompt: Save Changes | Saves and closes | No Save Changes button in the prompt | Blocked: button not present |
| V4 | Prompt: Leave Without Saving | Discards and closes | "Leave without saving" closed the dialog; the change was not saved (nothing was submitted) | Pass |
| V5 | Force a save failure | Toast | PM instruction | Blocked: cannot force failure |

## Monitoring G2 Analyst Review note

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| R1 | Daily, Weekly, Biweekly | Review note under Cadence | Weekly (Content Categories) and Biweekly (Connected URLs) shown with no note | Fail |
| R2 | Monthly or Quarterly | No note | Content Categories set to Monthly: no note | Pass |
| R3 | Reopen with saved Weekly | Note shows on open | Saved Weekly on open: no note (same as R1) | Fail |

## On/off

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| T1-T5 | Toggle off/on, stop note, re-enable defaults | See plan | Not run. T3-T5 need saves in a Prod portfolio and T4 needs a Weekly Tuesday start day, which has no control. | Blocked: time limit; start-day control absent |

## Last-scanned date

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| L1 | Merchant Findings screen (Hims & Hers Health, Inc., Monitoring tab) | One header per service: Content Categories, Connected URLs (Graph), MCC | Findings grouped under one header per website ("https://www.forhers.co.uk/") with sub-groups "Finding", "Content", "Policies" | Fail |
| L2 | Each header shows its own last-scanned date | Per-service date | One "Last scanned: Dec 16, 2026" under the website header; no per-service dates | Fail |

## Not testable from the UI

Biweekly and month-end run dates, scan in progress at save, API overwrite: Blocked: needs scheduler or API access.

## Fails

- S1: four services shown, not two (screenshot: none; text recorded above)
- C2, C3, C4: no "On every" control, no month-end note (mscadence-C1-dropdown.png shows the open dropdown)
- V2: prompt text and buttons differ (mscadence-V2-cancel.png)
- R1, R3: no Analyst Review note
- L1, L2: grouped by website, one date (mscadence-L1-findings.png)

## Plan problems

- Plan says "two services only"; Atlas has four monitoring services, so S1 and the review-note and stop-note rows do not say what to do for WebID and Consumer Reviews.
- T4 and T5 depend on a saved Weekly Tuesday state that cannot be created without the start-day control.
- L1 and L2 depend on the Findings layout; as shipped, headers are per website, so "per service" cannot be scored as intended.
- The plan does not name the portfolio; PM supplied Global Merchants.
- The start-day control and notes may not be deployed in Prod yet. Please confirm whether the build is live before rerunning.
