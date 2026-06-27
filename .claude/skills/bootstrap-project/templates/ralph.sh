#!/bin/bash
set -euo pipefail

# ── ralph.sh — AFK work runner ────────────────────────────────────────────
#
# Automates autonomous issue execution via the `claude` CLI.
# Reads issues from backlog.json, tells Claude to implement them one at a time.
#
# ADAPT PER PROJECT:
#   - WORK_PROMPT: Customize if your workflow differs from the standard AFK mode
#   - REVIEW_PROMPT: Update to match your project's verification commands
#
# ──────────────────────────────────────────────────────────────────────────

# ── Configuration ───────────────────────────────────────────────────────────

LOG_DIR="_project/work/logs"
BACKLOG="_project/work/backlog.json"
CLAUDE_MD="CLAUDE.md"
INTERACTIVE=false
PERMISSION_MODE="dontAsk"

WORK_PROMPT='@_project/work/backlog.json @CLAUDE.md \
1. Read CLAUDE.md to understand the project workflow and conventions. \
2. Find the highest-priority unblocked issue in backlog.json. \
3. Implement it with tests. Run the test and lint commands from CLAUDE.md to verify. \
4. Remove the completed issue from _project/work/backlog.json. \
5. Create a completed task file in _project/work/completed/ following the format in CLAUDE.md. \
6. Update STATUS.md with current state. \
7. Make a git commit and exit. \
ONLY WORK ON A SINGLE ISSUE. \
If all work is complete, output <promise>COMPLETE</promise>.'

REVIEW_PROMPT='@_project/work/backlog.json @CLAUDE.md \
1. Read CLAUDE.md to understand the project workflow and conventions. \
2. Review the most recent completed tasks in _project/work/completed/. \
3. Identify any issues where tests were skipped or changes were not properly verified. \
4. Rerun skipped tests and fix any failures. \
5. If fixes are needed, update the completed task file with what was fixed. \
6. Make a git commit if any changes were made. \
7. Report a summary of what was reviewed and any issues found.'

# ── Guards ──────────────────────────────────────────────────────────────────

check_project() {
  if [ ! -f "$CLAUDE_MD" ]; then
    echo "Error: $CLAUDE_MD not found. Are you in the project root?" >&2
    exit 1
  fi
  if [ ! -f "$BACKLOG" ]; then
    echo "Error: $BACKLOG not found. Run the planning pipeline first." >&2
    exit 1
  fi
}

# ── Logging ─────────────────────────────────────────────────────────────────

setup_log() {
  mkdir -p "$LOG_DIR"
  local timestamp
  timestamp=$(date +%Y-%m-%d_%H%M%S)
  LOG_FILE="$LOG_DIR/${timestamp}_${1}.log"
  echo "Logging to: $LOG_FILE"
}

# ── Notification (optional) ─────────────────────────────────────────────────

notify() {
  local message="$1"
  echo "$message"
  if command -v tt &>/dev/null; then
    tt notify "$message"
  fi
}

# ── Commands ────────────────────────────────────────────────────────────────

cmd_work() {
  local iterations="${1:-1}"
  check_project
  setup_log "work"

  echo "Starting $iterations work iteration(s)" | tee -a "$LOG_FILE"
  echo "" | tee -a "$LOG_FILE"

  for ((i=1; i<=iterations; i++)); do
    echo "=== Iteration $i of $iterations ===" | tee -a "$LOG_FILE"
    echo "Started: $(date)" | tee -a "$LOG_FILE"

    local result=""
    local exit_code=0

    if $INTERACTIVE; then
      claude --permission-mode "$PERMISSION_MODE" "$WORK_PROMPT" || exit_code=$?
    else
      result=$(claude --permission-mode "$PERMISSION_MODE" -p "$WORK_PROMPT" 2>&1) || exit_code=$?
      echo "$result" | tee -a "$LOG_FILE"
    fi

    if [ $exit_code -ne 0 ]; then
      echo "" | tee -a "$LOG_FILE"
      echo "Warning: Claude exited with code $exit_code on iteration $i" | tee -a "$LOG_FILE"
      notify "Ralph: iteration $i failed (exit code $exit_code)"
      echo "Continuing to next iteration..." | tee -a "$LOG_FILE"
      echo "" | tee -a "$LOG_FILE"
      continue
    fi

    if ! $INTERACTIVE && [[ "$result" == *"<promise>COMPLETE</promise>"* ]]; then
      notify "Ralph: all work complete after $i iteration(s)"
      exit 0
    fi

    echo "Completed: $(date)" | tee -a "$LOG_FILE"
    echo "" | tee -a "$LOG_FILE"
  done

  notify "Ralph: finished $iterations iteration(s)"
}

