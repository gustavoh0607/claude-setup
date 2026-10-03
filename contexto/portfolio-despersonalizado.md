---
name: portfolio-despersonalizado
description: Metodo e estado do portfolio tecnico: repos gustavoh0607/case-*, reconstrucao despersonalizada por script, avaliacao juridica propria
metadata:
  type: project
---

Ordem dele em 20/09/2026: montar portfolio com os projetos feitos para politicos,
reestruturados para nao comprometer juridicamente, com avaliacao juridica minha
durante o processo. Fazer o do `site-campanha` (Dr. Elton) primeiro, mostrar
preview, e so depois fazer todos de uma vez.

**Isso REVOGA a linha do CLAUDE.md que dizia "`*-portfolio`: nao criar repo nem
dar push".** Aquela regra veio de `selaria-santos`/`tenis-reservas`, fora do
ecossistema. Portfolio agora e trabalho pedido.

## Estado em 27/09/2026: CINCO cases + hub, todos privados

| repo (conta `gustavoh0607`) | origem | prova |
|---|---|---|
| `case-site-campanha` | `site-campanha` | 183 subs, 43 placeholders |
| `case-site-professor` (ex `case-site-tozi`) | `site-tozi` | 202 subs, marca vetorizada em `<symbol>` |
| `case-site-vereadora` (ex `case-site-dulcerita`) | `site-dulcerita` | 139 subs, marca em `<svg>` inline |
| `case-lp-astro` | `material-4412` | `astro build` passando, 62 binarios |
| `case-colinha-voto` | `colinha-digital` | **89/89 testes**, base e 2.570 retratos gerados |
| `portfolio-cases` | — | indice + a pipeline compartilhada |

Clones em `~/Projetos/portfolio/<slug>/`; a pipeline mora em
`~/Projetos/portfolio/_pipeline/` e e copiada por `bash _pipeline/novo-case.sh`.

**Ainda NAO feitos** (triagem pronta): `evento-fotos` e `evento-presentes`
(pequenos, so um endpoint de Apps Script), `cartao-apoiador`, `oficio-gabinete`
(39 e-mails reais, inclusive de terceiros), `sistema-rotas` e `saas-jornada`
(dado real de eleitor: precisam de fixture de banco, e outro tipo de trabalho).

## Onde mora

- Clones: `~/Projetos/portfolio/case-<projeto>/`
- Repos: conta pessoal **`gustavoh0607`** (nao a org `dreltonai`), nome `case-<projeto>`
- Primeiro feito: `gustavoh0607/case-site-campanha` — **privado**, 692 KB, 35 arquivos
  (o original tem 7,8 GB e 2.947 arquivos). Falta decisao dele para virar publico.

## O metodo (vale para os proximos)

Nao e copiar e apagar: e **reconstrucao por script**, em `scripts/`, tudo
re-executavel por `ORIGEM=<clone> bash scripts/build.sh`:

1. `despersonalizar.py` — engine generica; o mapa com os identificadores REAIS
   fica em `scripts/mapa-real.py`, **gitignorado**. Termina numa varredura que
   falha se sobrar termo real.
2. `preparar-demo.py` — tira os `@font-face` de fonte comercial, poe noindex e a
   barra fixa de DEMONSTRACAO.
3. `gerar-placeholders.py` — SVG gerado no lugar de toda foto e um mp4 de 13 KB
   no lugar dos videos; reaponta o HTML e falha se sobrar binario do acervo.
4. `varrer-segredos.sh` — varre so o que o `git` publicaria (`git ls-files -co
   --exclude-standard`), com checagem **estrutural** de CNPJ e telefone.

## Arte dos placeholders (28/09/2026) — "ficou feio, conserte"

Ele reclamou que o gradiente chapado com "demonstracao 02" escrito em cima
desmontou os sites. Resposta: `_pipeline/arte.py` (PIL, ja instalada no Mac;
numpy esta quebrado mas PIL nao precisa dele) desenha por tipo — mesh de
manchas desfocadas + grao + vinheta; retrato = silhueta de busto com luz de
contorno; poster = anel de play; capa = moldura; wordmark em **Avenir Next
Heavy** do sistema (`/System/Library/Fonts/Avenir Next.ttc`, index 8 —
rasterizar texto nao redistribui a fonte); video = `ffmpeg gradients` animado.
Paleta vem de `PALETA_ARTE` no `projeto.py` de cada case, tirada dos tokens do
CSS do site. Sem texto de demonstracao na imagem. Tipo por nome de arquivo
(`arte.tipo_por_nome`) com override `TIPOS_ARTE` no projeto.py.

**Regra nova, por construcao:** toda midia gerada nasce `<tipo>-<nn>.<ext>`
(`poster-07.webp`). Os posters do Elton saiam como `casa-dona-elza.webp` —
primeiro nome de moradora real no caminho. Varredura falha se sobrar nome nao
neutro. Marca mantem o nome (projeto.py declara cor/fundo por ele).

