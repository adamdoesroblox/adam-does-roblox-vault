---
tags: [roblox, start-here, how-to]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# How to Use This Vault

How to set this vault up and get Claude to use it while you build your Roblox game.

## 1. Open it in Obsidian
1. Download Obsidian (free) from https://obsidian.md
2. Unzip the vault somewhere easy, like `Documents`.
3. In Obsidian: **Open folder as vault** and pick the `Adam Does Roblox Vault` folder (with VIP it's called `Adam Does Roblox Vault VIP`). Unzipping often makes a folder inside a folder: pick the one that has `00 Start Here` directly inside.
4. Open [[Vault Map]] to see what's where.

Obsidian may ask if you trust the vault. This vault has no plugins, so there is nothing to turn on.

## 2. Read it yourself (the quick way)
- New to Roblox scripting? Read [[Luau Cheat Sheet]], [[Client vs Server]] and [[Where Scripts Go]] first.
- Making a game? Go in this order: [[Core Loop]] -> [[Build in Phases]] -> [[Player Data Saving]] -> the systems you need -> [[Pre-Publish Checklist]] -> [[Free Guide - Publish Your Roblox Game]].
- Each main note is short. Open its `Deep Dives` folder when you want the full detail. In the free vault some main notes are only previews, so read the `Deep Dives` for those.
- Used the vault before? [[What's New - January 2027]] lists every new note. [[FAQ - How Do I Update to the New Vault]] shows how to switch without losing your own notes.

## 3. Let Claude read it (the powerful way)
The vault is plain `.md` files, so Claude can read it directly. You have to be 18 or older for a Claude account. Younger? [[FAQ - How Old Do I Have to Be to Use Claude]] shows what you can use instead.

**Claude Code (recommended, needs a [[FAQ - Which AI Plan Should I Use|paid Claude plan]]):**
1. Keep the vault folder somewhere fixed on your computer.
2. In your game's project folder, add a `CLAUDE.md` file. Start from [[CLAUDE.md Starter]]. That one is a preview in the free vault, so there you start with the lines below.
3. Add a line telling Claude where the vault is and when to use it, for example:

```
Roblox reference notes are in <path to Adam Does Roblox Vault>.
Use "00 Start Here/Vault Map.md" to find the right note.
Before building a system, read the notes for it in "04 Systems/Deep Dives".
Before using a Roblox service, read its card in "03 Engine Reference".
Read only the 1 to 3 notes the current task needs.
Notes tagged vip-locked are short previews. Say so, don't guess the rest.
```

4. When you ask for something, name the note: "Build the daily rewards system. Follow [[Daily Rewards System End to End]] from the vault."

Don't want to write the file yourself? Step 4 of [[Free Guide - Connect AI to Roblox Studio]] has a prompt that does it, and a check that it worked.

**Claude in the browser or desktop app:** attach the notes you need to the chat (drag the `.md` files in). Two or three notes is enough. Don't attach the whole vault.

Stuck? The step-by-step for beginners (and the mistakes people make, like uploading the zip into a chat) is in [[FAQ - How Do I Set Up the Vault with Claude]].

## 4. Don't burn your usage
- Point Claude at **one or two notes**, not whole folders. The main notes are short on purpose.
- Many deep dives start with a **TL;DR** box. Tell Claude "read the TL;DR first, only read more if you need it."
- More tips: [[Saving Usage and Tokens]].

## 5. Copy-paste prompts
Every step of making a game has a ready prompt in `12 Prompts`, like [[Prompt - Plan a Game]] and [[Prompt - Fix a Bug]]. Those are VIP. The free prompts, from idea to playtest, are in [[Free Guide - AI Roblox Game Prompts]]. Every phase has an empty prompt, the same one filled in, and the vault note or skill that goes with it. The notes in `12 Prompts/Skills` explain ten bigger jobs, like a security review, and how to let Claude make a skill out of them: [[Skills Start Here]].

## 6. Add the Claude skills
Ready-made skills are in `21 Claude Skills`. Four come with the free vault, and VIP has all 18. A skill gives Claude the same steps every time you plan, build, test or launch.

They do nothing while they sit in the vault. You copy the skill folders into Claude Code once, then type a name like `/adr-playtest-report`. How to install them, and which one to use when: [[Claude Skills Start Here]].

## 7. Use the free assets
Textures, skies, models and icons are in `13 Assets`. See [[Assets Index]] for what's there and [[Importing Assets into Roblox]] for how to get them into Studio.

## Rules of thumb
- Roblox changes its APIs. If a note and the Creator Docs disagree, **the Creator Docs win**.
- Always test in Studio. Notes help Claude make fewer mistakes, they don't replace testing ([[The Test Loop]]).
- Make it your own. Ideas are free, copying someone's game 1:1 is not ([[Porting a Game Idea the Right Way]]).

## Related
- [[README]]
- [[Vault Map]]
- [[CLAUDE.md Starter]]
- [[Saving Usage and Tokens]]
- [[Assets Index]]
