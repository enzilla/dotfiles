#!/usr/bin/env bash
# Guardas pessoais (PreToolUse). Exit 2 bloqueia a chamada e devolve o stderr ao Claude.
input=$(cat)
tool=$(jq -r '.tool_name' <<<"$input")

# Guardas extras (ex.: de trabalho) em ~/.claude/hooks.d/*.sh recebem o mesmo input; exit 2 de qualquer uma bloqueia.
for extra in "$HOME"/.claude/hooks.d/*.sh; do
  [ -r "$extra" ] || continue
  bash "$extra" <<<"$input" || exit $?
done

bloquear() {
  echo "$1 Não contorne; pergunte." >&2
  exit 2
}

case "$tool" in
  Bash)
    cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
    # Redirecionamentos (2>&1, &>) saem antes, para o & deles não parecer separador de comando.
    semredir=$(sed -E 's/[0-9]*>&[0-9-]+//g; s/&>>?/>/g' <<<"$cmd")
    # Só o HEAD do próprio push conta: a busca para em ; & e |. Vale também para git -C <repo> push.
    if grep -Eq 'git([[:space:]]+-C[[:space:]]+("[^"]*"|'"'[^']*'"'|[^[:space:];&|]+))*[[:space:]]+push([[:space:]][^;&|]*)?[[:space:]]HEAD([[:space:]:;&|]|$)' <<<"$semredir"; then
      bloquear "Push por HEAD bloqueado: empurre pelo nome da branch (git push origin <branch>:<branch>)."
    fi
    # Pipe esconde o exit code do teste: `go test ./... | tail && git commit` commita com teste vermelho.
    if grep -Eq '\|[^|&;]*&&[[:space:]]*(.*[;&][[:space:]]*)?git[[:space:]]+(commit|push)\b' <<<"$semredir" \
      && grep -Eq '(test|vitest|jest|pytest|lint|vet|tsc|typecheck|build|check)\b[^|;&]*\|[^|]' <<<"$semredir" \
      && ! grep -Eq 'pipefail' <<<"$cmd"; then
      bloquear "Teste com pipe antes de git commit/push bloqueado: o pipe esconde a falha. Rode o teste sozinho (ou com set -o pipefail), leia o resultado e só depois commite em outra chamada."
    fi
    # Segredos: despejo do ambiente, leitura de .env (exceto .example) e echo de variável sensível.
    segredo=""
    grep -Eq '(^|[;&]|\|[[:space:]]|\$\()[[:space:]]*(env|printenv|export -p|set)[[:space:]]*($|[;&|)])' <<<"$cmd" && segredo="despejo do ambiente"
    grep -Eq '\b(cat|less|more|head|tail|bat|source|\.)[[:space:]][^|;&]*\.env(\.[A-Za-z0-9_-]+)?([[:space:]"'"'"']|$)' <<<"$cmd" \
      && ! grep -Eq '\.env\.(example|sample|template)' <<<"$cmd" && segredo="leitura de .env"
    grep -Eq '(echo|printf|printenv)[^|;&]*\$\{?[A-Z0-9_]*(DSN|KEY|TOKEN|SECRET|PASSWORD|PASSWD|PASS|CREDENTIALS?)\b' <<<"$cmd" && segredo="impressão de variável sensível"
    grep -Eq 'gcloud[[:space:]]+secrets[[:space:]]+versions[[:space:]]+access' <<<"$cmd" && segredo="leitura de segredo do GSM"
    if [ -n "$segredo" ]; then
      bloquear "Bloqueado ($segredo): não imprima segredos. Mostre só os nomes (ex.: grep -o '^[A-Z_]*=' .env) ou teste a presença com [ -n \"\$VAR\" ]."
    fi
    ;;
esac
exit 0
