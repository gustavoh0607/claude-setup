# claude-setup

> **Claude novo? Leia primeiro [`COMECE-AQUI.md`](COMECE-AQUI.md)** — quem eu sou, o plano, o estado
> atual e onde está cada coisa. Detalhes em [`contexto/`](contexto/).

Configuração portátil do Claude Code — skills, agents, comandos, hooks, plugins e modo de trabalho.
Feita para levantar uma conta nova do zero com o mesmo comportamento.

## O que tem aqui

| Caminho | O que é |
|---|---|
| `settings.json` | Hooks (11 eventos), permissões, modelo, effort, tema, e os 27 plugins habilitados + 11 marketplaces |
| `CLAUDE.md` | Projeto (ruflo): coordenação de agentes por `SendMessage`, roteamento de swarm — vai para `~/CLAUDE.md` |
| `claude-global/CLAUDE.md` | **Meu modo de operar** (núcleo portátil) — vai para `~/.claude/CLAUDE.md` |
| `arquivo/CLAUDE-gabinete-2026.md` | CLAUDE.md global completo de out/2026 (gabinete Dr Elton). Referência, não se instala |
| `hooks/` | Hooks próprios (lembrete de sincronizar, contador de contexto) |
| `skills/` | 889 skills (inclui as `*-automation` do Composio e as sincronizadas do claude.ai) |
| `commands/` | 148 slash commands |
| `agents/` | 22 definições de subagent |
| `helpers/` | Scripts de hook e statusline (`hook-handler.cjs`, `auto-memory-hook.mjs`, statusline combinada) |
| `plugins/installed_plugins.json` | Manifesto do que instalar — não os 618 MB de clone |
| `plugins/known_marketplaces.json` | Marketplaces de origem |
| `mcp-servers.example.json` | Shape dos 4 servidores MCP, tokens como placeholder |
| `install.sh` | Copia tudo para `~/.claude` com backup do que já estiver lá |

## Instalar

```bash
git clone git@github.com:gustavoh0607/claude-setup.git
cd claude-setup
./install.sh
```

Depois: abrir o Claude Code (os plugins baixam sozinhos) e preencher os MCP em `~/.claude.json`.

## O que foi deixado de fora, de propósito

Nada de token, nada de dado, nada de contexto de trabalho antigo:

- `~/.claude.json` — carrega `machineID`, `userID` e os tokens de MCP (`SUPABASE_ACCESS_TOKEN`, `N8N_API_KEY`). Só o shape veio, em `mcp-servers.example.json`.
- `settings.local.json` — permissões de máquina, com caminho de arquivo pessoal.
- `autoMode.environment` do `settings.json` — era um perfil de ambiente de outro projeto (hosts de CRM, ref de Supabase, projetos de Vercel). Removido inteiro.
- `projects/` (1,6 GB), `history.jsonl`, `sessions/`, `telemetry/`, `file-history/`, `jobs/` — histórico de conversa e memória por projeto.
- `plugins/cache` e `plugins/marketplaces` (618 MB) — clone dos plugins, refeito na instalação.

Caminho absoluto de home virou `$HOME` em todo arquivo.

## Atualizado em 02/10/2026 (fim do trabalho no gabinete)

- skills, commands, agents, helpers, hooks, statusline e manifesto de plugins = estado de 02/10.
- Caminho de home guardado como `__HOME__`; o `install.sh` troca pelo `$HOME` da máquina nova.
- **`settings.json` continua o de 28/08** (sanitizado). O de 02/10 tem tokens e não foi exportado.
- **Memória do projeto (227 notas), histórico de conversas e claude-mem não estão aqui**: ficam
  no Drive pessoal (`gsilva.contato0607`), em `Meu Drive/Arquivo 2026/`.
- Vault do Obsidian: `Meu Drive/Segundo Cerebro` no mesmo Drive.
