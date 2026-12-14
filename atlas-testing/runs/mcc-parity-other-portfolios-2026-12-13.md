# MCC parity: rows rescored on existing merchants in other portfolios

- Plan: atlas-testing/mcc-parity/testing.md (not edited)
- Atlas: https://app.g2rs.ai/#/merchants, org MLRC Playground Prod
- Date: 2026-12-13. Run by atlas-tester. Read-only: no merchant, decision, or service changed. Only the portfolio selector and list filters were used.
- Limits: 25 tool calls, 10 minutes. Only the General Portfolio was searched. Other portfolios (Atlas Demo, MLRC, Example Portfolio, Test_portfolio, "ayremy test 2", and more below the scroll) were NOT searched.
- Useful: the MCC filter writes to the URL, e.g. `#/merchants?mccResults=MATCH`.

## Candidates found (General Portfolio, filter MCC: Match, 5 merchants)

ecartgrenada.com (5399), nl.tonyschocolonely.com (5441), www.bet365.com (7995), www.pacira.com (5912), www.tulsaveterinaryacupuncture.com (742).

## Results

| # | Test | Expected | Actual (merchant, portfolio) | Result |
|---|------|----------|------------------------------|--------|
| M7 | Two different codes in the same MCC group | "Match" | www.bet365.com, General Portfolio: Predicted 7995 - Betting, Reported 7995 - Betting, result "Match". Codes are identical, so this is not the M7 setup. www.pacira.com, https store: Predicted 5122 - Drugs, Drug Proprietors, And Druggists Sundries, Reported 5122, "Match", also identical. Whether any two different codes sit in one group was not found. | Blocked: no merchant with two different codes in one group found (not all Match merchants opened). Update: ecartgrenada.com http store (Dec 09, 2026) Predicted 5399 - Misc. General Merchandise, Reported 5399, "Match": identical codes. nl.tonyschocolonely.com and www.tulsaveterinaryacupuncture.com not opened (call limit). | Blocked: no same-group, different-code store found (2 of 5 Match merchants not opened) |
| M9 | Reported code in no MCC group, differs from predicted | "Mismatch" | Filter MCC: Mismatch applied (full reload), General Portfolio: 7 merchants. Stores opened: www.pacira.com https store, Predicted 5122, Reported 5912 - Drug Stores And Pharmacies, "Mismatch"; ecartgrenada.com https store, Predicted 5399, Reported 8999 - Professional Services, "Mismatch". Evidence modal not opened, so whether any reported code sits in no group is unknown. Not opened: empireplumbingsolutions.com, www.louisvillecompost.com, www.petproyogivet.com, zilrettapro.com, ksp.co.il. | Blocked: could not confirm a reported code in no group |
| M10 | Store with 2+ scans, one row from the latest scan | One row, latest scan | Not reached. Observed on www.pacira.com: https store shows "Last scanned: Dec 10, 2026"; Atlas shows a single MCC row on the page. Number of scans per store not checked. | Blocked: not run. Update: not checked further (call limit). | Blocked: not run |
| M13 | 2 stores, different reported codes, each compares to its own code | Each store vs its own reported code | www.pacira.com, General Portfolio. Store http://www.pacira.com/ (Last scanned Dec 09, 2026): Predicted 5122 - Drugs, Drug Proprietors, And Drug..., Reported 5122, "Match", one MCC row. Store https://www.pacira.com/ (Last scanned Dec 10, 2026): Predicted 5122, Reported 5912 - Drug Stores And Pharmacies, "Mismatch", one MCC row (shown after expanding the store block). Each store has one MCC row, compared to its own reported code. Screenshot: pacira-m13-2026-12-13.png. Replaces the earlier provisional Fail, which came from the https block being collapsed. | Pass |
| H1 | One distinct reported code: "5661 - Shoe Stores" format, no badge | Code format, no badge | www.bet365.com: header "Reported MCC 7995 - Betting (Including Lottery Ticket..." (truncated), no "+1" badge. | Pass (format "code - name", no badge; name is truncated with an ellipsis) |
| H1 variant | One store without a reported code, one same-code duplicate | | Not found. | Blocked: not found |
| H2 | 2 distinct reported codes: first code plus "+1" | First code plus "+1"; ASSUMED first is oldest store's code | www.pacira.com: header "Reported MCC 5912 - Drug Stores And Pharmacies" plus "+1". 5912 belongs to the https store (Last scanned Dec 10, 2026); the http store (Dec 09, 2026) reports 5122. ecartgrenada.com: header "Reported MCC 5399 - Misc. General Merchandise" plus "+1". 5399 belongs to the http store (Dec 09, 2026); the https store (Dec 10, 2026) reports 8999. | Pass for badge. Assumption "first is oldest" holds on ecartgrenada.com, fails on www.pacira.com (using Last scanned dates as age; upload date not per store) |
| H3 | Hover "+1" | Tooltip "Reported MCC by store" lists each store URL with its code | www.pacira.com: tooltip "Reported MCC by store" lists "pacira.com/ 5912 - Drug Stores And Pharmacies" and "pacira.com/ 5122 - Drugs, Drug Proprietors, And Druggists Sundries". The URLs are shown without the scheme and "www.", so the two stores read the same. Stores without a code: not testable here. | Pass (title and codes as expected); note: both URL labels look identical |
| L9 | MCC: Mismatch on multi-store merchant with one Mismatch and one Match store | Record whether it shows | Recorded: with MCC: Mismatch applied, General Portfolio lists 7 merchants including www.pacira.com (http Match, https Mismatch) and ecartgrenada.com (http Match, https Mismatch). Both also appear under MCC: Match (5 merchants). | Recorded: merchant shows under both Match and Mismatch filters |

## Fails

- H2 (assumption part): www.pacira.com header's first code 5912 belongs to the newer https store, not the oldest. Screenshot: pacira-m13-2026-12-13.png.
- M13 earlier provisional Fail withdrawn; now Pass (see table).

## Plan problems

- M7 needs a merchant whose predicted and reported codes differ but share a group. The Match filter alone cannot tell identical codes from same-group codes, so each Match merchant must be opened.
- H2 and M13 both depend on a multi-store merchant with different codes; pacira.com is such a merchant in General Portfolio and can serve as the reference.

## Update 2 (follow-up run)

M13 now Pass, H2 assumption contradicted on pacira.com, L9 recorded. Other portfolios were not searched (call limit).

## Not done (call limit)

All other portfolios; nl.tonyschocolonely.com and www.tulsaveterinaryacupuncture.com; five Mismatch merchants; evidence modals for M7/M9; scan history for M10.
