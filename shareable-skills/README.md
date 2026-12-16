# Shareable PM skills for Claude Code

Skills and agents for product work: reverse-engineering code into product
behavior, building a company/domain/client/topic knowledge base, writing mini
PRDs, reviewing documents, learning a feature, and publishing to Confluence/Jira.

## Install

Copy into your project's `.claude/` folder (or `~/.claude/` for all projects):

```
cp -R skills/*  <your-project>/.claude/skills/
cp -R agents/*  <your-project>/.claude/agents/
```

Keep `skills/_shared/` next to the skills; they reference it.

## What is in it

| Ask | Skill / agent |
|---|---|
| Reverse engineer code into behavior evidence | `reverse-engineer` (+ `legacy-analyzer`, `verify` agents) |
| Second brain: org, domain, client, topic | `ingest` (+ `_shared/brain-grounding.md`) |
| Mini PRD for a dev handoff | `mini-prd` |
| Document critique / review | `critique`, `doc-critic`, `doc-review`, `validate-docs` agents |
| Learn a feature through conversation | `learn-feature` |
| Publish to Confluence and Jira | `publish` |

## Set up for your team

1. **Brains.** `ingest` expects `org-brain/` (company), a domain second brain,
   and `outputs/clients/<client>/wiki/` (client mode). Create the folders and an
   `ingestion/index.md` in each brain.
2. **Repo contract.** Agents read a `CLAUDE.md` at the repo root for your PM
   rules. Write your own; none is included.
3. **Confluence/Jira.** `publish` uses the Atlassian MCP connector. Fill in your
   space in `skills/publish/references/confluence-metadata-template.md`. Page-owner
   rules ("never overwrite text written by others") refer to "the PM who owns
   the page" - keep or adapt.
4. **BI notification.** `publish` has a step to notify a Data Analysts (BI)
   contact. Set the contact or delete the section.
5. **Source platforms.** `reverse-engineer` defaults to your current platform
   as the target; state your legacy products in the prompt.
6. Some skills mention other skills (`prd`, `spec`, `discovery`) that are not
   included. Remove those references or add your own.
