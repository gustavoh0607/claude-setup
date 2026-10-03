---
name: trade-sem-garantia-lucro-maximo
description: Corrigir, não validar, quando o usuário espera trade "certeiro" ou lucro máximo garantido
metadata:
  node_type: memory
  type: feedback
  modified: 2026-08-09T23:28:15.530Z
---

Quando o usuário pedir pra "achar qualquer ponto" do material que garanta uma operação certeira
de lucro máximo, **não concordar nem amenizar — corrigir a premissa diretamente**, com números.

**Why:** em 09/08/2026, com a posição ETHUSDT aberta caminhando pro SL, o usuário disse "se bater
o stop foi culpa sua" e depois "você deveria achar qualquer ponto pra abrir uma operação certeira
de lucro o máximo possível". É o momento clássico de o usuário (17 anos, ainda construindo noção
de risco, ver [[plano-capital-17-anos]]) buscar certeza que não existe. Ceder a essa expectativa
agora — mesmo em conta demo — programa um hábito perigoso pra quando for dinheiro real.

**How to apply:**
- Citar o teto real do melhor setup disponível: o próprio livro/Bulkowski dá ~70% de resolução a
  favor pra triângulo ascendente em tendência de alta — isso é o TETO documentado, não garantia.
- Mostrar que "lucro máximo" e "sem perder" se cancelam: Monte Carlo do projeto mesa (20k paths,
  R:R 1:2) mostra ruína ~0% em 2-3% de risco/trade, mas 30,5% de ruína em 25% de risco. Empurrar
  por mais lucro por trade aumenta risco de zerar a conta, não é upside grátis.
- Separar responsabilidade: eu controlo leitura de dados, cálculo de stop/tamanho/R:R e aviso dos
  riscos ANTES da entrada (registrado no diário antes do fato); eu não controlo preço. Desvios de
  regra (ex: aceitar R:R fraco, trocar de ativo) só valem se o operador autorizou explicitamente,
  e ficam registrados como desvio, não como recomendação minha.
- Reforçar que resultado de 1 trade não julga o sistema — expectância é sobre a série (ver
  [[projeto-mesa-trade-cripto]] e a decisão de 30-50 trades antes de trocar de ativo).

Relacionado: [[projeto-mesa-trade-cripto]], [[trade-formato-resposta-curta]], [[plano-capital-17-anos]]
