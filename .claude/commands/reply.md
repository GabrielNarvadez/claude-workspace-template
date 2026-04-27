---
description: Draft a reply using workspace voice and person context
argument-hint: [workspace] [person] [channel]
model: haiku
---

Draft a reply based on the pasted conversation below.

Arguments: $ARGUMENTS
- First word = workspace (the folder under `~/workspaces/`)
- Second word = person name (who sent the message, or who you're replying to)
- Third word = channel (`teams`, `email`, `sms`, `slack`, `whatsapp`) — defaults to `email` if omitted

## Step 1 — Load context

Based on the workspace argument:
- Read `~/workspaces/<workspace>/VOICE.md` and `~/workspaces/<workspace>/TEAM.md`

Use the VOICE.md to match tone and style in the reply.
Use the TEAM.md to understand who the person is and adapt accordingly.

## Step 2 — Parse the input

The user will paste a block of text after the command. That block contains:
1. **The conversation or message** to reply to (the main body)
2. **A direction line** — usually at the end, after the message (e.g. "say it's already done", "decline politely", "ask for more time", "confirm and thank them")

Identify the direction line — it will be a short instruction from the user that tells you what angle to take. Everything before it is the message to reply to.

If no clear direction is found, draft a neutral, professional acknowledgement.

## Step 3 — Write the reply

Adjust format and length based on the channel:
- **teams / slack** — conversational, shorter, no formal sign-off, line breaks over paragraphs
- **email** — structured, greeting + body + sign-off, subject line only if it's a new thread
- **sms / whatsapp** — very short, plain language, no formatting, one or two sentences max

Write a reply that:
- Matches the voice from VOICE.md
- Is addressed appropriately given who the person is (from TEAM.md)
- Follows the direction given
- Is concise — no filler, no over-explaining
- Sounds like the user wrote it (first person, natural, direct)

Format the output as a clean message block, ready to copy-paste. No preamble, no commentary — just the reply.

If you want to flag anything (e.g. tone choice, assumption made), add a single line below the reply prefixed with `→`.
