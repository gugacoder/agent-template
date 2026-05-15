# workspace/

Código que o agente constrói para os usuários. Particionado por usuário no primeiro nível:

```
workspace/
└── {user-slug}/
    └── {workspace-slug}/    # um projeto
```

Não é parte do `mind/` — é a camada de **output**. A memória do agente (decisões, frentes, conhecimento) vive em `mind/`.

Especificação canônica: `mind/atlas/meta/workspace-spec.md`.
Protocolo de identificação do usuário: `mind/atlas/meta/user-identity.md`.
