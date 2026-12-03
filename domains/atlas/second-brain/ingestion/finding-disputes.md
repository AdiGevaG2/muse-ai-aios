# Finding disputes and false positives

How a client challenges a finding, how Support reviews it, and why only internal analysts can mark a finding as a false positive. Single unattributed internal answer; nothing checked against code or Confluence yet.

## Dispute flow
- Support reviews disputes. The first-response target is 5 days. [verbal] `source/2026-11-19-dispute-process-and-false-positive-handling.md`
- A bulk dispute covers up to 100 findings, the same cap as every other bulk action in the system. [verbal] same source
- One bulk dispute covers one merchant. Disputing findings on 5 merchants takes 5 bulk disputes. [verbal] same source
- Support decides each finding in a bulk dispute on its own. One finding in the batch can be upheld as a false positive while another is confirmed. [verbal] same source

## Who can say "false positive"
- Only internal analysts mark a finding as a false positive, and only while they review results before the client sees them. [verbal] same source
- After results reach the client, the client has no false-positive action. The client has two options:
  - Dispute the finding, so Support reviews it.
  - Mark the finding as No Risk, which is the client's own call and gets no review. [verbal] for the two options; "no review" is [hunch] from the source's framing
- A false-positive rate measured from client actions therefore mixes disputes and No Risk marks. Neither is a confirmed false positive until Support decides the dispute. [hunch]

## Threads
- The 5-day first-response target is the first number behind the "SLA-backed responses" noted on [[merchantview]]. [documented] `merchantview.md` + [verbal] this source
- The single-merchant limit on bulk disputes ties disputes to the merchant, not the portfolio or organization. That matters to [[cross-portfolio-merchant-decision-scope]]: if a merchant sits in several portfolios, it is unknown whether one dispute covers the finding everywhere. [hunch]
- Findings from [[front-site-detection-in-app]] would enter this same dispute and No Risk path once they reach the client. [hunch]

## Unknown
- Whether the 100 cap and single-merchant rule are the same in Atlas as in MerchantView.
- What Support's final decision does to the finding: removed, status changed, or fed back to the model.
- Whether No Risk carries a reason or is reported back to analysts.

## Links
- [[merchantview]]
- [[cross-portfolio-merchant-decision-scope]]
- [[front-site-detection-in-app]]
