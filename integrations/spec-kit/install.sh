#!/usr/bin/env bash
# install.sh — Install the oh_my_harness Spec Coding pack into a spec-kit-enabled
# project (or any Claude Code project).
#
# Usage:
#   ./integrations/spec-kit/install.sh [target_project_dir]   # default: .
#
# What it does:
#   1. Copies OMH slash commands   -> <target>/.claude/commands/omh-*.md
#   2. Copies OMH templates (01-09) -> <target>/.specify/templates-omh/
#
# The commands reference templates at .specify/templates-omh/ (spec-kit namespace).
# This installer does NOT modify spec-kit itself; it only adds content alongside it.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"   # oh_my_harness repo root
TARGET="${1:-.}"
TARGET="$(cd "$TARGET" && pwd)"

COMMANDS_SRC="$SCRIPT_DIR/commands"
TEMPLATES_SRC="$REPO_ROOT/templates"

COMMANDS_DST="$TARGET/.claude/commands"
TEMPLATES_DST="$TARGET/.specify/templates-omh"

# --- preflight ---------------------------------------------------------------
if [[ ! -d "$TEMPLATES_SRC" ]]; then
  echo "❌ templates/ not found at $REPO_ROOT — run this script from the oh_my_harness repo." >&2
  exit 1
fi
if ! command -v cp >/dev/null 2>&1; then
  echo "❌ cp not available." >&2
  exit 1
fi

# --- install -----------------------------------------------------------------
mkdir -p "$COMMANDS_DST" "$TEMPLATES_DST"

# Copy commands, but prefix with omh/ to avoid colliding with speckit-* commands.
# Claude Code resolves /omh-<name> from .claude/commands/omh-<name>.md directly,
# so no subfolder is required.
cp "$COMMANDS_SRC"/omh-*.md "$COMMANDS_DST/"

# Copy the 9 templates verbatim (EN). CN templates live under cn/templates/ —
# install them too if present, under templates-omh/cn/, so bilingual projects work.
cp "$TEMPLATES_SRC"/*.md "$TEMPLATES_DST/"
if [[ -d "$REPO_ROOT/cn/templates" ]]; then
  mkdir -p "$TEMPLATES_DST/cn"
  cp "$REPO_ROOT/cn/templates"/*.md "$TEMPLATES_DST/cn/" 2>/dev/null || true
fi

# --- report ------------------------------------------------------------------
CMD_COUNT=$(ls -1 "$COMMANDS_DST"/omh-*.md 2>/dev/null | wc -l | tr -d ' ')
TPL_COUNT=$(ls -1 "$TEMPLATES_DST"/*.md 2>/dev/null | wc -l | tr -d ' ')

cat <<EOF

✅ oh_my_harness Spec Coding pack installed.

   Commands  ($CMD_COUNT files):  $COMMANDS_DST/omh-*.md
   Templates ($TPL_COUNT files):  $TEMPLATES_DST/

Available slash commands:
   /omh-gap              Baseline & GAP Analysis        (Template 01)
   /omh-requirements     Requirements spec               (Template 02)
   /omh-review           Cross-context review gate       (Quality gate)
   /omh-fip              Feature Implementation Plan     (Template 03)
   /omh-task-list        Task List w/ granularity rules  (Template 04)
   /omh-auto-task-config AUTO_TASK_CONFIG YAML           (Template 07)
   /omh-bug              Bug Analysis Report             (Template 09)

Pipeline:
   /omh-gap → /omh-requirements → /omh-review → /omh-fip → /omh-review
            → /omh-task-list → /omh-auto-task-config

Coexistence with spec-kit:
   spec-kit commands (/speckit-spec, /speckit-plan, /speckit-tasks) are untouched.
   Run /speckit-spec for generic elicitation, then /omh-gap for the infra baseline.
   See: integrations/spec-kit/README.md (FR-ID mapping section).

EOF
