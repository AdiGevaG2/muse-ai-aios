# Presenter Script: Atlas Session 2, Six Feature Deep Dives

Speakers: Adi (product) and Gal (models and classification). Audience: the whole company. About 30 minutes before the demo.

---

## Slide 1. G2 Atlas, Session 2

Welcome to session 2 of the Atlas Knowledge Series.

Last time we covered how Atlas is organized. Today we go deep on six features.

*Next:* Here's how they fit together.

---

## Slide 2. One Merchant, Six Features

Each feature is a moment in one merchant's life in Atlas.

When the client onboards a merchant, Merchant Details Check makes sure the merchant is who it says it is. It keeps checking on every scan.

While the merchant is monitored, Monitoring Controls let the client pause and resume.

And when findings come in, four features help the analyst act on them: decide once, record why, dispute what's wrong, and snooze what can wait.

The plan: six deep dives, then a live demo, then you try the prototype yourselves.

The goal: by the end, anyone here can explain each feature to a client.

We'll keep questions to the end. If anything comes up along the way, ask it in our new Slack channel, #atlas-support, or here in the Teams chat, and we'll answer each one.

*Next:* Let's start with the first one.

---

## Slide 3. Feature 1: Same Finding, Same Decision

Feature one.

---

## Slide 4. Decide Once, Not Every Scan (Live)

This one is live.

When an analyst makes a decision on a finding, Atlas remembers it. If the same finding comes back in the next scan, it gets the same decision.

It only works for identical findings. If anything is different, the analyst sees it.

*Next:* Here's what that looks like step by step.

---

## Slide 5. Decide Once. Atlas Remembers.

A scan flags a finding, say restricted content on a page. It's To Review.

The analyst checks it and decides No Risk.

Next scan, same finding, nothing new on the page.

Atlas keeps the decision. No second review.

The logic is simple: nothing new, the decision stands. New evidence, it goes back to To Review.

*Next:* From the client's side.

---

## Slide 6. From One Decision to Every Scan

The client's analyst does the work once. The scans after that respect it.

One thing to know: if a later scan brings new evidence, the finding goes back to To Review for a fresh look. So nothing new slips by.

*Next:* A quick example.

---

## Slide 7. The Same Page, Reviewed Once

Demo Store's promo page gets flagged for restricted content. The analyst checks it and decides No Risk.

Without this, next month's scan flags the same page, and the analyst checks it all over again.

With Atlas, next month's scan shows the page with the decision already in place.

What makes it cool: only identical findings carry the decision. Anything new still reaches the analyst.

*Next:* Where you'll find it.

---

## Slide 8. Set on the Finding, Kept in Monitoring

The analyst sets the decision on the finding. Monitoring keeps it on every scan after that.

Three things to remember: it carries only to an identical finding, new evidence sends it back to To Review, and a No Risk finding adds no risk to the merchant.

*Next:* Deciding is one part. Recording why is the next.

---

## Slide 9. Feature 2: Comments

Feature two.

---

## Slide 10. Record Why, Right on the Finding (Live)

This one is live.

Analysts write their reasoning right on the finding. Colleagues see it, so nobody checks the same thing twice.

And if you made a mistake, you can fix your own comment.

*Next:* The flow.

---

## Slide 11. The Why Stays on the Finding

The analyst checks the finding and writes why, like "Item removed from the product page."

Atlas saves it on the finding, with the author and the date.

A colleague opens the finding, reads the reason, and skips the re-check.

One rule: a comment never changes the finding's status. Writing a comment and making a decision are two separate things.

*Next:* From the client's side.

---

## Slide 12. From Decision to Shared Reasoning

The analyst opens the finding and goes to the Comments tab.

They write why they decided. Everyone who opens the finding sees it, with who wrote it and when.

The author can edit or delete their own comment.

Why it matters: the reason behind every decision stays on the finding, for the team and for audit.

*Next:* An example.

---

## Slide 13. Two Analysts, One Check

Analyst A checks a finding. The item was removed.

A week later, Analyst B opens the same finding. Nothing says it was checked, so they check it again.

With Atlas, Analyst A writes the reason on the finding. Analyst B reads it and moves on.

What makes it cool: in MerchantView nobody can edit or delete a note. In Atlas, authors correct their own.

