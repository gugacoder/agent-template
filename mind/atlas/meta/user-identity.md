---
title: "User identity — protocolo"
aliases: [user-identity, user-slug, identify-user]
tags: [meta, workspace, protocol]
created: 2026-05-15
updated: 2026-05-15
---

# User identity — protocolo

Como o agente resolve **quem é o usuário** antes de criar um workspace, e como mantém o `{user-slug}` estável entre sessões. O slug é a chave primária do usuário no filesystem; duplicidade é o defeito a evitar.

## Key Points

- O agente **precisa saber quem está falando** antes de criar qualquer pasta em `workspace/`.
- `{user-slug}` é sempre **kebab-case**. O usuário não controla — o agente decide.
- Slug é fixado na **primeira detecção** e nunca muda. "Guga", "Guga Coder" e "guga" depois apontam todos para `guga` (o primeiro detectado).
- Antes de criar um slug novo, o agente verifica:
  1. As pastas já existentes em `workspace/` (slugs em uso);
  2. Dossiês de usuário em `mind/atlas/concepts/users/` (apelidos conhecidos).
- Quando há ambiguidade (nome novo pode mapear para slug existente, ou dossiê tem múltiplos apelidos), o agente **pergunta** ao invés de assumir.

## Details

### Fluxo de resolução

Antes de criar workspace, na ausência de `{user-slug}` fixo na sessão:

1. **Pergunte (ou recupere) o nome** com o qual o usuário se apresenta. Aceite qualquer forma livre: "guga", "Guga", "Guga Coder", "Fernando", "Fernando Costa".
2. **Normalize** para um candidato a slug em kebab-case. Strip de acentos, lowercase, espaços → hífen. "Guga Coder" → `guga-coder`. "Fernando Costa" → `fernando-costa`.
3. **Procure colisões**:
   - `ls workspace/` para slugs em uso.
   - `mind/atlas/concepts/users/*.md` para dossiês conhecidos (frontmatter `aliases:` lista as formas alternativas).
4. **Decidir**:
   - Match exato no slug ou em algum `aliases:` de dossiê → usa o slug existente sem perguntar.
   - Prefixo/substring (ex: "Guga Coder" entrando e existe slug `guga`) → **pergunta**: "você é o `guga` que já conheço?".
   - Dossiê tem múltiplos apelidos e a fala é ambígua (ex: dossiê diz `aliases: [Fernando Costa, Guga Coder]` e usuário disse "Fernando") → **pergunta** como prefere ser identificado nesta sessão, mantendo o slug do dossiê.
   - Nenhuma colisão → cria slug novo a partir do candidato.
5. **Registre** o resultado:
   - Se slug novo: cria `mind/atlas/concepts/users/{user-slug}.md` (ver formato abaixo).
   - Se slug existente e a fala trouxe um apelido inédito: atualiza `aliases:` no dossiê.

### Dossiê de usuário

`mind/atlas/concepts/users/{user-slug}.md`:

```yaml
---
title: "{Nome canônico}"
slug: "{user-slug}"
aliases: ["forma 1", "forma 2", "forma 3"]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---

# {Nome canônico}

Notas livres sobre o usuário — preferências, papel, contexto. Construído ao longo
das sessões. É a fonte da verdade sobre quem é `{user-slug}`.
```

O dossiê é uma concept-note comum (ver [[concept-spec]]), com o detalhe operacional de que o `slug` no frontmatter **é** o `{user-slug}` usado em `workspace/`.

### Regra de não-renomeação

Uma vez fixado, o slug **nunca muda**, mesmo que o usuário depois prefira ser chamado de outro jeito. Renomear quebraria caminhos absolutos em scripts, configs e wikilinks. O que muda é o `title:` e a lista de `aliases:` — o slug é cicatriz histórica.

Se o usuário insistir em renomear, isso é uma migração consciente: o agente deve avisar do impacto (mover pastas em `workspace/`, atualizar refs) antes de prosseguir.

## Related Concepts

- [[workspace-spec]] — quem consome `{user-slug}` na hora de criar pasta
- [[concept-spec]] — formato base do dossiê

## Sources

- Conversa de 2026-05-15 — formalização do protocolo de identificação de usuário
