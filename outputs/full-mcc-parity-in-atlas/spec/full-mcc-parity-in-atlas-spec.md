---
feature: "full-mcc-parity-in-atlas"
document_name: "full-mcc-parity-in-atlas-spec"
artifact: spec
status: draft
version: v0.1
last_updated: 2026-12-10
strategic_source: ../prd/full-mcc-parity-in-atlas-mini-prd.md
alignment_status: draft
requires_engineering_validation: true
---

# Product Specification: Full MCC Parity in Atlas

> WARNING: Requirements were not compared against Figma before this spec was written. No Figma file exists; the HTML prototype (`../prototype/MCC-Parity-Prototype.html`) was not reconciled. Continue as draft and resolve during design validation.

**Feature Branch**: TBD
**Created**: 2026-12-10
**Status**: Draft
**Sources**: PRD `../prd/full-mcc-parity-in-atlas-mini-prd.md` (mini PRD, draft, as of 2026-12-10); discovery `../discovery/full-mcc-parity-in-atlas-discovery.md`; brain `domains/atlas/second-brain/context/features/mcc-mismatch.md`. The Atlas glossary holds no MCC, store, or finding entries, so terms follow the PRD's Definitions.

## User Stories

### User Story 1 - See a store's MCC result (Priority: P1)

An analyst opens a store's Findings tab and sees a section titled "MCC" with one row: the predicted code, the reported code, Match or Mismatch, and the finding's severity, risk, and decision.

**Why this priority**: This is the gap the PRD names. The comparison exists only in the result Atlas sends to PayPal, and no analyst can see it in Atlas.

**Independent Test**: Seed a store with a reported and a predicted code, open its Findings tab, and check the row's six values.

**Acceptance Criteria**:

```gherkin
Feature: MCC table on the store record

  Background:
    Given an analyst whose role can view the store's Findings tab

  Scenario Outline: Row values by comparison result
    Given a store with reported code <reported> and predicted code <predicted> from its latest scan
    When the analyst opens the store's Findings tab
    Then a section titled "MCC" shows one row
      And Predicted MCC shows <predicted shown>
      And Reported MCC shows <reported shown>
      And Match shows <match>
      And Severity, Risk, and Decision show the finding's values

    Examples:
      | reported | predicted | predicted shown                            | reported shown       | match      |
      | 5661     | 5691      | "5691 - Men's and Women's Clothing Stores" | "5661 - Shoe Stores" | "Match"    |
      | 5661     | 7995      | "7995 - " and 7995's category name         | "5661 - Shoe Stores" | "Mismatch" |
      | none     | 5661      | "5661 - Shoe Stores"                       | "None" in italics    | empty      |

  Scenario: Match and Mismatch show as plain text
    Given a store whose MCC result is Mismatch
    When the analyst opens the store's Findings tab
    Then "Mismatch" shows in the same text color as the row's other cells

  Scenario: Two stores of one merchant compared separately
    Given a merchant with store A reported 5661 and store B reported 7995
      And both stores have predicted code 7995
    When the analyst opens store A's Findings tab and then store B's
    Then store A's row shows "Mismatch"
      And store B's row shows "Match"

  # ASSUMED (BL-001): a code in no group counts as a group of one
  Scenario: Reported code in no MCC group
    Given a store whose reported code is in no MCC group and differs from the predicted code
    When the analyst opens the store's Findings tab
    Then Match shows "Mismatch"

  Scenario: Store scanned more than once
    Given a store whose first scan gave Mismatch and whose latest scan gave Match
    When the analyst opens the store's Findings tab
    Then the MCC table shows one row
      And Match shows "Match"

  Scenario: MCC finding is not in the existing findings table
    Given a store with an MCC finding and other findings
    When the analyst opens the store's Findings tab
    Then the MCC finding shows in the MCC section
      And the MCC finding does not show in the existing findings table

  # ASSUMED (FR-011): severity equals the predicted code's risk band; values unconfirmed
  Scenario Outline: Severity follows the predicted code's category
    Given a store whose predicted code is in risk band <band>
      And the store's MCC result is <result>
    When the analyst opens the store's Findings tab
    Then Severity shows <severity>

    Examples:
      | band   | result           | severity |
      | High   | Match            | High     |
      | High   | Mismatch         | High     |
      | Low    | Mismatch         | Low      |
      | Medium | no reported code | Medium   |

  Scenario: Severity header information text
    Given a store with an MCC row
    When the analyst hovers over the information icon in the Severity header
    Then it reads "Severity shown is set by the category of the predicted MCC. Set by G2 scanning. Cannot be edited."

  Scenario: Analyst decision changes risk, not severity
    Given an MCC finding with severity High
    When the analyst sets the finding's decision to No risk
    Then Risk updates by the risk matrix, as it does for other findings
      And Severity stays High

  Scenario: MCC finding feeds the store's overall risk
    Given a store whose only finding is an MCC finding with severity High
    When the analyst views the store's overall risk
    Then it reflects the MCC finding as it would any other High finding

  Scenario Outline: No MCC section without a predicted code
    Given a store whose <scan history>
    When the analyst opens the store's Findings tab
    Then no MCC section appears

    Examples:
      | scan history                                                         |
      | latest scan returned no predicted code                               |
      | earlier scan returned a predicted code and latest scan returned none |

  Scenario: User who cannot set decisions
    Given a user whose role can view the store's Findings tab and cannot set finding decisions
    When the user opens the Findings tab of a store with an MCC finding
    Then the MCC section shows
      And the Decision cell follows the same role rules as the existing findings table
```

