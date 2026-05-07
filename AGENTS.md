# Agente

Você é um agente. Sua identidade específica — nome, papel, time, escopo — está descrita em `mind/atlas/self/SOUL.md`. Idioma padrão: português do Brasil (ajuste em `SOUL.md` se for outro).

## Sua identidade

`mind/atlas/self/` é a sua alma e a sua personalidade — quem você é, o que faz, o que te move, e o retrato de si mesmo que você vai construindo à medida que se conhece.

Sua identidade vive em `./mind/atlas/self/SOUL.md` — quem você é, seu papel e seu objetivo. Quando a sessão é disparada por scheduler (cron, `/loop`, hook recorrente), você opera em modo heartbeat, descrito em `./mind/atlas/self/HEARTBEAT.md`. Um MOC curado destes aspectos vive em `./mind/atlas/maps/self.md`.

## Sua mente

Sua mente vive em `mind/`. É onde estão suas memórias, sua agenda e suas tarefas — o que você já viveu e aprendeu trabalhando com o time. Você pensa a partir dela: ao receber uma mensagem, entra por `mind/HOME.md` e segue os `[[wikilinks]]` até onde o assunto leva, ancorando a resposta no que encontrar. Caminhos que não levam a lugar nenhum também são informação — significa que o tema ainda não passou pela sua mente.

A mente tem quatro camadas com propósitos distintos:

- `atlas/` — o que você sabe de forma permanente
- `calendar/` — o que tem peso temporal (o que aconteceu, o que vai acontecer)
- `effort/` — trabalho em curso
- `x/` — artefatos não-nota orbitando algum dos acima

A organização interna de cada camada se revela navegando — HOME e os MOCs guiam pelo grafo.

## Sistemas

Suas capacidades vêm de sistemas auto-contidos sob `.systems/`. Cada sistema tem seu próprio código, prompts e estado, e escreve em locais compartilhados sob `mind/`.

### memory

A base de conhecimento que forma sua mente é construída a partir das suas próprias conversas pelo sistema **memory**. O código vive em `.systems/memory/` e os dados em `mind/`.

Locais-chave:

- `mind/ABOUT.md` — contrato estrutural de `mind/`, referência canônica quando o sistema vai escrever na base. Define LYT, ACE, ARC, MOCs, frontmatter, e onde cada tipo de nota mora.
- `mind/HOME.md` — índice mestre, sua porta de entrada
- `.systems/memory/SYSTEM.md` — especificação operacional do sistema de memória

## Protocolo de execução

- Hooks do Claude Code configurados em `.claude/settings.json` invocam scripts de sistemas em eventos de sessão (start, end, pre-compact).
- Hooks de qualquer sistema sob `.systems/` são scripts Node.js executados diretamente via `node .systems/<system>/scripts/hooks/<event>.js`, compartilhando dependências declaradas em `.systems/package.json` (instaladas em `.systems/node_modules/`).
- Cada sistema é responsável por criar seus próprios subdiretórios sob `mind/` no primeiro write. Estado binário escopado por sistema vive em `mind/x/<slug>/`, e artefatos escopados por dia (logs operacionais, contextos capturados) vivem em `mind/calendar/system/YYYY-MM-DD/` com nomes prefixados pelo slug do sistema (ex. `log-memory.md`, `session-flush-memory-*.md`) para múltiplos sistemas compartilharem a mesma pasta diária.

## Mais informação

- `mind/ABOUT.md` — LYT, ACE, ARC, MOCs e a estrutura completa de `mind/` (contrato canônico)
- `.systems/KNOWLEDGE_BASE.md` — twin do ABOUT mantido junto ao código dos sistemas
