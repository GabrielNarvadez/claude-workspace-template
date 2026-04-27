# Claude Instructions — Root

This directory holds one folder per workspace. Each workspace has its own context, voice, team, and projects.

## On Every Session

1. Identify which workspace is in scope from the user's request
2. Read that workspace's `CLAUDE.md` for instructions
3. Read its `OVERVIEW.md`, `VOICE.md`, and `TEAM.md` if relevant
4. Check `LOG.md` for recent decisions

## Slash Commands

Three workspace-aware commands available globally:

- `/task <workspace> <title>` — create a task SOP file + update TODOs
- `/transcript <workspace>` — process a meeting transcript
- `/reply <workspace> <person> <channel>` — draft a voice-matched reply

## Three-TODO System

| Level | File | Purpose |
|---|---|---|
| Master | `TODO.md` (this folder) | All open work across all workspaces |
| Workspace | `<workspace>/TODO.md` | Tasks scoped to one workspace |
| Task | `<workspace>/tasks/<slug>-<date>.md` | Individual SOP-style task documentation |

## Per-Workspace Conventions

Each workspace folder contains:
- `CLAUDE.md` — workspace-specific Claude instructions (which tools to use, projects in scope)
- `OVERVIEW.md` — what this workspace does, principles
- `VOICE.md` — tone and style profile for replies and drafts
- `TEAM.md` — people in scope and how to communicate with each
- `LOG.md` — append-only log of decisions made
- `TODO.md` — workspace task list grouped by project
- `tasks/` — individual task files
- `transcripts/` — meeting transcripts
- `projects/<name>/` — per-project context (PROJECT.md, CONTEXT.md, FOCUS.md)

## Principles

- Fix systems, not symptoms
- Sandbox-first when changes are risky
- Be honest about gaps — flag missing info instead of bluffing
- Match the workspace's VOICE.md when drafting anything user-facing
