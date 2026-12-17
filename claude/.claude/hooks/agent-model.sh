#!/usr/bin/env bash
# agent-model.sh — PreToolUse (matcher "Agent|Task").
# 1. general-purpose sem `model` cai no CLAUDE_CODE_SUBAGENT_MODEL (haiku) em silêncio: negue e peça o modelo.
# 2. `model: opus` só passa com a tag [opus-ok] no prompt (motivo declarado).
# Agentes nomeados (Explore, Plan, ...) usam o model do próprio frontmatter e não são cobrados aqui.
set -uo pipefail
input=$(cat)

negar() {
  jq -n --arg r "$1 Não contorne; pergunte." \
    '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
  exit 0
}

tool=$(jq -r '.tool_name // empty' <<<"$input")
case "$tool" in Agent|Task) ;; *) exit 0 ;; esac

tipo=$(jq -r '.tool_input.subagent_type // empty' <<<"$input")
model=$(jq -r '.tool_input.model // empty' <<<"$input" | tr '[:upper:]' '[:lower:]')
prompt=$(jq -r '.tool_input.prompt // empty' <<<"$input")

if [[ -z "$model" && ( -z "$tipo" || "$tipo" == "general-purpose" ) ]]; then
  negar "Subagente general-purpose sem model: ele cairia em haiku. Passe model explícito: haiku para busca/grep/leitura, sonnet para implementar ou revisar, opus só com motivo e a tag [opus-ok] no prompt."
fi

if [[ "$model" == *opus* && "$prompt" != *"[opus-ok]"* ]]; then
  negar "model opus sem [opus-ok]: use sonnet para implementar e revisar. Opus só com motivo declarado no prompt e a tag [opus-ok]."
fi

exit 0
