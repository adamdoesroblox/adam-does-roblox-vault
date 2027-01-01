---
tags: [roblox, faq, setup, ai-workflow]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - How Do I Set Up the Vault with Claude

Step by step for complete beginners: what to download, where to put it, and how to get Claude to actually use it.

## The short answer
1. Unzip the vault into a folder that won't move (for example `Documents/Adam Does Roblox Vault`). The right folder has `00 Start Here` directly inside. Unzipping often makes a folder inside a folder.
2. Use **Claude Code** (in the Claude desktop app's Code tab, or in a terminal) and give it that folder.
3. Tell Claude to read `00 Start Here/How to Use This Vault.md` first, then only the notes it needs.

That's it. You don't upload the vault anywhere.

## Mistakes people make
| Mistake | Why it doesn't work | Do this instead |
|---|---|---|
| Uploading the `.zip` into a chat | Chat can't usefully read a 400 MB zip full of models and textures | Unzip it and point Claude Code at the folder |
| Attaching all the PDFs and every note | Fills Claude's memory and burns your usage before you start | Give it 1-3 notes for the task you're on |
| Leaving it in Downloads and then deleting Downloads | Claude loses the path | Put it somewhere permanent |
| Opening a random note in the middle | You miss how the vault is laid out | Start at [[Vault Map]] |

## Option A: Claude Code (best)
You need a paid Claude plan, and you have to be 18 or older. Not you? [[FAQ - Which AI Tool Should I Use]].

1. Install the Claude desktop app and open the **Code** tab (or install Claude Code in a terminal).
2. Open your game's project folder. No folder yet? Make an empty one with the name of your game.
3. Add a `CLAUDE.md` file to your project, or ask Claude to make it. Start from [[CLAUDE.md Starter]]. In the free vault that's a preview, and the lines in step 4 are enough to start.
4. Add these lines to it, with your own path (on Windows: right-click the vault folder > **Copy as path**). Step 4 of [[Free Guide - Connect AI to Roblox Studio]] has a prompt that does this for you:

```
Roblox reference notes are in C:/Users/<you>/Documents/Adam Does Roblox Vault
Use "00 Start Here/Vault Map.md" to find the right note.
Before building a system, read the notes for it in "04 Systems/Deep Dives".
Before using a Roblox service, read its card in "03 Engine Reference".
Read only the 1 to 3 notes the current task needs.
Notes tagged vip-locked are short previews. Say so, don't guess the rest.
```

5. Connect Claude to Studio so it can build inside your place: steps 1 to 3 of the same guide.
6. Ask for one thing at a time and name the note: "Build daily rewards. Follow the note Daily Rewards System End to End in the vault." Don't know what to ask? [[Free Guide - AI Roblox Game Prompts]] has a prompt for every phase, and says which note goes with it.
7. Optional: add our Claude skills, so Claude follows the same steps every time you test or plan. Four of them are free: [[Claude Skills Start Here]].

## Option B: Claude chat (claude.ai or the app's Chat tab)
- Chat can't open folders on your computer, so drag in only the notes you need for this task (two or three `.md` files).
- If you use **Projects**, add a small set of notes you use every time (for example [[Luau Cheat Sheet]], [[Client vs Server]], [[Where Scripts Go]]). Don't add the whole vault.
- Chat can't build in Studio by itself. You copy the code into Studio yourself. For building straight into Studio, use Option A.

## Option C: other AI tools
The notes are plain Markdown, so any tool that can read files works (Cursor, Codex, Gemini CLI and others). Give it the same lines as above, but in the file that your tool reads:

| Tool | File in your project folder |
|---|---|
| Codex, Cursor | `AGENTS.md` |
| Gemini CLI | `GEMINI.md`. Start it with `gemini --include-directories "<path to the vault folder>"`, because it only opens folders you add |

## Do I need Obsidian?
No. Obsidian is only for **you** to read the notes nicely (links, search, graph). Claude reads the `.md` files directly. Get it free at https://obsidian.md if you want to browse.

## Make the vault yours
Keep a small vault (or folder) for your own game too. Have Claude research what you want, save the findings there, and write down every style or mechanic you approve. Next session it already knows your game: [[Community Tips for Building with AI]].

## Check it worked
Start a new chat and ask: "Which note in my Roblox notes explains where scripts go in Studio? Give me the file name." The right answer is `Where Scripts Go.md`, in the folder `02 Luau Basics`. No file name? Then it answered from memory: check the path in your `CLAUDE.md` and try again.

## Related
- [[How to Use This Vault]]
- [[CLAUDE.md Starter]]
- [[Saving Usage and Tokens]]
- [[Free Guide - Connect AI to Roblox Studio]]
- [[FAQ Start Here]]
