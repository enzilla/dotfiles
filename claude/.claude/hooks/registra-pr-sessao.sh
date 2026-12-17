#!/usr/bin/env bash
# PostToolUse (Bash): registra a URL de cada PR criado por `gh pr create`
# em ~/.claude/session-prs/<session_id>, para a statusline listar.
input=$(cat)
cmd=$(echo "$input" | jq -r '.tool_input.command // empty')
[[ "$cmd" == *"gh pr create"* ]] || exit 0
sid=$(echo "$input" | jq -r '.session_id // empty')
[ -n "$sid" ] || exit 0
url=$(echo "$input" | jq -r '.tool_response | tostring' \
  | grep -oE 'https://github\.com/[^/" ]+/[^/" ]+/pull/[0-9]+' | tail -n1)
[ -n "$url" ] || exit 0
mkdir -p "$HOME/.claude/session-prs"
grep -qxF "$url" "$HOME/.claude/session-prs/$sid" 2>/dev/null \
  || echo "$url" >> "$HOME/.claude/session-prs/$sid"
exit 0
