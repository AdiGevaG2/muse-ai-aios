# Payoneer contracts and ARR

Payoneer's group annual contract value is $932K across three contract sets, and three contracts expire in the next seven months: core MerchantView (1 Jan 2027), PMM (30 Apr 2027) and the Checkout contracts (1 Jun 2027). Back to [[payoneer-account-overview]].

Sources: `QD` = [2026-11-26-payoneer-q4-qbr-internal-prep-deck](../source/2026-11-26-payoneer-q4-qbr-internal-prep-deck.md) (slides 3 to 5). `CT` = [2026-11-26-payoneer-contracts-arr-table](../source/2026-11-26-payoneer-contracts-arr-table.md), an image that shows the same EverC tables as QD slide 5. [documented] unless marked. ARR is annual recurring revenue; ACV is annual contract value, as the deck labels them.

## G2RS platform (legacy G2 products)
| Product | Term and scope | Expires | ARR as shown |
|---|---|---|---|
| PMM | 2 years; 40k URLs; 5 custom TOS buckets | 30 Apr 2027 | $100K ($7,104 per month) |
| GO (Global Onboarding) | 1,200 reports per year | Not shown | $200 per month, $4,560 per year |
| Total | | | "$206,256K" as shown |

## EverC platform, core Payoneer
| Product | Term | Expires | ARR as shown |
|---|---|---|---|
| HUMINT (RIS) | 2 years | 1 Jun 2028 | $280K |
| MerchantView | 2 years | 1 Jan 2027 | "$397" |
| Total | | | €677K |

## EverC platform, Payoneer Checkout
| Product | Term | Expires | Scope | ARR as shown |
|---|---|---|---|---|
| RIS | 1 year | 1 Jun 2027 | Up to 4,500 URLs | $12K |
| Transaction Laundering | 1 year | 1 Jun 2027 | Not stated | $27K |
| MerchantView | Not shown | Not shown | Minimum 5,000 URLs, calculated cumulatively from the Premium Neer Account Table | $10K |
| Total | | | | €49K |

## Reading the numbers
- The three totals add up to the stated group figure: 677 + 206 + 49 = $932K, matching "Group ACV: $932K" (QD slide 3). So the "$397" is $397K, the G2RS total is $206,256 (not "K"), and € and $ are treated as equal on the slide. [hunch] Arithmetic match, not stated by the deck.
- Split of $932K: core EverC about 73%, G2RS about 22%, Checkout about 5%. [hunch] Same assumption.
- "Total Group Contract Value $1.1M" is a different figure from $932K. What it measures (contract term value, other products) is not stated: Unknown.
- The G2RS lines do not reconcile to the $206,256 total: $100K + $2,400 + $4,560 = $106,960, and $7,104 x 12 = $85,248. Which figure is right: Unknown. See [[payoneer-open-gaps-and-conflicts]] item 12.

## Expiry calendar
| Date | Contract | Account |
|---|---|---|
| 1 Jan 2027 | MerchantView | Core (EverC) |
| 30 Apr 2027 | PMM | G2RS |
| 1 Jun 2027 | RIS, Transaction Laundering | Checkout (EverC) |
| 1 Jun 2028 | HUMINT (RIS) | Core (EverC) |

- Core MerchantView expires about five weeks from today (26 Nov 2026). A 90-day notice, if it applies, would have been due about 3 Oct 2026. [hunch] Notice terms and renewal mechanism: Unknown.
- Checkout's 1 Jun 2027 date matches the date the client gave on the call. [verbal] CC ([[payoneer-checkout-rfi-and-renewal]]). About $39K of Checkout's $49K (RIS and Transaction Laundering) expires then. [hunch] The Checkout MerchantView term is not shown.
- Payoneer is marked "At Risk" in the deck ([[payoneer-at-risk-and-qbr-plan]]). Three expiries in seven months sit on top of that status.

## Naming
- Core RIS is called HUMINT (RIS), the longest commitment (to Jun 2028). See [[payoneer-services-in-use]].
- Checkout buys Transaction Laundering; the 2019 core "Transaction Pattern Anomaly" service may be related: Unknown ([[payoneer-open-gaps-and-conflicts]] item 8).
- The deck does not expand PMM. A research summary reads it as Persistent Merchant Monitoring [industry]. What each product is: [[payoneer-products-glossary]].
