# CR3S1A — Gestão Financeira Inteligente

O CR3S1A é um produto SaaS de gestão financeira pessoal. A experiência está sendo construída para web e dispositivos móveis, com foco em organizar receitas e despesas, acompanhar metas e entender a evolução financeira em um só lugar.

## Produto

- Dashboard com saldo, indicadores, fluxo financeiro e metas.
- Registro de receitas e despesas.
- Acompanhamento de metas e relatórios.
- Navegação por áreas da aplicação.
- Experiência responsiva na web.
- Aplicativo Flutter com Material 3.
- Evolução planejada para planos Free, Pro e Premium e painel administrativo.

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

## Estrutura do repositório

```text
AppGestaoFinanceira/
├── apps/
│   ├── web/                 # Aplicação React
│   │   └── public/assets/   # Marca, fundos e ilustrações SVG
│   ├── api/                 # API NestJS
│   └── mobile/              # Aplicativo Flutter
├── packages/
│   └── contracts/           # Contratos compartilhados
├── infra/
│   └── docker/              # Serviços locais
├── docs/                    # Arquitetura, identidade visual e roadmap
├── .env.example
├── package.json             # Workspaces npm
└── README.md
```

## Identidade visual

A identidade CR3S1A usa roxo, lavanda e superfícies claras, com gradientes suaves e cartões arredondados. A web prioriza uma composição clean e responsiva. O aplicativo mobile usa componentes Material 3 e uma navegação inferior.

Consulte [o guia de identidade visual](docs/identidade-visual.md) e os arquivos SVG em `apps/web/public/assets/`.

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

## Estado atual do projeto

A interface web tem dashboard responsivo, navegação entre Visão geral, Transações, Metas, Relatórios, Planejamento e Configurações, além de um formulário demonstrativo para registrar transações na sessão. O aplicativo Flutter inclui as telas de Início, Transações, Metas, Relatórios e Perfil com navegação Material 3.

**Importante:** os valores apresentados são dados de demonstração. O formulário web e o registro no app mobile ainda não persistem no banco nem sincronizam entre dispositivos. API, autenticação, Prisma/Neon, isolamento multi-tenant e cobrança ainda precisam ser implementados e testados. Não use esta versão para armazenar dados financeiros reais.

## Arquitetura e planejamento

- [Arquitetura inicial](docs/arquitetura.md)
- [Identidade visual](docs/identidade-visual.md)
- [Roadmap de desenvolvimento](docs/roadmap.md)
