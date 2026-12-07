---
name: training-faq
description: Build or extend a training FAQ from a session's Teams chat, Slack channel, and transcript. Lists every question raised and the answer given, skips questions already in the FAQ. Use for "training FAQ", "FAQ from the session", "collect the questions from the training", "add session questions to the FAQ".
---

# Training FAQ

Turns what people asked during a training session into an FAQ that someone who
missed the session can read and understand.

## Inputs

The PM gives up to three sources per session. Read each one in full.

1. **Teams chat** of the session: find it with `teams_list_chats` or
   `chat_message_search` (Microsoft 365), then read the messages.
2. **Slack channel**: `slack_read_channel`, and `slack_read_thread` for every
   message with replies. Answers often sit in threads.
3. **Transcript**: a file path, pasted text, or a meeting in Claude Meetings
   (`get_meeting_transcript`) or monday.com meeting notes.

If a source is missing or will not load, say so in one line and continue with
the rest. Never ask the PM to confirm a source they already named.

## Output

The FAQ lives in the Slack canvas for the series, in the FAQ table (columns
Question and Answer). Atlas Knowledge Series canvas: F0CLP20C2E5
(https://g2risk.enterprise.slack.com/docs/T03NQULB4/F0CLP20C2E5). Read it with
`slack_read_canvas`; every existing row is "listed".

- **Add only.** Never edit, reword, reorder, or delete an existing row. If a
  session changes an existing answer, or contradicts it, flag it in the reply
  and leave the row as is.
- **Write by replacing a topic's table section** with its existing rows copied
  verbatim, followed by the new rows. Leave the other topics' sections alone.
- **Topic as a sub header.** Each topic is a `##` sub header under FAQ with its
  own two-column table (Question, Answer). Reuse an existing topic header and
  add rows at the end of its table; add a new header only when no topic fits.
  Rows from before topics existed stay in the first table under `## General`.
  End each new question with the session, for example `(Session 2)`.
- **Every new question goes under its topic sub header**, in that topic's
  table, never at the bottom of the canvas or in a different table.
- **Open questions** are rows with an empty answer cell.
- **Read in full.** Teams search and list results cut messages short. Open
  each cut-off message with `read_resource` before writing its row, and read
  the Slack thread of every message with replies. Reply messages quote the
  question they answer in an attachment: use that quote as the question.
- Writing to the canvas is authorized for this series. Any other canvas or
  channel still needs the PM's yes.

## Steps

1. **Load the existing FAQ** if it exists. Every question already in it is
   "listed".
2. **Extract** every question from all three sources. A question is anything a
   participant asked or raised as a doubt, even without a question mark ("not
   sure how X works for MV clients"). Skip logistics (recording link, audio,
   "can you share the slides").
3. **Match each question to its answer.** The answer can come from the
   presenter in the transcript, a reply in chat, or a Slack thread, often in a
   different source than the question. Combine partial answers from several
   sources into one.
4. **Remove duplicates.** Two questions are the same when the same answer
   settles both, even if worded differently. Keep one, in the clearest wording.
   - Same question in this session's sources: list once.
   - Question already in the FAQ: do not list it again. If this session added
     new information to its answer, update the existing answer and report it.
   - If this session's answer contradicts the existing FAQ answer, do not
     overwrite. Flag it in the reply.
5. **Write** the new entries under the right topic heading (reuse existing
   headings; add one only when no heading fits). Unanswered questions go to
   **Open questions**.
6. **Report** in the reply: count of new questions, updated answers,
   duplicates skipped, open questions, and any contradictions.

## Entry format

```
**Q: <question, rewritten as one clear standalone sentence>**
<answer, 1-4 sentences>
*Session <N>, <source: transcript / Teams / Slack>*
```

## Writing rules

- **Question:** rewrite so it stands on its own. Name the feature, product, or
  client type the asker meant; replace "this", "that screen", "it" with the
  thing itself. Keep the asker's intent; do not broaden or narrow it.
- **Answer:** only what was said in the sources. Never add an answer from your
  own knowledge, the brains, or Confluence. If the answer given was partial,
  write what was given and add "Not covered in the session: <gap>".
- Long enough that someone who missed the session understands both the question
  and the answer; no longer. Lead with the direct answer, then the one detail
  that makes it usable (a status name, a role, a step, an example).
- Plain language, short sentences. No em dash. No names of who asked. Name who
  answered only when it matters (for example, "per R&D").
- If an answer was given and later corrected in the session or in Slack, keep
  only the corrected answer.
- Use the feature and status names the presenter used in the deck.
- **Open questions:** question as above, plus who owes the answer if someone
  said they would follow up.

## Never

- Publish the FAQ to Confluence or Teams, or to any Slack canvas other than
  the series canvas, without the PM's yes.
- Post or reply in the Teams chat or Slack channel.
- Quote chat messages or transcript lines verbatim as evidence in the reply.
