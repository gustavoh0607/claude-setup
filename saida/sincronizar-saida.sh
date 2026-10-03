#!/usr/bin/env bash
# Atualiza as copias pessoais antes de devolver o Mac do gabinete (out/2026).
# So LE o que esta em uso (vault do trabalho, ~/.claude, claude-mem) e so ESCREVE no Drive
# pessoal e nos repos pessoais — pode rodar quantas vezes quiser, inclusive com o trabalho
# acontecendo. Roda de novo no ultimo dia, e so devolve o Mac quando terminar com "0 pendentes".
#
# ponytail: caminhos fixos deste Mac; numa maquina nova este script nao tem uso.
set -uo pipefail

TRAB="$HOME/Library/CloudStorage/GoogleDrive-deputadoeltonia@gmail.com/Meu Drive"
PESS="$HOME/Library/CloudStorage/GoogleDrive-gsilva.contato0607@gmail.com/Meu Drive"
ARQ="$PESS/Arquivo 2026"
KIT="$(cd "$(dirname "$0")/.." && pwd)"
falhas=0
passo() { printf '\n== %s\n' "$1"; }
erro()  { echo "  ! $1"; falhas=$((falhas+1)); }

[ -d "$PESS" ] || { echo "Drive pessoal nao montado: $PESS"; exit 1; }

passo "1. vaults -> Drive pessoal (sem --delete: nada some da copia)"
rsync -a --exclude .DS_Store "$TRAB/Segundo Cerebro/" "$PESS/Segundo Cerebro/" || erro "Segundo Cerebro"
rsync -a --exclude .DS_Store "$TRAB/Obsidian /" "$ARQ/Obsidian Gabinete/"      || erro "Obsidian Gabinete"
rsync -a --exclude .DS_Store "$HOME/Downloads/Galindo Pro/" "$ARQ/Galindo Pro/" || erro "Galindo Pro"
# confere: todo arquivo do trabalho tem que existir igual na copia
dif=$(cd "$TRAB/Segundo Cerebro" && find . -type f ! -name .DS_Store | while read -r f; do
        cmp -s "$f" "$PESS/Segundo Cerebro/$f" || echo "$f"; done | wc -l | tr -d ' ')
[ "$dif" = 0 ] && echo "  Segundo Cerebro: copia igual ao do trabalho" || erro "Segundo Cerebro: $dif arquivos diferentes"

passo "2. memoria, claude-mem e conversas -> $ARQ/claude"
mkdir -p "$ARQ/claude"
rsync -a --exclude .DS_Store "$HOME/.claude/projects/-Users-aquivaleredacao/memory/" "$ARQ/claude/memoria/" || erro "memoria"
echo "  memoria: $(ls "$ARQ/claude/memoria" | wc -l | tr -d ' ') notas"
# .backup e consistente mesmo com o worker do claude-mem gravando
sqlite3 "$HOME/.claude-mem/claude-mem.db" ".backup '$ARQ/claude/claude-mem.db'" || erro "claude-mem.db"
echo "  claude-mem: $(sqlite3 "$ARQ/claude/claude-mem.db" 'pragma integrity_check;') / $(sqlite3 "$ARQ/claude/claude-mem.db" 'select count(*) from observations;') observacoes"
# grava ao lado e troca no fim: um tar pela metade nunca substitui o bom
tar -czf "$ARQ/claude/conversas-claude-code.tar.gz.novo" -C "$HOME/.claude" projects \
  && mv -f "$ARQ/claude/conversas-claude-code.tar.gz.novo" "$ARQ/claude/conversas-claude-code.tar.gz" \
  || erro "conversas (tar)"
echo "  conversas: $(du -h "$ARQ/claude/conversas-claude-code.tar.gz" | cut -f1)"

passo "3. kit do Claude Code (gustavoh0607/claude-setup)"
for d in agents commands skills helpers hooks; do
  rsync -a --delete --exclude .DS_Store --exclude node_modules "$HOME/.claude/$d/" "$KIT/$d/" || erro "kit $d"
