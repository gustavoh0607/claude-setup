---
name: rumo-ajudador
description: "Rumo = o ajudador pessoal dele (02/10/2026): bot de Telegram + Sheets + Apps Script + Gemini gratis; repo gustavoh0607/rumo; o que falta ele fazer para instalar"
metadata:
  type: project
---

Construido em 02/10/2026 a pedido dele (etapa 2, [[perfil-pessoal-e-etapa2]]). Repo **privado**
`gustavoh0607/rumo`, clone em `~/Projetos/rumo`. Custo zero, nao depende do Claude do trabalho.

- Texto livre no Telegram -> Gemini classifica -> linhas na aba `registros` (treino, dinheiro,
  meta, ingles, nota) ou conselho com perfil + metas + 30 dias. Audio em ingles: transcreve e corrige.
- Gatilhos: 7h bom dia, 18h ingles, 21h cobranca se nada no dia, domingo 19h balanco (+ e-mail so
  com numeros para PARCEIRO_EMAIL).
- `src/nucleo.js` puro (10 testes) + `src/gas.js` adaptadores; `dist/Rumo.gs` = o arquivo que se
  cola no Apps Script; teste de fumaca carrega o dist num vm (12 testes; trava de dono quebrada de
  proposito deixou vermelho).
- Decisoes: polling de 1 min (webhook do Apps Script responde 302 e o Telegram reenviaria);
  OFFSET gravado ANTES de tratar; modelos de reserva (nomes do Gemini mudam: hoje familia 3.x;
  `MODELOS` sobrescreve); coluna de data como texto ('@'); primeiro /start vira dono.

**Falta ele (so ele pode — token e chave sao dele):** criar o bot no @BotFather, a chave no AI
Studio (conta gsilva), a planilha + colar `dist/Rumo.gs`, fuso SP, propriedades
TELEGRAM_TOKEN/GEMINI_KEY, rodar `instalar`, mandar /start, colar o perfil da nota
`rumo-perfil` (vault 06 Pessoal). Guia no README. **Nao verificado de ponta a ponta**: a
~~instalacao real ainda nao rodou~~ -> RODOU em 03/10 (ver abaixo). Audio so com IA (18+).

**Instalacao em andamento (03/10/2026, ~15h):** ele esta no @BotFather; nome do bot "Rumo"; o
username `RumoBot` ja existe e `RumoBotPro` foi recusado (tem de TERMINAR em "bot"). Sugerido
`rumo_gh0607_bot` (ou `rumo_gustavo0607_bot`). Avisado: nao mandar print do token. Proximo: chave
no AI Studio (conta gsilva), depois passos 4-9 do README. Ele quer as tarefas dele por texto,
numeradas e curtas, aqui no chat.
- **Bot criado 03/10 15h01: @rumo_gustavo0607_bot.** O token apareceu num print mandado aqui (fica
  no transcript da conta do trabalho e no tar de conversas do Drive) -> pedi `/revoke` no BotFather
  antes de instalar; token novo so no Apps Script, sem print. Nenhum token gravado em memoria.
- **AI Studio / API do Gemini exige 18+** (bloqueou a conta dele em 03/10; eu nao tinha conferido
  — falha minha). Medido: Telegram no Brasil 13+ (18+ so UE/UK/Australia); app do Gemini aceita
  13-17 e nao treina com conversa de menor. -> Rumo ganhou **modo sem IA** (commit no main, 15
  testes): formato curto `treino N / gastei N / ganhei N / ingles N / nota`, `/conselho` devolve o
  pacote para colar no app do Gemini, audio orienta praticar no app. Com GEMINI_KEY (aos 18, em
  06/07/2027) a IA liga sozinha. Bug achado pelo teste: virgula decimal separava itens.
  **Nao contornar a idade** (conta de adulto para pegar chave) — nao sugerir.

- **NO AR em 03/10/2026 15h27, verificado de ponta a ponta:** planilha + Apps Script vinculado
  (conta gsilva), `instalar` ok, /start respondeu "Fechado: agora eu respondo so a voce" + ajuda.
  Primeiro `instalar` deu `Telegram deleteWebhook 404 Not Found` = TOKEN ERRADO (colou o antigo
  ou com espaco); corrigido na propriedade. Proximo: colar o perfil e registrar o mes (feito na
  mesma tarde). As metas de portfolio/manutencao NAO foram criadas: ele desistiu das duas mensagens.
  Ideia nao feita: `instalar` validar o token com getMe antes de criar gatilhos (erro mais claro).
- **03/10 tarde: primeiros registros entraram** (salario 2500 + gastos do mes) e `/semana` funcionou
  ("deu certo a semana"). Perfil colado (A2:A16, A7 atualizada sem manutencao/autorizacao). Saldo do
  Rumo deve dar R$1.381 vs R$1.364 real: pedido para registrar os R$17. Proximo do plano: prospeccao
  do 1o cliente de sistema para pequeno negocio (Movimento 2) — oferecido, nao comecado.
