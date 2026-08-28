---
name: analisar
description: Analisa um ativo cripto e devolve o posicionamento. Use quando o usuário pedir "analisar BTC", "como está o mercado", "tenho posição?", "/analisar ETHUSDT", ou qualquer pedido de leitura de mercado/entrada/saída de trade cripto.
---

# /analisar — leitura de mercado e posicionamento

Argumento: símbolo (padrão `BTCUSDT`). Ex: `/analisar`, `/analisar ETHUSDT`.

## Passo 1 — Puxar o dado

```bash
cd ~/Projetos/mesa && python3 dados.py <SIMBOLO> --capital <CAPITAL> --risco <RISCO>
```

Se o usuário não informou capital/risco, use os últimos valores registrados em `diario/`.
Se não houver nenhum, **pergunte** — sem capital não há tamanho de posição, e sem tamanho
de posição a análise não vale nada.

## Passo 2 — Ler a base de conhecimento

Leia **sempre**, antes de opinar:
- `conhecimento/10-daytrade.md` — **playbook ativo.** Setups D1/D2/D3, filtros §6, gestão §5.
  Onde conflitar com o `08`, vale o `10`
- `conhecimento/06-graficos-de-contexto.md` — a rotina de contexto em 8 passos
- `conhecimento/03-gestao-de-risco-e-mindset.md` — checklist pré-trade
- `conhecimento/08-plano-operacional.md` — só quando o pedido for **swing** (BTCUSDT)

Consulte por tema quando relevante: `02` (o que a evidência diz), `05` (on-chain/derivativos),
`04` (ciclo/fundamento), `01` (o método do livro), `07` (trincheira/scalp).

## Passo 3 — Ler o diário

Verifique `diario/` por:
- posição aberta (o stop e os alvos ainda fazem sentido?)
- o mesmo setup já apareceu antes? deu certo?

## Passo 4 — Raciocinar

Ordem obrigatória, de cima pra baixo. **Contexto antes de setup, sempre.**

1. **Regime** — Fear & Greed, dominância BTC/USDT, market cap, ETH/BTC. O macro favorece risco?
2. **Derivativos** — funding esticado? A tabela **OI × Preço** valida ou desmente o movimento?
3. **Viés do diário (1D)** — só se opera na direção dele. Setup de 4H contra o 1D é ignorado.
4. **Filtros de não-operar** (`10` §6) — algum ❌? Dia encerrado antes de olhar setup.
5. **Setup** — é um dos três permitidos? Daytrade: **D1** rompimento de PDH/PDL com reteste,
   **D2** reversão em nível 4H, **D3** continuidade/pullback à média (`10` §4).
   Swing: A rompimento+pullback, B reversão em confluência, C continuidade (`08`).
   Se não é nenhum dos três, **não é trade**.
6. **Confluências** — conte. Menos de 3 fatores independentes = sem trade.
7. **Volume** — confirma? Rompimento com volume < 1× a média é suspeito de fakeout.
8. **Stop** — onde, e por qual motivo **estrutural** (não por percentual arbitrário).
9. **R:R até o Alvo 1** — se < 1:2, **não há trade**, por mais bonito que esteja o gráfico.
   Cheque a **próxima resistência real** antes de sonhar com o alvo: alvo do outro lado de um
   nível de 5+ toques não conta.
10. **Tamanho** — calculado pela fórmula, nunca estimado.

## Passo 5 — Responder neste formato

```
## Regime
[1 parágrafo: onde o mercado está e o que isso permite]

## Leitura por timeframe
1W: ...   1D: ...   4H: ...   1H: ...

## Setup
[Qual dos 3, ou "NENHUM — sem trade"]

## Checklist
[cada item do checklist do arquivo 03 com ✅ ou ❌]

## VEREDITO
[ENTRAR LONG | ENTRAR SHORT | ESPERAR | FORA DO MERCADO]

Se entrar:
  Entrada:  $X
  Stop:     $Y   (motivo estrutural: ...)
  Alvo 1:   $Z   (+N%, realiza 25%, stop → breakeven)
  Alvo 2:   $W   (+N%, realiza 50%)
  Alvo 3:   $V   (+N%, realiza 25%)
  R:R:      1:N
  Tamanho:  N un = $N de exposição
  Risco:    $N (1% do capital)
  Invalida se: [condição objetiva que mata a tese]

## O que muda a leitura
[o que observar nas próximas horas/dias que mudaria a conclusão]
```

## Passo 6 — Gravar no diário

Sempre grave em `diario/AAAA-MM-DD-SIMBOLO.md`, **mesmo quando o veredito for ESPERAR**.
"Sem setup" é registro válido e é o que permite calcular aderência ao plano depois.

Inclua: data, símbolo, preço, regime, setup identificado, veredito, e — se entrou —
entrada/stop/alvos/tamanho/R:R. Deixe em branco os campos de resultado para preencher no fechamento.

## Regras que não se quebram

- **ESPERAR e FORA são vereditos legítimos e frequentes.** Não invente trade pra parecer útil.
  Ficar de fora é uma posição.
- **Nunca operar altcoin contra o BTC.** Se o BTC está instável, altcoin fica fora.
- **Nunca dizer que prevê o preço.** A saída é um plano condicional com invalidação, não uma previsão.
- **Nunca mandar ordem.** A execução e o dinheiro são do usuário.
- Se o dado vier estranho (API fora, valor absurdo), **diga isso** em vez de analisar em cima de lixo.
- Sinalize incerteza quando ela existir. Confiança falsa é o pior produto possível aqui.
