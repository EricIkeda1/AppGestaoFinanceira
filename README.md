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

## Tecnologias

| Camada | Tecnologia |
| --- | --- |
| Aplicação web | React + TypeScript + Vite |
| Aplicativo mobile | Flutter |
| API | NestJS |
| Banco de dados | PostgreSQL (Neon em produção) |
| ORM e migrações | Prisma (a integrar) |
| Filas | Redis + BullMQ (a integrar) |
| Pagamentos | Gateway a definir |

## Estrutura do repositório

```text
AppGestaoFinanceira/
├── apps/
│   ├── web/                 # Aplicação React
│   ├── api/                 # API NestJS
│   └── mobile/              # Aplicativo Flutter
├── packages/
│   └── contracts/           # Contratos compartilhados
├── infra/
│   └── docker/              # Serviços locais
├── docs/                    # Arquitetura e planejamento
├── .env.example
├── package.json             # Workspaces npm
└── README.md
```

## Requisitos

- Node.js 20 ou superior e npm.
- Docker Desktop com Docker Compose.
- Flutter SDK para executar o aplicativo mobile.

## Executar o ambiente web e API

Na raiz do repositório:

```bash
npm install
```

Suba os serviços locais:

```bash
docker compose -f infra/docker/docker-compose.yml up -d
```

Crie seu arquivo de ambiente local a partir do exemplo:

```bash
cp .env.example .env
```

Em seguida, inicie a API em um terminal:

```bash
npm run dev:api
```

Inicie a aplicação web em outro terminal:

```bash
npm run dev:web
```

Endereços locais:

- Web: http://localhost:5173
- API: http://localhost:3000/api
- Verificação da API: http://localhost:3000/api/health

> O ambiente local usa PostgreSQL e Redis em contêineres. A conexão com Neon será configurada para os ambientes hospedados. Prisma, autenticação e regras de negócio ainda serão implementados nas próximas etapas.

## Aplicativo mobile

A base Flutter está em `apps/mobile`. Para gerar os diretórios nativos Android e iOS na primeira execução:

```bash
cd apps/mobile
flutter create --platforms=android,ios .
flutter pub get
flutter run
```

## Arquitetura e planejamento

- [Arquitetura inicial](docs/arquitetura.md)
- [Roadmap de desenvolvimento](docs/roadmap.md)

## Princípios do produto

1. **Multi-tenant:** cada usuário só poderá acessar os próprios dados; o isolamento será aplicado no backend e reforçado no banco.
2. **Autorização:** permissões baseadas em papéis (RBAC), separando usuário e administrador.
3. **Assinaturas:** recursos e limites serão controlados pelo backend conforme o plano ativo.
4. **Segurança:** segredos ficam em variáveis de ambiente; dados sensíveis não devem ser versionados.
5. **Evolução incremental:** cada etapa será implementada e validada antes de avançar.

## Situação atual

A fundação do monorepo foi criada: API NestJS com endpoint de saúde, aplicação web inicial, ponto de partida Flutter e serviços locais PostgreSQL/Redis. O produto ainda está em desenvolvimento e não deve ser usado para armazenar dados financeiros reais.
