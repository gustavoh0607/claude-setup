---
name: kit-portatil-fim-do-gabinete
description: "02/10/2026 — fim do emprego no gabinete e Mac volta; onde ficou TUDO que e dele, o script de saida (PRONTO), o que falta e a etapa 2"
metadata:
  node_type: memory
  type: project
  modified: 2026-10-02T23:35:22.619Z
---

**Contexto (02/10/2026):** ele avisou que o emprego (TI do gabinete Dr Elton + Tozi/Dulce/Leandro)
acaba e o Mac "quase certeza" volta para eles. Quer nao perder nada do que e dele — o maior volume
de portfolio esta aqui — e ter um kit para levantar um Claude Code novo. Mandou: "pode fazer copia
de tudo tudo", "pode usar o github". **Etapa 2 (ainda nao comecada):** plano de acao pos-emprego,
"nada garantido, apenas a vida comum".

**Ordem dele no meio da leva:** "nao pode prejudicar nada do fluxo de trabalho atual, porque ainda
estamos trabalhando... pelo menos tem que deixar o terreno pronto". Por isso:
- o vault ATIVO segue o do Drive do trabalho ate o fim (ver [[vault-obsidian-caminho]]);
- a copia pessoal NAO recebe gravacao direta; so o script abaixo atualiza.

## Terreno pronto — um comando

```bash
bash ~/Projetos/claude-setup/saida/sincronizar-saida.sh
```

So LE o que esta em uso, so ESCREVE no Drive pessoal e no GitHub pessoal. Faz: rsync dos vaults
(sem --delete) + confere arquivo a arquivo; memoria; `sqlite3 .backup` do claude-mem; tar das
conversas (grava `.novo` e troca no fim); kit do Claude Code (commit+push se mudou); push e
conferencia dos repos pessoais; espera a fila de upload do Google Drive zerar. Sai com
`PRONTO: pode devolver o Mac.` ou `N FALHA(S)`. Rodado em 02/10/2026 ~17h: **PRONTO**.
Rodar de novo no ultimo dia; devolver o Mac so com PRONTO.

## Onde ficou (medido)

| o que | onde |
|---|---|
| mesa, selaria-santos, tenis-reservas, evento-fotos-portfolio, evento-presentes-portfolio, sistema-rotas-portfolio | repos PRIVADOS novos em `gustavoh0607` (antes so neste Mac, sem remoto); todas as branches; varredura de segredo limpa no historico |
| 6 cases + `portfolio-cases` (hub, inclui o `_pipeline`) | ja estavam em `gustavoh0607` |
| kit do Claude Code | `gustavoh0607/claude-setup`: 889 skills, 148 commands, 22 agents, helpers, hooks, plugins; `claude-global/CLAUDE.md` = nucleo portatil do modo de operar; `arquivo/CLAUDE-gabinete-2026.md` = CLAUDE.md completo; home guardado como `__HOME__`, `install.sh` devolve (testado num HOME descartavel); `saida/sincronizar-saida.sh` |
| vault Segundo Cerebro | Drive pessoal `gsilva.contato0607`, `Meu Drive/Segundo Cerebro` (339 arquivos, igual) |
| vault legado `Obsidian ` (107 arq.) e `Galindo Pro` (19 arq., morava so no Downloads) | `Meu Drive/Arquivo 2026/Obsidian Gabinete` e `/Galindo Pro` |
| memoria (228), claude-mem.db (18.164 obs, integrity ok), conversas (tar.gz 865 MB) | `Meu Drive/Arquivo 2026/claude/` — chroma (727 MB) e logs ficaram fora: o chroma se reconstroi do .db |
| `Obsidian MMind` | iCloud da `gsilva.contato0607`, que e dele — ja seguro |

## Falta (com ele)

1. **Barrado pelo classificador do Claude Code** (nao contornar): `~/.claude/settings.json` atual
   (tem tokens; o kit tem o de 28/08), `~/.claude.json` (tokens de MCP), `.env` do tenis-reservas e
   do sistema-rotas-portfolio, `~/.ssh`. Ele arrasta pelo Finder para `Arquivo 2026` se quiser.
2. `~/Downloads` (12 GB, quase tudo campanha) e `~/Projetos/apresentacao-sistemas` (3 GB de prints
   com dado ficticio): ele diz se tem algo dele.
3. **Passo 5 — limpar o Mac antes de devolver** (`gh` pessoal, Drives pessoais, chaves): so com OK
   dele NA HORA.
4. **Achado do gabinete (registrado, nao e meu consertar):** trabalho so local que some com o Mac —
   `kommo-ops` 61 arquivos sujos + 4 commits, `jornada-torre` 1 commit, `saas-jornada` 1 commit.

## Armadilhas desta leva
- Disco do Mac a 98% (3,8 GB livres): copiar direto para a pasta do Drive, nunca estagiar local.
- Marca de upload do Drive (xattr) mente em arquivo trocado — ver [[drive-marca-upload-xattr-mente]].
- `obsidian://open?path=` NAO registra vault novo; e "Abrir pasta como cofre" na mao (so depois de
  devolver o Mac, na maquina nova).
- Eu cheguei a trocar o vault ativo para o pessoal no CLAUDE.md e tive de desfazer: atrapalhava o
  trabalho em curso (outras sessoes gravariam onde o Obsidian dele nao esta aberto).
