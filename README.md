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

O schema Prisma fica em `apps/api/prisma/schema.prisma`. A estrutura inicial já foi criada no Neon e os três planos foram cadastrados.

## Desenvolvimento local sem Docker

**Docker não é necessário para executar o CR3S1A localmente.** A aplicação usa o Neon PostgreSQL pela internet. O arquivo `infra/docker/docker-compose.yml` é apenas uma alternativa para quem quiser subir PostgreSQL e Redis locais; não execute `docker compose up` para o fluxo padrão abaixo. Redis também não é necessário para consultar os planos.

Requisitos: Node.js 22 LTS e npm. Execute os comandos a partir da pasta raiz do repositório.

### 1. Configurar a API

Crie o arquivo `.env` na raiz a partir de `.env.example`:

```powershell
Copy-Item .env.example .env
```

No `.env`, informe a conexão Neon em `DATABASE_URL` e mantenha a porta local da API em `PORT=3001`. Não coloque senhas em arquivos versionados. `DIRECT_URL` é apenas para operações administrativas de migration; não é necessária para executar a API de leitura dos planos.

Instale as dependências e gere o Prisma Client:

```powershell
npm install
npm run prisma:generate
```

Inicie a API:

```powershell
npm run dev:api
```

O comando `dev:api` também executa `prisma generate` automaticamente antes de iniciar o NestJS em modo watch. A API deve ficar disponível em `http://localhost:3001/api`.

### 2. Configurar o frontend web

O Vite carrega as variáveis locais a partir da pasta `apps/web`. Crie `apps/web/.env.local` a partir do exemplo:

```powershell
Copy-Item apps/web/.env.example apps/web/.env.local
```

O arquivo deve conter:

```env
VITE_API_URL=http://localhost:3001/api
```

Em outro terminal, na raiz do repositório, inicie o frontend:

```powershell
npm run dev:web
```

Abra `http://localhost:5173`.

### 3. Testar a API

Com o terminal da API ainda aberto, teste em outro terminal:

```powershell
curl.exe http://127.0.0.1:3001/api/plans
```

A resposta deve ser JSON com os planos ativos cadastrados no Neon.

### Variáveis principais

- `DATABASE_URL`: conexão da aplicação com o Neon.
- `DIRECT_URL`: conexão direta administrativa, apenas para migrations.
- `PORT`: porta local da API; padrão do projeto: `3001`.
- `WEB_ORIGIN`: origem permitida pelo CORS.
- `VITE_API_URL`: URL da API no frontend; configurada em `apps/web/.env.local`.

Validação e geração Prisma:

```powershell
npm run prisma:validate
npm run prisma:generate
npm run build:api
npm run build:web
```

### Aplicativo Flutter

No emulador Android local, use `10.0.2.2` para acessar a API do computador:

```powershell
cd apps/mobile
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3001/api
```

Em ambiente publicado, passe a URL HTTPS da API por `--dart-define=API_BASE_URL=...`.

## Endereços locais

- Web: http://localhost:5173
- API: http://localhost:3001/api
- Catálogo: http://localhost:3001/api/plans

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
├── infra/docker/            # Alternativa opcional, não necessária no fluxo padrão
├── docs/                    # Arquitetura, identidade visual e roadmap
└── .github/workflows/       # Build web/API e análise Flutter
```

## Documentação

- [Arquitetura](docs/arquitetura.md)
- [Identidade visual](docs/identidade-visual.md)
- [Roadmap](docs/roadmap.md)
