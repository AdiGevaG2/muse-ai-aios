---
name: publish
model: sonnet
description: Publish the PRD to Confluence and create Jira work items (Initiative/Milestone/Epic/Story/Bug/Subtask). Use when the user says "publish to Confluence", "create the Jira tickets", or "push to Jira". Approval-gated — shows a diff, writes only on approval.
---

# Publish (Confluence + Jira)

Push the PRD out to Confluence and Jira. This is the trust boundary — external
state others act on — so it is always gated.

## Confluence and Jira are separate asks
Ask about each independently, show each diff separately, get each approval
separately. A yes to one is never a yes to the other. Run only what was asked
and skip the rest cleanly — the PM may want Confluence without touching Jira.

## Before you start
- Confirm active domain + feature name.
- Follow `../../../outputs/README.md`. If the feature workspace does not exist,
  initialize `outputs/<feature-name>/README.md`; otherwise read its README
  first.
- Require a current PRD (default `prd/<feature-name>-prd.md`; follow the README
  for historical features). Note its version.
- Read `config.json` for space, project key, and hierarchy. Load domain brain
  systems/policy only for a specific unresolved convention question — not
  wholesale.
- Confluence pages and Jira items are renderings of an already-grounded PRD or
  spec, so `../_shared/brain-grounding.md` does not run again here. What carries
  over is terminology: check the source artifact's terms against
  `second-brain/glossary/` before publishing, since these are the artifacts
  people outside the team read. A mismatch is fixed in the source artifact
  first, then republished — never patched only in the rendering.
- Ask which of Confluence, Jira, or both the PM wants this run — do not assume
  "publish" means both.

## Steps
1. **Confluence** (if requested): render into the matching page template
   (`references/confluence-prd-page-template.md` /
   `confluence-spec-page-template.md`). Renderings only — never edit intent
   while rendering.
   **Resolve placement first**: record space, parent page title/ID, and any
   existing page ID in `references/confluence-metadata-template.md`. There is no
   global default parent; ask per feature and keep the answer. Attach diagrams
   as page files embedded with `<ac:image>` — inline SVG does not work here.
   If the source artifact has a Figma link, embed it as a Figma embed card, not
   plain text — see `references/jira-confluence.md`.
   If the source artifact has a Prototype section, link `Open prototype` to
   the hosted copy. Upload the journey screenshots as attachments and embed
   each inline, left-aligned, under the journey step it sits under in the
   source — see `../_shared/prototype-screenshots.md`.
   **Audit comments before any overwrite diff** (see
   `references/jira-confluence.md`): preserve comments whose referenced text is
   unchanged; if commented text will be deleted or amended, keep the original
   text struck through, marked **Old text, not part of the requirement:**, with
   its comment still attached and the new text after it. If tooling cannot
   verify preservation, report that and stop before requesting approval.
   **Check authorship before any overwrite diff:** diff the page against the
   last version Adi Geva authored and keep every other user's text verbatim; a
   change that touches it is added next to it and flagged, never written over.
   Show what will be published/updated. On approval, upload via MCP.
2. **Jira** (only if requested) **— hierarchy.** Default hierarchy (from `config.json` →
   `jira.issue_hierarchy`): **Initiative** (only for multi-quarter strategic
   work) → **Milestone** (required for each roadmap item) → **Epic**
   (new-functionality or bucket) → **Story/Bug** → optional **Subtask**. Derive
   from the PRD's goals/user-story sections, using the matching template in
   `references/` (Initiative only for genuinely multi-quarter work).
   Before creating: **ask whether Initiative, Milestone, and Epic link to
   existing Jira items or are new**, and **confirm Story, Bug, or a mix**.
   Subtasks only when explicitly requested.
3. **Show a DIFF** of what will be created/changed at every level before
   writing. Flag any existing story that is In Progress — changing those
   mid-sprint is high-stakes; make the user approve them deliberately.
4. **Partial approval:** create only approved items; leave rejected ones flagged
   "diverged from PRD vN" for next run.

## Hard rules
- Never write to Jira/Confluence without explicit approval on the shown diff.
- Never silently resolve, dismiss, rewrite, or discard Confluence comments.
- Never delete text that carries a comment; mark it as old text instead.
- Never overwrite Confluence text written by anyone other than Adi Geva.
- Inherit the authenticated user's permissions; don't broaden scope.
- Record what was pushed vs. left diverged.

## Notes that tag a person (screenshot fixes, open asks)
A note that asks someone to act, such as "@Dana Fridman, fix this screenshot",
is written the same way in the source PRD and on Confluence:
- It sits directly below the screenshot it is about, never above it.
- On Confluence it is a full-width note panel (`panel-note`), the same as on the
  Add Merchant Wizard page: the mention first, then a bold lead-in
  ("Screenshot to fix:"), then the instruction. Keep a blank line between the
  screenshot and the panel.
- Panels cannot sit inside a list item. When the screenshot is inside a numbered
  step, split the list: close the `<ol>`, add the panel, reopen with
  `<ol start="N">` so the numbering continues.
- Targeted edits cannot address images by id. Replace the whole list node
  (`replaceNode`), keeping every media id and every comment annotation as read.
- Colored text must use a hex value (`#BF2669`); `rgb(...)` is refused.

