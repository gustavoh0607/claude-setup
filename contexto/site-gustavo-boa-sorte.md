---
name: site-gustavo-boa-sorte
description: "Site pessoal dele (gustavoh0607/gustavo-boa-sorte): primeiro modelo pronto em 03/10/2026, identidade cartao de visita, o que falta dele antes de publicar"
metadata:
  type: project
---

**Pedido (03/10/2026):** "pode fazer o primeiro modelo"; antes, "voce que tem que avaliar qual a melhor
cara" — a direcao e minha, ele aprova. Nome publico **Gustavo Boa Sorte**. React (escolha dele).

**Onde:** repo PRIVADO `gustavoh0607/gustavo-boa-sorte`, clone `~/Projetos/gustavo-boa-sorte`.
Vite + React + TS, sem outra dependencia. `npm test` (node:test, 3 testes da logica pura), `npm run
build`, `npm run og`. Preview no painel: launch `gustavo-boa-sorte` (porta 5173). Processo de design:
skill impeccable (PRODUCT.md, surface brief em `.impeccable/surfaces/src-app-tsx.md`, seed 21bf4e68,
direcao = meu pick "cartao de visita").

**Identidade:** papel #FAFAF8, tinta #131715, verde-garrafa #163D2E, musgo #9DB3A6, fio #DCDED8;
Gloock (nome, titulos, numeros) + Hanken Grotesk (texto); rubrica provisoria = fonte Nothing You
Could Do. Fontes auto-hospedadas em `public/fonts/`. Sem kicker (banido pelo craft floor), sem cards,
sem dourado, sem country.

**Estrutura:** frente (retrato 3:4, nome, linha, frase, botao WhatsApp com "Vi sua pagina", Salvar
contato = .vcf, dica "Role para virar") -> palco de 250svh: o cartao vira nos primeiros 65% do curso
(rotateY no rolar, rAF, sem IntersectionObserver) -> verso verde: "Boa Sorte e o sobrenome. O resto e
trabalho." + 3 numeros em odometro (tira 0-9 x2, trava com cubic-bezier(.16,.84,.24,1), coluna com
largura do digito final + clip-path) -> historia ("Eleicao nao adia.") -> o que faco (3 resultados) ->
mesas (tenis / selaria / campanhas, com estado) -> convite de socio (faixa verde) -> rubrica que se
escreve (clip-path) + "Palavra dada, prazo cumprido." + botao de novo. prefers-reduced-motion: tudo
estatico, frente e verso empilhados.

**Numeros do verso (medidos 03/10):** 10 = enderecos distintos com HTTP 200; 6 = candidatos
atendidos; 10.055 = passageiros de uma Central em 26/09. Fonte na tabela do README. Nao inventar.

**Falta dele antes de publicar:** foto 3:4, numero do WhatsApp (placeholder 5512999999999 no
dados.ts e no .vcf), rubrica a mao (vira SVG tracado). Publicar = arrastar `dist/` no Netlify dele e
trocar a URL (og:, vcf, dados.ts). Eu NAO tenho o Netlify dele: deploy e dele ou com ele na hora.

**Armadilhas:** o painel do navegador nao dispara IntersectionObserver (ver
[[intersection-observer-nao-dispara-no-painel]]); fontTools do python3 esta quebrado (x86_64) para
GSUB/woff2; `npm create vite` em pasta nao vazia cancela sem perguntar. Ver [[perfil-pessoal-e-etapa2]].

**Revisao de acabamento (agente impeccable-finish-reviewer, 03/10 ~17h):** disposicao "fix", 7
ajustes aplicados: (1) em tela >=40rem o cartao vira cartao de verdade — palco com fundo mesa, altura
min(100svh - 4rem, 49rem), raio 14px e sombra com deslocamento, nome 3.25rem, frase 2.25rem; (2) frente em
dois registros: foto clamp(8.5rem,44vw,12rem) no alto, frase + botao no pe; (3) verso com numeros
centrados entre a frase e o "Conferido"; (4) estado dos casos vira texto cinza na linha (sem chip; token
--selo apagado); (5) silhueta provisoria aria-hidden (nao e retrato dele); (6) seed 21bf4e68 gravado em
.impeccable/rodada-direcao.json; (7) README ja listava dados.ts + .vcf para trocar o numero. O que o
revisor mandou MANTER: um verde so, Gloock + Hanken, listas em fio sem card, sem kicker, odometro que
roda uma vez e trava, rubrica honesta como placeholder. Pendente de outra rodada: grao de papel como
raster (asset, nao CSS), scrollbar sem tema.

**Veredito final (03/10 ~17h05):** as 7 correcoes resolvidas, sem regressao, "ship" no escopo da revisao. DESIGN.md (pt-BR, 119 linhas) e .impeccable/design.json escritos pelo documentador a partir do build. Repo em dia com origin.

