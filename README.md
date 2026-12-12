# CR3S1A — Gestão Financeira Inteligente

O CR3S1A é um produto SaaS de gestão financeira pessoal, com experiência web e mobile para organizar receitas e despesas, acompanhar metas e entender a evolução financeira.

## Produto

- Dashboard com saldo, indicadores, fluxo financeiro e metas.
- Histórico de receitas e despesas com pesquisa e filtros.
- Cadastro demonstrativo de transações e metas.
- Relatórios com gráficos e distribuição por categoria.
- Planejamento de orçamento mensal.
- Perfil, configurações e planos Free, Pro e Premium.
- Aplicação web responsiva e aplicativo Flutter com Material 3.

## Tecnologias

| Camada | Tecnologia |
| --- | --- |
| Aplicação web | React + TypeScript + Vite |
| Gráficos web | Recharts |
| Ícones web | Lucide React |
| Aplicativo mobile | Flutter + Material 3 |
| API | NestJS |
| Banco de dados | PostgreSQL (Neon em produção) |
| ORM e migrações | Prisma (a integrar) |
| Filas | Redis + BullMQ (a integrar) |
| Pagamentos | Gateway a definir |

## Identidade visual

A interface segue a referência visual CR3S1A: roxo e lavanda, fundos com brilhos suaves, superfícies claras com bordas discretas, cards arredondados, gráficos em gradiente e detalhes de glassmorphism. A web inclui sidebar, status de nuvem e sincronização, Dashboard, Transações, Metas, Relatórios, Planejamento, Configurações e Planos. O mobile usa Flutter com Material 3 e inclui boas-vindas, login/cadastro demonstrativos, Dashboard, Transações, Metas, Relatórios, Perfil e catálogo de planos.

Consulte [o guia de identidade visual](docs/identidade-visual.md) e os arquivos SVG em `apps/web/public/assets/`.

## Estrutura do repositório

```text
AppGestaoFinanceira/
├── apps/
│   ├── web/                 # Aplicação React
│   │   └── public/assets/   # Marca, fundos e ilustrações SVG
│   ├── api/                 # API NestJS
│   └── mobile/              # Aplicativo Flutter
├── packages/contracts/      # Contratos compartilhados
├── infra/docker/            # Serviços locais
├── docs/                    # Arquitetura, identidade visual e roadmap
└── .github/workflows/       # Verificações automatizadas
```

## Executar web e API

Requisitos: Node.js 20+ e npm. Docker Desktop é necessário para subir os serviços locais.

```bash
npm install
docker compose -f infra/docker/docker-compose.yml up -d
cp .env.example .env
npm run dev:api
```

Em outro terminal:

```bash
npm run dev:web
```

Endereços locais:
- Web: http://localhost:5173
- API: http://localhost:3000/api
- Saúde da API: http://localhost:3000/api/health

## Aplicativo mobile

```bash
cd apps/mobile
flutter create --platforms=android,ios .
flutter pub get
flutter run
```

## Validação

O workflow `.github/workflows/quality-checks.yml` executa o build web e a análise estática do Flutter em Pull Requests para `main`.

## Estado atual e limitações

As interfaces web e mobile incluem dados de demonstração. O cadastro local de transações/metas ainda não persiste no banco e não sincroniza entre dispositivos. Login/cadastro real, autenticação com provedores, API financeira, Prisma/Neon, isolamento multi-tenant, billing, webhooks e painel administrativo continuam pendentes. Não use esta versão para armazenar dados financeiros reais.

## Arquitetura e planejamento

- [Arquitetura inicial](docs/arquitetura.md)
- [Identidade visual](docs/identidade-visual.md)
- [Roadmap de desenvolvimento](docs/roadmap.md)
