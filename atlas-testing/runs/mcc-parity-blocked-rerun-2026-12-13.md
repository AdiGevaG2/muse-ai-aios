# MCC parity: rerun of blocked rows

- Plan: atlas-testing/mcc-parity/testing.md
- Atlas: https://app.g2rs.ai/#/merchants
- Org / portfolio: MLRC Playground Prod / Atlas Testing (24 merchants: 4 mocks, 20 keyed "real-")
- Date: 2026-12-13
- Run by: atlas-tester (lighter pass, read-only on all merchants; no merchant or site was changed)

## Summary

Pass 0, Fail 0, Recorded 0, Blocked 8, Needs PM 0.

## Evidence

From the earlier attempt:
- MCC filter counts: Match 0, Mismatch 1 (Redbird), Has predicted 17, Has reported 3 (Bluecat, Redbird, Silverwolf).
- Reported codes 5812, 5499, 5732 sit on mocks only. Real merchants have a predicted code, no reported code, one scan each.
- Hims has one store. Only the PM's account exists in the org.

Checked this pass (Merchant page, Onboarding tab, store list):

| Merchant | Stores | Header Reported MCC | Latest scan |
|---|---|---|---|
| DHgate (real-dhgate) | 1 (https://www.dhgate.com/) | none; list row shows no code | Dec 13, 2026 |
| Coinbase (real-coinbase) | 1 (https://www.coinbase.com/) | none; finding table shows "Reported None" | Dec 13, 2026 |
| eToro (real-etoro) | 1 | none | not read |
| DraftKings (real-draftkings) | 1 | none | not read |

No checked merchant has 2+ stores, so the multi-store rows cannot be scored. IKEA US was not opened (call limit).

## MCC table

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| M7 | Two different codes in the same MCC group | Match shows "Match" (FR-009) | MCC filter shows Match 0. No merchant has a reported code in the same group as its predicted code. | Blocked: no data |
| M9 | Reported code in no MCC group, differs from predicted | "Mismatch" | Mismatch 1 (Redbird, reported 5812). Not confirmed that 5812 is in no group, so BL-001 case is not isolated. | Blocked: no data |
| M10 | Store with 2+ scans | One row, from the latest scan (FR-002) | Every merchant seen has one scan. | Blocked: no data |
| M13 | Merchant with 2 stores, different reported codes, same predicted code | Each store compares against its own reported code (FR-010) | DHgate, Coinbase, eToro, DraftKings, Hims each have 1 store. Mocks with reported codes were not shown to have 2 stores. | Blocked: no data |
| M14 | Findings tab as a role that cannot set decisions | MCC section shows; Decision follows existing role rules (FR-020) | Only the PM's account (adi.geva) is available. | Blocked: no second role |

## Header

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| H2 | Merchant with 2 distinct reported codes | First code plus "+1" badge (FR-015) | No merchant with 2+ stores found. | Blocked: no data |
| H3 | Hover the "+1" badge | Tooltip "Reported MCC by store" lists each store URL with its code (FR-016) | No "+1" badge exists to hover. | Blocked: no data |

## List filter

| # | Test | Expected | Actual | Result |
|---|---|---|---|---|
| L9 | MCC: Mismatch on a multi-store merchant, one Mismatch store, one Match store | Record whether it shows | Needs a multi-store merchant and a Match store (Match count is 0). | Blocked: no data |

## Fails

None.

## Plan problems

- M7, M9, M10, M13, H2, H3, L9 need data that does not exist in the org: a merchant with 2+ stores, a Match case, and a store with 2+ scans. Fixing this means adding mock sites or stores (a PM action), not a plan change.
- M14 needs a second user with a restricted role; none exists.
- M9 is marked ASSUMED (BL-001); the plan does not say which code is in no MCC group.
- L9 depends on M13 data (multi-store merchant) and on a Match store.
