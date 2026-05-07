## Self

| Article | Summary | Compiled From | Updated |
|---------|---------|---------------|---------|
| [[atlas/maps/self]] | Identidade e modos de operação | deploy-pipeline | 2026-05-04 |
| [[atlas/self/SOUL]] | Alma do agente | TBagente.DFsoul | 2026-05-04 |
| [[atlas/self/CONVERSATION]] | Modo conversa | TBagente.DFconversation | 2026-05-04 |
| [[atlas/self/HEARTBEAT]] | Modo heartbeat | TBagente.DFheartbeat | 2026-05-04 |

# Knowledge Base Index

> Root MOC. Todo artigo em `atlas/` deve aparecer aqui com um resumo de uma linha. Quando a tabela crescer demais, refatore em sub-maps sob `atlas/maps/`.

## Contexto

Base de conhecimento do agente **Nic**, do Núcleo de Inteligência e Conhecimento da **Processa Sistemas**. O foco atual é a **implantação do sistema Director** — ERP legado híbrido (VB6/Delphi + ASP.NET Core) cuja receita de deploy está sendo absorvida e documentada a partir do conhecimento tribal do time antigo.

Trabalho ativo: [[effort/on/implantacao-teste-01]] — primeira execução autônoma do agente implantador, instalando SQL Server e Director num servidor de teste.

## Indice de Atlas

### Concepts