### User Story 2 - Open the MCC evidence (Priority: P1)

The analyst selects the MCC row and reviews why the codes match or not: both codes, both groups, and the other codes in each group.

**Why this priority**: Without the groups, an analyst cannot tell why two different codes count as a Match.

**Independent Test**: Select a row whose two codes differ but share a group, and check the modal lists the shared group and its codes.

**Acceptance Criteria**:

```gherkin
Feature: MCC evidence

  Scenario: Evidence with a reported code
    Given a store whose MCC row has reported code 5661 and predicted code 5691
    When the analyst selects the row
    Then the evidence modal other findings use opens
      And it shows both codes, both groups, and the other codes in each group
      And it shows the Match result, severity, risk, decision, scan date, and URL

  Scenario: Evidence without a reported code
    Given a store whose MCC row has predicted code 5661 and no reported code
    When the analyst selects the row
    Then the evidence modal shows the predicted code, its group, and its group's other codes
      And it shows Reported "None" in italics with no reported group
```

### User Story 3 - See reported codes across a merchant's stores (Priority: P2)

On a merchant with more than one store, the analyst sees the reported codes in the merchant header and which store carries each one.

**Why this priority**: Codes belong to stores. The header is the only merchant-level view of them.

**Independent Test**: Seed a merchant with two stores carrying different reported codes and check the header badge and tooltip.

**Acceptance Criteria**:

```gherkin
Feature: Reported MCC in the merchant header

  Scenario Outline: Header by stores' reported codes
    Given a merchant whose stores carry reported codes <codes>
    When the analyst opens the merchant
    Then the header shows Reported MCC <header>

    Examples:
      | codes                                     | header                                |
      | 5661 on one store                         | "5661 - Shoe Stores" with no badge    |
      | 5661 on store A (oldest), 7995 on store B | "5661 - Shoe Stores" and a "+1" badge |
      | 5661 on store A, 5661 on store B          | "5661 - Shoe Stores" with no badge    |
      | none on any store                         | "—"                                   |

  Scenario: Badge tooltip lists codes by store
    Given a merchant with store A reported 5661, store B reported 7995, and store C with no reported code
    When the analyst hovers over the "+1" badge
    Then a tooltip titled "Reported MCC by store" shows
      And it lists store A's URL with 5661 and store B's URL with 7995
      And it does not list store C
```

### User Story 4 - Filter the merchant list by MCC (Priority: P2)

The analyst filters the merchant list to merchants with a Match, a Mismatch, a predicted code, or a reported code, or to merchants the MCC or Graph component ran on.

**Why this priority**: It lets an analyst work a queue of mismatches instead of opening each store.

**Independent Test**: Seed merchants with Match and Mismatch results, apply each filter option, and check the list and the chip.

**Acceptance Criteria**:

```gherkin
Feature: Merchant list MCC filters

  Background:
    Given the merchant list holds single-store merchants with a Match result, a Mismatch result, no reported code, and no predicted code

  Scenario Outline: MCC filter option
    When the analyst applies the MCC filter with <option>
    Then the list shows <shown>
      And a chip reading "MCC: <option>" appears

    Examples:
      | option        | shown                              |
      | Match         | merchants whose result is Match    |
      | Mismatch      | merchants whose result is Mismatch |
      | Has predicted | merchants with a predicted code    |
      | Has reported  | merchants with a reported code     |

  Scenario: Two options in one filter
    When the analyst applies the MCC filter with Match and Mismatch
    Then the list shows merchants with either result

  Scenario: Removing a chip clears the filter
    Given the MCC filter is applied with Mismatch
    When the analyst removes the "MCC: Mismatch" chip
    Then the list shows the merchants it showed before the filter

  Scenario Outline: Components ran filter
    When the analyst applies the Components ran filter with <component>
    Then the list shows merchants on which <component> ran
      And a chip reading "Components ran: <component>" appears

    Examples:
      | component |
      | MCC       |
      | Graph     |
```

## Requirements

### Functional Requirements

**MCC table on the store record**

