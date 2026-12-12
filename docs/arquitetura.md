# Arquitetura inicial do CR3S1A

## 1. Organização

O CR3S1A será um monorepo com três aplicações independentes:

- **web:** interface para desktop e navegadores móveis, construída com React e TypeScript.
- **api:** backend HTTP construído com NestJS, responsável por autenticação, regras de negócio, autorização e persistência.
- **mobile:** aplicativo Flutter que consumirá a mesma API.

A pasta **packages/contracts** poderá concentrar contratos, convenções e documentação de integração compartilhada. Não será usada para compartilhar código incompatível entre TypeScript e Dart.

## 2. Persistência

- Neon PostgreSQL será o banco relacional.
- Prisma ORM 7 será responsável pelo acesso aos dados e schema. O runtime usa um papel de leitura restrita para consultar o catálogo de planos no Neon.
- A estrutura inicial foi provisionada no Neon: `users`, `plans` e `subscriptions`. A tabela `plans` contém Free, Pro e Premium e é a fonte de verdade dos preços e recursos.
- A conexão `DATABASE_URL` da API não tem acesso de leitura a `users` ou `subscriptions`. Uma conexão administrativa separada deve ser usada apenas para migrations após o baseline do histórico Prisma.
- Entidades pertencentes a uma conta deverão carregar uma referência explícita ao seu proprietário/tenant.
- Restrições e índices no banco deverão reforçar as regras de integridade e isolamento.

## 3. Multi-tenant e autorização

A primeira versão será voltada a contas individuais. A modelagem será preparada para evoluir sem misturar dados entre usuários.

- A identidade será obtida a partir da sessão/token validado no backend.
- O backend nunca confiará em um identificador de usuário enviado livremente pelo cliente para definir propriedade de registros.
- RBAC distinguirá, no mínimo, usuário comum e administrador da plataforma.
- A autorização será aplicada em cada operação protegida, não apenas na interface.

## 4. Planos e cobrança

Os planos iniciais serão Free, Pro e Premium. O backend será a fonte de verdade para:

- plano e estado da assinatura;
- limites de uso;
- funcionalidades habilitadas;
- período de cobrança e situação de pagamento.

A integração com o gateway será definida antes da implementação de cobranças reais. Dados de cartão não serão armazenados pelo CR3S1A.

## 5. Processamento assíncrono

Redis e BullMQ serão introduzidos para tarefas que precisem ser processadas fora do ciclo HTTP, como notificações, rotinas de recorrência e sincronizações. O uso de filas deverá incluir tentativas, idempotência e tratamento de falhas.

## 6. Segurança e auditoria

- Segredos somente em variáveis de ambiente e nunca no Git.
- Validação de entrada na API.
- Hash seguro para senhas, caso a autenticação seja gerenciada pela aplicação.
- Logs sem senhas, tokens ou dados financeiros desnecessários.
- Auditoria para operações sensíveis, como alterações de conta, plano e dados financeiros.
- Testes automatizados para autenticação, autorização e isolamento entre usuários.

## 7. Fluxo de comunicação

Web e mobile consumirão a API NestJS por HTTPS. A API acessará o PostgreSQL por meio do Prisma e publicará tarefas assíncronas no Redis/BullMQ quando necessário.

## 8. Decisões ainda pendentes

- Provedor de autenticação ou estratégia própria.
- Gateway de pagamento e provedor de webhooks.
- Serviço de envio de e-mail.
- Estratégia de deploy e observabilidade.
- Regras comerciais e limites exatos dos planos.
