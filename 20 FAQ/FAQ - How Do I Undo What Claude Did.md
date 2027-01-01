---
tags: [roblox, faq, backup, studio-mcp]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - How Do I Undo What Claude Did

How to get your game back when Claude broke something, from one small edit to the whole place.

## Short answer
Small and just now: click in Studio and press **Ctrl+Z**. Anything bigger: go back to an older version with **Window > Version History**. This works best if you saved right before Claude started.

## Pick your fix

| What happened | Do this |
|---|---|
| Claude just made one wrong change | **Ctrl+Z** in Studio (**Cmd+Z** on Mac) until it's gone |
| One script is broken, the rest is fine | Right-click the script in the Explorer > **View Script History**. Compare the versions and copy the good code back |
| Claude deleted one model or menu | Open an old version as a copy, copy that one thing, paste it into your place (steps below) |
| Many things are broken | Go back to an older version of the whole place (steps below) |
| It went wrong while a playtest was running | Press **Stop**. Changes made inside the running game are gone after that. Still broken? Then Claude changed the place itself (it can do that during a playtest now), so use one of the rows above |
| Players already have the broken version | Go back to the older version, **publish** it, then restart your servers |

If other people or several AIs work in the place at the same time, don't use Ctrl+Z. AIs that work in the same Studio window share one undo list, so you could undo another one's work. Use Version History.

## Get one thing back
1. **Window > Version History**.
2. Find a version from before the mistake. Click the **three dots** next to it > **Open Local Copy**.
3. A second Studio window opens. Copy the model, script or menu there.
4. Go to your real place and paste it. Check that it's in the right folder.
5. Close the old copy without saving.

This keeps everything else you made since then.

## Get the whole place back
In the browser:
1. **Creator Hub > Creations > your game > Configurations > Places > your place > Version History**.
2. Click **Restore** next to the version you want.
3. Open the place in Studio again and check it.

Restoring makes a new version, so nothing gets deleted. It does **not** publish. If your game is live, publish it and restart the servers: **Monitoring > Observability > Server Management > Restart Servers**.

Ask your team to close the place first. Someone who still has it open can save over your restored version.

## What you can't get back this way
- **Player saves.** Version History only covers the place. Restoring doesn't undo a script that gave players too many coins.
- **Things on the website:** products, passes, prices and settings.
- **Uploads.** An uploaded image or model stays in your inventory.
- **Your other places.** Every place in a game has its own history.

## What about /rewind in Claude Code?
`/rewind` (or pressing **Esc** twice while the text box is empty) brings back **files on your computer** that Claude edited. It does **not** undo what Claude did in Studio. It's useful if your scripts are files, with Script Sync or Rojo. After that, check that Studio shows the old code too.

## Do this next time
Save with a note before every bigger job: **File > Save to Roblox with Notes** (**Ctrl+Alt+S**, on Mac **Cmd+Option+S**). Or let Claude do it:

```text
Before you change anything: save the place with the note "before shop rework".
Then list the scripts and objects you will change, and wait for my OK.
Only touch the ones on that list.
```

Claude can only save if `universe:write` and `universe:publish` are on in [[Studio Permissions for Claude|MCP Permissions]]. If you keep those off, save it yourself. Claude also can't make the very first save of a new place, and it can't save during a playtest. More about versions: [[Version History and Backups]].

Checked December 29, 2026: [Version History docs](https://create.roblox.com/docs/projects/version-history), [Claude Code checkpoints](https://code.claude.com/docs/en/checkpointing).

## Related
- [[Version History and Backups]]
- [[FAQ - Is It Safe to Let Claude Manage My Game]]
- [[The Fix-It Loop]]
- [[FAQ Start Here]]
- [[Free Guide - AI Roblox Game Prompts]]
