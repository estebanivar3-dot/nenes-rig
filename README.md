# Nenes Rig

> 👋 **¿Eres tú? Empieza aquí → [EMPIEZA-AQUI.md](EMPIEZA-AQUI.md)** — guía completa en español,
> desde cero (instalar todo) hasta usar tu Claude. No necesitas saber nada de antes.

Shared memory + helper skills for her Claude Code (Windows). Public repo, curated by Esteban.

## How it works
- A SessionStart hook (`plugin/scripts/loader.ps1`) runs on her machine each session: it
  `git pull`s this repo and prints `MEMORY.md` (+ a "what's new" line) into her Claude's context.
- Four skills live in `plugin/skills/`: `checkpoint`, `ss`, `conventions`, `troubleshoot`.
- A bundled Playwright MCP (`plugin/.mcp.json`) gives her Claude a real browser (needs Node 18+).
- Note: `plugin/.mcp.json` pins Playwright to `@latest`; during the first Windows smoke test, capture the resolved version (`npx @playwright/mcp@latest --version`) and pin it for supply-chain hygiene.

## Updating it (from the Mini)
- **Add/edit a memory or note:** edit `MEMORY.md` (and/or a file in `memories/`), `git push`.
  It reaches her automatically next session. No action on her side.
- **Announce something:** add a `## ` entry at the top of `CHANGELOG.md` body and push — she sees
  a "What's new" line next session.
- **Add/change a skill or the hook:** push as usual, BUT plugin code does not auto-refresh from
  the marketplace cache. Tell her to run `/troubleshoot`, which gives her:
  `claude plugin marketplace update nenes` + `claude plugin install nenes-rig@nenes` + restart.

## Her one-time install
Full beginner walkthrough (Spanish) is in `EMPIEZA-AQUI.md`. Short version:
1. Install Node.js LTS, Git for Windows, and Claude Code (see the guide).
2. `claude plugin marketplace add estebanivar3-dot/nenes-rig`
3. `claude plugin install nenes-rig@nenes`
4. Set her vault path: `setx HER_VAULT "<path>"` (or let her Claude do it; or optionally run
   `powershell -NoProfile -ExecutionPolicy Bypass -File plugin\scripts\install.ps1`).
5. Restart Claude Code.

## Privacy
Her Obsidian vault content never enters this repo. `checkpoint` writes only into her local vault;
`troubleshoot` is content-blind (counts/existence only, never names or contents).
