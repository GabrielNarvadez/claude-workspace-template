Process a meeting transcript for the workspace specified in $ARGUMENTS.

The first word of $ARGUMENTS is the workspace name (the folder under `~/workspaces/`). The user will provide the transcript as an uploaded file or pasted text.

Workspace routing:
- "<workspace>" → transcripts at `~/workspaces/<workspace>/transcripts/`, workspace TODO at `~/workspaces/<workspace>/TODO.md`, master TODO at `~/workspaces/TODO.md`

## Step 1 — Extract from the transcript
Read the transcript and extract:
- A concise **summary** (3-5 sentences, what the meeting was about, who was involved, key decisions made)
- A list of **action items** as checkboxes — specific, actionable, no vague items. Group logically if needed.
- Note anything **parked or phase 2** separately

## Step 2 — Save the transcript file
- Use the recording date if visible in the filename or transcript (e.g. `2026-03-24`)
- If no date is found, use today's date
- Generate a short descriptive slug from the content (e.g. `client-kickoff`, `campaign-review`)
- Filename format: `{date}-{slug}.md`
- Save to the correct workspace transcripts/ folder

File format:
```
# {Title} — {Date}

## Summary
{3-5 sentence summary}

---

## Action Items
- [ ] {action item}
- [ ] {action item}

### Parked / Phase 2
- {item}

---

## Raw Transcript
{full transcript text}
```

## Step 3 — Update the TODO files
- Read the workspace TODO and the master TODO at `~/workspaces/TODO.md`
- Add any NEW tasks extracted from the transcript that aren't already listed
- Format: add a new row to the relevant table: `| [Task Title](tasks/filename.md) | {Status} | {Notes} |` (create task files as needed using the same format as `/task`)
- If a transcript reveals sub-tasks under an existing item, group them under the parent
- Do not remove or modify existing items
- Update master TODO with the same entries using full relative paths

## Rules
- Content is people-agnostic in the action items — no names in task descriptions unless critical for routing (e.g. "Get team list from <person>")
- Be specific — "Build workflow: auto-set Owner on Contact creation" not "set up workflow"
- After saving, confirm the file path and summarise what was added to TODO
