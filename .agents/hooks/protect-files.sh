#!/usr/bin/env bash
# PreToolUse hook: block reads of secret files and edits to sensitive or generated files.
# Antigravity passes the tool call as camelCase JSON on stdin and expects JSON on stdout.

input=$(cat)
tool=$(printf '%s' "$input" | jq -r '.toolCall.name // empty')
file=$(printf '%s' "$input" | jq -r '.toolCall.args.Path // empty')

deny() {
  jq -n --arg reason "$1" '{decision: "deny", reason: $reason}'
  exit 0
}

case "$file" in
  local.properties|*/local.properties|google-services.json|*/google-services.json|*.jks|*.keystore)
    deny "Blocked: $file is protected (secrets or signing keys)."
    ;;
  build/*|*/build/*|.gradle/*|*/.gradle/*|.kotlin/*|*/.kotlin/*|.idea/*|*/.idea/*)
    if [ "$tool" != "read_file" ]; then
      deny "Blocked: $file is protected (generated or IDE files)."
    fi
    ;;
esac

echo '{"decision": "allow"}'
