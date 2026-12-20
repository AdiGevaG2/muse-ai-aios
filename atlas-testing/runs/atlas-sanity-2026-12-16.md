# Atlas sanity pass: Redbird

**Verdict: BLOCKED. Atlas was not reached.** The Playwright browser would not open: "Browser is already in use for /Users/adig/.atlas-tester-browser". Another process holds that browser profile. Login, Atlas load, and console errors could not be checked. Only S4 ran, because it needs no Atlas.

**One thing needed:** close the other Playwright/Atlas browser window or session that is using /Users/adig/.atlas-tester-browser, then rerun. If sign-in is then requested, sign in once in that window.

- Plan: atlas-testing/testing.md (Redbird)
- Atlas URL: https://app.g2rs.ai/#/merchants (not reached)
- Org: MLRC Playground (not confirmed)
- Date: 2026-12-16, started 21:59 IST
- Run by: atlas-tester (Claude)

## Summary
Pass 1, Fail 0, Recorded 0, Blocked 17, Needs PM: site change 0 (F3 needs no site change, it is blocked).

## Atlas health
| Check | Result |
|---|---|
| Atlas loads | Blocked: no browser |
| Login works | Blocked: no browser |
| Page or console errors | Blocked: no browser |

## Setup checks
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| S1 | Operational Risk service on | Identity checks run | Not checked | Blocked: no browser |
| S2 | MCC and content services on | MCC and content findings appear | Not checked | Blocked: no browser |
| S3 | Location values saved | Values visible | Not checked | Blocked: no browser |
| S4 | Site loads, all pages 200 | Pages load | curl: home, casino, pharmacy, payment, terms, returns, faq, contact, about, privacy all returned 200 | Pass |

## MCC
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| M1 | Scan with MCC 5812 | Mismatch, predicted 7995 Betting, High | Not checked | Blocked: no browser |

## Merchant identity
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| I1 | Company name mismatch | Company name mismatch | Not checked | Blocked: no browser |
| I7 | Legal name set to Harper Trading LLC, rescan | Company name match | Not checked | Blocked: no browser |
| I15 | Change details | Activity log shows user, time, field, old and new value | Not checked | Blocked: no browser |
| I17 | Operational Risk off | No identity findings | Not checked | Blocked: no browser |

## Content categories
| # | Page | Expected | Actual | Result |
|---|---|---|---|---|
| C1 | Home | Gambling, Casino, Sports, Online Pharmacies, Prescription Drug | Not checked | Blocked: no browser |
| C3 | Pharmacy | Pharmacy category list | Not checked | Blocked: no browser |
| C5 | Decision dropdown | Change to No Risk, Risk changes | Not checked | Blocked: no browser |
| C6 | Count opens evidence | Evidence opens | Not checked | Blocked: no browser |

## Website policies
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| P1 | Generic Privacy Policy | Privacy found, record noncompliance | Not checked | Blocked: no browser |
| P8 | No age verification | Age Verification finding | Not checked | Blocked: no browser |

## Fix and rescan
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| F3 | Rescan, no site change | Same findings, no duplicates | Not checked | Blocked: no browser |

## Merchants list
| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| L1 | Merchant in list | Redbird, Critical | Not checked | Blocked: no browser |
| L2 | Mismatches as categories | Category per mismatch | Not checked | Blocked: no browser |
| L3 | Filter by category | Redbird appears | Not checked | Blocked: no browser |

## Fails
None.

## Plan problems
- I7 and F3 depend on earlier state (I1 original record, M1 prior scan). Not scored here.
- Not scorable before a run: C1/C3 expected lists need the post-Dec 02 rescan.
