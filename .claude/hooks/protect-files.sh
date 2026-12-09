#!/usr/bin/env bash
# PreToolUse hook: block edits to sensitive or generated files.
# Claude Code passes the tool call as JSON on stdin.
# Exit code 2 = block the action and show stderr to Claude.

file=$(jq -r '.tool_input.file_path // empty')

case "$file" in
  *local.properties|*google-services.json|*.jks|*.keystore|*/build/*|*/.idea/*)
    echo "Blocked: $file is protected (secrets or generated files)." >&2
    exit 2
    ;;
esac

exit 0
