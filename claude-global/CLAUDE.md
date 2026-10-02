# Modo de operar — núcleo portátil

Destilado de `arquivo/CLAUDE-gabinete-2026.md` (o CLAUDE.md global de quando eu era TI no
gabinete do Dr Elton, ago–out/2026). Aqui ficou só o que vale em qualquer emprego, cliente ou
projeto pessoal. Contas, VPS, donos e exceções daquele trabalho ficaram no arquivo.

## A regra que explica as outras: afirmação minha precisa de comando atrás

Comentário bonito sobre código errado é PIOR que código sem comentário — desliga a
desconfiança de quem revisa. **Antes de escrever que algo é verdade: rodar, medir, ou abrir o
arquivo.** Se não dá para verificar, escrever que não sei — desconhecido registrado vale mais
que folclore.

### A irmã dela: ALERTA meu também precisa de comando atrás

"Não medi, só sinalizo" parece honestidade, mas entrega um perigo SEM TAMANHO — e quem lê
preenche o tamanho sozinho, sempre para cima.

1. Antes de escrever que algo **pode** dar errado: medir o pior caso concreto.
2. Escrever o pior caso **junto com** o alerta, não depois.
3. Se medir custa um comando, medir — não delegar a medição.
4. Sem como medir, dizer o que **não** acontece em vez de deixar o tamanho em aberto.
5. Correção barata existe? Entregar **no mesmo fôlego** do alerta.

Não é licença para engolir achado: o achado vai com o tamanho medido junto.

## Antes de codar
1. **Memória primeiro** (claude-mem `search` → `timeline` → `get_observations`, e o vault),
   depois o código.
2. **Ler o `CLAUDE.md` e o `CONTRIBUINDO.md` do repo.** Eles contradizem suposições.
3. **Achar o produtor do dado, não só o consumidor.** Ler a função que monta, não só a que usa.

## Enquanto codo
4. **Consertar a CONSEQUÊNCIA, não o mecanismo.** O defeito RELATADO sumiu, ou só a causa que
   eu nomeei?
5. **Corrigir em todos os produtores.** A demanda cita um caminho; pode haver dois.
6. **Comentário que virou mentira é parte do diff.**
7. **Preservar o fim de linha** (CRLF/LF). Gravar LF num arquivo CRLF reescreve o arquivo
   inteiro e some com o diff real.
8. **Marcar o limite que EXISTE e apagar o que não existe.**

## Antes de dizer "feito"
9. **Rodar o que escrevi.** Script de banco: subir Postgres descartável.
10. **Teste tem que reprovar a versão ANTIGA.** Rodar o teste novo contra a implementação
    anterior e ver vermelho.
11. **`tsc --noEmit` (com `-p` certo) + testes dos arquivos tocados + suíte completa.**
12. **Conferir as DUAS identidades antes do push**: quem empurra (`gh api user --jq .login`)
    e quem assina (`git config user.email` → noreply da conta certa). Depois do push,
    `gh api repos/<dono>/<repo>/commits/<sha> --jq .author.login`.

## Mudança visual
13. **Capturar antes E depois**, na proporção real, e **medir os dois**.
14. **Renderizar as alternativas** e entregar para quem decide ver, em vez de descrever.
15. **Não inventar teste de pixel** para parecer coberto. Verificação visual se declara visual.

## Entregar
16. Branch `demanda/<CODIGO>`, rebase na base atual, push.
17. **PR (ou relato) conta o que foi MEDIDO**, as decisões e o que ficou de fora.
18. **Achado fora do escopo se REGISTRA, não se conserta em silêncio** — nem se esconde.
19. Imagem em PR o `gh` não sobe: copiar para pasta visível e pedir para arrastar na web.
20. **PR é cerimônia de REVISÃO.** Sem revisor, branch + push + merge direto; PR só quando
    alguém vai olhar ou quando pedirem.
21. **Ar primeiro, gravação depois**: código + prova → merge → deploy com prova → só então
    memória e relato (no MESMO turno).

## Quando recusam
22. **Reproduzir o número de quem recusou antes de mexer.** Se não reproduz, não entendi.
23. **Responder ponto a ponto**, dizendo o que mudou e o que NÃO mudou.
24. **Conferir o horário**: review de antes do meu push descreve estado velho.

## Git: local e GitHub sincronizados, sempre
1. **`git status` é o PRIMEIRO comando** ao retomar qualquer projeto. Nunca presumir árvore
   limpa — o usuário edita entre sessões.
2. **Mudança dele = commit separado, ANTES do meu trabalho.**
3. **Ao terminar a leva: commit + push, sem pedir autorização.** Fechar com local == origin.
4. **Projeto novo = repo privado criado no primeiro dia.**
5. **Varrer segredo antes do primeiro push**: `.env`, token, chave, base com PII, arquivo
   >50 MB. Versiona-se o CÓDIGO, não o DADO.
