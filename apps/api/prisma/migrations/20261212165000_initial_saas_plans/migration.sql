CREATE TYPE "user_role" AS ENUM ('USER', 'ADMIN');
CREATE TYPE "subscription_status" AS ENUM ('INCOMPLETE', 'TRIALING', 'ACTIVE', 'PAST_DUE', 'CANCELED', 'EXPIRED');
CREATE TYPE "billing_interval" AS ENUM ('MONTHLY', 'ANNUAL');

CREATE TABLE "users" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "auth_subject" TEXT,
  "email" TEXT NOT NULL,
  "full_name" TEXT,
  "role" "user_role" NOT NULL DEFAULT 'USER',
  "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "users_pkey" PRIMARY KEY ("id"),
  CONSTRAINT "users_email_key" UNIQUE ("email"),
  CONSTRAINT "users_auth_subject_key" UNIQUE ("auth_subject")
);

CREATE TABLE "plans" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "code" VARCHAR(30) NOT NULL,
  "name" VARCHAR(80) NOT NULL,
  "description" TEXT NOT NULL,
  "monthly_price" DECIMAL(10,2) NOT NULL DEFAULT 0,
  "annual_price" DECIMAL(10,2) NOT NULL DEFAULT 0,
  "currency" CHAR(3) NOT NULL DEFAULT 'BRL',
  "features" JSONB NOT NULL DEFAULT '[]'::jsonb,
  "limits" JSONB NOT NULL DEFAULT '{}'::jsonb,
  "is_active" BOOLEAN NOT NULL DEFAULT TRUE,
  "sort_order" INTEGER NOT NULL DEFAULT 0,
  "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "plans_pkey" PRIMARY KEY ("id"),
  CONSTRAINT "plans_code_key" UNIQUE ("code"),
  CONSTRAINT "plans_monthly_price_check" CHECK ("monthly_price" >= 0),
  CONSTRAINT "plans_annual_price_check" CHECK ("annual_price" >= 0)
);

CREATE TABLE "subscriptions" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "user_id" UUID NOT NULL,
  "plan_id" UUID NOT NULL,
  "status" "subscription_status" NOT NULL DEFAULT 'INCOMPLETE',
  "billing_interval" "billing_interval" NOT NULL DEFAULT 'MONTHLY',
  "unit_price" DECIMAL(10,2) NOT NULL,
  "currency" CHAR(3) NOT NULL DEFAULT 'BRL',
  "provider" VARCHAR(40),
  "provider_subscription_id" TEXT,
  "current_period_start" TIMESTAMPTZ(6),
  "current_period_end" TIMESTAMPTZ(6),
  "cancel_at_period_end" BOOLEAN NOT NULL DEFAULT FALSE,
  "started_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "ended_at" TIMESTAMPTZ(6),
  "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "subscriptions_pkey" PRIMARY KEY ("id"),
  CONSTRAINT "subscriptions_provider_subscription_id_key" UNIQUE ("provider_subscription_id"),
  CONSTRAINT "subscriptions_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "subscriptions_plan_id_fkey" FOREIGN KEY ("plan_id") REFERENCES "plans"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "subscriptions_unit_price_check" CHECK ("unit_price" >= 0),
  CONSTRAINT "subscriptions_period_check" CHECK ("current_period_end" IS NULL OR "current_period_start" IS NULL OR "current_period_end" > "current_period_start")
);

CREATE INDEX "subscriptions_user_id_status_idx" ON "subscriptions"("user_id", "status");
CREATE INDEX "subscriptions_plan_id_idx" ON "subscriptions"("plan_id");
CREATE INDEX "subscriptions_period_end_idx" ON "subscriptions"("current_period_end");
CREATE UNIQUE INDEX "subscriptions_one_current_per_user_idx" ON "subscriptions"("user_id") WHERE "status" IN ('TRIALING', 'ACTIVE', 'PAST_DUE');

INSERT INTO "plans" ("code", "name", "description", "monthly_price", "annual_price", "currency", "features", "limits", "sort_order")
VALUES
  ('FREE', 'Free', 'Para começar a organizar sua vida financeira.', 0.00, 0.00, 'BRL',
   '["Controle de receitas e despesas", "Até 3 metas financeiras", "Resumo mensal", "Acesso em um dispositivo"]'::jsonb,
   '{"goals": 3, "devices": 1}'::jsonb, 1),
  ('PRO', 'Pro', 'Mais clareza para quem quer evoluir.', 18.90, 181.44, 'BRL',
   '["Tudo do plano Free", "Metas ilimitadas", "Relatórios avançados", "Sincronização entre dispositivos", "Exportação de dados"]'::jsonb,
   '{"goals": "unlimited", "devices": "unlimited"}'::jsonb, 2),
  ('PREMIUM', 'Premium', 'Sua vida financeira em outro nível.', 29.90, 287.04, 'BRL',
   '["Tudo do plano Pro", "Insights inteligentes", "Planejamento avançado", "Suporte prioritário", "Novos recursos primeiro"]'::jsonb,
   '{"goals": "unlimited", "devices": "unlimited", "insights": true, "priority_support": true}'::jsonb, 3);
