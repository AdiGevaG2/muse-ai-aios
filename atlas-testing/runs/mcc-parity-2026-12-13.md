# Atlas run: Full MCC parity

- Plan: atlas-testing/mcc-parity/testing.md
- Atlas URL: https://app.g2rs.ai/#/merchants
- Org as shown in Atlas header: "MLRC Playground Prod • Atlas Testing" (plan says MLRC Playground; treated as the same org)
- Date: 2026-12-13
- Run by: atlas-tester agent (Claude), signed-in PM session in Playwright
- Merchants: Redbird, Bluecat, Greenfox, Silverwolf (all websites under https://atl-shops.github.io/). Each has exactly one store.
- State changes: Greenfox MCC decision set to No Risk (V3), then restored to To Review. Verified in list: Greenfox risk High again.

## Summary

| Result | Count |
|---|---|
| Pass | 17 |
| Fail | 5 |
| Recorded | 5 |
| Blocked | 8 |
| Needs PM | 2 |

## Setup

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| S1 | Note reported, predicted, store count per merchant | Record | Redbird: 1 store, reported 5812 - Eating Places And Restaurants, predicted 5399 - Misc. General Merchandise. Bluecat: 1 store, reported 5499 - Misc. Food Stores - Convenience Stores And Specialty Markets, no predicted (no MCC section). Greenfox: 1 store, no reported, predicted 6051 - Non-Financial Institutions - Fore... (list: 6051 - Non-FI - Foreign Currency, Money Orders). Silverwolf: 1 store, reported 5732 - Electronic Sales, no predicted. | Recorded |
| S2 | Find 2+ store merchant with different reported codes; store with no reported code | Record | No merchant has 2+ stores. Greenfox has a store with no reported code. | Recorded |

## MCC table

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| M1 | Open Findings tab of store with predicted code | Section titled "MCC", separate from findings table | Redbird and Greenfox: a second table below the findings table with header "MCC". | Pass |
| M2 | Count rows in MCC section | Exactly one row | Redbird 1 row, Greenfox 1 row. | Pass |
| M3 | Read column headers | Predicted MCC, Reported MCC, Match, Severity, Risk, Decision | Headers read: "MCC", (blank), "Match", "G2RS Severity", "Client Risk", "Decision". Predicted and Reported appear as labels inside the first two cells, not as column headers. Severity and Risk are named "G2RS Severity" and "Client Risk". | Fail |
| M4 | Read Predicted and Reported cells | "5661 - Shoe Stores" format | Redbird: "5399 - Misc. General Merchandise" and "5812 - Eating Places And Restaurants". Greenfox predicted is cut with an ellipsis: "6051 - Non-Financial Institutions - ..." | Pass |
| M5 | Read the Match cell | "Match" or "Mismatch", same text color as other cells | Redbird: "Mismatch". Text color not measured. | Recorded |
| M6 | Store with predicted, no reported | Reported "None" in italics, Match empty | Greenfox table: Reported "None" with computed font-style normal (not italic); Match cell shows "—", not empty. (Evidence modal shows "None" in italics.) | Fail |
| M7 | Two codes, same MCC group | "Match" | No store with codes in the same group. | Blocked: no data |
| M8 | Two codes, different groups | "Mismatch" | Redbird 5399 (General Store) vs 5812 (Food and Beverage): "Mismatch". | Pass |
| M9 | Reported code in no group, differs. ASSUMED BL-001 | "Mismatch" | No such reported code (5812, 5499, 5732 not tested for group membership). | Blocked: no data |
| M10 | Store with 2+ scans | One row, from latest scan | Scan history not opened; only "Last scanned: Dec 10, 2026" seen. | Blocked: no scan history checked |
| M11 | Existing findings table on store with MCC finding | MCC finding not in existing table | Redbird findings table: Marijuana Indication, Sexual Enhancement Products Indication, Online. No MCC row. | Pass |
| M12 | Store whose latest scan has no predicted code | No MCC section, no placeholder | Bluecat and Silverwolf: findings table only, no MCC section, no placeholder. | Pass |
| M13 | 2 stores, different reported codes, same predicted | Each store vs own reported | No multi-store merchant. | Blocked: no data |
| M14 | Role that cannot set decisions | Section shows; Decision follows role rules | Only the PM's account available. | Blocked: no such user |

## Severity

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| V1 | Hover info icon in Severity header | Exact text | Tooltip: "Severity shown is set by the category of the predicted MCC. Set by G2 scanning. Cannot be edited." | Pass |
| V2 | Compare Severity to category band. ASSUMED FR-011 | Severity equals band (High, Medium, Low) | Redbird 5399 (group General Store): G2RS Severity "No Risk". Greenfox 6051 (group Specialty): "High". Band per code not available in Atlas to compare. | Recorded |
| V3 | Set MCC decision to No Risk, restore | Risk updates; Severity unchanged | Greenfox: Client Risk High -> "No Risk", G2RS Severity stayed "High"; toast "Finding status updated to No Risk". Restored to To Review; Client Risk back to High. | Pass |
| V4 | Overall store risk reflects MCC finding | Reflects like other findings | Greenfox store and merchant badge went High -> Low when MCC was No Risk (other findings Low). Back to High after restore (detail header showed Low briefly after restore, High after list reload). | Pass |

## Evidence

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| E1 | Select MCC row, store with reported code | Modal with both codes, groups, other codes in each group, Match result, severity, risk, decision, scan date, URL | Redbird modal: banner "MCC Mismatch ... different groups: General Store and Food and Beverage"; Predicted MCC 5399 with "No Risk" badge and group General Store with description; Reported MCC 5812 with group Food and Beverage; links "Show MCCs in this group (7)" and "(13)" (not expanded); decision dropdown "To Review"; "Scanned Dec 10, 2026"; URL. Severity not shown as a separate labelled value. Other codes not checked because links not expanded. | Recorded |
| E2 | Select MCC row, no reported code | Predicted, group, group codes; Reported "None" italic; no reported group | Greenfox modal: banner "No Reported MCC"; predicted 6051 with "High", group Specialty, "Show MCCs in this group (1)"; "Reported MCC  None" in italics; no reported group. | Pass |

## Header

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| H1 | One distinct reported code | "5661 - Shoe Stores" format, no badge | Redbird: "Reported MCC 5812 - Eating Places And Restaurants", no badge. | Pass |
| H2 | 2 distinct reported codes | First code plus "+1" | No multi-store merchant. | Blocked: no data |
| H3 | Hover "+1" badge | Tooltip lists stores | No "+1" badge exists. | Blocked: no data |
| H4 | No reported code on any store | Header shows "—" | Greenfox header shows no "Reported MCC" item at all (not "—"). | Fail |

## List filter

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| L1 | Open list filters | "MCC" (Match, Mismatch, Has predicted, Has reported); "Components ran" (Graph, MCC); multi-select | More Filters has "MCC" with Match, Mismatch, Has predicted, Has reported (checkboxes). "Components ran" has only "MCC"; no Graph option. | Fail |
| L2 | MCC: Match | Only Match merchants; chip "MCC: Match" | "0 Merchants", "No results found"; chip "MCC: Match". No mock merchant has Match, so empty is consistent. | Pass |
| L3 | MCC: Mismatch | Only Mismatch; chip | Redbird only; chip "MCC: Mismatch". | Pass |
| L4 | Has predicted, then Has reported | Merchants with predicted, then reported; chips | Has predicted: Redbird, Greenfox. Has reported: Bluecat, Redbird, Silverwolf. Chips "MCC: Has predicted" / "MCC: Has reported". | Pass |
| L5 | Match and Mismatch together | Either | Redbird only; chip "MCC: Match, Mismatch". | Pass |
| L6 | Remove the chip | Returns to unfiltered | Removing the MCC chip dropped it and left the other filter; "Clear all" returned "4 Merchants". | Pass |
| L7 | Components ran: MCC, then Graph | Chips "Components ran: MCC" / "Components ran: Graph" | MCC: Redbird, Greenfox; chip "Components ran: MCC". Graph option not present. | Fail |
| L8 | MCC filter plus another filter | OR within, AND across | Components ran: MCC (Redbird, Greenfox) + MCC: Has reported -> Redbird only. | Pass |
| L9 | MCC: Mismatch, multi-store merchant. FR-019 | Record | No multi-store merchant. | Blocked: no data |

## Site change and not testable

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| F1 | Alter predicted code | `Needs PM: site change` | Not run. Needs a change in an ATL-shops repo to alter the predicted code (also needed for a Match case and for a multi-store merchant). | Needs PM: site change |
| N1 | Reported-code change; analytics events | `Needs PM` | Not run. | Needs PM: spec has open clarifications; Mixpanel has no MCC events |

## Fails

- M3: column headers are "MCC", blank, "Match", "G2RS Severity", "Client Risk", "Decision" (redbird-findings.png)
- M6: Greenfox Reported "None" not italic in table; Match shows "—" instead of empty (greenfox-findings.png)
- H4: Greenfox header has no Reported MCC item instead of "—" (greenfox-findings.png)
- L1: "Components ran" has MCC only, no Graph (list-filters-open.png)
- L7: Graph chip cannot be tested, option missing (list-filters-open.png)

All screenshots are in atlas-testing/runs/. Also saved: redbird-evidence.png, greenfox-evidence.png, greenfox-no-risk.png, greenfox-restored.png.

## Plan problems

- S2 says H2-H4 are Blocked if no merchant has different reported codes, but H4 needs only a no-reported-code merchant; H4 was run.
- M7, M9, M10, M13, H2, H3, L9 need a Match case, an out-of-group code, a second scan or a multi-store merchant. None exist; all depend on F1 site changes.
- M3, V1 and the plan text use "Severity" and "Risk"; Atlas labels are "G2RS Severity" and "Client Risk". M3 expects Predicted MCC and Reported MCC as columns; Atlas shows them stacked in one cell.
- M5 expects same text color; not measurable without a color spec.
- V2 expects High/Medium/Low; Redbird's 5399 shows "No Risk". The band per code is not given in the plan.
- E1 expects other codes in each group; Atlas hides them behind "Show MCCs in this group (n)". Not expanded in this run.
- V4 depends on V3 state; M10 needs scan history the plan does not say where to find.
- Plan org name "MLRC Playground" vs Atlas header "MLRC Playground Prod".
