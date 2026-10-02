#!/usr/bin/env bash
# Instala esta configuração em ~/.claude. Faz backup do que já existe.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
DST="$HOME/.claude"

if [ -d "$DST" ]; then
  BK="$DST.backup-$(date +%Y%m%d-%H%M%S)"
  echo "→ ~/.claude já existe. Backup em $BK"
  cp -R "$DST" "$BK"
fi

mkdir -p "$DST/plugins"
for d in agents commands skills helpers hooks; do
  mkdir -p "$DST/$d"
  cp -R "$SRC/$d/." "$DST/$d/"
done
cp "$SRC/statusline.sh" "$DST/statusline.sh"
cp "$SRC/settings.json" "$DST/settings.json"
cp "$SRC/plugins/installed_plugins.json" "$SRC/plugins/known_marketplaces.json" "$DST/plugins/"
[ -f "$HOME/CLAUDE.md" ] || cp "$SRC/CLAUDE.md" "$HOME/CLAUDE.md"
# Modo de operar (núcleo). A versão completa do gabinete fica em arquivo/, não se instala.
[ -f "$DST/CLAUDE.md" ] || cp "$SRC/claude-global/CLAUDE.md" "$DST/CLAUDE.md"
# O repo guarda o home como __HOME__; devolve o home desta máquina.
grep -rlI '__HOME__' "$DST/agents" "$DST/commands" "$DST/skills" "$DST/helpers" "$DST/hooks" \
  "$DST/statusline.sh" "$DST/settings.json" "$DST/plugins" 2>/dev/null \
  | while read -r f; do perl -pi -e "s#__HOME__#$HOME#g" "$f"; done
chmod +x "$DST/statusline.sh" "$DST/helpers/"*.sh 2>/dev/null || true

echo
echo "✓ Instalado. Falta você fazer à mão:"
echo "  1. Abrir o Claude Code — os plugins listados em settings.json baixam sozinhos dos marketplaces."
echo "  2. MCP: copiar os blocos de mcp-servers.example.json para ~/.claude.json e trocar os PLACEHOLDER_* pelos seus tokens."
