# Claude Workspace Template

A workspace setup for [Claude Code](https://docs.claude.com/claude-code) designed for ops, agency, and consulting work — managing multiple workspaces (internal projects, clients) with structured task tracking, meeting transcripts, voice-matched replies, and persistent memory.

## What you get

**Slash commands** (drafted to match how you actually work)
- `/task <workspace> <title>` — create a documented SOP-style task file and add it to the workspace + master TODO
- `/transcript <workspace>` — process a meeting transcript: summary + action items + filed transcript + TODO update
- `/reply <workspace> <person> <channel>` — draft a channel-appropriate reply using your VOICE.md and TEAM.md

**Workspace structure**
- `workspaces/<name>/` — one folder per workspace (internal team, client roster, etc.)
- `CLAUDE.md`, `OVERVIEW.md`, `TEAM.md`, `VOICE.md`, `LOG.md`, `TODO.md` per workspace
- `tasks/`, `transcripts/`, `projects/<name>/` subfolders
- Three-TODO system: master `workspaces/TODO.md` → workspace `TODO.md` → individual task files

**Shell launchers** — zsh functions that auto-cd into a project folder and smart-open it (Vite dev server, HTML preview, or VS Code).

**Memory system templates** — the `memory/` folder structure Claude Code uses for persistent context across sessions.

## Install

```bash
# 1. Clone to your workspaces root
git clone https://github.com/GabrielNarvadez/claude-workspace-template.git ~/workspaces

# 2. Symlink the Claude config into your home directory
#    (or merge with your existing ~/.claude/ if you have one)
ln -s ~/workspaces/.claude/commands ~/.claude/commands
ln -s ~/workspaces/.claude/settings.json ~/.claude/settings.json

# 3. Add shell launchers to your zshrc
echo 'source ~/workspaces/shell/launchers.sh' >> ~/.zshrc
source ~/.zshrc
```

If `~/workspaces` already exists, clone elsewhere and copy the pieces you want.

## Customise

1. **Rename `workspaces/example-workspace/`** to your actual workspace name (e.g. `client-acme`, `internal`, `agency`). Duplicate the folder for each additional workspace.
2. **Fill in `OVERVIEW.md`, `TEAM.md`, `VOICE.md`** for each workspace — these are loaded by the slash commands to match your tone and context.
3. **Update `CLAUDE.md`** in each workspace with your project list, team members, and which CRM/tools that workspace uses.
4. **Update slash commands** in `.claude/commands/` if you change workspace folder names — the commands reference workspace folders by name in their routing logic.

## Three-TODO system

| Level | File | Purpose |
|---|---|---|
| Master | `workspaces/TODO.md` | All open work across all workspaces |
| Workspace | `workspaces/<name>/TODO.md` | Tasks scoped to one workspace, grouped by project |
| Task | `workspaces/<name>/tasks/<slug>-<date>.md` | Individual SOP-style task documentation |

Tasks are linked from the workspace TODO using wikilinks: `[[task-slug-2026-04-04|Display Title]]`. The `/task` command creates the task file and updates both TODOs automatically.

## Memory

The `memory/` folder is a placeholder showing the structure Claude Code's memory system uses. When you start a session, Claude reads `~/.claude/projects/<encoded-path>/memory/MEMORY.md` and any referenced memory files. Don't commit personal memory entries — `.gitignore` excludes them by default.

## What's intentionally not included

- The 27 `seo-*` and `ads-*` skills from the original setup — they're heavy and not relevant to most users. Add your own under `~/.claude/skills/`.
- MCP server configurations — those carry credentials. Add yours via `claude mcp add` after install.
- Hooks, status line config, custom keybindings — start fresh and add what you need.

## License

MIT.
