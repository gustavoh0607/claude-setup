#!/bin/sh
# Garante que a sessao enxergue o pool unico de memoria de ~.
# Slug do memory/ vem do cwd; sem link, sessao dentro de um projeto nasce sem memoria.
# Roda no SessionStart. Nunca falha, nunca imprime.

HUB="$HOME/.claude/projects/$(printf "%s" "$HOME" | tr "/" "-")/memory"
[ -d "$HUB" ] || exit 0

D="${CLAUDE_PROJECT_DIR:-$PWD}"
D=$(cd "$D" 2>/dev/null && pwd -P) || exit 0

# so dentro das arvores de trabalho
case "$D" in
  "$HOME"/Projetos/*|"$HOME"/Documents/Prj/*) ;;
  *) exit 0 ;;
esac

SLUG=$(printf '%s' "$D" | tr '/.' '--')
LINK="$HOME/.claude/projects/$SLUG/memory"

[ -e "$LINK" ] || [ -L "$LINK" ] && exit 0
mkdir -p "$(dirname "$LINK")" 2>/dev/null || exit 0
ln -s "$HUB" "$LINK" 2>/dev/null
exit 0