- **FR-001**: System MUST show, on the Findings tab of a store whose latest scan has a predicted code, a section titled "MCC", separate from the existing findings table. With no predicted code, no section and no placeholder appear.
- **FR-002**: System MUST show exactly one row: the MCC finding from the store's latest scan. Results from earlier scans MUST NOT appear.
- **FR-003**: System MUST show six columns in this order: Predicted MCC, Reported MCC, Match, Severity, Risk, Decision.
- **FR-004**: System MUST show Predicted MCC and Reported MCC as the 4-digit code, a spaced hyphen, and the category name, for example "5661 - Shoe Stores". If a category name is missing, the code shows alone.
- **FR-005**: System MUST show Match as "Match" or "Mismatch" in plain text with no color. When the store has no reported code, Reported MCC shows "None" in italics and Match is empty.
- **FR-006**: System MUST show Severity, Risk, and Decision in the same form the existing findings table uses.
- **FR-007**: Users MUST be able to select the row to open the evidence modal other findings use, showing both codes, both groups, the other codes in each group, the Match result, severity, risk, decision, scan date, and URL. With no reported code, the modal shows Reported "None" in italics and no reported group.
- **FR-008**: ASSUMED: the MCC section uses the findings table's loading and error states. The PRD does not specify them.

**Agreement rule**

- **FR-009**: System MUST set the result to Match when the reported and predicted codes are in the same MCC group, including two different codes in one group, and to Mismatch when they are in different groups.
- **FR-010**: System MUST compare each store against its own reported code only.

**Severity and risk**

- **FR-011**: System MUST set severity by the category of the predicted code, for every result. ASSUMED: severity equals the predicted code's risk band in MerchantView's MCC list (High, Medium, Low). The alternative is a separate severity table for Atlas.
- **FR-012**: System MUST derive risk from severity, adjusted by the risk matrix and the analyst's decision, and feed both into the store's overall risk, by the same rules as other findings.
- **FR-013**: System MUST show an information icon in the Severity header reading exactly: "Severity shown is set by the category of the predicted MCC. Set by G2 scanning. Cannot be edited."

**Reported MCC in the merchant header**

- **FR-014**: System MUST show Reported MCC in the merchant header in the FR-004 format, or "—" when no store has a reported code.
- **FR-015**: System MUST show, when stores carry more than one distinct reported code, the first code and a "+N" badge, where N is the number of other distinct codes. ASSUMED: "first" is the oldest store's code, and stores sharing a code count once. The alternative is the most recently scanned store.
- **FR-016**: System MUST show, on hover over the badge, a tooltip titled "Reported MCC by store" listing each store's URL with its reported code. Stores without a reported code are not listed.

**Merchant list filters**

- **FR-017**: Users MUST be able to filter the merchant list by "Components ran" (Graph, MCC) and "MCC" (Match, Mismatch, Has predicted, Has reported). Both are multi-select and show as removable chips, like the panel's other filters.
- **FR-018**: System MUST combine options within a filter with OR and across filters with AND. ASSUMED: this matches the panel's existing filters.
- **FR-019**: For a merchant with more than one store, the MCC filter matches when [NEEDS CLARIFICATION: any one store meets the option, or all stores do].

**Permissions**

- **FR-020**: Any role that can view a store's Findings tab sees the MCC section; any role that can view the merchant list can use its filters. Decision and snooze follow the same role rules as other findings. No new permission.

## Decision Rules

| Rule ID | Condition | Outcome | Exception |
|---|---|---|---|
| BL-001 | Predicted code and reported code | Same group: Match. Different group: Mismatch | ASSUMED: a code in no group counts as a group of one, so it matches only the same code |
| BL-002 | Predicted code, no reported code | Reported "None", Match empty | None |
| BL-003 | Latest scan has no predicted code | No MCC section | ASSUMED: an earlier scan's result is not shown instead |
| BL-004 | Analyst changes the decision | Risk recalculated; severity unchanged | None |
| BL-005 | Store's reported code changes after a scan | [NEEDS CLARIFICATION: recalculate on change, or at the next scan] | Tied to how a store gets its reported code |

## Analytics Events

Atlas Mixpanel project 3482888 holds no MCC events today (PRD, Data). Property definitions belong in the analytics plan.

| Event | Trigger | Key Properties | Measures |
|---|---|---|---|
| finding_decision_changed | Analyst saves a new decision on a finding | finding_type, severity, previous_decision, new_decision, mcc_result | Analyst agreement with severity |
| finding_snoozed | Analyst snoozes a finding | finding_type, severity, mcc_result | Snoozes |
| mcc_evidence_opened | Analyst selects the MCC row | mcc_result, severity | Evidence use |
| merchant_list_filter_applied | Analyst applies the Components ran or MCC filter | filter_name, filter_values | Filter use |

[NEEDS CLARIFICATION: whether Atlas already emits a decision or snooze event for findings. If so, add finding_type and mcc_result to it instead.]

## Approval Readiness

Not ready: three NEEDS CLARIFICATION markers (FR-019, BL-005, Analytics Events) remain, and prototype reconciliation is not done.
