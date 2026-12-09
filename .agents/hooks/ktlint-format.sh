#!/usr/bin/env bash
# PostToolUse hook: auto-format Kotlin files after Antigravity edits them.
# Does nothing if ktlint isn't installed or the file isn't Kotlin.

input=$(cat)
err=$(printf '%s' "$input" | jq -r '.error // empty')
file=$(printf '%s' "$input" | jq -r '.toolCall.args.Path // empty')
cwd=$(printf '%s' "$input" | jq -r '.cwd // empty')

if [ -n "$file" ] && [ "${file#/}" = "$file" ] && [ -n "$cwd" ]; then
  file="$cwd/$file"
fi

if [ -z "$err" ] && [ -f "$file" ]; then
  case "$file" in
    *.kt|*.kts)
      if command -v ktlint >/dev/null 2>&1; then
        ktlint -F "$file" >/dev/null 2>&1 || true
      fi
      ;;
  esac
fi

echo '{}'
