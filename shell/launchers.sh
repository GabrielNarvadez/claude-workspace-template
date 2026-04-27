# Workspace launchers for Claude Workspace Template
#
# Adds zsh functions that cd into a project folder and smart-open it:
#   - trainer/package.json with dev script → starts Vite on 5173 + opens browser
#   - index.html at root → opens in browser
#   - Single .html file → opens it
#   - Otherwise → opens folder in VS Code (or Finder if `code` not installed)
#
# Typing the workspace name alone (no arg) lists projects in that workspace.
#
# To install, add this to your ~/.zshrc:
#   source ~/workspaces/shell/launchers.sh
#
# To add a new workspace launcher, copy one of the lines at the bottom and rename.

_workspace_launch() {
  local base="$1"
  local label="$2"
  local project="$3"

  if [[ -z "$project" ]]; then
    echo "$label in $base:"
    ls -1 "$base" 2>/dev/null
    return 0
  fi

  local dir="$base/$project"
  if [[ ! -d "$dir" ]]; then
    echo "Unknown project: $project"
    echo "Available:"
    ls -1 "$base" 2>/dev/null
    return 1
  fi

  cd "$dir" || return 1

  # 1) trainer/ subdir with a dev script
  if [[ -f "$dir/trainer/package.json" ]] && grep -q '"dev"' "$dir/trainer/package.json" 2>/dev/null; then
    if ! lsof -iTCP:5173 -sTCP:LISTEN >/dev/null 2>&1; then
      echo "Starting $project dev server..."
      (cd "$dir/trainer" && nohup npm run dev >/tmp/$project-trainer.log 2>&1 &)
      for _ in {1..30}; do
        sleep 0.3
        lsof -iTCP:5173 -sTCP:LISTEN >/dev/null 2>&1 && break
      done
    fi
    open "http://localhost:5173/"
    return 0
  fi

  # 2) index.html at root
  if [[ -f "$dir/index.html" ]]; then
    open "$dir/index.html"
    return 0
  fi

  # 3) Single .html in folder — open it
  local html_files=("$dir"/*.html(N))
  if (( ${#html_files[@]} == 1 )); then
    open "${html_files[1]}"
    return 0
  fi

  # 4) Multiple HTML files or none — open folder in VS Code (fallback to Finder)
  if command -v code >/dev/null 2>&1; then
    code "$dir"
  else
    open "$dir"
  fi
}

# Add one launcher per workspace. Pattern:
#   <name>() { _workspace_launch "$HOME/workspaces/<workspace-folder>/projects" "<label>" "$1"; }
#
# Replace `example` with your workspace folder names.
example() { _workspace_launch "$HOME/workspaces/example-workspace/projects" "Example workspace projects" "$1"; }
