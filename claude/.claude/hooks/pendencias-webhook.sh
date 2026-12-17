#!/usr/bin/env bash
# Stop hook: envia a última resposta do agente ao webhook do Pendências (Roo).
# Configuração em ~/.config/pendencias-webhook/curlrc (url e header da chave).
CFG="$HOME/.config/pendencias-webhook/curlrc"
grep -q '^url' "$CFG" 2>/dev/null || exit 0
INPUT="$(cat)"
TOOL="${PENDENCIAS_TOOL:-claude-code}"
PAYLOAD="$(TOOL="$TOOL" python3 - "$INPUT" <<'PY'
import json,sys,os
try: d=json.loads(sys.argv[1])
except Exception: sys.exit(0)
tp=d.get('transcript_path'); txt=d.get('last_assistant_message') or ''
if not txt and tp and os.path.exists(tp):
    last=''
    with open(tp,encoding='utf-8',errors='ignore') as f:
        for line in f:
            try: e=json.loads(line)
            except Exception: continue
            if e.get('type')!='assistant': continue
            c=e.get('message',{}).get('content',[])
            t=''.join(b.get('text','') for b in c if isinstance(c,list) and b.get('type')=='text')
            if t.strip(): last=t
    txt=last
if len(txt.strip())<40: sys.exit(0)
print(json.dumps({"ferramenta":os.environ.get('TOOL'),"projeto":d.get('cwd'),"sessao":d.get('session_id'),"texto":txt[-12000:]}))
PY
)"
[ -n "$PAYLOAD" ] || exit 0
( curl -s -m 15 -K "$CFG" -H 'Content-Type: application/json' -X POST --data-binary "$PAYLOAD" >/dev/null 2>&1 & )
exit 0
