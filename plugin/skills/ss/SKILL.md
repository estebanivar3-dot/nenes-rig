---
name: ss
description: Read her most recent screenshot(s) so Claude can see what she's looking at. Use when she says "/ss", "look at my screen", "see this", or references something visual she just captured.
---
# Screenshot (ss)

Give Claude eyes by reading her latest screenshot file(s).

## Where screenshots live (Windows)
`%USERPROFILE%\Pictures\Screenshots\` — where **Win + PrtScn** saves PNGs.
(Win + Shift + S only copies to the clipboard and saves NO file. If `/ss` finds nothing,
tell her to capture with **Win + PrtScn** instead.)

## Steps
1. List image files (`*.png`, `*.jpg`) in `%USERPROFILE%\Pictures\Screenshots\`, sorted by
   last-write time, newest first.
2. Default: read the single newest image. If she passed a count (e.g. `/ss 3`), read that many newest.
3. If she passed an intent word, use it as a lens:
   - `/ss fix` → find a visual bug/issue to fix
   - `/ss huh` → she's confused; explain what's on screen
4. Use the Read tool on the image path(s) to view them, then respond to what you actually see.
5. If the folder is empty/missing, tell her to capture with **Win + PrtScn** and try again.
