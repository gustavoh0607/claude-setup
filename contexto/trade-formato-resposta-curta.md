---
name: trade-formato-resposta-curta
description: "Nas análises de trade, entregar só a ação (o que fazer); análise completa fica no diário"
metadata: 
  node_type: memory
  type: feedback
  modified: 2026-08-07T15:50:57.014Z
---

Em qualquer análise de trade (projeto [[projeto-mesa-trade-cripto]], skill `/analisar`),
a resposta no chat deve ser **curta e acionável**: veredito + números da ordem + gatilho.
Nada de tabelas de timeframe, macro, notícia, padrões ou justificativa longa no chat.

**A análise completa vai inteira para `~/Projetos/mesa/diario/AAAA-MM-DD-SIMBOLO.md`** —
é lá que ela fica guardada e é de lá que sai a expectância. O chat só aponta o arquivo.

**Why:** o usuário usa a IA como scanner rápido de padrões/gráficos/notícia, não como
relatório. Ele quer decidir em segundos; o raciocínio ele consulta depois se quiser.

**How to apply:** resposta ideal = veredito em 1 linha + bloco de ordem (entrada/stop/alvos/
tamanho/R:R/invalidação) + **passo a passo numerado de execução** + 1 linha de "o que muda"
+ link do diário. Se não houver trade, dizer "FORA" e a única ordem a armar. Detalhe só se
ele pedir.

**Passo a passo é obrigatório.** Cada passo = uma ação física na corretora, na ordem, com o
número exato a digitar. Nada de "monitore o gatilho" — dizer qual tipo de ordem, qual campo,
qual valor. O gargalo histórico do projeto foi plano correto não executado; o passo a passo
existe para eliminar isso.

Relacionado: [[avisar-antes-versao-final]]
