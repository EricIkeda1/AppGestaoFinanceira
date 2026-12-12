# Roadmap de desenvolvimento

O desenvolvimento é incremental. Uma etapa só deve ser considerada concluída depois de implementação e validação técnica.

## Etapa 1 — Fundação

- [x] Criar repositório e documentação inicial.
- [x] Definir organização do monorepo.
- [x] Criar base da API NestJS com endpoint de saúde.
- [x] Preparar ambiente local com Docker Compose.
- [x] Configurar Prisma 7 e conexão PostgreSQL/Neon.
- [ ] Configurar validação, formatação e testes automatizados.

## Etapa 2 — Identidade e segurança

- [ ] Cadastro e autenticação.
- [ ] Recuperação de acesso.
- [ ] Perfil persistido do usuário.
- [ ] Papéis e permissões (RBAC).
- [ ] Testes de isolamento de dados entre usuários.

## Etapa 3 — Gestão financeira

- [ ] Modelagem de contas e categorias.
- [ ] Receitas e despesas persistidas.
- [ ] Transferências.
- [ ] Lançamentos recorrentes.
- [ ] Dashboard alimentado pela API.
- [ ] Metas persistidas e acompanhamento de progresso.

## Etapa 4 — Aplicação web

- [x] Aplicar identidade visual CR3S1A baseada na referência.
- [x] Criar layout responsivo e sidebar de navegação.
- [x] Criar dashboard com indicadores, gráficos e metas.
- [x] Criar telas de Transações, Metas, Relatórios e Planejamento.
- [x] Criar Configurações e catálogo visual de planos.
- [x] Criar formulários demonstrativos de transação e meta.
- [ ] Conectar dashboard, transações e metas à API e remover dados fictícios.
- [ ] Implementar edição/exclusão de transações e metas.
- [ ] Validar acessibilidade e experiência em diferentes navegadores.

## Etapa 5 — Planos e administração

- [x] Criar apresentação visual dos planos Free, Pro e Premium.
- [x] Persistir catálogo Free/Pro/Premium no Neon.
- [x] Expor catálogo pela API NestJS e conectar as telas web/mobile.
- [ ] Controle de funcionalidades e limites por plano.
- [ ] Baseline da migration inicial no histórico do Prisma antes de executar migrations futuras em produção.
- [ ] Assinaturas e integração com gateway de pagamento.
- [ ] Webhooks idempotentes.
- [ ] Painel administrativo.
- [ ] Auditoria administrativa.

## Etapa 6 — Mobile e sincronização

- [x] Construir base Flutter com Material 3.
- [x] Criar navegação e telas-base de Início, Transações, Metas, Relatórios e Perfil.
- [x] Criar fluxo local demonstrativo de nova transação.
- [x] Criar telas demonstrativas de boas-vindas, login e cadastro.
- [x] Criar catálogo mobile dos planos Free, Pro e Premium.
- [ ] Autenticação integrada à API.
- [ ] Persistência e sincronização com web.
- [ ] Tratamento de conectividade e modo offline.
- [ ] Testes em Android e iOS.

## Etapa 7 — Operação e lançamento

- [x] Adicionar workflow de build web e análise estática Flutter.
- [ ] Filas com Redis e BullMQ.
- [ ] Notificações.
- [ ] Observabilidade e monitoramento.
- [ ] Deploy de produção.
- [ ] Revisão de segurança, privacidade e operação.
