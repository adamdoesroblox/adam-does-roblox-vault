---
tags: [roblox, free-guide, ai-workflow]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Guide - Connect AI to Roblox Studio

Hook Claude Code or Codex straight into Studio so the AI can build and test your game.

By Adam | @adamdoesroblox

## What this does

Roblox Studio has an MCP server built in. MCP lets an AI coding tool like Claude Code or Codex plug straight into Studio. Once it's connected, the AI can see your game, read and edit scripts, run code, and even press Play to test it. No more copy-pasting code back and forth.

## What you need

- The latest version of Roblox Studio. Update it first, older versions don't have this.
- An AI coding tool: Claude Code (needs a paid Claude plan) or Codex (comes with ChatGPT; the [pricing page](https://developers.openai.com/codex/pricing) lists the terminal version from Plus and up, and the free plan gets a small amount in the desktop app, not for everybody yet). Claude is for ages 18 and up. ChatGPT is for ages 13 and up, and under 18 you need a parent's OK. More on prices and age rules: [[FAQ - Which AI Plan Should I Use]]. Other tools like Cursor, Gemini CLI and VS Code work too.
- A test place you don't mind the AI editing while you learn.

> [!tip] Tip
> ChatGPT or Claude in a web browser or on your phone can't reach Studio. You need an app on the same computer as Studio.

## Fastest way: Roblox's official plugin (Claude Code or Codex)

Roblox now has an official plugin that sets everything up for you. If you use Claude Code or Codex, start here. If it doesn't work for you, use Steps 1 to 3 below instead.

**Claude Code:** type `/plugin`, search **Roblox Studio**, and install it.

**Claude desktop app:** go to **Customize**, then **Plugins**, find **Roblox Studio**, and install it.

**ChatGPT desktop app:** open **Plugins**, find **Roblox Studio**, install it and start a new chat.

**Codex in a terminal:** run this, then open `/plugins`, install **Roblox Studio** and type `/new` for a new chat:

```bash
codex plugin marketplace add Roblox/roblox-studio-agent-plugin
```

Then ask your AI:

```text
Get me set up with Roblox Studio.
```

It checks what's missing, opens Studio if needed, and tells you exactly where the one switch is that you need to turn on. To check it worked, ask "list my open Roblox Studio windows". It should name the place you have open. If it does, skip to Step 4.

Official page: https://github.com/Roblox/roblox-studio-agent-plugin

## Step 1: Turn on the MCP server in Studio

1. Open Roblox Studio and sign in. Open your place too, so you can see what the AI does.
2. Open the **Assistant** panel.
3. Click the **...** menu, then **Manage MCP Servers**. Don't see it? Look under **...** > **Settings** > **MCP Servers**. The name depends on your Studio version.
4. Turn on **Enable Studio as MCP server**.

Once it's on, Studio shows you a quick connect option and setup steps for different AI tools.

## Step 2: Connect your AI (easy way)

Use Quick connect if your tool is listed. It supports Claude Code, Codex CLI, Claude Desktop, Cursor, Gemini CLI, Antigravity and VS Code.

1. Stay on the page from Step 1. (Lost it? **Assistant Settings**, then **MCP Servers**.)
2. Open the **Quick connect** dropdown.
3. Turn on the tool you use.
4. Close your AI tool completely and open it again.

> [!tip] Tip
> Don't see your tool in the list? Install it first, then restart Roblox Studio.

## Step 2 (backup): Connect with a command

If quick connect doesn't work, add the server yourself. Open a terminal and paste the command for your setup.

### Claude Code

**Windows**

```bash
claude mcp add --scope user Roblox_Studio -- cmd.exe /c %LOCALAPPDATA%\Roblox\mcp.bat
```

**Mac**

```bash
claude mcp add --scope user Roblox_Studio -- /Applications/RobloxStudio.app/Contents/MacOS/StudioMCP
```

`--scope user` makes it work in every project folder. Without it, Claude only sees Studio in the folder where you ran the command.

### Codex

**Windows**

```bash
codex mcp add Roblox_Studio -- cmd.exe /c %LOCALAPPDATA%\Roblox\mcp.bat
```

**Mac**

```bash
codex mcp add Roblox_Studio -- /Applications/RobloxStudio.app/Contents/MacOS/StudioMCP
```

Restart your AI tool after adding it.

## Step 3: Check it worked

1. In Studio, open **Assistant**, then **...**, then **Manage MCP Servers**.
2. Look for the green indicator. It shows how many AI tools are connected. (Claude Code is one tool.)
3. Send your AI this test prompt:

**Copy this prompt**

```text
Use the Roblox Studio MCP to list what's in my game.
Tell me what's in Workspace and ServerScriptService,
then create a part called "TestPart" in Workspace.
```

If a TestPart shows up in Studio, you're connected. You can delete the part again.

## Step 4: Give the same AI the free vault

Your AI can reach your game now. Next, give it good notes to work from. The free Adam Does Roblox Vault is a folder full of plain text notes about making Roblox games. Claude Code, Codex, Cursor and Gemini CLI can read that folder straight from your computer. You don't upload it anywhere.

1. Download the free vault (about 400 MB): https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/
2. Unzip it into a folder that won't move, like `Documents`. Don't leave it in Downloads.
3. Open the vault folder. You should see `00 Start Here` right away. If you see one more folder with the same name, open that one. That's the folder you need.
4. Get its path, which is the address of the folder on your computer. On Windows, right-click the folder and pick **Copy as path**. On a Mac, just write where it is, like "the Adam Does Roblox Vault folder in my Documents".
5. In your AI tool, open the project folder of your game. In the Claude desktop app you do that in the **Code** tab. No folder yet? Make an empty one with the name of your game.
6. Copy this prompt, swap the part in [brackets] for your path, and send it. Your AI fills in the rest. Codex or Cursor? Write `AGENTS.md` instead of `CLAUDE.md` before you send it. Gemini CLI? Write `GEMINI.md`, and start it each time with `gemini --include-directories "[path to your vault folder]"`, because it only opens folders you add.

**Copy this prompt**

```text
My Roblox notes are in this folder: [path to your vault folder]

Put the lines below in a file called CLAUDE.md in this project folder.
If that file is already there, add them at the end. Fill in the real path.
Then show me the file.

Roblox reference notes are in <path to the vault folder>.
Use "00 Start Here/Vault Map.md" to find the right note.
Before building a system, read the notes for it in "04 Systems/Deep Dives".
Before using a Roblox service, read its card in "03 Engine Reference".
Read only the 1 to 3 notes the current task needs.
Notes tagged vip-locked are short previews. Say so, don't guess the rest.
```

Your AI reads this file at the start of every new chat, so you do this once for each game.

- **It asks if it may open the vault folder?** That's normal, because the folder is outside your project. Check the name, then say yes.
- **Don't drop the `.zip` into a chat.** The AI can't do anything useful with it.

### Check that it reads the vault

Start a new chat in the same project folder and send this:

**Copy this prompt**

```text
Don't change anything in my game. Answer from my Roblox notes.
1. Which note explains where scripts go in Studio? Give me the file name.
2. Where do I put the script that gives players coins, and why there?
3. What happens if I put a LocalScript in that same place?
```

| You asked | A good answer |
|---|---|
| 1. Which note? | `Where Scripts Go.md`, in the folder `02 Luau Basics` |
| 2. Where does the coin script go? | ServerScriptService, because the server decides who gets coins, not the player's device |
| 3. And a LocalScript there? | It never runs, and you don't even get an error |

No file name in the answer? Then your AI probably answered from memory. Check the path in your `CLAUDE.md`, `AGENTS.md` or `GEMINI.md`, check that you opened the right project folder, and ask again in a new chat. The long version with the most common mistakes: [[FAQ - How Do I Set Up the Vault with Claude]].

Did both checks work? Now go grab [[Free Guide - AI Roblox Game Prompts]]. Already have an idea? Start with Phase 1. No idea yet? Start with Phase 0.

## What the AI can do once connected

- Read, create and edit scripts
- Explore your game's Explorer tree and properties
- Run Luau code in Studio
- Start and stop Play to test your game and read the Output window
- Take screenshots of the viewport and move your character
- Search and insert assets from the Creator Store
- Record a short video of a playtest, and save your place with a version note (added November 2026)
- Create game passes and dev products, change settings and read analytics, only with the permissions you give it per game (added November 2026)
- Open and close places, and change your place while a playtest runs (added December 2026)
- Generate meshes, textures, scenes, avatars and animations (some are betas)

Roblox adds tools often. The full list with dates is in the free vault: [[What's New in Roblox AI Tools]].

## Choose what it's allowed to do

Click **MCP** in the bottom-right corner of Studio, then open the **MCP Permissions** tab. Every game starts on **Balanced**, which is fine for most people. If you're new to this, you can pick **Safe**, which only allows low-risk things. Don't pick **Full access**: it lets the AI do things that cost Robux, touch your players or publish to your live game. ([Roblox docs](https://create.roblox.com/docs/studio/mcp-open-cloud))

If the AI needs something that's switched off, it can ask you. Nothing changes until you say yes in Studio.

## Troubleshooting

- Restart both Roblox Studio and your AI tool. This fixes most problems.
- Make sure Studio is updated and the MCP server toggle is still on.
- If you used a JSON config, check for a missing comma or bracket. One typo breaks the whole file.
- Don't minimize Studio while the AI works. It can sit behind other windows.
- Close extra Studio windows if the AI is editing the wrong place.
- Still stuck? Full checklist: [[FAQ - The Studio MCP Stopped Working]].

> [!warning] Watch out
> The AI can reach **every place your account can open**, even one that isn't on your screen, and change things there. Only connect AI tools you trust, always say which place it should work in, and save a copy of your game before big changes.

## Want more power?

Some devs use community-made MCP servers with extra debugging tools. They can be great, but they run code on your computer, so check that they're popular and recently updated before you install one. The official plugin or the built-in server is the safest place to start. Watch out for new GitHub repos named like "Best Roblox MCP Server 2026" with no license and an .exe to download: those are malware.

A list of trusted free tools, skills and plugins is in the free Adam Does Roblox Vault: [[Community GitHub Skills and Repos]].

## Use it with the free vault

The vault helps you with what comes after this guide: the connection acts up, the AI says "done" too early, or it breaks something.

| When you're here | Open this in the vault | What it gives you |
|---|---|---|
| The connection stopped working | [[FAQ - The Studio MCP Stopped Working]] | A checklist. Start at the top |
| The AI asks for a permission | [[FAQ - Is It Safe to Let Claude Manage My Game]] | Which switches to leave off, and why |
| You can't tell what it built | [[FAQ - How Do I Let Claude See What It Built]] | Prompts that make it take a screenshot and read the errors |
| It says "done", but it isn't | [[FAQ - Claude Says It Is Done but It Is Not]] | A prompt that asks for proof, and the usual reasons |
| It broke something | [[FAQ - How Do I Undo What Claude Did]] | How to get back one script or the whole place |
| You want your game tested | The skill `adr-playtest-report` | A playtest with PASS, FAIL or NOT TESTED on every line |

A skill does nothing until you copy its folder into your AI tool. The steps are in [[Claude Skills Start Here]].

Send this before your first real job. It's a safe first look: the AI reads three notes, looks at your game and changes nothing.

**Copy this prompt**

```text
Read only these three notes in my Adam Does Roblox Vault folder:
- 02 Luau Basics/Where Scripts Go.md
- 20 FAQ/FAQ - How Do I Let Claude See What It Built.md
- 20 FAQ/FAQ - How Do I Undo What Claude Did.md

Then look at my game through the Studio connection. Don't change anything.
1. Name the place you see. If more than one is open, ask me which one.
2. List the scripts. Tell me if one is in a spot where it can't run.
3. Take a screenshot and tell me in two sentences what you see.
4. Tell me how I get my game back if a change goes wrong.
For 2 and 4, say which note you used. Then wait for my first job.
```

Get the vault here (free): https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/

Stuck? Ask in the help channel of the Adam Does Roblox Discord. Follow @adamdoesroblox for more free resources.

*Not affiliated with or endorsed by Roblox Corporation, Anthropic, or OpenAI.*

## Related

- [[Free Guide - AI Roblox Game Prompts]]
- [[FAQ - How Do I Set Up the Vault with Claude]]
- [[Built-In Studio MCP vs Community MCP Servers - Migration Guide]]
- [[MCP Workflows for Scripting and Debugging]]
