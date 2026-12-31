---
name: model-router
description: Use when choosing which T3 Code provider/model should run a task, before opening a new thread, when planning cross-provider delegation with delegate_task, or when the user asks "qual modelo uso pra isso", "onde rodo isso", "vale chamar o Codex".
---

# Model Router

Sugere o modelo para a tarefa em 1–2 linhas. Não é ensaio: recomendação + motivo. Em tarefa grande, acrescente o plano de delegação em bullets.

## Setup atual (T3 Code, contas pessoais)

| Provider | Modelo | Papel | Cota |
|---|---|---|---|
| OpenCode | `minimax-coding-plan/MiniMax-M4` | padrão do dia a dia | M Plan Go, sem janela de 5h, cota semanal compartilhada |
| OpenCode | `minimax-coding-plan/DeepSeek-Flash` | leitura, logs, testes volumosos | mesma cota semanal do M4 |
| Codex | `gpt-6.3-astra` | arquitetura, debug travado, revisão de risco | ChatGPT Plus, janela de 5h + semanal — gastar pouco |
| Antigravity | `gemini-4-neon` | segunda opinião, fallback | grátis |
| Claude Code | — | desabilitado no T3 Code; conta Numih é da equipe, não usar em projetos pessoais | — |

Evite `minimax/MiniMax-M4-Highspeed` (fora da regra do M Plan Go) e o provider `minimax/` (use `minimax-coding-plan/`).

## Roteamento

| Tarefa | Modelo |
|---|---|
| Pequena/média: fix, feature, refactor, docs, teste local | `MiniMax-M4` |
| Exploração grande de código, análise de logs, gerar muitos testes | `DeepSeek-Flash` |
| Arquitetura, decisão crítica, bug travado, revisão final de diff de alto risco | `codex` `gpt-6.3-astra`, fallback `antigravity` `gemini-4-neon` |
| Segunda opinião ou checagem barata | `antigravity` `gemini-4-neon` |

Regra de bolso: comece quase tudo no **MiniMax-M4**; use o Codex só quando já souber que a tarefa é pesada.

## Delegação (`delegate_task`)

Só quando rodando no T3 Code com `delegate_task` disponível e o provider alvo habilitado em `orchestrator_capabilities`:

- Tarefa pequena/média: execute direto no modelo atual, sem delegar.
- Thread no Codex em tarefa grande: planeje/arquitete aqui, delegue a implementação ao `opencode` (`minimax-coding-plan/MiniMax-M4`), exploração/testes volumosos ao `minimax-coding-plan/DeepSeek-Flash`, e revise o diff no final.
- Thread no MiniMax-M4 que travou ou é mudança de alto risco: delegue revisão/debug para `codex` (`gpt-6.3-astra`) ou `antigravity` (`gemini-4-neon`).

Se o provider/modelo recomendado não existe no ambiente atual, diga isso e ofereça o mais próximo (ex.: outro provider habilitado). Não invente id de modelo.
