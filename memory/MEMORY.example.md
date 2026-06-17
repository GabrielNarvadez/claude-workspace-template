# Memory Index — Example

This is what a populated MEMORY.md looks like. Copy this format into your own `MEMORY.md` and add memory files alongside it.

- [User Role & Workspace](user_role.md) — what the user does and which workspaces they manage
- [Voice & Communication Style](feedback_voice.md) — voice profile from real messages — phrases, tone, channel patterns
- [Workspace File Structure](project_workspace_structure.md) — three-TODO system, slash commands, folder conventions
- [VS Code Clickable Links](feedback_vscode_links.md) — use [[wikilinks]] in markdown so VS Code renders them clickable
- [Task Documentation Standards](feedback_task_docs.md) — people-agnostic SOPs, honest about missing info, exact UI steps

## Memory file format

Every memory file uses this frontmatter:

```markdown
---
name: {{memory name}}
description: {{one-line description for relevance matching}}
type: {{user | feedback | project | reference}}
---

{{memory content}}
```

## Memory types

- **user** — who you are, your role, preferences, knowledge level
- **feedback** — corrections or validations of how Claude should work with you
- **project** — ongoing initiatives, who's doing what, why, by when
- **reference** — pointers to where info lives in external systems (Linear, Notion, Slack channels, dashboards)

## What NOT to save

- Code patterns or conventions — these can be derived from reading the code
- Git history or recent changes — `git log` is authoritative
- Debugging solutions — the fix is in the code
- Anything documented in CLAUDE.md
- Ephemeral task state — use TODOs or plans for that
