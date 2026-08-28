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
for d in agents commands skills helpers; do
  mkdir -p "$DST/$d"
  cp -R "$SRC/$d/." "$DST/$d/"
done
cp "$SRC/statusline.sh" "$DST/statusline.sh"
cp "$SRC/settings.json" "$DST/settings.json"
cp "$SRC/plugins/installed_plugins.json" "$SRC/plugins/known_marketplaces.json" "$DST/plugins/"
[ -f "$HOME/CLAUDE.md" ] || cp "$SRC/CLAUDE.md" "$HOME/CLAUDE.md"
chmod +x "$DST/statusline.sh" "$DST/helpers/"*.sh 2>/dev/null || true

echo
echo "✓ Instalado. Falta você fazer à mão:"
echo "  1. Abrir o Claude Code — os 27 plugins listados em settings.json baixam sozinhos dos marketplaces."
echo "  2. MCP: copiar os blocos de mcp-servers.example.json para ~/.claude.json e trocar os PLACEHOLDER_* pelos seus tokens."
