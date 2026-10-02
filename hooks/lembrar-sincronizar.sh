#!/bin/sh
# Lembrete das QUATRO superficies, no fim da leva (evento Stop).
#
# Ordem dele em 07 e 09/09/2026: memoria, GitHub, claude-mem e Obsidian sincronizados,
# "para qualquer sessao estar por dentro". Regra em prosa nao obriga; hook obriga.
#
# Dispara NO MAXIMO UMA VEZ por sessao (sentinela em $TMPDIR), e so quando nao houve
# escrita nenhuma na memoria de projeto nem no vault nas ultimas 3 horas. Sessao que ja
# gravou passa calada — o lembrete e para o esquecimento, nao para o ritual.
set -u

ENTRADA=$(cat)
SESSAO=$(printf '%s' "$ENTRADA" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$SESSAO" ] || SESSAO="sem-id"

SENTINELA="${TMPDIR:-/tmp}/claude-lembrete-sync-$SESSAO"
[ -f "$SENTINELA" ] && exit 0

MEMORIA="$HOME/.claude/projects"
VAULT="$HOME/Library/CloudStorage/GoogleDrive-deputadoeltonia@gmail.com/Meu Drive/Segundo Cerebro"

# -mmin -180: mexido nas ultimas 3h. Achando QUALQUER coisa, a leva ja foi gravada.
RECENTE=""
[ -d "$MEMORIA" ] && RECENTE=$(find "$MEMORIA" -name '*.md' -mmin -180 -print -quit 2>/dev/null)
if [ -z "$RECENTE" ] && [ -d "$VAULT" ]; then
  RECENTE=$(find "$VAULT" -name '*.md' -mmin -180 -print -quit 2>/dev/null)
fi
[ -n "$RECENTE" ] && exit 0

touch "$SENTINELA" 2>/dev/null

printf '%s\n' '{"decision":"block","reason":"LEMBRETE AUTOMATICO (hook Stop, uma vez por sessao): nada foi gravado na memoria do projeto nem no vault Obsidian nas ultimas 3 horas. Antes de encerrar, conferir as QUATRO superficies e gravar o que se encaixa em cada uma: (1) ~/.claude/CLAUDE.md para regra que precisa obrigar em qualquer pasta; (2) ~/.claude/projects/<slug>/memory/ mais a linha no MEMORY.md para fato medido; (3) claude-mem por POST em 127.0.0.1:37701/api/memory/save, conferido com get_observations; (4) o vault Segundo Cerebro, na area certa e linkado no MOC. E o GitHub: git status -sb limpo e igual ao origin nos repos tocados. Se esta leva nao produziu nada que valha gravar, dizer isso em uma linha e encerrar — o lembrete nao volta nesta sessao."}'
