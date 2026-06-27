---
name: checkpoint
description: Save the current session state into her Obsidian vault as a handoff note — what was done, what's pending, what's next. Use when she says "checkpoint" or at the end of a work session.
---
# Checkpoint

When invoked, save a concise session handoff INTO her Obsidian vault. Never to git.

## Steps
1. Find the vault: read the `HER_VAULT` environment variable. If it is unset, ask her for the
   vault path once, then tell her to run the rig's `install.ps1` so it's set permanently.
2. Target note: `<HER_VAULT>/_nenes-active.md` (vault root). Create it if missing.
3. Write or refresh three short sections:
   - **Done** — what we accomplished this session (bullets)
   - **Pending** — started but not finished
   - **Next** — the single next step to take
4. Keep it human and short — this is her memory jog, not a log dump.
5. Confirm what you wrote and where. Do NOT run git or push — this note stays on her laptop.

## Rules
- Only ever write inside `HER_VAULT`. Never copy vault content into the rig repo.
- If `_nenes-active.md` already has notes she added, update around them — don't blow them away.
