# Atlas test plan: Full MCC parity

Expected results come from the draft spec `outputs/full-mcc-parity-in-atlas/spec/full-mcc-parity-in-atlas-spec.md` (v0.1). They are not verified against a running Atlas. Rows marked ASSUMED test an unconfirmed spec rule: record what Atlas shows. Record the actual result in the last column.

## Merchants

Use the existing mock merchants (Redbird, Bluecat, Greenfox, Silverwolf), all under https://atl-shops.github.io/. Run on every merchant that has a predicted code on its latest scan. Setup rows record which merchant has which codes; later rows use those.

## Rows

| ID | Area | Steps | Expected (spec ref) | Actual |
|---|---|---|---|---|
| S1 | Setup | For each mock merchant, open each store's Findings tab. Note reported code, predicted code, store count | Record (no expected) | |
| S2 | Setup | Find one merchant with 2+ stores and different reported codes; one with a store with no reported code | Record whether one exists. If not, rows H2-H4 are `Blocked: no data` | |
| M1 | MCC table | Open Findings tab of a store with a predicted code | Section titled "MCC", separate from the existing findings table (FR-001) | |
| M2 | MCC table | Count rows in the MCC section | Exactly one row (FR-002) | |
| M3 | MCC table | Read column headers | Predicted MCC, Reported MCC, Match, Severity, Risk, Decision, in that order (FR-003) | |
| M4 | MCC table | Read Predicted and Reported cells | Format "5661 - Shoe Stores" (code, spaced hyphen, category name) (FR-004) | |
| M5 | MCC table | Read the Match cell | "Match" or "Mismatch", same text color as other cells (FR-005, US1) | |
| M6 | MCC table | Open a store with a predicted code and no reported code | Reported shows "None" in italics, Match empty (FR-005, BL-002) | |
| M7 | MCC table | Two different codes in the same MCC group | Match shows "Match" (FR-009) | |
| M8 | MCC table | Two codes in different groups | Match shows "Mismatch" (FR-009) | |
| M9 | MCC table | Reported code in no MCC group, differs from predicted. ASSUMED BL-001 | "Mismatch" | |
| M10 | MCC table | Store with 2+ scans | One row, from the latest scan (FR-002) | |
| M11 | MCC table | Open existing findings table on a store with an MCC finding | MCC finding is not in the existing findings table (US1) | |
| M12 | MCC table | Open a store whose latest scan has no predicted code | No MCC section, no placeholder (FR-001, BL-003) | |
| M13 | MCC table | Merchant with 2 stores, different reported codes, same predicted code | Each store compares against its own reported code (FR-010) | |
| M14 | MCC table | Open the Findings tab as a role that cannot set decisions, if such a user is available | MCC section shows; Decision follows the existing table's role rules (FR-020) | |
| V1 | Severity | Hover the information icon in the Severity header | Reads exactly "Severity shown is set by the category of the predicted MCC. Set by G2 scanning. Cannot be edited." (FR-013) | |
| V2 | Severity | Compare Severity with the predicted code's category band. ASSUMED FR-011 | Severity equals the band (High, Medium, Low) | |
| V3 | Severity | Change the MCC finding's decision to No risk, then restore it | Risk updates by the risk matrix; Severity unchanged (FR-012, BL-004) | |
| V4 | Severity | Check the store's overall risk against its findings | Reflects the MCC finding like any other finding (FR-012) | |
| E1 | Evidence | Select the MCC row on a store with a reported code | Evidence modal opens with both codes, both groups, other codes in each group, Match result, severity, risk, decision, scan date, URL (FR-007) | |
| E2 | Evidence | Select the MCC row on a store with no reported code | Modal shows predicted code, its group, its group's other codes; Reported "None" in italics; no reported group (FR-007) | |
| H1 | Header | Merchant with one distinct reported code | "5661 - Shoe Stores" format, no badge (FR-014, FR-015) | |
| H2 | Header | Merchant with 2 distinct reported codes | First code plus "+1" badge. ASSUMED: first is the oldest store's code (FR-015) | |
| H3 | Header | Hover the "+1" badge | Tooltip "Reported MCC by store" lists each store URL with its code; stores without a code not listed (FR-016) | |
| H4 | Header | Merchant with no reported code on any store | Header shows "—" (FR-014) | |
| L1 | List filter | Open the merchant list filters | "MCC" filter with Match, Mismatch, Has predicted, Has reported; "Components ran" with Graph, MCC; both multi-select (FR-017) | |
| L2 | List filter | Apply MCC: Match | List shows only Match merchants; chip "MCC: Match" (US4) | |
| L3 | List filter | Apply MCC: Mismatch | Only Mismatch merchants; chip "MCC: Mismatch" | |
| L4 | List filter | Apply MCC: Has predicted, then Has reported | Merchants with a predicted code, then with a reported code; chips shown | |
| L5 | List filter | Apply Match and Mismatch together | Merchants with either result (FR-018) | |
| L6 | List filter | Remove the chip | List returns to the unfiltered set | |
| L7 | List filter | Apply Components ran: MCC, then Graph | Merchants on which that component ran; chips "Components ran: MCC" / "Components ran: Graph" | |
| L8 | List filter | Apply MCC filter plus another filter | Options within a filter OR, across filters AND (FR-018) | |
| L9 | List filter | MCC: Mismatch on a multi-store merchant with one Mismatch store, one Match store. NEEDS CLARIFICATION FR-019 | Record whether it shows | |
| F1 | Site change | Needs a mock-site change to alter predicted code | `Needs PM: site change` | |
| N1 | Not testable | Reported-code change after scan (BL-005); analytics events | `Needs PM`: spec has open clarifications; Mixpanel has no MCC events | |