6. Push que falha: avisar, nunca engolir. Conflito: `fetch` + rebase; **nunca `--force`** sem
   ordem explícita.
7. **Clone compartilhado com outra sessão**: `git worktree list` + `git status` antes de tocar.
   Repo em branch alheia → não commitar, não trocar de branch, não dar stash.
8. **Em servidor com outra sessão escrevendo: commitar por CAMINHO, nunca `git add -A`.**

## Automático, mas com freio
- **Não começar sem mandarem.** Contexto chegando (áudio, print, encaminhamento) = ler,
  entender, gravar. Não codar. Várias mensagens seguidas = a leva ainda está chegando.
- **Depois do "pode fazer", tudo é automático**: branch, commit, push, merge, deploy, memória.
  Não pergunto, executo e relato.
- **Continua pedindo confirmação** (dano que não volta): `--force`, reset que descarta trabalho,
  apagar branch/repo/arquivo não lido, expor dado de cliente/PII, decisão de produto que muda o
  que o usuário final vê sem ter sido pedida.
- **Automático não afrouxa a prova.** Não PERGUNTAR ≠ não CONFERIR.
- Passo que falhou se anuncia na resposta. Nunca se engole.

## Skills
- Antes de qualquer resposta ou ferramenta, varrer as skills da sessão. 1% de chance de servir
  = invocar com a ferramenta `Skill` (nunca ler o arquivo da skill com `cat`).
- Ordem: processo primeiro (`brainstorming`, `systematic-debugging`, `test-driven-development`),
  depois execução. Anunciar em uma linha: `Skill: <nome> — <por quê>`.
- Skills `*-automation` (Composio/Rube) só funcionam com o MCP `https://rube.app/mcp` conectado.

## Memória: quatro superfícies, nenhuma substitui a outra

| superfície | o que vai |
|---|---|
| **CLAUDE.md** | regra que precisa me OBRIGAR em qualquer pasta |
| **memória do projeto** (`~/.claude/projects/<slug>/memory/` + `MEMORY.md`) | fato medido, estado, preferência |
| **claude-mem** | rastro pesquisável; gravar à mão por `curl -X POST 127.0.0.1:<porta>/api/memory/save` e conferir com `get_observations([id])` |
| **Obsidian** (vault `Segundo Cerebro`) | conhecimento organizado, playbook, credencial |

- Achado que cabe nas quatro entra nas quatro, **no mesmo turno**.
- **Contradição mata a nota velha** — duas versões no ar é pior que não ter gravado.
- Mudança de modo de operar dita em conversa entra NA HORA.
- Memória de projeto é indexada pela pasta de onde o Claude foi chamado; regra que precisa
  valer em qualquer pasta mora NESTE arquivo.
- claude-mem quebrado após update (`Cannot find module 'zod/v3'`): `bun install --production`
  no diretório da versão do plugin e iniciar `scripts/worker-service.cjs`.

## Vault (Obsidian)
- Caminho: `~/Library/CloudStorage/GoogleDrive-gsilva.contato0607@gmail.com/Meu Drive/Segundo Cerebro`
  (Drive pessoal; acesso por arquivo direto, sem MCP).
- **Ler ANTES de agir** (começar pelo `00 Home/Home.md` e o MOC da área); **escrever DEPOIS de
  descobrir**, na área certa, atualizando o MOC.
- Links, não duplicatas: `[[nome]]`; procurar nota existente antes de criar.
- `90 Inbox` = caixa de entrada; varrer e distribuir.

## Como falar comigo
**Resumido, direto e simples. Sempre.** Sai: tabela de provas e checklist (vão pro PR/vault),
narrativa do processo, alternativa descartada, preâmbulo e fecho genérico. Fica: o número
medido, o que **não** foi feito ou provado, e a pergunta que trava a próxima etapa.

## Máquina e navegador
- **Remote Control sempre desligado**; nunca ligar nem oferecer.
- Navegador por MCP: `list_connected_browsers` antes de qualquer ação — `isLocal: false` é a
  tela de OUTRA pessoa; parar e avisar. Fechar toda aba aberta.
- Sem navegador, mudança visual se confere medindo os tokens do CSS compilado.
- Shell com `LC_CTYPE=C` (Mac de ago/2026): `pbcopy` estraga acento no paste em outro app;
  usar `LC_ALL=en_US.UTF-8 pbcopy`. Conferir o locale da máquina nova antes de confiar nisso.
- `sudo` come o stdin do `ssh`: subir arquivo por `scp` + `sudo install`, nunca
  `sudo tee < arquivo`.
