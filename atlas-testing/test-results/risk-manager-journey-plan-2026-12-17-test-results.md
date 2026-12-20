# Risk Manager journey test results

Atlas: https://app.g2rs.ai, org MLRC Playground Prod, portfolio Atlas Testing. Run Dec 18, 2026, as adi.geva@g2risksolutions.com (the PM's own Org Admin user, playing both roles; one user only). Plan: atlas-testing/test-plans/risk-manager-journey-plan.md.

Counts: Pass 6, Fail 1, Recorded 2, Needs PM 3, Not run 2.

| # | Test | Result | Note | Screenshot |
|---|---|---|---|---|
| S1 | Invite manager user | Not run | PM decision: no test users, the PM's own user plays both roles | |
| S2 | Invite and create password | Not run | PM decision: no test users, the PM's own user plays both roles | |
| RM1 | Filter To Review, then assignee | Pass | 27 > 26 (To Review) > "4 Merchants" (Assigned to me); 4 rows match | [RM1](screenshots/rmjourney-RM1-more-filters.png) |
| RM2 | Assign Redbird and Greenfox | Pass | Assigned to the PM's own user: "2 merchants were assigned"; both rows show adi.geva@g2risksolutions.com | |
| RM3 | Reassign Greenfox from analyst to yourself | Needs PM | Not run: needs a second user | |
| RM4 | Edit Greenfox contact name | Pass | "Mark Valden" > "Mark Valden (Atlas test)"; toast "Changes saved and will take effect from the next scheduled scan."; kept after reload; set back to "Mark Valden" | [RM4](screenshots/rmjourney-RM4-details-before.png) |
| RM5 | Bluecat Terminated, reactivate | Pass | Both accepted; status after reactivation: To Review. Toast "Merchant reactivated and moved back to To Review..." | |
| RM6 | Analyst disputes, manager withdraws | Needs PM | Not run: source is disputes-plan.md (HLD); no product doc; needs a second user | |
| RM7 | Add "Persona Temp RM", bulk Remove | Fail | Add worked (27 > 28). Bulk bar offers only "Assign to"; no Remove. See Fail below | [RM7](screenshots/rmjourney-RM7-bulk-bar.png) |
| RM8 | Greenfox activity log | Pass | Entries show who, time, field, old → new; "read-only. Entries are added, never edited or removed."; only control is Close | |
| RM9 | Bluecat log after RM5; Redbird finding log after RM6 | Recorded | Bluecat log: "To Review → Terminated" and "Terminated → To Review" with user and time; no reason captured (no reason field). Redbird half not run (RM6) | |
| RM10 | Download both reports | Recorded | Finding Level Report (CSV, 447 rows, 13 columns): no MCC, notes or country column. Merchant Summary Report (PDF) downloaded; only the cover page could be read ("Merchant Report for Redbird Commerce Inc"), so its contents are not recorded. See O1 | |
| RM11 | Settings > Scans Configuration | Needs PM | Page "Account Configuration Overview"; "Configure Module" enabled on Merchant Level Risk Classification; nothing clicked | [RM11](screenshots/rmjourney-RM11-scans-config.png) |
| RM12 | Filter with no match | Pass | Terminated + search "Redbird": "0 Merchants", "No results found", "Clear filters", no error | [RM12](screenshots/rmjourney-RM12-empty.png) |

Reverts: all four assignees Unassigned; Greenfox contact name "Mark Valden"; Bluecat and Redbird To Review. Not reverted: "Persona Temp RM" (merchants cannot be deleted; Monitoring Off, Unassigned, To Review) and the report "Finding Level Report - Atlas Testing - Dec 18, 2026 at 08:32".

## Fail

**RM7: no bulk Remove.** Merchant: https://app.g2rs.ai/#/merchants/09bdf27f-d655-4e09-84ed-d7e93cf28c1f (Persona Temp RM).
Steps: 1. Merchants list > Manage Merchants > Add single merchant. 2. Atlas Testing, Continue, Continue. 3. Merchant Legal Name "Persona Temp RM", Client Merchant Key "persona-temp-rm-1218", Merchant URL https://atl-shops.github.io/silverwolf-shop/, Continue, Create Merchant. 4. Search "Persona Temp", Enter. 5. Tick the row.
Expected (plan RM7 [A3, A44]): remove with bulk Remove; merchant shows as Not Monitored.
Actual: bar reads "1 of 1 merchant selected" with one button, "Assign to". Merchant actions has "Stop Monitoring": header "Monitoring Off", toast "Stopping monitoring will take effect starting with next month's monitoring cycle."; the list row still said "Monitored" at first.
Open question for dev and PM: is bulk Remove live, and what is the label after removal? The plan row cites no product doc for it.

![RM7 bulk bar](screenshots/rmjourney-RM7-bulk-bar.png)

## Needs PM

**RM3, RM6**: need a second user; RM6 also needs a product doc (its source is an HLD). Merchants: Greenfox https://app.g2rs.ai/#/merchants/c9371e74-440b-4680-93c5-98e02c80f9c1, Redbird https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6. Not run.

**RM11**: role limit cannot be checked with one Org Admin user. Steps: 1. Click the gear icon (top right). 2. Open Scans Configuration. Expected (plan RM11): read only. Actual: "Configure Module" button enabled under Merchant Level Risk Classification (Active; Onboarding, Monitoring). Screenshot: RM11 above.

**O1 (found in RM10)**: https://app.g2rs.ai/#/merchants/76119788-1380-4063-8bd8-ed1986e303d6 (Redbird). Steps: 1. Reports > New Report > Finding level report > Create Report, download CSV. 2. Compare with the Redbird finding list. Actual: column "Current Risk" is CRITICAL for Marijuana Indication (ea272ec4, Status RISK) and Prescription Drug Indication (13a2a18e and fe9960e8, Status NO_RISK) while the list showed Client Risk Low and No Risk. Question: should "Current Risk" match "Client Risk"? No screenshot (CSV).
