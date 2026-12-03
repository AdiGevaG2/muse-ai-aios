# Presenter Script: Atlas Session 1, Slides 10-17

Speaker: Atlas PM. Audience: Sales and Customer Success. About 10 minutes plus the demo.

---

## Slide 10. Three Proven Platforms. One Atlas.

We have three products today.

Atlas brings them together. Some of it we rebuilt better, like one merchant record, connected sites, reviews and adverse media, and disputes. Some of it is new, like a monitoring schedule per service, change detection, web traffic, policy checks, and agentic underwriting.

*Next:* Let's start with how Atlas is organized.

---

## Slide 11. Your Organization, Structured (Live)

This one is live.

A client's merchants sit in the organization, and each merchant belongs to one or more portfolios. Portfolios sit under the organization, and each one has its own setup and rules.

So a client can split by region, by business line, whatever matches how they work.

Access is set per portfolio, so people only see what they're supposed to see. And you work one portfolio at a time.

*Next:* Once you have portfolios, each one can have its own risk settings.

---

## Slide 12. Set Your Own Risk Levels

This one is live, but only G2 users can use it in the first phase.

The client decides which findings count as violations, and how risky each one is: Critical, High, Medium, Low, or No risk.

Each portfolio can have its own settings. Changes only apply to new findings, not old ones.

*Next:* Sometimes one level per category isn't enough.

---

## Slide 13. Set Risk Appetite by Condition

This one is live too, and like the previous one, only G2 users can use it in this phase.

A rule changes a category's risk level depending on what else is on the site.

Here's an example: Alcohol is Critical by default. But if there's no payment page, the client can set it to No risk, because nobody can buy anything.

So clients get fewer alerts on merchants that aren't actually a problem.

*Next:* And what if our categories don't cover what a client cares about?

---

## Slide 14. Monitor With Your Own Keywords (This quarter)

Planned for this quarter.

A client adds their own keyword list, like "jackpot" or "free spins", and Atlas checks for it on every scan like any other category. Hits come with evidence.

The list belongs to that client only. Other clients never see it.

*Next:* Some clients don't want to log in at all. They want it in their own systems.

---

## Slide 15. Atlas, Connected to Your Systems (In development)

In development.

The API lets a client manage merchants and get findings from their own systems, without exporting by hand from the UI. It covers merchants, findings, actions and reports.

*Next:* Let's put it all together with one merchant.

---

## Slide 16. Add Once, Check Everywhere

This slide explains how Atlas works.

**One: add it once.** The merchant is added to the organization one time. Each merchant has its own unique ID, and its details are shared across portfolios. No two versions of the truth.

**Two: place it.** The same merchant can sit in one or more portfolios. Say a bank has an onboarding team and a monitoring team. Both can work the same merchant, each in their own portfolio.

**Three: check it.** This is where the portfolio matters. Each portfolio decides:
- Which services run on its merchants, for onboarding and for monitoring.
- How often each service scans: daily, weekly, every two weeks, monthly, or quarterly. Each service gets its own schedule, so content can scan monthly while connected sites scan weekly.
- Which content categories it cares about, and how risky each one is. That's the categories matrix.
- When a category's risk level changes based on what else is on the site. That's the rules.

So one team can be strict and another can be relaxed, on the same merchant, and neither affects the other.

**Four: decide.** Every merchant gets a clear status: To Review, Under Review, Approved, Rejected, or Terminated. Anyone who opens it knows where it stands in that portfolio.


*Next:* Okay, let me show you.

---

## Slide 17. Short Demo

Switching to the prototype now, using a demo account. It's a prototype, not the live product.

Five stops.

---

## Atlas Demo

### 1. Merchant list: risk, categories, assignee and status

This is where an analyst starts the day.

Every merchant in the portfolio, on one screen. For each one you see the risk level, which categories were found, who it's assigned to, and its status.


Let's open one.

### 2. Merchant page: edit details, comments and status

This is the merchant's one record.

Up top, you see the merchant's risk, here Critical, because of the marijuana finding. Next to it is the monitoring indicator, showing whether this merchant is being monitored right now: On or Off.

Below that are the findings, grouped by website. Each finding has its own risk and its own decision, so the analyst decides finding by finding, not just on the whole merchant. And if a finding doesn't need attention right now, you can snooze it from the menu on the right.

Now the Merchant Details tab. If something's wrong, like the name or the website, you fix it right here.

Here are the comments. The team leaves notes on the merchant, so the next person doesn't start from zero.

And here's the status. I'll move it from To Review to Approved. Everyone sees the same status in this portfolio.

Now let's see how this is set up behind the scenes.

### 3. Settings: portfolios under the organization

Here's the organization, and the portfolios under it.

The client sets it up to match how they work: by region, by business line, by team.

Let's open one portfolio.

### 4. Portfolio settings: enable a service and set the cadence

Each portfolio picks its own services, and there are two kinds.

Onboarding services run once, when a new merchant is added for onboarding. This is the check before the client approves the merchant: what the site sells, which MCC it falls under, and which other sites it's connected to.

Monitoring services keep running after that, on a schedule. Content categories and connected sites get scanned again and again, so if a merchant changes what it sells after approval, the client finds out.

Simple way to say it: onboarding is "should we take this merchant?", monitoring is "is this merchant still okay?"

I'll turn a monitoring service on, and set how often it scans. Say weekly. Each service has its own schedule, so I can set another service to monthly without touching this one.


Last stop: what this portfolio actually considers risky.

### 5. Client's risk appetite: content categories, MCC and rules

Let's continue to the client's risk appetite configuration. This is where the client tells Atlas what "risky" means to them.

Content categories are about what's on the merchant's website, like gambling or adult content. The client decides if each category is active in this portfolio, and sets its risk level. Gambling might be High here and Medium in another portfolio.

MCC categories are about the merchant's type of business, by its merchant category code. Same setup: each MCC is active or not, and gets a risk level. Wine Producers might be No risk here and High in another portfolio.

Rules are the fine-tuning. Categories give each finding one risk level. Rules change that level based on what else is on the same URL.

Every rule reads like a sentence: if this is found, and that is found or not found, then change the risk of this category to this level.

Let me open one. "Racism and Payment Page Detected." If racism is found on the URL, and a payment page is found on the same URL, then racism goes to Critical. Why? Racist content on a site that also takes payments is much more serious than on a site that sells nothing.

It works the other way too: a rule can also lower the risk. Here's a gambling rule: if gambling is found, and a payment page is not found, then gambling goes down to Low. A gambling site that can't take payments is less risky. Each client sets the rules to match their own risk appetite.

So the client gets alerts that match their real risk, and fewer that don't.

One thing to know: a new rule or a change only applies from the next scan.

Reminder: risk levels and rules are open to G2 users only in this phase, so for now we set them up for the client.

That's Atlas in five minutes: one record, organized by portfolio, checked the way each client wants.