done
cp "$HOME/.claude/statusline.sh" "$KIT/statusline.sh"
cp "$HOME/.claude/plugins/installed_plugins.json" "$HOME/.claude/plugins/known_marketplaces.json" "$KIT/plugins/"
cp "$HOME/.claude/CLAUDE.md" "$KIT/arquivo/CLAUDE-gabinete-2026.md"
# contexto pessoal para um Claude novo (so notas minhas, nunca as do gabinete; segredo tarjado)
MEM="$HOME/.claude/projects/-Users-aquivaleredacao/memory"
for n in perfil-pessoal-e-etapa2 pesquisa-pos-emprego-02out rumo-ajudador kit-portatil-fim-do-gabinete site-gustavo-boa-sorte \
         portfolio-despersonalizado plano-capital-17-anos plano-boi-brazopolis-2027 selaria-santos-venda \
         projeto-tenis-reservas projeto-mesa-trade-cripto trade-formato-resposta-curta \
         trade-sem-garantia-lucro-maximo responder-curto-e-simples drive-marca-upload-xattr-mente; do
  cp "$MEM/$n.md" "$KIT/contexto/" || erro "contexto $n"
done
cp "$TRAB/Segundo Cerebro/06 Pessoal/plano-pos-emprego.md" "$TRAB/Segundo Cerebro/06 Pessoal/rumo-perfil.md" "$KIT/contexto/"
sed -i '' -E 's#CRON_SECRET=[^ )]*#CRON_SECRET=<so no Supabase>#; s#Professor@123#<senha de demo no seed>#' "$KIT/contexto/projeto-tenis-reservas.md"
sed -i '' '/originSessionId:/d' "$KIT"/contexto/*.md
grep -rlI "$HOME" "$KIT" --exclude-dir=.git | while read -r f; do perl -pi -e "s#\Q$HOME\E#__HOME__#g" "$f"; done
( cd "$KIT"
  if [ -n "$(git status --porcelain)" ]; then
    [ "$(gh api user --jq .login)" = gustavoh0607 ] || { echo "  ! gh nao esta na gustavoh0607"; exit 1; }
    git add -A && git commit -qm "Kit: estado de $(date +%d/%m/%Y)" && git push -q origin HEAD
  fi
  echo "  $(git status -sb | head -1)" ) || erro "kit: commit/push"

passo "4. repos pessoais: nada pode ficar so neste Mac"
for r in "$HOME"/Projetos/{mesa,selaria-santos,tenis-reservas,evento-fotos-portfolio,evento-presentes-portfolio,sistema-rotas-portfolio,claude-setup,rumo} "$HOME"/Projetos/portfolio/case-* "$HOME"/Projetos/portfolio/hub; do
  [ -d "$r/.git" ] || continue
  sujo=$(git -C "$r" status --porcelain | wc -l | tr -d ' ')
  git -C "$r" push -q origin --all 2>/dev/null
  fora=$(git -C "$r" log --branches --not --remotes --oneline | wc -l | tr -d ' ')
  [ "$sujo$fora" = 00 ] && echo "  ok  $(basename "$r")" || erro "$(basename "$r"): $sujo sujos, $fora commits so locais"
done

passo "5. Drive pessoal: espera o upload terminar (ate 30 min)"
# A fila e a do proprio Drive: item ainda nao enviado tem id "local-N" no banco da conta.
# (A marca xattr drivefs.item-id NAO serve: arquivo trocado pelo rsync perde a marca e ela
# nao volta, mesmo depois de subir — medido em 02/10/2026.)
db=""
for f in "$HOME/Library/Application Support/Google/DriveFS"/*/metadata_sqlite_db; do
  [ "$(sqlite3 "file:$f?mode=ro" "select count(*) from items where local_title='Arquivo 2026' and is_folder=1" 2>/dev/null)" -ge 1 ] 2>/dev/null && db="$f"
done
if [ -z "$db" ]; then erro "banco do Drive pessoal nao encontrado"; else
  for i in $(seq 1 60); do
    pend=$(sqlite3 "file:$db?mode=ro" "select count(*) from items where id like 'local-%'")
    [ "$pend" = 0 ] && break; sleep 30
  done
  [ "$pend" = 0 ] && echo "  0 pendentes: tudo no Google" || erro "$pend itens ainda sem subir para o Google"
fi

printf '\n%s\n' "$([ $falhas = 0 ] && echo 'PRONTO: pode devolver o Mac.' || echo "$falhas FALHA(S) acima: NAO devolver ainda.")"
exit $falhas
