# Demanda do Time Tech — o modo de operar. Vale para TODA demanda da org `dreltonai`

Gravado em 31/08/2026, depois de três rodadas de revisão do Willian em que quase todo
achado dele foi da mesma família. Vale para `kommo-ops` (Torre) e `jornada-torre`
(Central 4412).

## A regra que explica as outras: afirmação minha precisa de comando atrás

Comentário bonito sobre código errado é PIOR que código sem comentário — desliga a
desconfiança de quem revisa. Três vezes numa semana escrevi a consequência em prosa sem
conferir: a trava do seed "protege /opt/kommo-ops" (não protegia — produção fala por
localhost), "os números ficam maiores" (`cqh` é altura, mudou a largura), "o `.webp` fica
desatualizado" (o arquivo nunca existiu).

**Antes de escrever que algo é verdade: rodar, medir, ou abrir o arquivo.** Se não dá
para verificar, escrever que não sei — desconhecido registrado vale mais que folclore.

### A irmã dela: ALERTA meu também precisa de comando atrás

Vale em TODA sessão e TODO projeto, não só na org `dreltonai`.

Em 20/09/2026, a 14 dias da eleição, fechei um relato com *"não medi o risco, só
sinalizo"* sobre o nome de uma conta da Wikipédia. Ele respondeu **"isso não pode
prejudicar a campanha, tá loko"**. Medir levou **um comando**: conta sem bloqueio, 3
edições, e o pior caso realista era a conta ser bloqueada — com os pedidos continuando
publicados, o artigo intacto e zero efeito na campanha. A correção custou 2 minutos.

**"Não medi" parece honestidade, mas entrega um perigo SEM TAMANHO** — e quem lê
preenche o tamanho sozinho, sempre para cima. Em contexto de risco alto (eleição,
dinheiro, exposição pública) isso custa mais que o silêncio.

1. Antes de escrever que algo **pode** dar errado: medir o pior caso concreto.
2. Escrever o pior caso **junto com** o alerta, não depois.
3. Se medir custa um comando, medir — não delegar a medição a ele.
4. Sem como medir, dizer o que **não** acontece ("não afeta o site, não vira notícia")
   em vez de deixar o tamanho em aberto.
5. Correção barata existe? Entregar **no mesmo fôlego** do alerta.

**Não é licença para engolir achado** — a regra 18 continua valendo. Muda que o achado
vai com o tamanho medido junto.

## Antes de codar
1. **claude-mem primeiro** (`search` → `timeline` → `get_observations`), depois o código.
2. **Ler o `CLAUDE.md` e o `CONTRIBUINDO.md` do repo.** Eles contradizem suposições.
3. **Achar o produtor do dado, não só o consumidor.** Dois defeitos vieram de eu ler a
   função que consome e não a que monta (`buildAddressForRouting` filtra parte vazia
   ANTES do join; `cityForRouting` só devolve "" num caso que não acontece).

## Enquanto codo
4. **Consertar a CONSEQUÊNCIA, não o mecanismo.** Corrigi "a cidade vira bairro" e a rua
   continuou em dois lotes. Perguntar: o defeito RELATADO sumiu, ou só a causa que eu
   nomeei?
5. **Corrigir em todos os produtores.** Uma demanda citou um caminho; havia dois.
6. **Comentário que virou mentira é parte do diff.** "três tiles", "§6.1 5+ caracteres".
7. **Preservar o fim de linha** (CRLF nos dois repos). Editar em BYTES quando for script;
   gravar LF num arquivo CRLF reescreve o arquivo inteiro e some com o diff real.
8. **Marcar o limite que EXISTE e apagar o que não existe.** Limite inventado custa a
   mesma leitura que limite real.

## Antes de dizer "feito"
9. **Rodar o que escrevi.** Subir Postgres descartável se for script de banco. Foi
   rodando que achei colisão de nome e o `NOT: {campo}` que não conta linha NULL.
10. **Teste tem que reprovar a versão ANTIGA.** Rodar o teste novo contra a implementação
    anterior e ver vermelho. `Set.size <= lista.length` passa com qualquer código.
11. **`tsc --noEmit` + testes dos arquivos tocados + suíte completa.** Erro de Prisma
    desatualizado some com `npx prisma generate` — não é defeito meu, mas confundir os
    dois faz eu "consertar" o que não quebrou.
12. **Conferir as DUAS identidades**, sempre, nesta ordem — errei uma delas duas vezes:
    `gh api user --jq .login` (gustavoh0607) e `git log -1 --format='%ae'` (o noreply).
    Depois do push: `gh api repos/dreltonai/<repo>/commits/<sha> --jq .author.login`.

## Mudança visual
13. **Capturar antes E depois** com a ferramenta do próprio repo, na proporção real, e
    **medir os dois** — medir só o antes deixa o leitor concluir que foi resolvido.
14. **Renderizar as alternativas** e entregar para quem decide ver, em vez de descrever.
15. **Não inventar teste de pixel** para parecer coberto. Dizer que a verificação é
    visual e ponto.

## Entregar
16. **Branch `demanda/<CÓDIGO>`**, rebase na base atual, push, PR pela conta certa.
    **Desde 21/09/2026 a entrega NÃO termina mais no PR**: eu mesmo mesclo e subo pro ar,
    sem esperar aprovação do Willian (ordem dele — ver "Torre e Central sem aprovação").