**Rodada 2 — revisao optica + movimento (03/10, pedido dele: "revise na visao optica, adicione
animacoes para dar vida, pegue referencias, deixe moderno e inovador").** Workflow de 15 agentes
(4 pesquisadores de referencia, 4 criticos opticos, 3 propostas, 3 juizes, 1 sintese) -> plano de 24
itens em `.impeccable/revisao-optica-resultado.json` (17 referencias com URL: Leo Parpeix "cover",
Codrops sticky, Scroll Flip, Pokemon Cards CSS, Grainy Gradients, Stripe Press, Emil Kowalski x3,
Rauno x2, Family Values, Gil Huybrecht, Minh Pham, WebKit 26, Tuts+ SVG signature). Vencedora:
"Papel na mao — o cartao como objeto impresso" (4 verbos: pousar, virar, assentar, guardar).
Implementado: grao de papel por feTurbulence (.06); cartao com recuo de 0.5rem, raio 14px e fio
interno no celular, 55x90 na mesa sangrada no desktop; `.pouso` com 2 sombras (repouso/levantada, via
--alt = sin(f*pi)); cartao levanta (-8px, scale .965) ao virar; luz no lado que recua + faixa de
reflexo presa ao scroll; pouso de 700ms ao carregar (espera fontes, cancela se ja rolou); palco 330svh
com margin-bottom -100svh: virada nos 35% (VIRADA), verso parado 50svh, `.capa` (z-index 2, topo
arredondado) cobre o cartao; odometro parte em p>0.19 (verso >90 graus), numeros 10.055/10/6, `.tira{width:0}`
corrige largura das colunas; verso: frase por clip-path -> numeros rodam em musgo e assentam em papel ->
"Conferido" por ultimo; dica surge a 1,2s e a seta acena 2x; destaque .35->1 por useEntra; rubrica em
Mrs Saint Delafield (subset de 9 glifos via Google Fonts `text=`); botao 80/240ms; escala tipografica
unificada (h2 maior que destaque; listas em Gloock); silhueta provisoria REMOVIDA (foto: ''); botao
alinhado a esquerda, mesma peca nas duas pontas. Descartado com motivo no JSON (mascara por palavra,
fade-in em tudo, botao magnetico, barra fixa, hora local, etc.).
**Armadilha:** gradiente no `body` propagado para o canvas deixa faixas pretas ao rolar no painel ->
`html{background: var(--mesa)}` solido + gradiente so no body. Detector: 2 cores literais (#e3e3dd,
rgba(0,0,0,.28)) intencionais, documentadas no DESIGN.md.

**Veredito rodada 2 (03/10 ~18h50):** revisor "fix" so por 2 itens DELE (foto em /public/foto.jpg + frente.foto; numero real do WhatsApp em dados.ts:5); as 5 correcoes minhas (placa de sombra desfocada no lugar da caixa oca, numeros maiores no verso, sombra de contato no desktop, grao fino no verde, dica espera o pouso) resolvidas; sem regressao. Verde medido +14 R acima do token nas capturas JPEG do painel: artefato de captura, nao do CSS. DESIGN.md e design.json patchados com --sombra, --grao-escuro, numeral maior. Repo em dia.

**Rodada 3 — "ousada" (03/10, ~19h-20h).** Ele: "essa e sua v final? Eu vi voce abrindo um monte de
site com o ux top" -> escolheu "rodada ousada ja; so a foto que eu te mando depois". Workflow de 6
agentes (3 propostas: retrato como cartao / na mao / cartaz; 2 juizes; sintese) -> plano de 14 itens em
`.impeccable/rodada-ousada-resultado.json`. Vencedora "O retrato e o cartao". Implementado: retrato
3:4 em tinta P&B (grayscale+contrast .9+brightness 1.05, grao por cima, NUNCA duotone/verde) ocupando
50% da frente (64% desktop), revelado por clip-path ao carregar; bloco de texto no pe pinta um veu de
papel (gradiente ate papel em 6.5rem) e o nome nasce dele em cartaz (clamp(3.25rem,17vw,4.75rem), 2
linhas via `nomeLinhas`); 3 knobs so em .frente: --retrato-alt/--veu/--foco (valores da foto real em
comentario); espessura: faces translateZ(2px) + 2 `.borda` de 4px a +-90 graus; inclinacao "na mao":
`inclina.ts` (MORTA 1 grau, SATURA 14, tanh, base deriva em 3s nos 2 eixos, 4 testes) + rAF unico:
DeviceOrientation so no Android (iOS exige requestPermission = dialogo do sistema, fora por decisao),
ponteiro no desktop (tanh do offset), +-5/6 graus celular, 4/5 desktop, tau 80ms, desliga nos 5%
iniciais do scroll, reset em visibilitychange; pseudos consomem --ix/--iy/--inc/--brilho (reflexo e
placa de sombra escorregam para o lado oposto); placa de sombra estreita 85% a 90 graus; odometro
min(calc((100vw - 4rem)/3.6), 6rem) (10.055 na largura do verso); @media (max-height:700px).
Retrato PROVISORIO = foto de banco (Pexels 614810, outra pessoa) em public/foto.jpg, FORA do git
(.gitignore) — nunca publicar como dele. Medido no painel: ponteiro inclina (rotateX 2.74, rotateY 3.58)
e volta a 0; sensor nao testavel aqui (painel e WebKit com requestPermission). Armadilha:
`Math.tanh(-0)` devolve -0 e `assert.equal(-0, 0)` do node:assert/strict falha -> `|| 0`.

**Veredito rodada 3 (03/10 ~19h25):** revisor: "le como cartao editorial de homem de negocios, nao santinho nem demo". 2 correcoes minhas resolvidas (laco do sensor para quando a inclinacao desliga: `peso > 0 &&`; --foco desktop 50% 55%). Pendente SO dele: numero do WhatsApp (dados.ts:5) e foto real (public/foto.jpg + knobs). Disclosure: iPhone nao inclina (decisao: evitar dialogo de permissao). DESIGN.md/design.json da rodada 3 escritos pelo documentador. Repo em dia.

**03/10 ~19h40: WhatsApp dele = +55 12 99747-5626** (dado por ele; no botao e no .vcf). Falta so foto real e rubrica.
