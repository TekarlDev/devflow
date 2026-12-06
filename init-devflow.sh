#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# DevFlow Workflow Initializer
# Usage:
#   ./init-devflow.sh [Project Name] [Target Directory]
# Examples:
#   ./init-devflow.sh "Invoice App" .
#   ~/devflow/init-devflow.sh "Client Portal" ~/projects/client-portal
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_NAME="${1:-$(basename "$(pwd)")}"
TARGET_DIR="${2:-$(pwd)}"

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

echo "🚀 Initializing DevFlow for '$PROJECT_NAME' in: $TARGET_DIR"

# 1. Copy .workflow engine (if source != target)
if [ "$SCRIPT_DIR" != "$TARGET_DIR" ]; then
  if [ ! -d "$SCRIPT_DIR/.workflow" ]; then
    echo "❌ Error: .workflow directory not found in $SCRIPT_DIR."
    exit 1
  fi
  echo "📦 Copying .workflow/ (skills, roles, templates, command)..."
  mkdir -p "$TARGET_DIR/.workflow"
  cp -R "$SCRIPT_DIR/.workflow/." "$TARGET_DIR/.workflow/"
fi

cd "$TARGET_DIR"

# 2. Ensure Git repository exists (required for worktrees in Phase 4)
if [ ! -d ".git" ]; then
  echo "🔧 Initializing Git repository..."
  git init -q
fi

# 3. Create tool symlinks for /devflow (Single Source of Truth)
echo "🔗 Linking /devflow command for AI coding agents..."

COMMAND_DIRS=(
  ".claude/commands"
  ".opencode/commands"
  ".agent/workflows"
  ".cursor/commands"
  ".codex/prompts"
)

for dir in "${COMMAND_DIRS[@]}"; do
  mkdir -p "$dir"
  ln -sfn "../../.workflow/commands/devflow.md" "$dir/devflow.md"
done

# 4. Scaffold project artifacts in spec/ from templates (never overwrite existing files!)
echo "📄 Creating project artifacts in spec/..."
mkdir -p "spec/prototypes"

copy_if_missing() {
  local src="$1"
  local dest="$2"
  if [ ! -f "$dest" ]; then
    cp "$src" "$dest"
    echo "   + Created $dest"
  else
    echo "   • $dest already exists (skipped)"
  fi
}

copy_if_missing ".workflow/templates/PROGRESS.template.md" "spec/PROGRESS.md"
copy_if_missing ".workflow/templates/SPEC.template.md"     "spec/SPEC.md"
copy_if_missing ".workflow/templates/DESIGN.template.md"   "spec/DESIGN.md"
copy_if_missing ".workflow/templates/STACK.template.md"    "spec/STACK.md"
copy_if_missing ".workflow/templates/TASKS.template.md"    "spec/TASKS.md"

# 5. Pre-configure PROGRESS.md for Phase 01-discovery (only if [TBD] is still present)
if grep -q "\[TBD\]" "spec/PROGRESS.md"; then
  TIMESTAMP="$(date '+%Y-%m-%d %H:%M')"
  cat > "spec/PROGRESS.md" <<PROGRESS_EOF
# Project Status & Session Handover

- **Project Name:** $PROJECT_NAME
- **Current Phase:** \`01-discovery\`
- **Phase Status:** \`IN_PROGRESS\`
- **Last Completed:** Project initialization via init-devflow.sh
- **Current Focus / Next Step:** Define problem, evidence, goals, and non-goals with the user.

## Open Items / Blockers
- None

## Session Log (Last 5 Entries)
- \`[$TIMESTAMP]\` – \`init-devflow.sh\` – Initialized workflow structure and \`/devflow\` symlinks.
PROGRESS_EOF
  echo "   ✓ Configured spec/PROGRESS.md for '$PROJECT_NAME'"
fi

echo ""
echo "✅ Done! You can now start in any AI coding agent:"
echo "   1. Open Claude Code, OpenCode, Antigravity, Cursor, or Codex in '$TARGET_DIR'"
echo "   2. Run: /devflow (or e.g. '/devflow I want to build an app for ...')"
echo ""
echo "💡 Tip: To update skills/roles in this project later from the master template,"
echo "   simply re-run '$SCRIPT_DIR/init-devflow.sh' — your files in spec/ remain untouched."