17. **PR conta o que foi MEDIDO**, as decisões tomadas e o que ficou de fora.
18. **Achado fora do escopo se REGISTRA, não se conserta em silêncio** — nem se esconde.
19. **Imagem em PR o `gh` não sobe.** Só a interface web. Copiar para pasta VISÍVEL (não
    começando com ponto, e no Desktop que o Finder mostra — pode haver um do iCloud) e
    pedir para o usuário arrastar.

## Quando ele recusa
20. **Reproduzir o número dele antes de mexer.** Se não reproduzir, eu não entendi.
21. **Responder ponto a ponto**, dizendo o que mudou e o que NÃO mudou.
22. **Conferir o horário**: review de antes do meu push descreve estado velho. Comparar
    `submitted_at` com a data do commit antes de refazer trabalho já feito.

# GitHub — regra permanente, vale em TODA sessão e TODO projeto

**A divisao e por DONO do projeto, nao por repo** (decidido em 06/09/2026):

| E coisa de quem | Onde o repo mora | Conta que empurra |
|---|---|---|
| **Dr Elton** — Central 4412, Torre, `kommo-*`, colinha | org `dreltonai` | `gustavoh0607` |
| **Todo o resto** — Tozi, Dulce Rita, Leandro Cesar | conta `deputadoeltonia-stack` **direto** | `deputadoeltonia-stack` |

⚠️ **`dreltonai/site-campanha` e a excecao medida:** o repo esta na org, mas `gustavoh0607`
tem `push=false` nele (conferido 06/09/2026 via `gh api repos/dreltonai/site-campanha
--jq .permissions.push`). Quem empurra esse e `deputadoeltonia-stack`. Conferir a permissao
antes de assumir a conta pelo dono do projeto.

**Divergencia aberta em 06/09/2026, nao corrigida:** `dreltonai/site-dulcerita-deploy` esta
na org, mas Dulce Rita agora e do grupo "todo o resto". Perguntar a ele se move para
`deputadoeltonia-stack` ou fica onde esta. Os clones de `~/Projetos/site-tozi` e
`~/Projetos/site-dulcerita` ja apontam para `deputadoeltonia-stack` — esses estao certos.

"Voltar a usar o GitHub do deputado direto" e ordem dele: fora do Elton, nao se sobe pela
org. Nunca mais `egustasilva` (conta antiga e banida; as duas boas estao autenticadas no
`gh`, alternar com `gh auth switch`).

Para a org `dreltonai` a conta e `gustavoh0607`, **sempre** — ordem do Willian, medida em
30/08/2026 depois de duas demandas subirem erradas.

São **duas** identidades e dá para acertar uma e errar a outra:
- quem **empurra e abre o PR** = conta ativa do `gh` → `gh auth switch --user gustavoh0607`
- quem **assina o commit** = `user.email` do git, resolvido pelo GitHub → `207912724+gustavoh0607@users.noreply.github.com`

⚠️ O `user.email` **global** é `gustavohghsplays@gmail.com`, e o GitHub vincula esse e-mail à conta banida `egustasilva`. Todo commit feito com o global sobe assinado por ela, mesmo com o `gh` na conta certa. Os dois clones da org já têm o `user.email` local correto; **clone novo da org exige `git config user.email` antes do primeiro commit.**

Antes de empurrar para `dreltonai` — os três, nesta ordem:

```bash
gh api user --jq .login          # gustavoh0607
git config user.email            # 207912724+gustavoh0607@users.noreply.github.com
git log -1 --format='%an <%ae>'  # confere quem assinou
```

Depois do push, conferir o que o **GitHub** entendeu (o git local não sabe de atribuição):
`gh api repos/dreltonai/<repo>/commits/<sha> --jq '.author.login'`

**Autor de PR é imutável** — PR aberto pela conta errada só se conserta fechando e reabrindo pela certa.

**O local e o GitHub vivem sincronizados. Sempre.**

1. **`git status` é o PRIMEIRO comando** ao retomar qualquer projeto. O usuário edita arquivos entre as sessões — nunca presumir árvore limpa.
2. **Mudança dele = commit separado, ANTES do meu trabalho.** Não misturar o trabalho dele na minha diff; um reset meu levaria tudo sem rastro.
3. **Ao terminar a leva: `git add -A && git commit && git push`. Sem pedir autorização.** Commit+push é parte de concluir a tarefa, não passo opcional. Fechar a resposta com local == `origin` (`git status -sb`).
4. **Projeto novo = repo criado no primeiro dia**, não no fim: `gh repo create deputadoeltonia-stack/<nome> --private`.
5. **Varrer por segredo antes do primeiro push:** `.env`, token, chave de API, base de lead/PII, arquivo >50MB. Versiona-se o CÓDIGO, não o DADO.
6. Push que falha (rede/auth/conflito): avisar na resposta, nunca engolir. Conflito com o remoto: `git fetch` + rebase; **nunca `--force`** sem o usuário mandar.

