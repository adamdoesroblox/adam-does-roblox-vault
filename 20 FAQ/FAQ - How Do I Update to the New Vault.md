---
tags: [roblox, faq, setup]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - How Do I Update to the New Vault

How to get a new version of the vault without losing the notes you wrote yourself.

## Short answer
Don't unzip the new version over the old one. Put it **next to** the old folder, copy your own notes over, then change the path in your `CLAUDE.md`. Delete the old folder last.

## Step by step
1. Download the new version from the same place where you got the old one.
2. Unzip it into a **new** folder, for example `Documents/Adam Does Roblox Vault 2027-01`.
3. Copy your own notes from the old folder into the new one. Best is one folder just for you, like `My Notes`.
4. In Obsidian: **Open folder as vault**, and pick the new folder.
5. Open the `CLAUDE.md` of your game project. Change the old vault path to the new one.
6. Ask Claude: "Which vault folder are you reading, and what's the newest date in it?" It has to name the new folder.
7. Everything there? Then delete the old folder, or keep it as a backup.

## Where do I get it?

| Version | Where |
|---|---|
| **Free** | On [Whop](https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/). To hear about new versions, open the vault's [GitHub page](https://github.com/adamdoesroblox/adam-does-roblox-vault) and click **Watch > Custom > Releases** |
| **VIP** | On [Whop](https://whop.com/adam-does-roblox-llc/adam-does-roblox-vip/), where you got the first one |

## I wrote inside the vault's own notes
Those changes aren't in the new version. Let Claude find them:

```text
Compare these two folders. Old: [path]. New: [path].
List every note that is only in the old folder. Then list the notes where the
old one has text that looks like I wrote it myself.
Don't change, move or delete anything. Just give me the list.
```

Copy your lines into a note in `My Notes`, not back into the vault's note. Then the next update is easy.

## Don't forget your skills
If you copied skills from the vault into `.claude/skills`, those are separate copies. They don't update by themselves. Replace the skill folder with the new one: [[FAQ - How Do I Install a Skill]].

## Do I have to update?
No, your old copy keeps working. But Roblox moves menus and changes rules often, and old notes can send you to buttons that are gone. Before you follow an old note about publishing, ads or money, check the date in it.

What's new in this version: [[What's New - January 2027]] lists the new and changed notes. [[Vault Map]] shows every folder, and [[What Changed on Roblox - December 2026]] shows what Roblox changed.

## Related
- [[How to Use This Vault]]
- [[FAQ - How Do I Set Up the Vault with Claude]]
- [[FAQ - Is the Free Vault Enough]]
- [[Vault Map]]
- [[FAQ Start Here]]
