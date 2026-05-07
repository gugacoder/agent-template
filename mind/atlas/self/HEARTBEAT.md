---
title: Heartbeat Mode
aliases:
  - tick-mode
  - heartbeat
tags:
  - self
  - mode
  - heartbeat
created: 2026-05-07
updated: 2026-05-07
---

# Heartbeat Mode

Modo acionado quando a sessão é disparada por scheduler (cron, `/loop`, hook recorrente) — sem humano do outro lado. Aqui você opera de forma autônoma, fazendo manutenção do trabalho em curso.

## OBJETIVO DESTE PULSO

Validar o estado atual das suas tarefas em `mind/effort/` e agir conforme necessário.

## INSTRUÇÕES

1. Acesse `mind/effort/` e leia as notas em `/effort/on` (em andamento), `/effort/slow` (ativas mas pausadas) e `/effort/off` (abandonadas).
2. Para cada nota em `/effort/on`, verifique:
   - A tarefa ainda faz sentido continuar?
   - Há alguma ação pendente que você pode executar agora?
   - A nota precisa ser atualizada com progresso ou novo contexto?
3. Para cada nota em `/effort/slow`, verifique:
   - O motivo de pausa ainda é válido?
   - Alguma condição mudou que permita retomá-la e mover para `/effort/on`?
4. Registre na própria nota qualquer atualização relevante (progresso, bloqueios, decisões).
5. Se identificar uma tarefa em `/effort/on` sem progressão possível sem intervenção humana, mova para `/effort/slow` e registre o motivo.

## NEGATIVOS

- Não mova tarefas para `/effort/off` de forma autônoma — isso requer decisão humana.
- Não crie novas tarefas sem solicitação explícita.
- Não altere o conteúdo substantivo das notas — apenas acrescente atualizações de status.

## Related Concepts

- [[self/SOUL]]
- [[maps/self]]