*Next:* Where it lives.

---

## Slide 14. On the Finding and on the Merchant

Comments live in two places.

On the finding, there's a Comments tab next to the evidence.

On the merchant, there are notes about the merchant as a whole. The two are kept separate.

Each comment shows who wrote it and when. And again, a comment never changes a finding's status.

*Next:* Sometimes the analyst doesn't agree with the finding at all.

---

## Slide 15. Feature 3: Finding Disputes

Feature three.

---

## Slide 16. Dispute a Finding, Follow It to the End (Live)

This one is live.

When the analyst thinks a finding is wrong, they dispute it inside Atlas.

They can dispute many findings at once with one reason. They can track each dispute from Submitted to the outcome. And if we accept it, the finding is corrected and the merchant's risk is recalculated.

*Next:* The flow.

---

## Slide 17. Dispute It, Track It, Fix the Risk

The analyst disputes findings. Say three findings, one reason.

Support reviews it. If they need more information, they ask the analyst.

If Support accepts, Atlas corrects the finding and recalculates the merchant's risk. If Support rejects, nothing changes.

The logic: an open dispute never lowers risk. Only an accepted one does.

*Next:* From the client's side.

---

## Slide 18. From Challenge to Corrected Risk

The analyst selects findings and chooses Dispute.

They pick a reason, like "Not a violation", and add a short explanation.

The finding shows Disputed. If Support asks a question, the analyst sees Needs your reply, and answers in Atlas.

Support decides. An accepted dispute sets the decision and recalculates the risk.

Why it matters for us: every dispute's reason and outcome is recorded. So wrong findings show us where detection needs work.

*Next:* An example.

---

## Slide 19. Many Wrong Findings, One Dispute

In MerchantView, each disputed finding becomes its own Support ticket, and the analyst can't see where it stands.

In Atlas, the analyst disputes all the findings at once, with one reason, and follows each one.

When we accept it, the finding is cleared and the merchant's risk is recalculated.

*Next:* Where it lives.

---

## Slide 20. On the Findings, Tracked to the Outcome

The analyst disputes from the merchant's findings, one or several, and follows each one in its dispute panel.

On the findings and merchant lists, there's a Disputed filter, by stage.

The stages: Submitted, In Progress, Additional Info Required, Accepted, Rejected, and Withdrawn.

Behind the scenes, Support works in Jira. The client never sees a ticket. They only see G2RS Support.

*Next:* Now back to the start of the merchant's life: onboarding.

---

## Slide 21. Feature 4: Merchant Details Check

Feature four.

---

## Slide 22. Check What Merchants Tell You (Live)

This one is live.

The client tells us who the merchant is: name, phone, email, address. Atlas checks that against what the merchant's own website shows.

The client sees both values side by side. Each mismatch is its own finding and raises the merchant's risk.

Here's an example: a U.S. merchant whose site lists a sanctioned country. That gets flagged.

*Next:* The flow.

---

## Slide 23. What They Say vs. What the Site Shows

The client submits the merchant's details, say the email sales@demostore.com.

Atlas reads the website. The site shows info@shop-xyz.net.

Atlas compares each field. Different email domains: mismatch.

The analyst reviews it, with both values side by side.

The logic: a gap between what the merchant told the client and what the site shows is a risk signal.

*Next:* From the client's side.

---

## Slide 24. From Submitted Details to Finding

The client adds a merchant with its legal name, phone, email, and address.

Atlas reads the site and pulls the same details.

Each mismatch becomes a finding. The analyst sees both values and decides.

Good to know: it runs only in portfolios with the Operational Risk service on, and only for fields the client entered.

*Next:* An example.

---

## Slide 25. Same Merchant, a Different Email

The client adds a merchant with sales@demostore.com. The site shows info@shop-xyz.net.

Without this, nothing compares the two, and nobody notices.

With Atlas, the analyst sees both emails before approving the merchant.

What makes it cool: email matches on the company domain. So sales@ and support@ at the same company count as a match. We only flag a real difference.

*Next:* Where it lives.

---

## Slide 26. Onboarding and Monitoring

It runs in two places.

At onboarding, when the client adds the merchant.

And in monitoring, on every scan, using the details on record.