cmd_review() {
  check_project
  setup_log "review"

  echo "Starting review" | tee -a "$LOG_FILE"
  echo "" | tee -a "$LOG_FILE"

  local result=""

  if $INTERACTIVE; then
    claude --permission-mode "$PERMISSION_MODE" "$REVIEW_PROMPT" || true
  else
    result=$(claude --permission-mode "$PERMISSION_MODE" -p "$REVIEW_PROMPT" 2>&1) || true
    echo "$result" | tee -a "$LOG_FILE"
  fi

  notify "Ralph: review complete"
}

cmd_help() {
  cat <<'EOF'
ralph.sh — AI-assisted project work runner

Usage:
  ./ralph.sh [options] work [N]    Work on N issues (default: 1)
  ./ralph.sh [options] review      Review recent completed work for skipped tests
  ./ralph.sh help                  Show this help

Options:
  -i, --interactive      Run claude without -p flag (streams output live, no logging)
  -m, --mode <MODE>      Claude permission mode (default: dontAsk)

Permission modes:
  dontAsk            Only pre-approved tools run (from .claude/settings.local.json).
                     Everything else is silently denied. Best for AFK automation.
  acceptEdits        Auto-accepts file reads/edits, prompts for bash commands.
                     Good for interactive work where you want to review shell commands.
  default            Read files only. Prompts for everything else.
                     Best for getting started and sensitive work.
  plan               Read-only. Claude explores and proposes changes without making them.
  auto               Background safety classifier reviews each action.
                     Requires Team/Enterprise plan.
  bypassPermissions  Skip all permission checks entirely. Shows a one-time
                     confirmation prompt (blocks non-interactive mode).

Prerequisites:
  - Run from the project root (must have CLAUDE.md and _project/)
  - claude CLI installed and authenticated
  - Planning pipeline completed (_project/work/backlog.json exists)

Logs are written to _project/work/logs/

Autocomplete:
  source ralph.sh         Enable tab completion for the current shell
  echo "source $(pwd)/ralph.sh" >> ~/.bashrc   # persistent
  source ~/.bashrc         Reload after adding to .bashrc

Preparation (run interactively in Claude before using this script):
  /grill-me              Stress-test the idea
  /write-a-prd           Create/update _project/PRD.md
  /ubiquitous-language   Formalize terminology
  /prd-to-plan           Create implementation plan
  /prd-to-issues         Generate backlog.json issues
EOF
}

# ── Bash completion ────────────────────────────────────────────────────────

_ralph_completions() {
  local cur prev commands modes flags
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"
  commands="work review help"
  modes="dontAsk acceptEdits default plan auto bypassPermissions"
  flags="-i --interactive -m --mode"

  case "$prev" in
    -m|--mode)
      COMPREPLY=( $(compgen -W "$modes" -- "$cur") )
      return
      ;;
  esac

  if [[ "$cur" == -* ]]; then
    COMPREPLY=( $(compgen -W "$flags" -- "$cur") )
  else
    COMPREPLY=( $(compgen -W "$commands" -- "$cur") )
  fi
}

# Register completion if sourced or if running in bash with complete available
if [[ "${BASH_SOURCE[0]}" != "${0}" ]] || [[ -n "${COMP_WORDS+x}" ]]; then
  complete -F _ralph_completions ralph.sh
  complete -F _ralph_completions ./ralph.sh
fi

# ── Main ────────────────────────────────────────────────────────────────────

while [[ "${1:-}" == -* ]]; do
  case "$1" in
    -i|--interactive) INTERACTIVE=true; shift ;;
    -m|--mode) PERMISSION_MODE="$2"; shift 2 ;;
    *) echo "Unknown flag: $1" >&2; exit 1 ;;
  esac
done

case "${1:-help}" in
  work)    cmd_work "${2:-1}" ;;
  review)  cmd_review ;;
  help)    cmd_help ;;
  *)
    echo "Unknown command: $1" >&2
    cmd_help
    exit 1
    ;;
esac
