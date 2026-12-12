# CR3S1A — Gestão Financeira Inteligente

O CR3S1A é um produto SaaS de gestão financeira pessoal, com experiência web e mobile para organizar receitas e despesas, acompanhar metas e entender a evolução financeira.

## Produto

- Dashboard financeiro responsivo.
- Histórico de receitas e despesas com filtros.
- Metas e relatórios demonstrativos.
- Catálogo de planos Free, Pro e Premium carregado do Neon PostgreSQL.
- API NestJS com Prisma 7.
- Aplicativo Flutter com Material 3, consumindo o mesmo endpoint de planos.

## Tecnologias

| Camada | Tecnologia |
| --- | --- |
| Aplicação web | React + TypeScript + Vite |
| Gráficos web | Recharts |
| Ícones web | Lucide React |
| Aplicativo mobile | Flutter + Material 3 |
| API | NestJS 11 |
| Banco de dados | Neon PostgreSQL |
| ORM | Prisma ORM 7 + PostgreSQL adapter |
| Filas | Redis + BullMQ (planejado) |
| Pagamentos | Gateway a definir |

## Planos no Neon

A tabela `public.plans` é a fonte de verdade para nome, descrição, preços, periodicidade, benefícios e limites.

Endpoints públicos:
- `GET /api/plans` — lista os planos ativos.
- `GET /api/plans/:code` — retorna um plano pelo código (`FREE`, `PRO` ou `PREMIUM`).

Web e mobile consultam esses endpoints. A API usa o papel `cr3s1a_catalog_reader`, que tem permissão de leitura somente em `public.plans`; não pode consultar as tabelas privadas `users` e `subscriptions`.

O schema Prisma fica em `apps/api/prisma/schema.prisma`. A estrutura inicial já foi criada na branch `production` do Neon e os três planos foram cadastrados.

## Configuração local

Requisitos: Node.js 22 LTS (mesma versão usada na validação contínua) e npm. Execute os comandos a partir da pasta raiz do repositório. Para a API, crie o arquivo `.env` a partir de `.env.example` e configure `DATABASE_URL` com a credencial restrita do Neon. Não coloque senhas em arquivos versionados.

No Windows PowerShell, caso ainda não tenha criado o arquivo `.env`:

```powershell
Copy-Item .env.example .env
```

Instale as dependências na raiz do monorepo e gere o Prisma Client:

```bash
npm install
npm run prisma:generate
npm run dev:api
```

O comando `dev:api` também executa `prisma generate` automaticamente antes de iniciar o NestJS em modo watch. A geração manual acima é útil na primeira configuração ou quando o schema Prisma for alterado.

Em outro terminal:

```bash
npm run dev:web
```

Variáveis principais:
- `DATABASE_URL`: conexão da aplicação com o Neon.
- `DIRECT_URL`: conexão direta administrativa, necessária apenas para tarefas de migration; use uma credencial apropriada e não compartilhe.
- `VITE_API_URL`: endereço base da API web, por padrão `http://localhost:3000/api`.
- `WEB_ORIGIN`: origem permitida pelo CORS.

Validação e geração Prisma:

```bash
npm run prisma:validate
npm run prisma:generate
npm run build:api
npm run build:web
```

### Aplicativo Flutter

No emulador Android local, a API do computador normalmente fica acessível por `10.0.2.2`:

```bash
cd apps/mobile
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000/api
```

Em ambiente publicado, passe a URL HTTPS da API por `--dart-define=API_BASE_URL=...`.

## Endereços locais

- Web: http://localhost:5173
- API: http://localhost:3000/api
- Saúde da API: http://localhost:3000/api/health
- Catálogo: http://localhost:3000/api/plans

## Banco e migrações

A estrutura de usuários, planos e assinaturas está provisionada no Neon. Como essa base foi criada antes de ativar Prisma Migrate, a migração inicial do repositório deve ser marcada como baseline no banco de produção antes de usar `prisma migrate deploy`. Não execute `migrate deploy` contra a produção antes dessa etapa com a conexão direta administrativa.

## Estado atual e limitações

O catálogo de planos e preços é consultado no Neon por meio da API. A estrutura `users` e `subscriptions` está preparada, mas cadastro/autenticação real, associação de assinatura a um usuário, checkout, cobranças, webhooks e controle de acesso por plano ainda não foram implementados. Os botões de contratação continuam informativos; não efetuam cobrança.

As demais telas financeiras ainda contêm dados demonstrativos e não devem ser usadas para registrar dados financeiros reais.

## Estrutura do repositório

```text
AppGestaoFinanceira/
├── apps/
│   ├── web/                 # Aplicação React
│   ├── api/                 # API NestJS + Prisma
│   └── mobile/              # Aplicativo Flutter
├── packages/contracts/      # Contratos compartilhados
├── infra/docker/            # Serviços locais
├── docs/                    # Arquitetura, identidade visual e roadmap
└── .github/workflows/       # Build web/API e análise Flutter
```

## Documentação

- [Arquitetura](docs/arquitetura.md)
- [Identidade visual](docs/identidade-visual.md)
- [Roadmap](docs/roadmap.md)