## Notify Data Analysts (BI)
Whenever a Confluence publish or update of a PRD, mini PRD, or spec changes
anything that affects Data Analysts (BI) - data fields, statuses, events,
metrics, definitions, API outputs, reports - prepare a Slack message to
doron.muravnik@g2risksolutions.com after the publish succeeds.
- Never send it without approval, every time. Write the full planned message in
  the reply, then put in the "Need from you" line: "Is this the message to send
  to Doron?" Send only after the PM says yes. A yes covers that one message;
  the next publish asks again. If the PM edits the text, show the new text and
  ask again.
- Do not draft it before the publish succeeds.
- One message for the whole publish. Summarize only the changes the PM
  requested in this session, in 2 to 4 short bullets. Never restate the PRD,
  list what the page contains, or list earlier edits that were already
  published.
- First publish of a new document: there are no changes to report. Write a
  short summary of the feature for this reader, then a clear "What we need
  from you" ask (PM, 2026-12-16). Applies to the Design message too.
- Name the change as the PM asked for it. Where a log or record is involved,
  state exactly which events it records and which it does not.
- Each bullet names the thing that changed and how: a status renamed or added,
  a field added or removed, an event now recorded, a definition changed.
- End with one link per updated page.
- Skip it when the change cannot affect BI data (wording, layout, typos).
- Not sure whether a change affects BI: ask the PM in the "Need from you" line.
- Record the notification in `publish-log.md`.

## Notify Design (UI/UX)
Whenever a Confluence publish or update of a PRD, mini PRD, or spec changes
anything that needs a UI/UX change - a screen, flow, step, control, label,
status shown to the user, empty/error state, or a screenshot that no longer
matches - prepare a Slack message to Dana Fridman after the publish succeeds.
Her Slack user ID is U0359BD8D08 (Dana Fridman, Senior Product Designer).
Also use this message when the PM asks to notify Dana about notes on a page.
- Same approval rule as the BI message: write the full planned message in the
  reply, then put in the "Need from you" line: "Is this the message to send to
  Dana?" Send only after the PM says yes. A yes covers that one message.
- Do not draft it before the publish succeeds.
- One message for the whole publish. Summarize only the UI/UX changes the PM
  requested in this session, in 2 to 4 short bullets. Never restate the PRD.
- Write it for a designer, grouped by screen: a numbered bold heading per
  screen ("Merchant page, three-dot menu"), then in plain words what she sees
  now, what to change, and why. New screens go in their own group, each with
  when it happens and the exact message text.
- Never use screenshot file names (across-01) or PRD section numbers as the
  way to identify a screen; she does not know them. Describe the screen.
- Include every open note that tags her on the page (fixes, missing screens,
  prototype attach, open questions she owns), after verifying each one below.
- Never ask Dana to do work you have not verified is still needed. Before
  drafting, check every ask against the live Confluence page and the current
  screenshot or prototype: open the image, confirm the problem is still there,
  and confirm the missing state is not already in the prototype (if it is,
  take the screenshot yourself). Drop anything stale or unverified; never
  include an ask as "probably". When a note's fix itself is unclear (two
  counts that measure different things), ask the PM before including it.
- Report to the PM what you confirmed, what you left out and why.
- After sending, make the page notes match the message: same plain wording,
  tagged to Dana, no stale timing ("once Dana is back"). Show the PM the
  before/after per note and publish only on approval. Edit the source PRD the
  same way.
- End with one link per updated page.
- Skip it when the change has no visible effect (wording in the doc only,
  data or API only, typos).
- A change that affects both BI and UI/UX gets both messages, each scoped to
  its reader.
- Not sure whether a change affects UI/UX: ask the PM in the "Need from you"
  line.
- Record the notification in `publish-log.md`.

## Output
- `outputs/<feature-name>/publish/publish-log.md` — what went to
  Confluence/Jira, with links/IDs, and anything left diverged.
- `publish/confluence-prd.md`, `publish/confluence-spec.md`,
  `publish/confluence-metadata.md` — the rendered pages and their placement,
  kept so the next republish is not a guess.

Historical features may keep these elsewhere; follow the feature README.

## Folder resources (read these)
- `../../../domains/<domain>/config.json` — standing setup (domain, tool IDs,
  naming, gates). Use it instead of re-asking; only ask for what is still blank.
- `corrections/` — if it holds entries, apply them; empty is normal (see `../_shared/corrections.md`).
- `references/jira-confluence.md` — how to call Jira/Confluence.
- `references/initiative-template.md`, `milestone-template.md`,
  `epic-template.md`, `story-template.md` — Jira Description templates. Story
  covers Story and Bug; no Feature level.
- `references/confluence-prd-page-template.md`,
  `confluence-spec-page-template.md`, `confluence-metadata-template.md`.
- `../_shared/diagram-drawio.md` — generating the draw.io SVGs to attach.

## Run mode (standalone)
Default to Quick; do not ask which mode. Follow `../_shared/run-mode.md`.
Prepare the full payload and diff on assumptions, marking each inline. The one
approval this skill needs is the external write itself: show the diff of what
goes to Confluence/Jira and publish only on the PM's go-ahead.

## Evidence on completion
Do not just claim done. Show the artifact: the file path written, the actual
query result / figures, the diff, or the mismatch/gap list — whatever this stage
produced. Reviewing the evidence must be faster than re-doing the check. This
catches silent failures (a stage that "ran" but produced nothing usable).
