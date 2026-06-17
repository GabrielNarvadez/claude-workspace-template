Create a task documentation file based on the workspace specified in $ARGUMENTS.

The first word of $ARGUMENTS is the workspace name (the folder under `~/workspaces/`). Everything after is the task title and details. If no details are provided after the workspace, ask the user for the task title and details before proceeding.

Workspace routing:
- "<workspace>" → tasks at `~/workspaces/<workspace>/tasks/`, workspace TODO at `~/workspaces/<workspace>/TODO.md`, master TODO at `~/workspaces/TODO.md`

Then do the following:
- Generate a filename using the slugified task title + today's date (e.g. `setup-lifecycle-stages-2026-04-04.md`)
- Write the content in clean documentation style — no names addressed, reads like an SOP or internal process note

## File Format

```
# {Task Title}
*{YYYY-MM-DD}*

## Background
{Why this is being done}

---

## {Section based on task — e.g. Steps, Setup, Configuration}
{Step-by-step content with numbered clicks where applicable}

---

## Notes
{Any caveats, flags, or follow-up items}
```

After saving the task file, update the workspace TODO:
- Read the current workspace TODO
- Add the new task under the appropriate project section
- Format: add a new row to the relevant table: `| [Task Title](tasks/filename.md) | {Status} | {Notes} |`
- Status values: Ready, Blocked, or Ready — {condition}
- Notes column: explain the condition, dependency, or what is blocking
- Also add a matching row to the master TODO at `~/workspaces/TODO.md` under the correct workspace section using the full relative path

Rules:
- Use today's actual date
- Title in the file matches the task title exactly as given
- Content is people-agnostic — no names addressed, just clean process documentation
- Steps should be specific enough that anyone can follow without asking questions
- If the task involves a specific tool (HubSpot, GHL, Webflow, etc.), use that tool's exact navigation labels (e.g. "Click Settings → Properties")
- If details are missing to write complete instructions, be honest — create the file with a Blocked status and list exactly what information is needed before work can begin
