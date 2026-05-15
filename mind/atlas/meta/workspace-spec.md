---
title: "Workspace — spec"
aliases: [workspace-spec, workspace-layout, workspace-pattern]
tags: [lyt, location, workspace, meta]
created: 2026-05-15
updated: 2026-05-15
---

# Workspace — `workspace/{user-slug}/{workspace-slug}/`

Onde mora o **código** que o agente constrói para um usuário. Não faz parte do `mind/` — é uma camada paralela. O `mind/` é a memória do agente (atemporal, frentes, agenda); o `workspace/` é o output executável, particionado por usuário.

## Key Points

- Vive em `workspace/{user-slug}/{workspace-slug}/` na raiz do agente, sibling de `mind/`.
- Primeiro nível é **sempre o usuário**. Nunca crie um workspace direto sob `workspace/`.
- Cada `{workspace-slug}/` é um projeto autossuficiente (monorepo node, app standalone, scripts soltos — o que a frente exigir).
- A **narrativa** do projeto (decisões, manifesto, progresso) vive em `mind/effort/on/{workspace-slug}/`, não no workspace. O workspace é puro código.
- `{user-slug}` e `{workspace-slug}` são **sempre kebab-case**. O usuário não controla o slug — o agente decide e mantém estável.
- Antes de criar qualquer workspace o agente segue [[user-identity]] para resolver `{user-slug}` sem duplicar.

## Details

Estrutura mínima:

```
workspace/
├── {user-slug}/
│   ├── {workspace-slug-a}/    # projeto A do usuário
│   └── {workspace-slug-b}/    # projeto B do usuário
└── {outro-user-slug}/
    └── ...
```

A separação por usuário existe porque o agente pode atender mais de uma pessoa ao longo da sua vida. Misturar projetos de usuários diferentes num mesmo nível leva a colisões de slug, vazamento de contexto e confusão sobre "de quem é isso?". O nível de usuário torna isso explícito no filesystem.

A narrativa correspondente vive em `mind/effort/on/{workspace-slug}/` (ver [[effort]]). Razão da separação:

- O agente opera principalmente sobre `mind/`. Se a narrativa morasse dentro do workspace, ele teria que navegar dois universos para entender contexto.
- O workspace é output reproduzível (pode ser apagado e reconstruído a partir do mind + git).
- O mind é memória — preservada mesmo quando o código é deletado.

Quando uma frente termina, o workspace pode ser arquivado (move ou delete conforme política do usuário), mas as notas da frente **graduam para `atlas/`** seguindo [[effort-graduation]] — o conhecimento sobrevive ao código.

## Protocolo de criação

1. Resolver `{user-slug}` via [[user-identity]] (se ainda não estiver fixo na sessão).
2. Escolher `{workspace-slug}` em kebab-case a partir do nome conceitual do projeto. Conferir que `workspace/{user-slug}/{workspace-slug}/` não existe.
3. Criar a pasta. Espelhar `mind/effort/on/{workspace-slug}/` com o `README.md` da frente.
4. Daí em diante, código no workspace, decisões no mind.

## Related Concepts

- [[user-identity]] — como o agente resolve `{user-slug}` antes de criar
- [[effort]] — onde vive a narrativa da frente correspondente
- [[home-reachable]] — workspace fica fora do mind, mas a frente que o originou é alcançável a partir de HOME

## Sources

- [[-about]] — adiciona `workspace/` como sibling de `mind/`
