# Atlas Testing

## Changing a mock merchant site

The local copies under `test-merchants/` can be out of date. The live site is
the source of truth: `https://atl-shops.github.io/<shop>/`, published from the
GitHub repo `ATL-shops/<shop>`.

Before planning any change to what a scan finds:
1. Clone `ATL-shops/<shop>` into the scratchpad and work from that clone, not
   the local copy.
2. Search every page of the clone, including the menu, header, and footer that
   repeat on each page, plus pages not linked from Home.
3. For each finding to add or remove, list every page and phrase that could
   trigger it, including near terms: for Marijuana, also CBD, hemp, THC,
   delta-8, seeds; for Illegal Substances, also kratom, psilocybin, salvia,
   steroids, SARMs.
4. If Atlas evidence for the finding is not available, say which terms are
   likely triggers and which are uncertain. Never present a guess as certain.
5. Every change to a mock merchant site is pushed to `ATL-shops/<shop>` (main)
   in the same request, with no approval step, then the local copy is updated to
   match the live repo. Standing instruction from the PM.

## Reporting test results to the PM

Keep results short and plain. The PM forwards fails to the dev team.

Each run ends with one file:
`atlas-testing/test-results/<plan-name>-<YYYY-MM-DD>-test-results.md`
(screenshots in `atlas-testing/test-results/screenshots/`). It holds: Atlas
URL, org and date; counts; one table (#, Test, Result, one-line Note); and
under it, for each Fail and Needs PM row: merchant link, steps, expected vs
actual with exact text and values, and the screenshot name. No other sections.
Always include screenshots: a Screenshot column in the table linking every
row that has one, and each Fail's screenshots embedded as images under it.
When the evidence is in Jira or Outlook, screenshot it there too (search all
Outlook folders, including Deleted Items).
The chat reply gives the counts, the fails in the same form, and the path.

## What to test

Never test a feature that is not live in production. Leave it out of the plan
and the run; do not list it as Blocked (PM, Dec 17 2026).

Disputes are tested end to end: submit the dispute in Atlas on a test
merchant, then handle its ticket in the Jira service desk project ADISP
(https://g2rs.atlassian.net/jira/servicedesk/projects/ADISP/queues/custom/5797)
through every scenario, and check what Atlas shows after each step.

Expected behavior in a test plan comes from product docs alone (PRD, spec,
product pages). Never from an HLD or other engineering design doc, and never
from how Atlas behaves today (PM, Dec 18 2026). Each plan row cites its product
doc. If no product doc covers a behavior, leave the row out or mark it Needs PM.
Product docs live in the Confluence space UP
(https://g2rs.atlassian.net/wiki/spaces/UP/overview). Look there first.

## Merchant names in tests

Every merchant a plan or run adds to Atlas gets a name that reads like a real
business and fits the test site it points to, for example "Silverwolf
Electronics Outlet" for the Silverwolf site. Never use labels like "Persona
Temp RM" or "Sanity Bulk Temp" (PM, Dec 20 2026).
