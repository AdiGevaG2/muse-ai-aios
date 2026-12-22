---
name: mini-prd
model: claude-opus-5-5
description: Write a short (1-2 page) requirement doc for a dev handoff, skipping discovery/PRD ceremony. Use when the user says "mini prd", "quick requirement doc", "short spec for dev", or the ask is small/well-understood enough that full discovery is overkill. Not /prd, which carries personas, scope, and metrics for larger features.
---

# Mini PRD

A short, dev-ready requirement doc for small or well-understood asks. Replaces
`/prd` + `/spec` for asks that don't warrant either in full — this doc goes
straight to a developer.

## Required reads

1. `../../../outputs/README.md`, then the feature `README.md` if it exists. If
   the feature workspace does not exist, create
   `outputs/<feature-name>/prd/` when writing the artifact — do not require a
   full README init for this doc.
2. `second-brain/context/features/<feature-name>.md`, only if it already
   exists. Do not run full brain-grounding — this is a lighter touch than
   `/prd`.
3. `references/mini-prd-template.md`.

## Map today's states (before drafting)
When the feature changes merchant statuses, portfolios, or scans, the first
step is the platform state model,
`domains/atlas/second-brain/context/state-model.md`. Run
`scripts/state-model-check.sh`; update only the rows whose source files
changed, and fill only the gaps the feature touches, with `/reverse-engineer`.
Never rebuild it. It lists every status and transition
(including system-driven ones), every scan state per scan type and service
(including internal analyst review and release, and WebID), every object attached to a merchant
(decisions, ignores, snoozes, disputes, comments, WebID, owner) with whether
it is per portfolio, and what happens to each today on add, move, remove, add
back, and status change. Write no requirement before it exists. For each
requirement, state what happens to every item in the inventory it touches, or
list it in Open Questions. When dev raises a question the inventory missed,
add that item to the state model.

## One source of truth (before drafting)
Before writing any section or requirement, check whether it already exists in a
PRD published to Confluence or one in progress. If it does, stop and ask the PM:
add it again, or add a short summary with a reference link to the PRD that owns
it. Never copy it in silently. Developers should not re-read what is built,
being built, or planned in the near term.

## Write

- Preserve the template's sections and order: TL;DR, Definitions, Problem and
  Goal, Key Requirements, Prototype, Feature Behavior, Acceptance Criteria,
  Data, Open Questions / Assumptions.
- Key Requirements: a short numbered list of what the feature must do, one
  line each, so the reader gets the "what" at a glance before the journey.
  State outcomes, not steps; the step-by-step detail stays in Feature
  Behavior. Every item must be covered by Feature Behavior and Acceptance
  Criteria.
- Prototype: required when `outputs/<feature-name>/prototype/` holds a
  prototype. The section holds only the `Open prototype` link. Omit the
  section only when no prototype exists.
- Screenshots are required whenever a prototype exists, wherever it is saved
  (PM rule, 2026-12-20). Never skip them. If the browser tool blocks
  `file://`, serve the folder with `python3 -m http.server` and capture from
  `http://127.0.0.1`. If capture still fails, stop and tell the PM before
  handoff.
- Anything the doc requires that the prototype does not show gets a note
  directly below the item (or its screenshot): `> **@Dana Fridman, not in the
  prototype:** <what to add>` (PM rule, 2026-12-20). On Confluence it becomes
  a note panel per the publish skill.
- Tooltips: list every tooltip and hover text the prototype shows, with its
  exact wording, under the item it belongs to (PM rule, 2026-12-20). Find them
  in the prototype code, not only by hovering.
- Screenshots: 4-5, captured from the prototype per
  `../_shared/prototype-screenshots.md`: the entry screen, the main action,
  one error, the confirmation, and the empty state if the flow has one. Never
  one per state. No caption text above a screenshot. Each sits in Feature
  Behavior under the Requirements step (or error/empty-state item) that shows
  that screen, not in the Prototype section.
  Drop "Open Questions / Assumptions" entirely if there is nothing to put in
  it — don't leave it empty with a placeholder. Separate top-level sections
  with a `<br>` line, matching the template.
- Definitions: one bullet per term, bolded term followed by a plain-language
  explanation on the same line — never a flowing paragraph of prose. Include
  only terms the doc actually depends on (domain nouns like portfolio, named
  products, or any term used in a specific sense in this doc) — omit the
  section entirely if the doc uses no terms that need pinning down.
- Every section as short as possible. No irrelevant detail, no boilerplate
  sentences that restate the section heading.
