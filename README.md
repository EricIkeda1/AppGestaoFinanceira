# CR3S1A — Gestão Financeira Inteligente

O CR3S1A é uma plataforma SaaS de gestão financeira pessoal, planejada para oferecer uma experiência integrada entre web e dispositivos móveis. A proposta é ajudar pessoas a organizar receitas e despesas, acompanhar metas e compreender sua evolução financeira em um só lugar.

## Visão do produto

- Cadastro, autenticação e gerenciamento de perfil.
- Controle de receitas, despesas, categorias e contas.
- Dashboard financeiro com indicadores e gráficos.
- Planejamento financeiro e acompanhamento de metas.
- Experiência sincronizada entre web e aplicativo mobile.
- Planos Free, Pro e Premium com recursos controlados por assinatura.
- Painel administrativo para gestão da plataforma.
- Privacidade, isolamento de dados e trilha de auditoria.

## Arquitetura planejada

| Camada | Tecnologia |
| --- | --- |
| Aplicação web | React + TypeScript |
| Aplicativo mobile | Flutter |
| API | NestJS |
| Banco de dados | Neon PostgreSQL |
| ORM e migrações | Prisma |
| Filas e processamento assíncrono | Redis + BullMQ |
| Pagamentos | Integração com gateway a definir |

O projeto será organizado como um monorepo, mantendo aplicações e infraestrutura separadas por responsabilidade.

## Estrutura planejada

```text
AppGestaoFinanceira/
├── apps/
│   ├── web/                 # Aplicação React
│   ├── api/                 # API NestJS
│   └── mobile/              # Aplicativo Flutter
├── packages/
│   └── contracts/           # Contratos e convenções compartilhadas
├── infra/
│   └── docker/              # Serviços locais e infraestrutura
├── docs/                    # Arquitetura, decisões e planejamento
├── .env.example
├── .gitignore
└── README.md
```

## Princípios técnicos

1. **Multi-tenant:** cada usuário só poderá acessar os próprios dados; as regras de isolamento serão aplicadas na API e no banco.
2. **Autorização:** permissões baseadas em papéis (RBAC), separando usuário e administrador.
3. **Assinaturas:** recursos e limites serão controlados pelo plano ativo, sem confiar em verificações feitas apenas no frontend.
4. **Segurança:** segredos ficam em variáveis de ambiente; senhas serão armazenadas com hash seguro; operações sensíveis terão validação e auditoria.
5. **Evolução incremental:** cada etapa será implementada e validada antes de avançar para a próxima.

## Desenvolvimento

Os comandos de instalação e execução serão documentados junto com a criação de cada aplicação. Consulte [a arquitetura](docs/arquitetura.md) e o [roadmap](docs/roadmap.md).

## Situação atual

O repositório está no início da construção. A estrutura e a documentação serão estabelecidas primeiro; em seguida serão criadas a API, a aplicação web e o aplicativo mobile.