| Article | Summary | Compiled From | Updated |
|---------|---------|---------------|---------|
| [[atlas/concepts/anti-pattern-filename-instruction]] | Anti-pattern: nome de pasta vazia usado como instrução para o operador (legado Director) | calendar/notes | 2026-04-15 |
| [[atlas/concepts/atualizacao-director]] | Fluxo-composto da pasta 11 (porta-aviões dos sub-passos de atualização) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/backup-obrigatorio-pre-atualizacao]] | Backup do banco é pré-requisito não-negociável antes de qualquer atualização Director | calendar/notes | 2026-04-15 |
| [[atlas/concepts/bundle-dependencias-terceiros]] | Bundle de dependências de terceiros embutido em pasta 2/instalacao | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/catalogo-jobs-sql-especificos]] | Catálogo de referência dos 23 jobs SQL Específicos (não-padrão) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/componentes-com-director]] | Catálogo dos 12 componentes COM do Director registrados via regsvr32 | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configuracao-base-empresa-director]] | Configuração da Base da Empresa via Director UI (certificado + logotipo) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configuracao-import-export-director]] | Configuração de Import/Export via Director UI (paths de arquivos) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configuracao-remessa-retorno-director]] | Configuração de remessa/retorno bancário (carteira de cobrança) via Director UI | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configuracao-servicos-web-director]] | Configuração de Serviços Web via Director UI | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configuracao-sql-server]] | Configuração do SQL Server (SQL Server Configuration Manager) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configurar-banco-dados-ini]] | Banco_Dados.ini — auto-distribuído via Director.ini, não modificado entre clientes | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/configurar-registro-ini]] | Registro.ini — features específicas (Softmovel PDA, Importação Excel, Faturamento AV, Separação) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/correcao-trigger-tu-tbproduto]] | Cruft: trigger tu_TBproduto com nome de cliente hardcoded (CasaBuque) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/criacao-bancos-base]] | Criação dos 4 bancos base (DBDirector, DBDWDirector, DBMercadologic, DBxml) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/criacao-diretorios-sql]] | Criação dos diretórios do SQL Server (Backup, Log, Dados) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/cruft-cliente-residual]] | Anti-pattern: cruft de cliente em arquivos canônicos (10+ instâncias) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/director-ini-auto-update]] | Director.ini como mecanismo de auto-update do client (pasta 2 — baseline de rede) | calendar/notes | 2026-04-15 |
| [[atlas/concepts/driver-odbc-postgres]] | Driver ODBC PostgreSQL (x64+x86) — justificativa no servidor Director é lacuna | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/execucao-scriptpack-replica]] | Execução do ScriptPack via host Replica.MsSql — comando, opções, logs documentados | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/firewall-ecossistema-processa]] | 18 regras de firewall para Postgres, RabbitMQ, VNC, Checkin, etc. (sem idempotência) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/firewall-sql-server]] | 7 regras de firewall específicas SQL Server, idempotência por construção | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/goto-quitwithrollback-sql]] | IF @@ERROR GOTO QuitWithRollback cascateia falhas de ALTER e pula CREATEs em DB virgem | calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/habilitacao-sql-features]] | Flags SQL (xp_cmdshell, OLE Auto, etc.) — necessárias ao Director | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/hardcode-editavel]] | Anti-pattern: valores de ambiente hardcoded em artefatos canônicos (4 instâncias) | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/concepts/idempotencia-defensiva-por-objeto]] | Padrão `IF OBJECT_ID IS NULL` para tornar scripts SQL re-executáveis; interage com GOTO em fresh install | calendar/notes, calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/inno-setup-director-instalacao]] | Inno Setup como instalador do Director Client (pasta 5) | calendar/notes | 2026-04-15 |
| [[atlas/concepts/instalacao-sql-server]] | Instalação SQL Server (Standard ou Express) — critério de decisão é lacuna | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/instalacao-ssms]] | Instalação do SQL Server Management Studio (SSMS) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/instalar-crystal-pack]] | Director.CrystalPack — MSI proprietário Processa | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/instalar-director-base]] | Inno Setup Instalar_v1.029_Beta.exe — estratégia /SAVEINF + /LOADINF + /VERYSILENT | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/jobs-sql-padrao-director]] | 10 jobs SQL Agent + 1 inline da pasta 4, classificados como Padrão (universais) | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/concepts/layout-dois-drives-so-vs-dados]] | Convenção Processa: C: descartável (SO) / outro volume persistente (dados) | calendar/notes | 2026-04-15 |
| [[atlas/concepts/manager-processa]] | Módulo Manager — gestão administrativa do Director (pasta 10), com risco LGPD | calendar/notes | 2026-04-15 |
| [[atlas/concepts/migracao-pasta-canonica-para-ftp-curado]] | Decisão de governança: migrar pasta canônica para FTP curado (combate cruft) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/ordem-operacional-implantacao]] | Ordem executiva validada: 1→12→2→5→3→6→4→7→10, inversão canônica pasta 12→6 | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/concepts/portal-director-aspnet]] | Portal Director — ecossistema ASP.NET Core (pasta 3), face moderna do produto | calendar/notes | 2026-04-15 |
| [[atlas/concepts/rdp-prerequisito-implantacao]] | RDP obrigatório para fresh install — Setup.exe GUI não roda headless | calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/registrar-dlls-director]] | Registrar DLLs/OCX/TLB do Director via regsvr32 (cópia canônica é a da pasta 5) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/risco-lgpd-clientes-vazados]] | Risco LGPD: dados de clientes hardcoded em artefatos canônicos da implantação | calendar/notes | 2026-04-15 |
| [[atlas/concepts/risco-lgpd-manager]] | Risco LGPD: Manager envia telemetria sem consentimento explícito do cliente | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/risco-spof-lucio-manager-id]] | SPOF institucional: ID do Manager fornecido só pelo colaborador Lúcio | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/runbook-profissional-director]] | Runbook v1 pre-release em 3 arquivos (implantação + checklists + rollback), 10 etapas | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/concepts/sc-director-patch-nao-genesis]] | sc_director_v029.sql é patch (não genesis) — fresh install via sqlcmd falha com 309/500+ tabelas | calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/scriptpack-migrant]] | ScriptPack/Migrant — framework Processa de migrations SQL; Replica cria 41 tabelas em DBMercadologic | calendar/notes, calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/separacao-receita-vs-estado]] | Decisão arquitetural: separar receita de implantação vs estado de cada cliente | calendar/notes | 2026-04-15 |
| [[atlas/concepts/servico-checkin]] | Serviço Checkin — sistema PDV/checkout (.NET multi-runtime + MSI) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-cotacao]] | Serviço Cotação — módulo do Portal Director (ScriptPack-Portal-Cotacao) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-edoc]] | Serviço Edoc — documentos eletrônicos (NF-e/NFC-e/MDF-e/CT-e) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-envio-carga]] | Serviço Envio de Carga — Mercadologic carga online (ScriptPack) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-motor]] | Serviço Motor — componente core de processamento (denso, 121 MB) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-postgres]] | Serviço Postgres — instalação PostgreSQL para o ecossistema | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-sefazcom]] | Serviço SefazCom — integração SEFAZ (MSI puro) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-sped]] | Serviço Sped — escrituração fiscal digital (MSI + ScriptPack-SPED) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-toolkit]] | Serviço Toolkit — utilitários Director (MSI puro) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-valide-migrant-tool]] | Serviço ValideMigrantTool — validação ScriptPack/migrant | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-vortex]] | Serviço Vortex — distribuição de documentos (MSI + ScriptPack) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servico-xdb]] | Serviço XDB — migração de base XML do Director (ScriptPack-XDB r77535) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/servicos-director-familia]] | 13 serviços Director agrupados em 3 famílias (pasta 3) | calendar/notes | 2026-04-15 |
| [[atlas/concepts/setup-exe-vb6-atualizacao]] | Setup.exe VB6 — obrigatório para fresh install (patch, não genesis); RDP requerido | calendar/notes, calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/sql-como-middleware]] | SQL Server usado como middleware (xp_cmdshell) — perfil clássico de ERP legado | calendar/notes | 2026-04-15 |
| [[atlas/concepts/suite-validacao-pos-importacao]] | Suíte de validação pós-importação (27 relatórios .DAT, todos obrigatórios) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/tmp-rename-pattern]] | Padrão Tmp_rename: 184/185 tabelas usam ALTER→CREATE, mecanismo principal de schema Director | calendar/notes/2026-04-16.md | 2026-04-16 |
| [[atlas/concepts/ui-data-driven-director]] | UI data-driven: páginas de app versionadas como metadata SQL (paper.host patterns) | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/concepts/verificacao-pos-atualizacao-director]] | Verificação pós-atualização Director (cheat-sheet a expandir em checklist formal) | docs/atlas/concepts | 2026-04-15 |
| [[atlas/concepts/vinculo-dbdirector-dbmercadologic]] | Vínculo DBdirector ↔ DBmercadologic via ScriptPack (linked db, unidirecional) | docs/atlas/concepts | 2026-04-15 |