- Feature Behavior carries the weight a full PRD would defer to `spec.md`:
  numbered happy-path steps (one action per step, ending in the outcome and
  confirmation), a named sub-choice block if the flow branches, then Empty
  state, Errors, Permissions, and API as their own labeled sub-blocks. Include
  a sub-block only when there is an actual specification or requirement to
  state for it — omit it entirely rather than writing "N/A" or "no separate
  empty state." An omitted sub-block is not a gap to flag in Open Questions;
  it means the case doesn't need distinct handling. State what the system
  actually does in each case that does apply; a dev should not have to infer
  it. Feature Behavior always has two sub-headers: `### Prerequisites` (what
  must hold before the flow starts, or "None") and `### Requirements` (the
  steps and sub-blocks above).
- Requirements structure: group the items into parts, one per user flow, each
  under a `#### Part 1: <flow name>` header (colon, not period). Directly
  under `### Requirements`, before the first part header, put a bullet list
  with one bullet per part: `- Part 1, <flow name>: <one line on what it
  covers>`. Do not put a numbered summary list under a part header: Key
  Requirements already carries it. The bullet list of parts stays. Every line under an item title is numbered (1., 2.);
  bullets appear only as sub-lines under a numbered line that introduces
  them, such as "Atlas shows:". Under each part header, one bold item per
  action labeled `**1.1 <title>**`, `**1.2 <title>**`, then `**2.1 <title>**`
  in Part 2. Order items as the user moves through the flow. Unrelated flows
  go in separate parts. A doc with one flow still has `#### Part 1:`. Never
  label items "Step N.". Cross-references use the number: "See 1.4."
- Heading hierarchy, so sizes step down in the preview: `#` title, `##`
  section, `###` sub-section, `#### Part N: <flow name>`, then each item as a
  bold line `**1.1 <title>**` with its list on the very next line, no blank
  line between. Never make an item a heading. Size and spacing come from
  `.vscode/markdown-headings.css`; never add styling inside the doc.
- Feature Behavior opens with the Figma link, if one exists for this feature
  (check discovery/PRD/README before asking; omit the line entirely if none).
- Domain terms that name a product capability or mode (e.g. Monitoring,
  Onboarding) are capitalized as proper nouns throughout the doc.
- Register throughout: plain professional document prose. Not spec-speak
  (clause-stacked sentences, "system shall"), not casual (Slack tone, arrows
  like "→" standing in for verbs). Short declarative sentences, complete and
  grammatical, the way a requirements doc reads — not the way a chat message
  reads.
