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
5. Push to `ATL-shops/<shop>` only after the PM approves, then update the local
   copy to match the live repo.
