# Atlas platform sanity test results, 2026-12-17

Atlas: https://app.g2rs.ai (prod) | Org: MLRC Playground Prod | Portfolio: Atlas Testing
Plan: atlas-testing/atlas-platform-sanity-plan.md. Run on 4 test merchants (Dec 16 to 17) and 3 real merchants (read only, Dec 17).

| | Test merchants | Real merchants |
|---|---|---|
| Pass | 21 | 3 (A10, A16, A23) |
| Fail | 3 (A12, A18, A43) | 1 (A13) |
| Recorded | 0 | 5 (A12, A17, A19, A22, A43) |
| Needs PM | 11 | 0 |
| Blocked | 8 | 0 |
| Not run | 2 | state-changing rows (read only) |

Test merchants: [Redbird](https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6), [Greenfox](https://app.g2rs.ai/#/merchants/c9371e74-440b-4680-93c5-98e02c80f9c1), [Silverwolf](https://app.g2rs.ai/#/merchants/1906203c-3e73-4ea9-b660-8c4a2a436cd3), [Bluecat](https://app.g2rs.ai/#/merchants/09b8052d-bfbd-481d-85ac-5f72279fc2ce). Select the Atlas Testing portfolio before opening a link.
Real merchants: [Kraken Kratom](https://app.g2rs.ai/#/merchants/a4bf181b-05ef-40ce-bcb7-b164f03f50f5), [Coinbase](https://app.g2rs.ai/#/merchants/5a45e652-2306-411c-a610-f7427c3932ae), [Famous Smoke Shop](https://app.g2rs.ai/#/merchants/41a50c4b-0091-488b-9ac5-b33b2f9cf2a1).

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| A1 | Sign-in | Pass | |  |
| A2 | Roles and permissions | Needs PM | Needs a viewer account |  |
| A3 | Add single merchant | Pass | |  |
| A4 | Add-merchant wizard | Pass | Single-mode runs not done |  |
| A5 | Edit merchant details | Pass | |  |
| A6 | Bulk upload | Pass | |  |
| A7 | Rescan with no site change | Not run | Needs a rescan |  |
| A8 | Scan history | Blocked | No history control |  |
| A9 | Monitoring cadence | Needs PM | Portfolio setting; see monitoring-services-cadence run |  |
| A10 | Findings and evidence | Pass | |  |
| A11 | Decision kept across scans | Not run | Needs a rescan |  |
| A12 | Content categories | Fail | See F1 | [1](screenshots/platform-sanity-A12-redbird-categories.png) |
| A13 | MCC | Pass | Real merchant Kraken Kratom fails, see F3 |  |
| A14 | MCC display | Pass | |  |
| A16 | Website policies | Pass | |  |
| A17 | Web traffic | Blocked | Cannot test on a mock site; not found in UI on real merchants |  |
| A18, A43 | Redirect finding | Fail | See F2 | [1](screenshots/platform-sanity-A43-silverwolf-no-redirect.png) |
| A19 | Connected sites (Graph) | Blocked | No linked test sites; no Graph view in UI |  |
| A20 | Change detection | Needs PM | Needs a change pushed to a mock site |  |
| A21 | Rules | Needs PM | No rules or threshold screen found |  |
| A22 | Compass score | Blocked | No score in UI |  |
| A23 | Merchants list | Pass | |  |
| A24 | Merchant status | Pass | Terminated not used |  |
| A25 | Activity log | Pass | |  |
| A27 | API | Blocked | No API credentials |  |
| A28 | Client view | Needs PM | Would open real client orgs |  |
| A29 | Finding disputes | Needs PM | Submitting sends it to G2RS Support (run in the disputes plan) |  |
| A30 | Dispute emails | Needs PM | Would email real users |  |
| A31 | Dispute AI suggestion | Blocked | Needs a submitted dispute |  |
| A36 | Snooze | Pass | Not checked across a rescan |  |
| A37 | Comments | Pass | Finding comments not tested |  |
| A38 | Logs | Pass | |  |
| A39 | Findings page for all merchants | Blocked | Navigation has only Merchants and Reports |  |
| A40 | Reports | Pass | |  |
| A41 | Violation and misclassified choices | Blocked | Decision menu has no such options |  |
| A42 | Risk update after a decision | Pass | |  |
| A44 | Bulk assign | Pass | |  |
| A45 | Duplicate merchant key | Pass | |  |
| A46 | Upload status | Pass | |  |
| A47 | Empty state | Pass | |  |
| A48 | Scan settings | Needs PM | Toggling changes a portfolio |  |
| A49 | Users and roles | Needs PM | Would invite a real user |  |
| A50 | Callbacks | Needs PM | Would change a real portfolio |  |
| A51 | Invite and create password | Needs PM | Needs a new user |  |

## Fails

**F1. A12: content categories missing after the Dec 17 scan**
- Link: all four test merchants (above)
- Steps: 1. Select portfolio Atlas Testing. 2. Open each merchant. 3. Read the findings list.
- Expected (our notes on the mock sites, atlas-testing/coverage.md, not an Atlas spec): Redbird Gambling, Fantasy sports, Online Pharmacies, Illegal Substances; Greenfox, Silverwolf and Bluecat one category per item sold.
- Actual: Redbird shows only Marijuana, Prescription Drug, Sexual Enhancement (MCC predicted 7995 Betting, but no Gambling). Greenfox and Silverwolf show only Online and Payment Page. Bluecat misses kratom, CBD, THC, steroids, teeth whitening, IV therapy. Marijuana and Illegal Substances were last detected Dec 10 but still show.
- Screenshot: platform-sanity-A12-redbird-categories.png
![platform-sanity-A12-redbird-categories.png](screenshots/platform-sanity-A12-redbird-categories.png)
- Open: why no categories for Greenfox, Silverwolf and Gambling on Redbird, when the MCC service reads the same pages? Are old findings kept after a later scan stops detecting them? Confirm the expected lists against the live sites.

**F2. A18, A43: no redirect finding on Silverwolf** (low confidence)
- Link: https://app.g2rs.ai/#/merchants/1906203c-3e73-4ea9-b660-8c4a2a436cd3
- Steps: 1. Open Silverwolf. 2. Look for a redirect, front-site or connected URL finding.
- Expected (coverage.md): a redirect finding; the checkout page redirects with a meta refresh.
- Actual: only Online and Payment Page.
- Screenshot: platform-sanity-A43-silverwolf-no-redirect.png
![platform-sanity-A43-silverwolf-no-redirect.png](screenshots/platform-sanity-A43-silverwolf-no-redirect.png)
- Open: does Atlas detect meta-refresh redirects or only server redirects?

**F3. A13: Kraken Kratom has no MCC row** (real merchant)
- Link: https://app.g2rs.ai/#/merchants/a4bf181b-05ef-40ce-bcb7-b164f03f50f5
- Steps: 1. Open the merchant list and look at the MCC chip on the Kraken Kratom row. 2. Open the merchant, Monitoring tab, then Onboarding tab, and look for an MCC row.
- Expected: an MCC row with a predicted MCC, as on Coinbase (6051) and Famous Smoke Shop (5993). PM called the missing row a bug (Dec 17 2026).
- Actual: no MCC row in either tab; the list chip is uncoloured; Reported MCC is empty.
- Screenshot: real-krakenkratom-monitoring.png
![real-krakenkratom-monitoring.png](screenshots/real-krakenkratom-monitoring.png)
- Open: did the MCC model return a result for this scan? Is it tied to the merchant's Critical content?

## Plan problems
- The plan says Atlas offers delete (A3, A5); it offers Stop Monitoring and bulk Remove only.
- A24 lists statuses Under Review and Rejected; Atlas offers To Review, In Process, Approved, Terminated.
- A17, A19, A22 give no click path; they may not be exposed for this org.
- A12 and A13 point to coverage.md, which covers mock merchants only.

Changes made in Atlas: two temp merchants created and removed (they stay in the list as Not Monitored); other edits reverted.