- One idea per sentence. Split any bullet that needs "and" more than once
  into sub-bullets or a short list. Lead with the actor or condition ("User
  enters X" / "If Y occurs, Z happens"), not a wall of clause after clause.
- TL;DR: one line. Problem and Goal: state the gap in 1-2 sentences starting
  with the bold label **Problem:**, then the goal as its own sentence starting
  with the bold label **Goal:** — not one dense comma-chained
  sentence, and not an informal aside. Follow the goal with three one-line
  labeled items: **Why we need it**, **Value for the client**, and **Why now**.
  Put a `<br>` line between Problem, Goal, and each labeled item, so they do
  not read as one dense block.
  Source each from the README, brains, or tickets; if "why now" is unknown,
  omit that line and add it to Open Questions.
- Keep Problem and Goal short (approved 2026-11-22): the problem in at most 3
  short sentences, one per pain; the goal in one sentence; Why we need it and
  Value for the client in 1-2 sentences each. No examples, lists of client
  types, or restated requirements in this section.
- Never frame Problem, Goal, or Why we need it around MerchantView ("Atlas
  replaces MerchantView", "match MerchantView"). Atlas is not a MerchantView
  parity build. State the client need directly. MerchantView behavior may
  appear only as current-behavior evidence.
- Length: 1-2 pages of text plus screenshots. Short does not mean cutting
  required sections or folding acceptance criteria into one-liners.
- Errors: numbered list, each item one sentence — condition, then result
  ("X blocks creation and shows Y"), not "X: blocked, Y shown" or "X → Y"
  shorthand.
- Acceptance criteria are Given/When/Then scenarios, one per distinct
  behavior — not a checkbox list. Before writing them, run the two-pass
  exploration in `../_shared/scenario-exploration.md`. Format:
  ```
  **Scenario: <name>**
  - Given <precondition>
  - And <precondition, if needed>
  - When <action>
  - Then <observable, testable result>
  ```
  Each distinct case found by the exploration gets its own scenario or its own
  Examples row; do not fold separate cases into another scenario's Given/And.
  Consolidate with Rule, Background, and Scenario Outline as set out in
  `../_shared/scenario-exploration.md`, "Writing the scenarios".
  Then is the check, not a re-narration of the mechanism already described in
  Feature Behavior. Ban vague terms ("works correctly", "handles errors
  gracefully").
- Use `ASSUMED:` for anything not verified rather than asking or guessing
  silently into a stated fact. Each `ASSUMED:` line sits in the body, under
  the item or block it applies to (e.g. a numbered line in 1.2, a bullet in
  API), never in Open Questions (PM rule, 2026-12-16).
- **Open decisions live only in Open Questions.** Never
  mention them in the body: no "is open", "not confirmed", "TBD behavior",
  "see Open Questions", or hedged current-state notes in TL;DR, Problem and
  Goal, Feature Behavior, Acceptance Criteria, or Data. The body states only
  decided behavior. Write the open item once at the bottom as an action, e.g.
  "Check with Core the current implementation and future plans for X." A Data
  baseline figure not yet pulled may still read `TBD` with its source.
- Data: Baseline, Success measure, and Recorded data sub-blocks. Pull baseline
  figures through `/baseline-data` (domain `config.json` holds the project
  IDs); each figure carries its source and date range. A figure not pulled is
  `TBD` with the source that holds it, never an estimate. The success measure
  is one or two signals, not an analytics plan. Recorded data lists the values
  the feature stores; omit that sub-block if the feature stores nothing new.
- No persona section, no scope-in/scope-out table, no full analytics plan —
  those stay in `/discovery` + `/prd` for features big enough to need them.

## Gap check before handoff

Required. Never skip it. If time runs out, stop and ask the PM first. About
five minutes. Run each check only when it applies:

1. **Status by event**, when the feature has statuses. From the state
   inventory, in working notes, not the PRD, list every status against every event: added new, added again or
   to another portfolio, uploaded again, scan arrives, scan fails or never
   returns, user changes status, monitoring on/off, API call. Every empty
   cell goes into the PRD or to the PM as a question.
2. **Compare with today**, when the PRD adds or changes a status or behavior.
   Compare it with its closest current equivalent in Atlas code (e.g. a new
   Rejected against today's Terminated: snoozes, disputes, comments, actions).
   State what carries over.
3. **Definitions and API.** Test each defined term against one edge case
   (already seen, severity changed, excluded source). Add one line on what
   existing API clients will see.

4. **Every sentence makes sense and is true.** Applies to every sentence in
   every section of the PRD, and to every sentence in the handoff reply. Before
   showing any sentence:
   - One claim per sentence. Never join two outcomes with "and" when they
     apply to different statuses, roles, or conditions.
   - Trace each claim to a numbered PRD step or to something the PM said. Cut
     a claim with no source. When showing a draft to the PM, show the sources
     next to it.
   - A summary keeps every condition of its source (who, when, which status)
     and is never broader than it.
   - Check it against every case it covers (status, role, condition). Rewrite
     a sentence that is false for any of them.
   - Reread it literally, as a reader who does not know the intent.
   - State what users cannot do today only with current-state evidence or the
     PM's word.

Report the gaps found, and the PM questions they raise, in the handoff reply.

## Output

`outputs/<feature-name>/prd/<feature-name>-mini-prd.md`.

Checks run once, at the end, after every requested artifact is written: one
validate-docs pass on the mini PRD, and the prototype design review. Run them
in parallel. Apply fixes, then
recapture only the screenshots the fixes changed.

After writing, report the artifact and any open items, then stop.

When amending a mini PRD whose feature has a spec, update the spec in the same
turn so it matches the mini PRD. The mini PRD is the source of truth; the spec
never keeps behavior the mini PRD no longer states. Report both changes
together.

## Confluence page layout

When a mini PRD is saved to Confluence, render the requirements this way
(approved on the Merchant Status and Monitoring per Portfolio page, 2026-11-20):

- Each subsection header (`1.1 Title`) is a bold paragraph indented one level
  (`<p style="margin-left: 30px"><strong>1.1 Title</strong></p>`).
- The numbered steps and any intro text under that header sit at the same
  indent as the header (`margin-left: 30px`), with typed numbers ("1. ...").
  Confluence cannot indent a real list, so these are paragraphs, not `<ol>`.
- Bullets inside a step go one level deeper (`margin-left: 60px`, "• ...").
- A screenshot under an indented step must line up with that step's text.
  Confluence cannot indent an image, and an inline image renders as a
  thumbnail. So bake the indent into the image: add a white left margin of
  30 display pixels (`30 x image width / display width` image pixels), upload
  it as `<name>-indent.png`, and set the figure width to display width + 30
  (700 becomes 730), `align-start`. A screenshot under a non-indented heading
  gets no margin. Check the result in a PDF export before reporting done.
- Every update sends the full page body, and the page keeps its parent page.
