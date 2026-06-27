---
name: troubleshoot
description: Self-diagnose the Nenes Rig setup when something seems broken — checks Claude Code, git sync, vault path, screenshots folder, and plugin freshness. Content-blind. Use when she says "/troubleshoot", "something's broken", or a skill isn't working.
---
# Troubleshoot (content-blind)

Run these checks and report a friendly pass/fail summary. NEVER read or report the contents
or file NAMES of her vault — only existence, counts, and tool/version status.

## Checks
1. **git present:** run `git --version`. Fail → she needs Git for Windows installed.
2. **Memory repo reachable + fresh:** locate the rig repo (env `NENES_RIG_DIR`, else the
   plugin's parent dir), run `git -C <repo> status -sb` and `git -C <repo> pull --ff-only`.
   Report whether the pull succeeded; failure usually means no internet or a local edit.
3. **HER_VAULT set + valid:** confirm the `HER_VAULT` env var is set and the path exists.
   Report only that it exists — NOT what's inside. Unset → tell her to run `install.ps1`.
4. **Screenshots folder:** confirm `%USERPROFILE%\Pictures\Screenshots\` exists and report the
   COUNT of image files (never names). Missing → `/ss` won't find anything.
5. **Node.js (for the browser):** run `node --version`. The bundled Playwright browser MCP needs
   Node 18+. Missing/old → the browser feature won't work; tell her to install Node LTS from
   nodejs.org (see EMPIEZA-AQUI.md). This does NOT affect checkpoint/ss/conventions.
6. **Plugin freshness:** remind her that if Esteban said he added/changed a skill, plugin code
   does NOT auto-refresh — she must run, in Claude Code:
   `claude plugin marketplace update nenes` then `claude plugin install nenes-rig@nenes`,
   then restart. (Notes/memory updates DO auto-refresh; only skill/hook changes need this.)

## Output
- A short checklist with ✅/⚠️ per item and a one-line fix for any ⚠️.
- End with: "Want me to write up what's wrong so you can send it to Esteban?" If yes, produce a
  plain-text report containing ONLY the check results above (no vault contents). Do not send it
  anywhere — she copies it herself.
