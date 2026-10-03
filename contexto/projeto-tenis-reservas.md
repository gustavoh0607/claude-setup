---
name: projeto-tenis-reservas
description: MVP do app de agenda/cobrança para professor de tênis (React+Vite+Supabase+Asaas)
metadata: 
  node_type: memory
  type: project
---

App PWA mobile-first para um professor de tênis gerenciar agenda (grade semanal fixa por nível/capacidade) e mensalidade; alunos se auto-agendam, cancelam (até 4h antes), pagam e recebem lembretes. PT-BR, fuso America/Sao_Paulo.

- **Local:** `~/Projetos/tenis-reservas` (git iniciado, commit inicial feito).
- **No ar (permanente):** https://galindopro.netlify.app — deploy manual no Netlify numa conta do usuário (arrastar pasta `dist`). O link antigo taupe-mandazi expirou (era deploy temporário sem conta). Hostinger ficou pra depois. Pra republicar: `npm run build` → arrastar `dist` no Netlify.
- **Supabase projeto ref:** `nsaosulramkyrrnbdjqn`. Auth: `mailer_autoconfirm=true` (confirmação de e-mail DESLIGADA, ajustada via Management API). Schema/seed aplicados via SQL Editor (pbcopy embaralha acentos → usar escapes U&'\00E7' p/ texto com acento).
- **Admin de verdade:** gsilva.contato0607@gmail.com (promovido a admin via SQL).
- **Lembretes push FUNCIONANDO (testado fim-a-fim):** Edge Function `enviar-lembretes` publicada (CLI via PAT temporário + `--no-verify-jwt`); secrets setados (VAPID_PUBLIC/PRIVATE, VAPID_SUBJECT, CRON_SECRET=<so no Supabase>); pg_cron+pg_net agendados (a cada min chama a função com URL+cron_secret hardcoded — sem Vault). VAPID public no front (.env + redeploy). Detalhe: push só aparece se o SO permitir notificações do navegador (no Mac estava bloqueado). CLI instalado como devDependency (`npx supabase`).
- **Cobrança individual por aluno** implementada (migration 0005): colunas profiles.dia_vencimento/mensalidade_valor + RPC gerar_mensalidade_aluno; Financeiro lista cada aluno com botão próprio. Nome do app = "Galindo Pro". Header com safe-area p/ notch iPhone.
- **Stack:** React+Vite+TS+Tailwind (front estático p/ Hostinger), Supabase (Auth+RLS+Postgres+Edge Functions), Asaas (pagamento isolado em `src/services/payments.ts`), pg_cron+Edge `enviar-lembretes` a cada minuto.
- **Build/verify:** `npm run build` passa; login renderiza (verificado no preview). Migrations/Edge/Asaas precisam do projeto Supabase + conta Asaas do professor (passo a passo no README).

**Decisões não óbvias (não regerar diferente sem confirmar):**
- Lembrete só por **push web** nesta versão; adapters de **e-mail e WhatsApp são stubs** prontos em `supabase/functions/_shared/channels/` (Fase 2).
- Asaas exige CPF do cliente — campo de CPF ficou para Fase 2 (no sandbox usar CPF de teste).
- Seed completo de demo = `npm run seed:auth` (cria professor@tenispro.app / <senha de demo no seed> e alunos). `seed.sql` só tem dados de referência.
- Tipos do Supabase em `src/types/db.ts` são escritos à mão como `type` (não `interface`, senão o schema colapsa para `never` no supabase-js v2).
