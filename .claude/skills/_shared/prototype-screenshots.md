# Prototype link and journey screenshots

Used by `/prd`, `/mini-prd`, and `/publish`. Applies when the feature has a
prototype in `outputs/<feature-name>/prototype/`. If none exists, omit the
Prototype section.

## What goes where

1. The Prototype section holds one link, with the text `Open prototype`, to
   the hosted prototype. No screenshots in it.
2. If the prototype has prototype-only controls (demo toggles, simulated
   states), the Prototype section adds one line saying they exist only in the
   prototype.
3. Screenshots sit in the user journey steps: each one left-aligned under the
   step (or error/empty-state item) that shows that screen. In a PRD that is
   User Journeys; in a mini PRD it is Feature Behavior > Requirements. Cover
   the entry point, the main action, at least one validation-error state, and
   the confirmation. Not every step needs one.

Markdown form:

```markdown
## Prototype

[Open prototype](<hosted link>)

...

1. User opens [screen].

   <img src="../prototype/screenshots/01-<screen>.png" alt="1. Screen and state" width="<image pixel width>">
```

**Screenshot format, required for every screenshot in a doc:**
- A dashed, light grey border, 0.5pt, `#d0d5dd`, inside the PNG itself.
- Exported at 1x: the PNG's pixel width equals the width of the screen
  element on screen, for example 602px for the 600px wizard modal plus
  its border.

Text in a screenshot must be smaller than the doc's own text, never larger
(Adi, 2026-12-13). Display each screenshot at about 0.8 of its 1x pixel
width, for example 550px for a 700px image and 503px for a 640px image, so
its text is about 13px against the doc's 16px. Set `width` to that value.
Many markdown viewers ignore `width`, so the 1x export keeps the size close
there.

## Capture the screenshots

Take them from the prototype itself, never from memory or Figma.

1. Install `playwright-core` in the scratchpad (not the repo) and launch the
   installed Chrome with `chromium.launch({ channel: 'chrome' })`.
2. Open the prototype HTML with a `file://` URL, viewport 1440 x 1400,
   `deviceScaleFactor: 2`.
3. Drive the flow by visible text and placeholders (`getByRole('button',
   { name })`, `getByPlaceholder`). Dump visible buttons and inputs first if
   the labels are unknown.
4. Screenshot the dialog or panel element, not the full page. For a menu or
   entry point, clip the region around it.
5. Fill forms with neutral sample data. Never use real customer data.
6. Save as `outputs/<feature-name>/prototype/screenshots/NN-<screen>.png`.
7. Export the final PNG at 1x with a dashed, light grey, 0.5pt border in it.
   Render the 2x capture in headless Chromium at `deviceScaleFactor: 1`, with
   the image at half its pixel width and `border:0.5pt dashed #d0d5dd`, then
   screenshot the element. Keep the 2x capture in the scratchpad.
8. Look at each image before using it.

## Host the prototype

Confluence Cloud does not open HTML attachments, so the `Open prototype` link
points to a hosted copy.

1. Before publishing, read the whole prototype file, or have a subagent read
   it end to end, and check it for credentials, personal data, network calls,
   and real company names. Report findings to the PM.
2. Publish it as a private Artifact. Republish the same file path to keep the
   URL on later changes.
3. Tell the PM the link stays private until they share it from the Artifact's
   Share menu.

Until the prototype is hosted, the link line reads `Open prototype: TBD,
hosted at publish`.

## In Confluence

Upload each screenshot as a page attachment and embed it inline as an image
(`media-single`) at a fixed pixel width of about 0.8 of the image's 1x pixel
width (550px for a 700px image), never a percentage of the page, so its text
is smaller than the page text. Left-aligned under its numbered caption with
`data-layout="align-start"`. Never center it. Make `Open prototype` a link to the hosted
copy. Do not use the HTML attachment's file card as the link: clicking it does
not open the prototype.
