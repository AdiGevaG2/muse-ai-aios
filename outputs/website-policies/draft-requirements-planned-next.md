# Website Policies: Planned Next Requirements

Status: Draft. Not approved. Not published.

Source: client requirement list (Barclays), with Web Shield and Atlas status as provided by the PM. Current-state evidence for source platforms is in `current-state/`.


## Scope

Atlas checks a merchant's website against the client's website requirements and shows the result to the client. Two Atlas components deliver this:

- **Business Policies:** finds the policy and contact pages and compares merchant data submitted by the client with what the website shows.
- **Policy Analysis:** analyses what the policy pages say.

Timeline comes only from the roadmap table: Q4, by end of February 2027, covering surfacing the policy pages and the analyst review (see the Q4 file). The client list's own dates are not used. Anything not in the roadmap table has no date.

## Requirements

| ID | Requirement | Web Shield today | Atlas component | Atlas status |
|---|---|---|---|---|
| REQ-1 | Country the merchant trades in is disclosed on the website | No | Business Policies | Planned, no date |
| REQ-2 | Goods or services offered have a complete description | Not stated | Not decided | Needs definition |
| REQ-3 | Customer service contact information, including email and phone number, is displayed | Partial | Business Policies | Contact Us page: Q4 (roadmap table). Mismatch check: no date |
| REQ-4 | Return, refund or cancellation policy is available, and any limit is detailed clearly | Yes | Business Policies, with Policy Analysis | Pages: Q4 (roadmap table). Analysis: no date |
| REQ-5 | Currency or currencies of transaction are stated | No | Policy Analysis | Planned, no date |
| REQ-6 | Full postal address is shown | Not stated | Not decided | Needs definition |
| REQ-7 | If payment in advance is required, it is clearly stated | No | Policy Analysis | Potential, not committed |
| REQ-8 | Price of product or service is inclusive of taxes such as VAT | No | Policy Analysis | Potential, not committed |
| REQ-9 | Terms and conditions are agreed to by tick box before the customer pays | No | Policy Analysis | Potential, not committed |

## Behavior and acceptance criteria

**REQ-1 Country of trade**
- The initial check compares the address submitted for the merchant with the address on the merchant's website.
- Acceptance: when the two addresses differ, the client sees a mismatch finding that shows both values.

**REQ-2 Description of goods or services**
- MCC verification, or flagging an MCC mismatch, partly covers this and is offered in Atlas at launch. No launch date is given.
- Acceptance: TBD until "complete description" is defined (see Open Questions).

**REQ-3 Customer service contact information**
- The initial check compares the phone number and email submitted for the merchant with those on the website.
- Acceptance: when a submitted phone number or email differs from the website, the client sees a mismatch finding that shows both values.
- The Contact Us page is surfaced as part of Business Policies.
- Acceptance: when the merchant has a Contact Us page, the client sees its link; when it has none, the client sees a missing-page finding.

**REQ-4 Return, refund or cancellation policy**
- Business Policies surfaces the policy pages, as Web Shield does today.
- Policy Analysis adds analysis of the return, refund and cancellation policy content. No date is given for this part.
- Acceptance: the client sees the link to each policy page found; when a page is not found, the client sees a missing-page finding.
- Acceptance for the analysis: TBD until the analysis outputs are defined.

**REQ-5 Currency**
- Policy Analysis checks that the transaction currency or currencies are stated on the website.
- Acceptance: TBD until the output is defined.

**REQ-6 Full postal address**
- Acceptance: TBD until the check type is decided (see Open Questions).

**REQ-7 Payment in advance, REQ-8 Tax-inclusive price, REQ-9 Terms tick box**
- Not committed. Each is evaluated for the initial Policy Analysis offering.
- Acceptance: none until committed.

## Open Questions

1. How does the client define a "complete description" of goods or services (REQ-2)?
2. For the full postal address (REQ-6): does Atlas confirm that a full address is present on the site, or also verify that the address is real?
3. For payment in advance (REQ-7): what does the client check today? The client is asked for examples.
4. Which of REQ-7, REQ-8 and REQ-9 can be offered in the initial Policy Analysis release?
5. Is Policy Analysis part of the same separately-paid Business Policies component, or a second component? The current-state product decision covers Business Policies only.
6. Does the mismatch comparison (REQ-1, REQ-3) belong in the first release of Business Policies? The current-state phasing lists surfacing pages only for Phase 1.
7. What is the date of the initial Policy Analysis release? Nothing in it is in the roadmap table, so none of its requirements has a date.
8. What is the launch date for MCC verification (REQ-2)?