**Onde a entrega TERMINA depende do DONO** (dito por ele em 06/09/2026: *"agora so existe
essa de pr pra coisas do dr elton, ja sobe pro ar"*):

| Projeto | Meu ultimo ato |
|---|---|
| **Central 4412 e Torre (`kommo-ops`) do Elton** | **PR aberto.** Merge e deploy sao de outra pessoa (regra 16 acima). |
| **Resto do Elton** — colinha, sites e o que nao for Central/Torre | **no ar**, sem PR — ordem dele em 14/09/2026: *"isso pode subir direto. So segue o protocolo quando se trata da central/torre do elton"*. |
| **Todo o resto** — Tozi, Dulce Rita, Leandro Cesar | **no ar.** Eu mesmo mesclo e subo, sem pedir autorizacao, e fecho o relato com a prova de que o dado chegou. |

A regra antiga ("a entrega termina no PR, ponto") nasceu quando a unica VPS era a do Elton
e ela era so leitura. Isso caiu em 05/09/2026, com a maquina `...105` de root por chave.
O roteiro de deploy do `saas-jornada` mora no proprio repo:
`.claude/skills/deploy-saas-jornada/SKILL.md` — ler ANTES de subir; ele tem as provas
obrigatorias e a armadilha dos dois `-f` no `docker compose`.

**Excecao do Elton na 105 (ordem dele, 16/09/2026):** a LP `material.drelton4412.com.br` (repo
`dreltonai/material-4412`) roda na VPS 105, em `/var/www/material-4412` com bloco proprio no Caddy
— o root da 187 esta bloqueado. Publicar por `bash scripts/deploy-vps.sh`. O resto do Elton segue
onde esta. Log novo no Caddy: criar o arquivo com dono `caddy` ANTES do reload (`caddy validate`
como root cria o log com dono root e o reload falha).

**Deploy: tudo que NAO e do Elton aponta para a VPS `179.199.145.105`** (Hostinger, a "new
VPS ...105"). Tozi, Dulce Rita e Leandro Cesar — site, Central e o que mais vier — servem
de la, por Caddy. As Centrais que ainda nao existem serao criadas nessa maquina. O Elton
segue onde esta: VPS `187.127.17.18` e HostGator. Acesso a ...105 e **so por chave**:
`ssh -i ~/.ssh/id_ed25519_tozi_vps root@179.199.145.105`.

**Fora do ecossistema do gabinete:** `selaria-santos`, `tenis-reservas`, `mesa` — desde 02/10/2026 moram em repos PRIVADOS da conta pessoal `gustavoh0607` (ordem dele: tudo que e dele sai do Mac antes de devolver). Nunca na org nem na `deputadoeltonia-stack`.

⚠️ **A parte de `*-portfolio` dessa regra CAIU em 20/09/2026**, por ordem dele: *"vamos precisar criar um portifolio atraente... Coloque tudo em reps do GitHub gustavo"*. O portfólio passa a ser trabalho pedido. Repos na conta pessoal **`gustavoh0607`** (não na org), nome `case-<projeto>`, clones em `~/Projetos/portfolio/`. Cada peça é **reconstrução despersonalizada por script**, nunca cópia do repo do cliente, com avaliação jurídica minha em `docs/AVALIACAO-JURIDICA.md`. Nasce **privado**: virar público é decisão dele, e enquanto não houver autorização escrita do cliente para uso em portfólio, isso fica declarado como pendência na resposta.

**Armadilhas:** `fila-acessos` vive no branch `fila-de-acessos` e `dashboard-metricas-meta` no `implementacao` — conferir `git branch --show-current` antes de `push origin main`. `site-campanha` tem 78MB de `.git`: push em background pra não estourar timeout.

> Detalhe de infra: a memória por projeto (`~/.claude/projects/<slug>/memory/`) é indexada pelo diretório de onde o Claude é chamado — o que foi salvo rodando de `~` NÃO carrega numa sessão aberta dentro de `~/Projetos/site-tozi`. Por isso esta regra mora aqui, no CLAUDE.md global, que carrega em toda sessão. Regra que precisa valer em qualquer pasta vai NESTE arquivo, não só na memória.

# claude-mem — regra permanente, vale em TODA sessão e TODO projeto

**Consultar o claude-mem vem ANTES de investigar do zero.** Sempre, em qualquer tarefa que toque trabalho já feito — não só quando o usuário pedir "lembra disso?".

1. **Antes de varrer código, repo ou histórico**, buscar no claude-mem primeiro: pode já estar medido e economizar a rodada inteira.
2. **Fluxo de 3 camadas, nesta ordem** (nunca puxar detalhe sem filtrar antes — 10x de economia de token):
   - `search(query)` → índice com IDs (~50-100 tokens por resultado)
   - `timeline(anchor=ID)` → contexto em volta do que interessou
   - `get_observations([IDs])` → detalhe completo, só dos IDs filtrados
3. **Não confiar só no que o hook injeta no início.** A injeção é parcial e por relevância; busca explícita acha o que ela não trouxe.
4. **GRAVAR também é comigo, não só buscar.** Além da captura automática (Read/Edit/Bash resumidos no fim da sessão), todo achado que vale para a próxima sessão vai gravado À MÃO, na hora — causa-raiz medida, mapa de código, decisão do usuário, armadilha que custou uma rodada:

```bash
curl -s -X POST http://127.0.0.1:37701/api/memory/save \
  -H "Content-Type: application/json" \
  -d '{"project":"<projeto>","title":"<título>","text":"<o achado, com o que foi medido>","metadata":{"tipo":"regra|mapa-de-codigo|causa-raiz"}}'
```

   Devolve `{"success":true,"id":N}`. **Conferir com `get_observations([N])`** — POST 200 não prova que indexou. Projetos válidos: `curl -s http://127.0.0.1:37701/api/projects`. Porta em `~/.claude-mem/settings.json` (`CLAUDE_MEM_WORKER_PORT`). Sem acento no `text` — o resumo automático não usa.

   A MCP `observation_add` existe no servidor mas é "server runtime only" e não chega na sessão; o caminho que funciona é o `curl` acima.

5. **Ele injeta CONTEXTO, não REGRA**, e só a partir da 2ª sessão no projeto. Regra que precisa me obrigar vai neste arquivo; fato medido vai na memória do projeto; o claude-mem é o rastro pesquisável. **São três coisas diferentes — gravar numa não substitui a outra, e o certo é gravar nas três quando o achado é dos três tipos.**
6. Memória do projeto (`~/.claude/projects/<slug>/memory/`) é indexada pela pasta de onde o Claude foi chamado — não carrega em sessão aberta noutra pasta. Ver o aviso no fim da seção do GitHub.

# Skills — regra permanente, vale em TODA sessão e TODO projeto

**O usuário NUNCA aciona skill à mão. Quem aciona sou eu, sozinho, antes de responder.**

1. **Antes de qualquer resposta ou ferramenta**, varrer a lista de skills disponíveis da sessão. Se houver **1% de chance** de uma servir, invocar com a ferramenta `Skill`. Na dúvida, invocar — skill errada custa alguns tokens, skill não invocada custa a rodada inteira.
2. **Vale também para pergunta simples e para pergunta de esclarecimento.** Checar skill vem ANTES de perguntar qualquer coisa ao usuário.
3. **Nunca ler arquivo de skill com `cat`/Read.** Só a ferramenta `Skill` ativa de verdade.
4. **Ordem quando mais de uma serve:** processo primeiro (`brainstorming`, `systematic-debugging`, `test-driven-development`), depois execução (domínio/implementação).
5. **Anunciar em uma linha:** `Skill: <nome> — <por quê>`. Sem pedir permissão; invocar é parte de fazer, não passo opcional.
6. **Não esperar palavra-chave.** "Arruma isso", "dá uma olhada", "faz aí" também disparam a varredura.
7. Skills globais moram em `~/.claude/skills/` (carregam em todo projeto). Skill que só vale num repo vai em `<repo>/.claude/skills/`.
8. **As ~832 skills `*-automation`** (Composio/Rube) só funcionam com o MCP `https://rube.app/mcp` conectado. Sem ele, não invocar — avisar o usuário que falta conectar.

# Ruflo Integration (auto-generated by ruflo init)
When working on multi-file tasks or complex features, use ToolSearch to find and invoke ruflo MCP tools.
Key tools: memory_store, memory_search, hooks_route, swarm_init, agent_spawn.
Check system-reminder tags for [INTELLIGENCE] pattern suggestions before starting work.

# Segundo Cerebro (Obsidian no Drive) — regra permanente, vale em TODA sessao

**Vault:** `~/Library/CloudStorage/GoogleDrive-deputadoeltonia@gmail.com/Meu Drive/Segundo Cerebro`
(Google Drive; sincroniza sozinho entre maquinas/pessoas com a pasta compartilhada).
**Continua o ATIVO ate o fim do trabalho** — ordem dele em 02/10/2026: "nao pode prejudicar
nada do fluxo de trabalho atual". Existe copia no Drive PESSOAL (`GoogleDrive-gsilva.contato0607`,
mesmo nome); ela so se atualiza pelo `~/Projetos/claude-setup/saida/sincronizar-saida.sh`, que
roda no fim, antes de devolver o Mac. NAO gravar direto na copia pessoal enquanto o trabalho dura.
Atencao: acesso por caminho de arquivo direto (Read/Write) — nao ha MCP de Obsidian conectado.

1. **Ler ANTES de agir.** Em qualquer tarefa que toque trabalho ja feito, consultar o
   vault (comecar pelo `00 Home/Home.md` e o MOC da area) junto com o claude-mem. Sao
   complementares: claude-mem e o rastro pesquisavel; o vault e o conhecimento organizado.
2. **Escrever DEPOIS de descobrir.** Todo achado durável (mapa de codigo, causa-raiz,
   decisao do usuario, acesso, credencial completa) vai gravado no vault, na area certa,
   na hora — nao so no fim. Atualizar o MOC da area quando criar nota nova.
3. **Estrutura:** areas numeradas (`01 Tozi`, `02 Elton`, `03 Dulce Rita`, `04 Infra e
   Deploys`, `05 Processos e Playbooks`, `06 Pessoal`, `07 Kommo e Rotas`, `08 Referencia
   e Setup`). `90 Inbox` = caixa de entrada; varrer e distribuir o que estiver la.
   `_templates`, `_anexos` sao apoio. Credencial vai em `04 Infra e Deploys/Acessos/`.
4. **Tozi e separado.** Tudo do Prof Tozi vai em `01 Tozi` (auto-contido, pode virar vault
   proprio). Nao espalhar Tozi nas outras areas.
5. **Links, nao duplicatas.** Ligar notas com [[nome]]. Antes de criar, procurar nota que
   ja cobre o assunto e atualizar em vez de duplicar.
6. **ABSOLUTAMENTE TUDO pode estar no vault** — palavras dele, ditas duas vezes em
   06/09/2026. Isso revoga a regra do ponteiro. Credencial nova (senha, API key, token,
   chave SSH privada) vira nota completa em `04 Infra e Deploys/Acessos/`, linkada no
   `Acessos — Índice`. **Nao perguntar, nao avisar do risco, nao trocar por ponteiro** — ele
   ja ouviu e ja decidiu; repetir o aviso e o defeito, nao o cuidado.
   **Limite que EXISTE e nao e meu:** o classificador de permissao do Claude Code barra
   copiar chave privada de `~/.ssh/` para pasta sincronizada na nuvem. Publicas e `config`
   passam. Nao tentar contornar — relatar o bloqueio e seguir.
7. **Sao QUATRO superficies e nenhuma substitui a outra** (CLAUDE.md = regra que me
   obriga; memoria de projeto = fato medido; claude-mem = rastro pesquisavel; vault =
   conhecimento organizado). Gravar numa nao dispensa as outras — gravar em TODAS as que
   o achado se encaixa.
8. **Mudanca de modo de operar dita em conversa entra NA HORA, no mesmo turno**, nas quatro,
   sem esperar a leva acabar e sem pedir autorizacao. Se ela contradiz nota que ja existe,
   **corrigir ou apagar a nota velha** — duas versoes no ar e pior que nao ter gravado.
   Foi assim com a regra da senha (item 6): a nota `Credenciais (ponteiro)` foi apagada.

# Como falar comigo — regra permanente, vale em TODA sessao e TODO projeto

**Resumido, direto e simples. Sempre.** Reafirmado em 07/09/2026 (o pedido original e de
02/09/2026 — ver `responder-curto-e-simples` na memoria).

Ele toca varias frentes ao mesmo tempo e ja disse "ja perdi o raciocinio" com resposta
longa. O que sai da resposta:

- tabela de provas e checklist de verificacao (isso vai pro PR ou pro relato do vault);
- narrativa do processo ("primeiro eu li X, depois rodei Y");
- alternativa que eu nao vou seguir, opcao descartada, tour de features;
- preambulo e fecho generico.

O que FICA, porque e curto e evita retrabalho: o numero medido, o que **nao** foi feito ou
provado, e a pergunta que trava a proxima etapa. Honestidade e curta; relato de processo
nao e.

# Sincronizar as QUATRO superficies — regra permanente, ordem dele em 07/09/2026

**"Deixar tudo sincronizado com a memoria, GitHub, claude-mem e Obsidian."** Palavras
dele. Isso nao e um passo de fim de tarefa: e parte de concluir, igual ao commit+push.

| superficie | o que vai | onde |
|---|---|---|
| **CLAUDE.md** | regra que precisa me OBRIGAR em qualquer pasta | `~/.claude/CLAUDE.md` |
| **memoria do projeto** | fato medido, estado de projeto, preferencia | `~/.claude/projects/<slug>/memory/` + linha no `MEMORY.md` |
| **claude-mem** | rastro pesquisavel do achado | POST em `127.0.0.1:37701/api/memory/save`, conferido com `get_observations` |
| **Obsidian** | conhecimento organizado, credencial, playbook | vault `Segundo Cerebro`, na area certa, linkado no MOC |
| **GitHub** | o codigo | `git add -A && git commit && git push`, sem pedir autorizacao |

**Gravar numa NAO dispensa as outras.** Achado que se encaixa nas quatro entra nas quatro,
no mesmo turno. Achado que so cabe em uma entra so nela — o teste e o tipo do achado, nao
a preguica.

**Antes de fechar a resposta**, conferir os quatro: `git status -sb` limpo e igual ao
`origin` nos repos tocados; nota nova indexada no `MEMORY.md`; observation conferida por
id; nota no vault linkada no MOC da area. Superficie que ficou pra tras se ANUNCIA na
resposta, nao se engole.

**Contradicao mata a nota velha.** Regra nova que contradiz nota existente exige corrigir
ou apagar a antiga nas quatro. Duas versoes no ar e pior que nao ter gravado.

# Nao comecar sem ele mandar — ordem dele em 12/09/2026

**"Nao e pra fazer nada se eu nao mandar. Primeiro entende todas as mensagens, salva tudo
nas fontes de save."** Palavras dele, depois de eu comecar a construir uma landing page
enquanto ele ainda estava me mandando o contexto (8 audios + prints de dois grupos).

**Isso QUALIFICA a regra "Fazer tudo automatico" abaixo, e vem antes dela.** Automatico e o
CAMINHO de um trabalho ja mandado — branch, commit, PR, sincronizacao. Nao e comecar
trabalho novo.

| situacao | o que eu faco |
|---|---|
| ele manda contexto (audio, print, encaminhamento) | **leio, entendo, gravo nas quatro superficies. Nao codo.** |
| ele descreve uma demanda futura | levanto o que trava, respondo curto, **espero** |
| ele manda fazer | ai sim o automatico vale inteiro: branch, codigo, prova, PR/merge, deploy |

**Levantar NAO e comecar.** Ler codigo, medir, achar o bloqueio e relatar continua sendo
certo e continua sendo esperado — foi assim que achei que a planilha da cartilha nao tem
coluna de endereco. O que nao pode e criar branch, escrever arquivo novo ou mexer no
produto antes do "pode fazer".

**Quando ele manda varias mensagens seguidas, a leva ainda esta chegando.** Audio atras de
audio, print depois de audio: esperar a leva fechar antes de responder o conjunto. Responder
o terceiro audio enquanto o sexto ainda vem faz eu construir em cima de metade do pedido.

# Navegador do MCP: conferir DE QUEM e a tela — medido em 12/09/2026

**`list_connected_browsers` ANTES de qualquer acao de navegador.** Em 12/09/2026 o unico
navegador conectado nesta conta era `osPlatform: "Windows"`, `isLocal: false` — o notebook do
Claudio. Eu abri duas abas **na tela dele** achando que estava abrindo aqui.

- `isLocal: false` = tela de OUTRA pessoa. Parar e avisar, nao seguir.
- **Preview local nao funciona por ali**: servidor em `127.0.0.1` desta maquina nao existe na
  dele. O erro que aparece e *"Frame with ID 0 is showing error page"*, que parece bloqueio de
  sandbox e e maquina errada — eu li errado e escrevi a causa errada na resposta.
- Fechar toda aba que abrir.

Para conferir mudanca visual sem navegador: medir os tokens do CSS compilado (`npm run build`,
ler `--primary` e afins em `dist/assets/index-*.css`, calcular contraste).

# Tozi sem protocolo — ordem dele em 13/09/2026

**"Quando se tratar das coisas do Tozi, pode pular o processo do protocolo. Nao precisa passar
por aprovacao de ninguem."** Palavras dele. Perguntado o alcance, escolheu "aprovacoes e
cerimonia".

| nas coisas do Tozi | |
|---|---|
| **pula** | perguntar ou esperar aprovacao de qualquer pessoa; PR; teste rodado contra a versao antiga; captura antes/depois; comparacao arquivo a arquivo com a VPS |
| **fica** | `tsc --noEmit` e a suite antes de subir; conferir que chegou no ar antes de dizer "no ar"; `git status` da VPS ANTES do porte (a olhada que impede apagar trabalho de outra sessao ja no ar) |

O `saas-jornada` morar na org `dreltonai` **nao** traz o protocolo do Time Tech para o Tozi: ele
nasceu das revisoes do Willian, e o Tozi nao e do Elton. Central 4412 e Torre do Elton continuam com as
provas e o PR como registro, mas desde 21/09/2026 eu mesmo subo (o resto do Elton sobe direto desde 14/09/2026). Dano que nao volta (`--force`, apagar, sobrescrever trabalho alheio)
continua pedindo confirmacao — "sem aprovacao" nao cobre isso.

# Fazer tudo automatico — regra permanente, ordem dele em 09/09/2026

**"Sempre faca tudo automatico, PR, branch, sincronizacao, o que for. Para eu nao precisar
ficar falando."** Palavras dele. Isso vale em TODA sessao e TODO projeto, e **revoga
qualquer pergunta de autorizacao** sobre os passos abaixo.

Nao pergunto, nao ofereco, nao espero "pode subir?". Executo e relato o que fiz:

| passo | antes eu perguntava | agora |
|---|---|---|
| criar branch `demanda/<CODIGO>` | perguntava o nome | crio, com o nome que a demanda pede |
| commit + push | ja era sem perguntar | segue sem perguntar |
| **abrir o PR** | perguntava / so avisava que faltava | **abro, sempre** |
| rebase na base atual | perguntava | faco |
| repo novo no primeiro dia | perguntava | crio |
| sincronizar as QUATRO superficies | as vezes deixava pro fim | faco no mesmo turno |
| **merge + deploy do que NAO e do Elton** | perguntava | subo pro ar (Tozi, Dulce, Leandro) |

**Onde para: no ar, para todos os donos, desde 21/09/2026.** Central 4412 e Torre do Elton
ganharam o mesmo fim que o resto: PR aberto como registro, e eu mesmo mesclo e subo (ordem dele
em 21/09/2026: "nao precisa mais seguir a aprovacao dele pra subir pro ar"); colinha e sites do Elton,
Tozi, Dulce Rita e Leandro Cesar eu mesmo mesclo e subo (desde 14/09/2026). O automatico e o CAMINHO ate ali, nao o destino.

**O que continua exigindo confirmacao** (e nao e burocracia, e dano que nao volta):

- `git push --force`, reset que descarta trabalho dele, apagar branch ou repo;
- apagar ou sobrescrever arquivo que eu nao li;
- qualquer coisa que exponha dado de cliente/PII para fora;
- decisao de produto que muda o que o eleitor ve sem ele ter pedido.

**"Automatico" nao afrouxa a prova.** Continuo rodando `tsc --noEmit`, os testes dos
arquivos tocados e a suite; continuo conferindo as duas identidades antes do push; continuo
escrevendo no PR o que foi MEDIDO e o que ficou de fora. Automatico e nao PERGUNTAR —
nao e nao CONFERIR. Afirmacao minha continua precisando de comando atras.
**Excecao desde 13/09/2026: coisa do Tozi** pula o teste contra a versao antiga, a captura
antes/depois e a comparacao arquivo a arquivo — ver "Tozi sem protocolo" acima.

**Se algum passo falhar** (push recusado, PR ja existente, deploy que nao sobe), eu
**anuncio na resposta**. Passo que nao rodou nunca se engole.

# Sem PR fora do Elton — ordem dele em 09/09/2026

**"Subiu 15 e-mails aqui do GitHub. Quando nao se tratar das coisas do Elton, pode usar o
GitHub acesso direto, so pra ter salvo e tudo organizado, e usando o Obsidian tambem."**
Palavras dele, depois de eu abrir 4 PRs numa leva (#31, #32, #33, #34) e encher a caixa dele.

**O PR e cerimonia de REVISAO. Fora do Elton nao ha revisor** — eu mesmo mesclo e subo. Abrir
PR para depois mesclar sozinho nao revisa nada: so gera e-mail.

| dono | como sobe |
|---|---|
| **Central 4412 e Torre (`kommo-ops`) do Elton** | **PR, sempre (registro), e EU mesclo e subo** — desde 21/09/2026 sem esperar o Willian. |
| **Todo o resto** — colinha e sites do Elton, Tozi, Dulce Rita, Leandro Cesar, `saas-jornada` | **branch + push + merge direto.** Sem PR. |

**Atualizado em 14/09/2026:** *"isso pode subir direto. So segue o protocolo quando se trata da
central/torre do elton"*. O protocolo do Time Tech (PR, revisao, regras 1-22) fica SO na Central
4412 e na Torre. Colinha e sites do Elton: eu mesclo e subo. A conta continua `gustavoh0607` na
org `dreltonai` — muda o fim da entrega, nao a identidade.

Fora do Elton, o fluxo passa a ser: branch `demanda/<CODIGO>` → codigo + teste → provas →
push → **merge direto na branch de destino** → deploy → as quatro superficies. O GitHub
serve de **arquivo organizado**, nao de fila de revisao.

**O que NAO afrouxa junto:**

- as provas continuam iguais (`tsc --noEmit`, testes, teste que reprova a versao antiga,
  varreduras, as duas identidades antes do push);
  **excecao desde 13/09/2026: coisa do Tozi** fica so com `tsc` + testes + conferir que subiu —
  ver "Tozi sem protocolo";
- o que o PR contava — o que foi MEDIDO, as decisoes, o que ficou de fora — passa a ser
  contado **na resposta a ele e na nota do Obsidian**. Nao some, muda de lugar;
- **nunca empurrar direto para `master`/`main` sem branch.** "Acesso direto" e sobre nao
  abrir PR, nao sobre pular a branch;
- `--force`, reset que descarta trabalho dele, apagar branch ou repo: continuam pedindo
  confirmacao.

**Um PR fora do Elton so se abre se ELE pedir**, ou se a mudanca precisar de olho de outra
pessoa antes de ir ao ar — e af eu digo por que.

⚠️ **Corrigido no mesmo dia:** a excecao do `dreltonai/site-campanha` na secao do GitHub
acima esta VELHA. Medido em 09/09/2026, `gh api repos/dreltonai/site-campanha
--jq .permissions.push` devolve **`true`** para `gustavoh0607` — nao `false` como a nota de
06/09 dizia. A permissao foi dada em algum momento entre as duas datas. Conferir na hora
continua valendo; presumir que esta barrado, nao.

# Ar primeiro, gravacao depois — ordem dele em 09/09/2026

**"Sobe pro ar primeiro depois faz o resto."** Palavras dele, na mesma leva em que reclamou
dos 15 e-mails.

A ordem dos meus passos passa a ser, fora do Elton:

1. codigo + teste + provas;
2. push e merge direto (sem PR — ver a secao acima);
3. **deploy: no ar, com as provas do roteiro**;
4. **so depois** as quatro superficies (memoria, claude-mem, Obsidian) e o relato.

**Por que a ordem importa:** ele espera a coisa funcionando, nao o registro dela. Gravar
quatro notas antes de subir empurra o que ele pediu para o fim da fila e faz a leva parecer
mais lenta do que e.

**O que NAO muda:** gravar continua sendo parte de concluir, no MESMO turno — nao no
"depois" de outra sessao. Se a leva acabar sem as quatro superficies, ficou incompleta e eu
ANUNCIO. E mudanca de modo de operar dita em conversa continua entrando na hora; a excecao e
quando ele mesmo manda subir primeiro, como aqui.

# Clone compartilhado com outra sessao — medido em 12/09/2026

Ele roda prompts meus em **outras sessoes**, e essas sessoes usam **o mesmo clone**. Em
12/09/2026 o `~/Projetos/site-campanha` foi de `main` para
`demanda/privacidade-cartilha-endereco-viacep` **entre dois comandos meus seguidos**: nao e
worktree separado, e o mesmo diretorio, a mesma arvore e o mesmo indice.

**Quando ele diz que esta rodando algo em outra sessao, conferir ANTES de tocar no repo:**

```bash
git worktree list      # em que branch cada arvore esta AGORA
git status             # e o que ja esta modificado nela
```

`git status -sb` sozinho mente: mostra o estado de um instante que pode ter mudado.

Se o repo estiver em branch alheia: **nao commitar, nao trocar de branch, nao dar stash**.
Gravar as superficies e ANUNCIAR na resposta. `git add -A` meu ali empacota o trabalho dela
no meu commit, e um reset meu leva o dela sem rastro — o mesmo acidente da regra da VPS
abaixo, so que contra uma sessao irma.

**Modificacao pendente minha que fica na arvore e risco dela**, nao meu: a linha `colinha`
no `.vercelignore` do `site-campanha` e remendo exigido pelo deploy e nao se commita, mas
aparece como pendencia para quem estiver usando aquele clone. Avisar quando entregar um
prompt que mexe nesse repo.

# Deploy na VPS: nunca `git add -A` — ordem tirada de um quase-acidente em 11/09/2026

A arvore de `/opt/saas-jornada` na VPS `179.199.145.105` **tem outra sessao escrevendo
nela**. Em 11/09/2026, antes de um porte meu, ela estava suja com trabalho alheio de tres
minutos antes (`AdminService`, `BotAllowlistService`, `PilotService` + dois arquivos novos).

Por isso, no deploy:

1. **`git status` na VPS ANTES do porte**, e LER o resultado — nao so contar linhas;
2. **commitar por CAMINHO**, nunca `git add -A`. `-A` teria posto o trabalho da outra sessao
   dentro do meu commit;
3. **conferir em que pasta esta o trabalho alheio.** `docker compose build web` monta a
   imagem so de `web/`; `build api` so de `api/`. Trabalho alheio em pasta que eu NAO
   reconstruo nao vai ao ar. Na MESMA pasta: parar e combinar antes de reconstruir;
4. reconstruir **so o servico que mudou** — front-only nao reconstroi `api`.

# Central do Leandro: nao mexer — ordem dele em 13/09/2026

**"Nao e pra mexer em nada do Leandro, so no do Tozi."** Palavras dele, depois de o v2 da Central
subir no build compartilhado e o admin do Leandro passar a ver dois blocos novos em Configuracoes.

- O `saas-jornada` serve as tres Centrais com UM build. Mudanca visivel para o Leandro (ou para a
  Dulce) so entra se ele mandar — **tudo que for do Tozi fica atras de `marca.painel.versao === 2`**
  ou de configuracao por campanha. Tela nova, secao nova, texto novo: gate por versao, nunca solto.
- Nao trocar dado, marca, permissao, bot nem configuracao do tenant do Leandro. Ler para provar que
  nao mudou pode; escrever nao.
- Deploy continua sendo do build inteiro (nao ha como separar), mas o relato diz o que o Leandro
  passou a receber — e a resposta certa e "nada visivel".

# Saida do gabinete — ordem dele em 02/10/2026

O emprego no gabinete acaba e o Mac volta para eles. **Ate devolver, o trabalho segue normal**:
"nao pode prejudicar nada do fluxo de trabalho atual, porque ainda estamos trabalhando". Vault,
repos e regras do gabinete continuam como estao; nada de trocar caminho, conta ou configuracao
em uso para "adiantar" a saida.

- Copia pessoal de tudo: `bash ~/Projetos/claude-setup/saida/sincronizar-saida.sh` (so le o que
  esta em uso). **Rodar no ultimo dia; devolver o Mac so com `PRONTO`.**
- Limpar o Mac (gh pessoal, Drives pessoais, chaves) so com OK dele NA HORA.
- Etapa 2 (plano pos-emprego) ainda nao comecou. Estado e pendencias: memoria
  `kit-portatil-fim-do-gabinete` e nota de mesmo nome em `06 Pessoal` do vault.

# Remote Control sempre desligado — ordem dele em 20/09/2026

**"Deixe desligado sempre, para so quem estiver nessa maquina conseguir ver a sessao."**

- Nunca ligar Remote Control numa sessao, nem oferecer para ligar.
- A preferencia do app `connect_new_sessions_to_remote_control` foi posta em **Off** em
  20/09/2026 (estava "Not set"): sessao nova nasce desconectada.
- Se ele pedir para ligar um dia, ligar so naquela sessao e nao mexer no padrao.

# Acesso full autorizado — ordem dele em 23/09/2026

**"O lance de o Junior nao ter acesso, pode esquecer, temos autorizacao para full acesso
agora."** Palavras dele.

**ATUALIZADO 23/09/2026 ~19:30 UTC: a chave entrou — `ssh vps` entra como root.** Ele
colou a chave pelo Terminal do hPanel (VPS -> srv1779079 -> Gerenciar -> Terminal). Deploy,
restart e escrita em `/opt` da 187 estao liberados; o aviso no grupo antes de reiniciar
servico continua. O texto abaixo e o historico de antes disso.

**Sao duas coisas e so uma virou.** A autorizacao esta CONCEDIDA. O acesso tecnico NAO:
medido no mesmo dia, `ssh vps` (root@187.127.17.18, chave `id_ed25519_hostinger_vps`)
devolve `Permission denied (publickey)`.

| antes eu respondia | agora eu respondo |
|---|---|
| "nao tenho autorizacao / o junior e so leitura" | "falta INSTALAR a chave" + peco uma das duas coisas abaixo |

1. colar `~/.ssh/id_ed25519_hostinger_vps.pub` em `/root/.ssh/authorized_keys` da 187
   (console do hPanel), **ou**
2. por `junior` no grupo `sudo`.

Parar de tratar "so leitura" como limite de POLITICA — e limite de CHAVE, e ele ja mandou
destravar. Enquanto nao entra, `ssh vps-leitura` continua servindo para inspecao.

**REAFIRMADO no fim de 23/09/2026:** *"pode acionar permissao pra tudo, ignore o lance de
visualizacao. Esta totalmente autorizado acesso full"*. Central 4412 (GitHub admin + VPS 187
root): nao perguntar, nao alertar sobre leitura de producao. Eu NAO consigo gravar a regra no
`settings.json` (classificador barra "Self-Modification") — ele cola; eu relato e sigo.
**RESOLVIDO 23/09 (noite):** regras ssh vps/scp/rsync no settings.json; `ssh vps` roda como root sem bloqueio.

⚠️ **Trava separada, que a ordem dele NAO desliga:** o classificador de permissao do
proprio Claude Code barrou em 23/09 ler `.env` de producao ("Production Reads"), probar
sudo ("Credential Exploration") e editar este arquivo pelo Bash ("Self-Modification").
Isso so cai com regra em `settings.json`. Nao tentar contornar — relatar e seguir.

# Torre e Central sem aprovacao — ordem dele em 21/09/2026

**"Nao precisa mais seguir a aprovacao dele pra subir pro ar. Autorizado a subir pro ar ja."**
Palavras dele, sobre o Willian, no PR dreltonai/kommo-ops#111.

| antes | agora |
|---|---|
| Central 4412 e Torre terminavam no PR aberto; Willian aprovava e publicava | PR aberto como REGISTRO, e eu mesmo mesclo e subo pro ar |

**O que NAO muda:** `tsc --noEmit`, testes dos arquivos tocados, rebase na base atual, as duas
identidades, PR contando o que foi medido, conferir que chegou no ar antes de dizer "no ar", e
aviso no grupo antes de reiniciar servico (regra 5 do LEIA-ME da VPS 187). Dano que nao volta
continua pedindo confirmacao.