Armadilhas desta leva: `-vf` do ffmpeg antes da 2a entrada = erro 234; wrapper
`<svg><use>` de simbolo ja neutralizado nao pode ser trocado de novo; **os sites
de origem mudam entre sessoes** (privacidade do Tozi ganhou o nome civil em
caixa alta; Elton ganhou sameAs da Wikipedia) — o build re-roda o mapa e pega;
sigla em caixa alta na PROIBIDOS casa case-sensitive ("ALESP" acusava
"totalEspia"); iframe da vitrine precisa de cache-bust (`?t=Date.now()`).

**Repos renomeados 28/09:** nome de cliente tambem nao vai no nome do repo —
`case-site-tozi` -> `case-site-professor`, `case-site-dulcerita` ->
`case-site-vereadora` (gh repo rename + mv local). Vitrine local:
`~/Projetos/portfolio/vitrine.html` servida na 8090 (um servidor so; o preview
tem teto de 5) + LP Astro na 8096.

## As SETE armadilhas medidas (nao repetir)

1. **Marca pode nao ser texto** — tres variantes, nenhuma visivel para varredura:
   `<symbol>` com `<path>` (tozi), `<svg>` inline solto (dulcerita) e arquivo
   `.svg` (material). **Abrir a pagina faz parte da verificacao.**
2. **Entidade HTML parte o termo** — `São&nbsp;Paulo` passou por tudo. Todo
   espaco de padrao passa a casar `&nbsp;`/`&#160;`/`&#xa0;`.
3. **Nome de arquivo carrega identidade** — `elton-hero.webp`,
   `monica-porto.webp`. O gerador chegou a usar o nome do arquivo como rotulo
   da imagem.
4. **Casar por ESTRUTURA, nao por valor** — CNPJ de tres campanhas na pagina de
   privacidade; a regra conhecia um.
5. **Ordem das regras cria vazamento novo** — `drelton`->`marcosvieira` fez
   `dreltonjr` virar `marcosvieirajr` e o padrao seguinte nao casou.
6. **Link pode ser credencial** — convite de grupo de WhatsApp em `site.ts`.
   Entrou no `varrer-segredos.sh`.
7. **Se o repo tem teste, RODAR muda o resultado** — na colinha a suite acusou
   seis defeitos da propria despersonalizacao (slug que deixou de ser
   identificador JS, slug com maiuscula na rota, CNPJ sem DV valido, regra de
   dominio colapsando tres subdominios, numero travado fora do dataset, busca
   por substring vazia).

## O que custou rodada (nao repetir)

- **Varredura por valor especifico nao basta.** A pagina de privacidade tinha os
  CNPJs de *outras duas* campanhas; a regra so conhecia o da principal. Casar por
  ESTRUTURA (`\d{2}\.\d{3}\.\d{3}/\d{4}-\d{2}`).
- **Ordem das regras cria vazamento novo.** `drelton` -> `marcosvieira` rodou
  antes e transformou `dreltonjr` em `marcosvieirajr`; a regra do Facebook
  esperava o handle exato e deixou o link passar. Casar handle por `[A-Za-z0-9._-]+`.
- **Persona MASCULINA.** A copy inteira esta no masculino ("medico", "deputado",
  "o senhor"). Persona feminina obrigaria a reescrever concordancia em dezenas de
  frases. Persona: **Dr. Boa Sorte** (nome dado por ele em 20/09/2026), cidade **Nova Aurora**, estado **Santa
  Clara**, partido **Partido Exemplo**, numero **0000** (nao atribuivel a partido
  real), dominio `drboasorte.example`.
- **Detalhe de familia e verificavel:** o conjuge estava nominado no texto
  ("casado com a Dra. Regina, pai de tres filhos"). Grep de nome proprio nao pega.
- **Cor de placeholder se escolhe pelo FUNDO, nao por gosto.** A mesma funcao
  gerava todo wordmark em `#f2f4f8`; o cabecalho usa `--bg #F5F5F5` -> **1,01:1**,
  invisivel. Ele viu antes de mim. `scripts/verificar-contraste.py` mede cada
  marca contra o fundo real e falha abaixo de 4.5:1 — rodado contra a versao
  com o defeito da RUIM e sai 1. Esta no `build.sh`.
- `mapfile` nao existe no bash 3.2 do macOS.

## Avaliacao juridica

`docs/AVALIACAO-JURIDICA.md` no repo: 9 riscos (imagem de terceiro, LGPD com dado
de saude nos depoimentos, base do TSE, propaganda eleitoral, identidade visual,
titularidade do codigo, segredos, fonte comercial, terceiros citados). 8
resolvidos no material.

**O 9o fica em aberto e e o unico que eu nao resolvo sozinho: nao ha autorizacao
escrita do cliente para uso em portfolio.** Recomendacao registrada: pedir uma
linha por escrito. Ver [[projeto-site-campanha]].