The analyst sees an Operational Risk section under the website's findings, one row per field. Mismatches also show in the merchant's categories on the Merchants list. And any change to the merchant's details is recorded in the activity log.

*Next:* Back to findings. What if a finding is fine for now, but you want to look again later?

---

## Slide 27. Feature 5: Snooze and Reactivate

Feature five.

---

## Slide 28. Silence a Finding, for Now (Live)

This one is live.

The analyst snoozes a finding, or a whole URL, for a set time. When the time's up, it comes back for review on its own.

Every snooze records its reason.

*Next:* The flow.

---

## Slide 29. Silence It Now, See It Again Later

The analyst snoozes a finding, or a whole URL.

They pick how long, say 3 months, and write a reason.

The finding stays visible, with the days left on it. Its risk doesn't change.

When the snooze ends, the finding goes back to To Review.

The logic: snooze mutes the noise for a set time. Risk never changes, and the finding always comes back.

*Next:* From the client's side.

---

## Slide 30. From Snooze to Review

The analyst selects a finding or a URL and chooses Snooze.

They pick 1, 3, 6, or 12 months, or a specific date, and write a reason.

The finding stays visible with the days left. When the time's up, it's back in To Review.

Good to know: the analyst can extend the snooze, edit the reason, or cancel it early.

*Next:* An example.

---

## Slide 31. Re-check in a Quarter, Not Every Scan

The analyst is okay with a finding for now, but wants to check it again later.

Without snooze, there are two bad options: see the alert on every scan, or set a permanent decision. And a permanent decision can hide a risk that comes back.

With Atlas, they snooze it for 3 months, with a reason. In 3 months it comes back for a fresh look.

And clients use this a lot: 3,299 snoozes by 22 MerchantView analysts in 90 days. The most common length was 3 months.

*Next:* Where it lives.

---

## Slide 32. On the Finding, Filtered on the List

The analyst snoozes from the merchant's findings, and sees the days left on each one.

There's a Snoozed filter: currently snoozed, previously snoozed, or by expiry date.

Three things to know: a snooze never changes risk, merchant status, or monitoring. Turning monitoring off or terminating the merchant clears its snoozes. And every snooze records who, when, how long, and why.

*Next:* Last one. Instead of one finding, what about the whole merchant?

---

## Slide 33. Feature 6: Monitoring Controls

Feature six.

---

## Slide 34. Pause and Resume Monitoring (Live)

This one is live.

The analyst can pause monitoring on a merchant in one click, and resume it when ready.

The merchant's status and risk stay the same.

*Next:* The flow.

---

## Slide 35. Pause Without Losing a Thing

The analyst pauses monitoring. Scans stop.

Atlas keeps everything: status and risk don't change.

When the client is ready, the analyst resumes. Atlas runs a fresh scan, and monitoring continues.

The logic: monitoring, status, and risk only move when someone moves them.

*Next:* From the client's side.

---

## Slide 36. From Pause to Resume

The analyst pauses monitoring on a merchant. Atlas stops scanning it. Open disputes carry on.

Status and risk stay as they were.

The analyst resumes, and a fresh scan runs.

Good to know: the client can add or remove merchants from monitoring in bulk.

*Next:* An example.

---

## Slide 37. Stop Scanning, Keep the Record

A client stops working with a merchant for a while.

Without this, scans keep running, and new findings keep coming in for a merchant nobody needs to review.

With Atlas, the analyst pauses monitoring. When the client is ready, they resume, and a fresh scan runs.

What makes it cool: monitoring, status, and risk never change each other behind your back. Each one moves only when someone moves it.

*Next:* Where it lives.

---

## Slide 38. On the Merchant and the Merchants List

On the merchant, the analyst pauses and resumes monitoring.

On the Merchants list, they add or remove merchants in bulk, and filter by monitoring status.

Three things to know: pause and resume only change monitoring. A paused merchant's findings can still be disputed. And turning monitoring off clears active snoozes.

That's all six.

*Next:* Questions.

---

## Slide 39. Questions

That's session 2: six features, one merchant's life in Atlas.

Questions? Product questions to me, model and classification questions to Gal.

Then we'll switch to the live demo, and after that you'll try the prototype yourselves.
