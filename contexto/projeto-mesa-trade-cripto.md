---
name: projeto-mesa-trade-cripto
description: Assistente de análise de mercado cripto em ~/Projetos/mesa — base de conhecimento + plano operacional BTCUSDT swing
metadata: 
  node_type: memory
  type: project
  modified: 2026-08-09T23:27:52.950Z
---

**Estado atual (09/08/2026, ~20h30 BRT) — posição ETHUSDT aberta:**
- Long 45,66 ETH @ 1.921,95 (TradingView Paper Trading/DEMO, sem dinheiro real). Aberta 08/08 13h52,
  reexecutada após fechamento acidental (operador cancelou ordem tentando editar TP).
- SL 1.911,00 / TP 1.944,00 — R:R 1:2,01, risco $500 (0,5%). TP único, sem pernas parciais
  (TradingView não suporta TP parcial fácil; as 3 pernas planejadas foram abandonadas por isso).
- Setup: triângulo ascendente 7 dias (livro cap. 2.2, Bulkowski ~70% resolução a favor dentro de
  tendência de alta — teto histórico, não garantia). Contra: divergência RSI baixista 1D confirmada,
  MACD virou baixista nos 3 timeframes (1D/4H/1H) em 09/08.
- 09/08 22h00-22h15 UTC: rally até 1.938,22 (quase tocou resistência 1.941,53, 7 toques), rejeitado
  forte às 22h30 UTC (vela 1.930→1.916 em 15min, volume 3.432). OI virou de "dinheiro novo comprando"
  pra "dinheiro novo vendendo" no mesmo intervalo.
- **Saída obrigatória: terça 11/08 até 18h BRT** (CPI quarta 12/08, evento de alto impacto).
- Desvio autorizado pelo operador em 08/08: R:R 1:2 e alinhamento 1D deixaram de ser bloqueio e
  viraram informação — "não tem problema perder". Ativo ETH (não BTC) também é desvio deliberado
  da regra padrão do projeto (registrado, não re-litigar).
- **Depois de fechar esta operação:** próximo exercício combinado é simular dobrar capital de
  R$2.000 (≈US$391 @ 5,11). Monte Carlo já rodado (20k paths, R:R 1:2): risco 2–3%/trade é a zona
  robusta (ruína ~0% até 5% risco; 10% risco = 5% ruína; 25% risco = 30,5% ruína). Ver [[trade-sem-garantia-lucro-maximo]].

Projeto **mesa** (`~/Projetos/mesa`): assistente de decisão de trade cripto para o usuário.
Iniciado em 02/08/2026 a partir do PDF "DO MIL AO MILHÃO COM TRADE EM CRIPTOMOEDAS — Lucas Esteves"
(livro BLACKTRADE, 46 páginas, no iCloud Drive raiz).

**Estrutura:**
- `conhecimento/00-INDICE.md` até `09-estado-do-mercado.md` — base de 10 documentos
- `diario/` — um arquivo por análise; é daqui que sai a expectância
- `fontes/` — texto extraído do PDF + 43 gráficos extraídos do PDF

**Decisões já fechadas (não re-litigar):**
- Ativo: **BTCUSDT e só ele** no começo. ETH só depois de 30–50 trades com expectância positiva.
  Motivo: BTC é o único ativo cripto que não é arrastado por outro, e tem a cobertura de dados mais
  completa (netflow, OI, funding, ETF, Fear&Greed).
- Perfil: **swing** (3d–3sem). 1S regime · 1D viés · 4H setup · 1H gatilho.
- Só 3 setups permitidos. Risco 1%/trade. R:R mínimo 1:2. Sem alavancagem até 50 trades.
- **Input é número (OHLCV + indicadores calculados por código), NÃO print de gráfico** — modelo
  lendo gráfico por imagem inventa padrão.
- A IA é a camada de **disciplina e síntese**, não de previsão. O edge é a estratégia do usuário.

**Lacunas do livro que a base preenche:** position sizing, volume, R:R, derivativos (OI/funding/
liquidação), on-chain (netflow), gráficos de contexto (BTC.D/USDT.D/TOTAL), tokenomics, custos.

**Pendente:** `dados.py` (puxa OHLCV+indicadores), `noticias.py`, skill `/analisar`,
`conhecimento/estrategias.md` com a estratégia própria do usuário.

Corpus claude-mem: `mesa-trade-cripto`.
Relacionado: [[avisar-antes-versao-final]]