### Connections

| Article | Summary | Compiled From | Updated |
|---------|---------|---------------|---------|
| [[atlas/connections/arquitetura-hibrida-vb6-dotnet]] | Coexistência Director-GE (VB6/Delphi) com Portal Director (ASP.NET Core) | calendar/notes | 2026-04-15 |
| [[atlas/connections/deploy-dual-mecanismo]] | Dois mecanismos paralelos de deploy: Setup.exe (pasta 11) vs ScriptPack (pasta 12) | calendar/notes | 2026-04-15 |
| [[atlas/connections/anti-patterns-e-runbook]] | Anti-patterns legados (filename-instruction + hardcode-editável) motivam o runbook profissional | calendar/notes/2026-04-15.md | 2026-04-15 |
| [[atlas/connections/fresh-install-impossivel-headless]] | Cadeia causal: patch-not-genesis + Tmp_rename + GOTO + RDP obrigatório | calendar/notes/2026-04-16.md | 2026-04-16 |

### Maps

| Article | Summary | Compiled From | Updated |
|---------|---------|---------------|---------|
| [[atlas/maps/pasta-1-instalacao-sql]] | Map: Pasta 1 — Instalação SQL | docs/atlas/maps | 2026-04-14 |
| [[atlas/maps/pasta-2-criar-diretorios]] | Map: Pasta 2 — Criar diretórios / baseline do share Processa Sistemas | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-3-instalacao-servicos]] | Map: Pasta 3 — Instalação de serviços (13 serviços, 3 famílias) | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-4-jobs-sql]] | Map: Pasta 4 — Jobs SQL Standard | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-5-instalacao-director]] | Map: Pasta 5 — Instalação Director (Inno Setup) | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-6-configuracoes-director]] | Map: Pasta 6 — Configurações via Director UI | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-7-validacao-pos-importacao]] | Map: Pasta 7 — Validação pós-importação (27 relatórios .DAT) | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-10-manager]] | Map: Pasta 10 — Manager (telemetria) | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-11-atualizacao-director]] | Map: Pasta 11 — Atualização Director (Setup.exe VB6) | docs/atlas/maps | 2026-04-15 |
| [[atlas/maps/pasta-12-vinculo-bases]] | Map: Pasta 12 — Vínculo das bases DBdirector ↔ DBmercadologic | docs/atlas/maps | 2026-04-14 |
| [[atlas/maps/template-concept]] | Template e convenções para concepts da implantação Director | docs/atlas/maps | 2026-04-14 |

### Works

| Article | Summary | Compiled From | Updated |
|---------|---------|---------------|---------|
| [[atlas/works/audit-corpus-2026-04-15]] | Audit do corpus de concepts (pré-runbook, 2026-04-15) | docs/atlas/works | 2026-04-15 |
| [[atlas/works/runbook-implantacao]] | Runbook de Implantação Director v1b — detalhamento por etapa | docs/atlas/works | 2026-04-15 |
| [[atlas/works/runbook-checklists]] | Runbook — checklists imprimíveis por etapa | docs/atlas/works | 2026-04-15 |
| [[atlas/works/runbook-rollback-recovery]] | Runbook — rollback e recovery (emergência) | docs/atlas/works | 2026-04-15 |

## Indice de Efforts ativos

| Effort | Status | Descricao |
|--------|--------|-----------|
| [[effort/on/implantacao-teste-01]] | on | Primeira tentativa autônoma do agente implantador: instalar SQL Server + Director num servidor de teste, seguindo a receita compilada em concepts |
| [[effort/on/implantacao-director]] | on | Profissionalização do processo de implantação Director (effort-pai do runbook) |
| [[effort/on/lacunas-conhecimento-tribal]] | on | Lacunas de conhecimento tribal — tracking das perguntas abertas para a equipe Processa |
| [[effort/on/escalonamento-equipe-round-2]] | on | Escalonamento à equipe Processa — round 2 (10 perguntas pendentes) |
| [[effort/on/validacao-equipe-runbook-v1]] | on | Validação do Runbook v1 com a equipe (apresentação) |
