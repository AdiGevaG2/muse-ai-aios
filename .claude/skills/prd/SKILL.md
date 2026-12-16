---
name: prd
model: claude-opus-5-5
description: Write or amend the feature PRD from approved discovery or explicit PM direction. Use when the user says "write the PRD", "draft the PRD", or asks to amend product intent. The PRD is product intent, not implementation detail.
---

# PRD

Create or amend a PRD from approved discovery or explicit PM direction.

## Required reads
1. `../../../outputs/README.md`, then the feature `README.md`. If the feature
  workspace does not exist, initialize `outputs/<feature-name>/README.md`
  before drafting.
2. Approved discovery, or the explicit PM direction replacing it.
3. Existing PRD only when amending.
4. `references/prd-template.md`.

5. `../_shared/brain-grounding.md`, and the brain files it routes you to.

README links are routing candidates, not required reads. Do not load `INDEX.md`,
`config.json`, style guides, samples, corrections, repos, analytics, designs,
integrations, or agents unless the source exposes a gap.

## Ground in the brains (before drafting)
Run `../_shared/brain-grounding.md`. Required. Discovery's brain reads carry
forward — re-read only the feature note, hypotheses, and decisions, plus
anything the PRD asserts that discovery did not. Requirements use glossary
terms. Cite the brain files behind any requirement's rationale.

## Interrogate the business logic (before drafting)
Work `../_shared/business-interrogation.md` silently. Carry forward what
discovery already answered. What the evidence cannot answer goes into the PRD's
open-questions section — do not put it to the user as questions.

Requirements are the specific target: for each one, be able to say which
business outcome it serves. A requirement that traces to no outcome is either
missing its rationale or does not belong in the PRD — surface which.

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
- Preserve every template section and order. Mark N/A sections `N/A - [reason]`.
- Direct, concise, verdict first. No hype or invented precision.
- Keep product behavior in the PRD, not implementation or Figma detail.
- Prototype section: when `outputs/<feature-name>/prototype/` holds a
  prototype, the section holds only the `Open prototype` link. Screenshots,
  captured from the prototype per `../_shared/prototype-screenshots.md`, sit
  in User Journeys under the step that shows each screen, with no caption text
  above them.
- Requirements structure: group requirements into parts, one per user flow,
  under `Part 1: <flow name>` headers (colon, not period), with items labeled
  `1.1 <title>`, `1.2 <title>`, in the order the user moves through the flow.
  Never label items "Step N.". Cross-references use the number: "See 1.4."
  Directly under `### Requirements`, before the first part header, put a
  bullet list with one bullet per part: `- Part 1, <flow name>: <one line on
  what it covers>`. Each part header then opens with a numbered summary list
  of its flow, one short line per action, before the `1.1` items. Both
  summaries are mandatory: never cut them as duplication, even when a
  critique flags it. Every line under an item title is numbered (1., 2.).
  Bullets appear only as sub-lines under a numbered line that introduces
  them, such as "Atlas shows:".
- Heading hierarchy, so sizes step down in the preview: `#` title, `##`
  section, `###` sub-section, `#### Part N: <flow name>`, then each item as a
  bold line `**1.1 <title>**` with its list on the very next line, no blank
  line between. Never make an item a heading. Size and spacing come from
  `.vscode/markdown-headings.css`; never add styling inside the doc.
- AC as Gherkin: happy paths, failures, permissions, stale/conflicting state,
  empty data, boundaries. Before writing them, run the two-pass exploration in
  `../_shared/scenario-exploration.md`.
- Use `Unknown` or `TBD` for missing evidence. Do not invent owners, dates,
  metrics, targets, behavior, or decisions.
- **Open or unclear items live only in the Open Questions section.** Never
  mention them in the body: no "is open", "not confirmed", "see Open
  Questions", or hedged current-state notes in goals, requirements, behavior,
  or acceptance criteria. The body states only decided behavior. Write the
  open item once at the bottom as an action, e.g. "Check with Core the current
  implementation and future plans for X."
- Stamp version `vN`. Intent changes flow through the PRD first.
- Surface source conflicts for PM arbitration.

## Output
Default for new features:
`outputs/<feature-name>/prd/<feature-name>-prd.md`, with the version stamped at
the top. For historical features, follow the README.

After writing a new PRD, report the artifact and unresolved items, then stop.
Do not roll into the spec in the same turn. Do not ask for approval.

When amending a PRD whose feature has a spec, update the spec in the same turn
so it matches the PRD. The PRD is the source of truth; the spec never keeps
behavior the PRD no longer states. Report both changes together.
