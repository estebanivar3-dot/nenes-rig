# Nenes Rig

> 👋 **¿Eres tú? Empieza aquí → [EMPIEZA-AQUI.md](EMPIEZA-AQUI.md)** — guía completa en español,
> desde cero (instalar todo) hasta usar tu Claude. No necesitas saber nada de antes.

Shared memory + helper skills for her Claude Code (Windows). Public repo, curated by Esteban.

## How it works
- A SessionStart hook (`plugin/scripts/loader.ps1`) runs on her machine each session: it
  `git pull`s this repo and prints `MEMORY.md` (+ a "what's new" line) into her Claude's context.
- Four skills live in `plugin/skills/`: `checkpoint`, `ss`, `conventions`, `troubleshoot`.
- A bundled Playwright MCP (`plugin/.mcp.json`) gives her Claude a real browser (needs Node 18+).

## Updating it (from the Mini)
- **Add/edit a memory or note:** edit `MEMORY.md` (and/or a file in `memories/`), `git push`.
  It reaches her automatically next session. No action on her side.
- **Announce something:** add a `## ` entry at the top of `CHANGELOG.md` body and push — she sees
  a "What's new" line next session.
- **Add/change a skill or the hook:** push as usual, BUT plugin code does not auto-refresh from
  the marketplace cache. Tell her to run `/troubleshoot`, which gives her:
  `claude plugin marketplace update nenes` + `claude plugin install nenes-rig@nenes` + restart.

## Her one-time install
1. Run `plugin/scripts/install.ps1` (sets `HER_VAULT`, ensures the screenshots folder).
2. `claude plugin marketplace add estebanivar3-dot/nenes-rig`
3. `claude plugin install nenes-rig@nenes`
4. Restart Claude Code.

## Privacy
Her Obsidian vault content never enters this repo. `checkpoint` writes only into her local vault;
`troubleshoot` is content-blind (counts/existence only, never names or contents).
