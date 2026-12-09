#!/usr/bin/env bash
# PostToolUse hook: auto-format Kotlin files after Claude edits them.
# Does nothing if ktlint isn't installed or the file isn't Kotlin.

file=$(jq -r '.tool_input.file_path // empty')

case "$file" in
  *.kt|*.kts)
    if command -v ktlint >/dev/null 2>&1; then
      ktlint -F "$file" >/dev/null 2>&1 || true
    fi
    ;;
esac

exit 0
