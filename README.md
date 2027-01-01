# Adam Does Roblox Vault: free AI Roblox game dev vault for Claude Code

**A free Obsidian vault that teaches Claude Code (and other AI coding tools like Codex and Cursor) how to make Roblox games.** Point your AI at it and it already knows Luau, Roblox Studio, the engine services, the Studio MCP and how real game systems are built, before you even ask.

Made by [Adam Does Roblox](https://adamroblox.com). 1,650+ Markdown notes, 4 free Claude skills for Roblox, a beginner FAQ for making Roblox games with AI, free CC0 game assets, rigs and Blender scripts, plus a checked list of AI skills, MCP servers, Studio plugins and open source Luau libraries (with the license for each one, or "none stated"). Free to download on Whop.

![The Adam Does Roblox Vault in Obsidian: every dot is one of the Roblox dev notes, colored by folder](images/free-1-notes.png)

**Official links:** [adamroblox.com/vault](https://adamroblox.com/vault) (what's inside), [Whop](https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/) (free download), and this repo, `github.com/adamdoesroblox/adam-does-roblox-vault` (read the notes).

## download

**Get the full vault (notes + all assets) free on Whop: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/** Download the `.zip`, unzip it somewhere permanent (like `Documents`), then open the folder in [Obsidian](https://obsidian.md) with "open folder as vault".

This repo has the notes, the 4 free skills, the rigs and the Blender scripts, so you can read everything right here on GitHub. The game assets (3D kits, textures, skies, sounds and icons, about 460 MB unzipped) are only in the full download on Whop.

## quick start: make Roblox games with Claude Code

1. Download the vault free from [Whop](https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/) and unzip it.
2. Open the folder in Obsidian (free) to browse it.
3. Open Claude Code in your game's folder, add the vault path to your `CLAUDE.md`, and tell Claude to read `00 Start Here/How to Use This Vault.md` first. Step by step: [How Do I Set Up the Vault with Claude](20%20FAQ/FAQ%20-%20How%20Do%20I%20Set%20Up%20the%20Vault%20with%20Claude.md).
4. Connect Claude to Roblox Studio with Roblox's official plugin / built-in Studio MCP so it can build, test and screenshot inside your place: [Connect AI to Roblox Studio](18%20Free%20Guides/Free%20Guide%20-%20Connect%20AI%20to%20Roblox%20Studio.md).

The vault is built to save your usage: short main notes up top, deep dives only when it needs them.

## free claude skills for roblox

A skill is a folder with steps for one job. Copy it into `.claude/skills` once, then type `/` and its name in Claude Code. These four are in this repo and free:

| skill | say this | what you get |
|---|---|---|
| [adr-one-page-plan](21%20Claude%20Skills/adr-one-page-plan/) | "I have a game idea" | a one-page plan and a grey-block prototype before you build the real thing |
| [adr-playtest-report](21%20Claude%20Skills/adr-playtest-report/) | "test my game" | a real playtest in Studio: PASS, FAIL or NOT TESTED, with proof on every line |
| [adr-remote-and-save-check](21%20Claude%20Skills/adr-remote-and-save-check/) | "can people cheat in my game" | remotes, saving and purchases tested with bad values, worst problem first |
| [adr-learn-my-corrections](21%20Claude%20Skills/adr-learn-my-corrections/) | "I already told you" | the things you keep correcting, saved as short rules after you say yes |

![The free Claude skill adr-playtest-report opened in the vault](images/free-3-skills.png)

How to install them, and what the 14 VIP skills do: [Claude Skills Start Here](21%20Claude%20Skills/Claude%20Skills%20Start%20Here.md).

## whats inside

| folder | notes | what it covers |
|---|---:|---|
| [00 Start Here](00%20Start%20Here/) | 7 | readme, whats new, how to use the vault, vault map, glossary, credits |
| [01 AI Workflow](01%20AI%20Workflow/) | 94 | building a Roblox game with Claude phase by phase, testing and fixing |
| [02 Luau Basics](02%20Luau%20Basics/) | 88 | client vs server, where scripts go, ModuleScripts, tables, types, events |
| [03 Engine Reference](03%20Engine%20Reference/) | 414 | the Roblox services and APIs you actually use, explained short, including player segments from AnalyticsService |
| [04 Systems](04%20Systems/) | 151 | codes, shop, daily rewards, spin wheel, eggs, leaderboards, saving data, rounds, trading, tycoon plots, stealing, combat, offline earnings |
| [05 Security](05%20Security/) | 17 | never trust the client, validating remotes, rate limiting, safe purchases, common exploits |
| [06 UI](06%20UI/) | 51 | phone and console UI, layouts, menus |
| [07 Maps and Building](07%20Maps%20and%20Building/) | 119 | building maps with AI, map layout, terrain, lighting, importing models, streaming |
| [08 Animation and VFX](08%20Animation%20and%20VFX/) | 187 | animations with Claude, the Animation Editor, rigs, particles, beams, sound |
| [09 Game Design](09%20Game%20Design/) | 149 | core loop, the first 30 seconds, retention, economy and pricing curves, genre cheat sheet |
| [10 Monetization](10%20Monetization/) | 25 | passes vs products, pricing, where to put the shop |
| [11 Launch and Live Ops](11%20Launch%20and%20Live%20Ops/) | 38 | pre-publish checklist, game page, thumbnails, ads, analytics, updates and events, a weekly numbers review |
| [12 Prompts](12%20Prompts/) | 18 | copy paste prompts for each build step |
| [13 Assets](13%20Assets/) | 2 | index of the free CC0 assets (files are in the full download on Whop) |
| [14 Debugging and Performance](14%20Debugging%20and%20Performance/) | 40 | reading errors, DataStore and desync bugs, live servers, automated tests, performance |
| [15 Business and Community](15%20Business%20and%20Community/) | 22 | portfolio, commissions and contracts, DevEx, hiring, licenses, moderation, Discord |
| [16 Library](16%20Library/) | 40 | field notes: specific bugs and fixes from real projects |
| [17 VIP Playbooks](17%20VIP%20Playbooks/) | 19 | previews of the VIP playbooks, monthly drops and idea packs |
| [18 Free Guides](18%20Free%20Guides/) | 7 | the 7 free guides (publish your game, prompts, connect AI to Studio, monetize, thumbnails, trending ideas, free tools) |
| [19 Resources](19%20Resources/) | 23 | whats new in Roblox AI tools, AI skills and MCP servers, how to check a skill first, asset licenses, free skies and music, Studio plugins, Luau libraries, YouTube tutorials |
| [20 FAQ](20%20FAQ/) | 24 | straight answers to the questions people ask most about making Roblox games with AI |
| [21 Claude Skills](21%20Claude%20Skills/) | 1 | how to install and use the skills, plus the 4 free skill folders |
| [22 Top Game Research](22%20Top%20Game%20Research/) | 126 | how the biggest Roblox games do their core loop, UI, sounds, VFX and animations, plus genre playbooks and checklists |

117 notes are short previews of VIP notes (they start with a VIP box): the main notes in folders 01 and 04 to 12, and everything in 17. The deep dives in those folders are free.

**Free assets in the full download (CC0, use them in anything, even paid games):** 7 low-poly Kenney kits, 80 textures, 30 skies and 32 models from Poly Haven, a UI pack, 105 game icons in black and white, 230 sound effects, rank and keyboard key icons. Plus R6/R15/animal/weapon rigs and Blender scripts that build models (CC BY 4.0).

## faq: making Roblox games with AI

- [How do I set up the vault with Claude?](20%20FAQ/FAQ%20-%20How%20Do%20I%20Set%20Up%20the%20Vault%20with%20Claude.md)
- [Why do my AI-made Roblox maps look bad?](20%20FAQ/FAQ%20-%20Why%20Do%20My%20AI%20Maps%20Look%20Bad.md)
- [How do I make Roblox UI that doesn't look AI-made?](20%20FAQ/FAQ%20-%20How%20Do%20I%20Make%20UI%20That%20Does%20Not%20Look%20AI-Made.md)
- [How do I let Claude see what it built in Roblox Studio?](20%20FAQ/FAQ%20-%20How%20Do%20I%20Let%20Claude%20See%20What%20It%20Built.md)
- [The Studio MCP stopped working. What now?](20%20FAQ/FAQ%20-%20The%20Studio%20MCP%20Stopped%20Working.md)
- [Can Claude make 3D models for Roblox?](20%20FAQ/FAQ%20-%20Can%20Claude%20Make%203D%20Models%20for%20Roblox.md)
- [Do I need Rojo or Script Sync?](20%20FAQ/FAQ%20-%20Do%20I%20Need%20Rojo.md)
- [Which AI plan should I use for Roblox?](20%20FAQ/FAQ%20-%20Which%20AI%20Plan%20Should%20I%20Use.md)
- [Should I still learn Luau?](20%20FAQ/FAQ%20-%20Should%20I%20Still%20Learn%20Luau.md)
- [I ran ads but nobody plays my game](20%20FAQ/FAQ%20-%20I%20Ran%20Ads%20but%20Nobody%20Plays.md)
- [Can using AI get my Roblox game banned?](20%20FAQ/FAQ%20-%20Can%20Using%20AI%20Get%20My%20Game%20Banned.md)
- [Which AI tool should I use: Claude Code, Codex, Roblox Assistant or Build?](20%20FAQ/FAQ%20-%20Which%20AI%20Tool%20Should%20I%20Use.md)
- [How old do I have to be to use Claude?](20%20FAQ/FAQ%20-%20How%20Old%20Do%20I%20Have%20to%20Be%20to%20Use%20Claude.md)
- [How do I undo what Claude did in Studio?](20%20FAQ/FAQ%20-%20How%20Do%20I%20Undo%20What%20Claude%20Did.md)
- [Claude says it's done, but it isn't](20%20FAQ/FAQ%20-%20Claude%20Says%20It%20Is%20Done%20but%20It%20Is%20Not.md)
- [Why is my Roblox game only for ages 16 and up?](20%20FAQ/FAQ%20-%20Why%20Is%20My%20Game%20Only%20for%20Ages%2016%20and%20Up.md)
- [What can I give away in Roblox codes?](20%20FAQ/FAQ%20-%20What%20Can%20I%20Give%20Away%20in%20Codes.md)
- [All questions](20%20FAQ/FAQ%20Start%20Here.md)

## start here

- [README](00%20Start%20Here/README.md): whats inside
- [What's New - January 2027](00%20Start%20Here/What's%20New%20-%20January%202027.md): every new note, and the Roblox changes from January to May 2027 that can break your game
- [How to Use This Vault](00%20Start%20Here/How%20to%20Use%20This%20Vault.md): set it up and point Claude at it
- [Vault Map](00%20Start%20Here/Vault%20Map.md): every folder and where to start
- [Connect AI to Roblox Studio](18%20Free%20Guides/Free%20Guide%20-%20Connect%20AI%20to%20Roblox%20Studio.md): hook Claude Code into Studio
- [Publish Your Roblox Game](18%20Free%20Guides/Free%20Guide%20-%20Publish%20Your%20Roblox%20Game.md): who can play it, what it costs, and how to open it for all ages
- [What's New in Roblox AI Tools](19%20Resources/What's%20New%20in%20Roblox%20AI%20Tools.md): Studio MCP and Roblox AI updates in 2026, with links
- [Community GitHub Skills and Repos](19%20Resources/Community%20GitHub%20Skills%20and%20Repos.md): Claude skills, MCP servers, Blender and Blockbench pipelines for Roblox, with licenses
- [Free Tools and Resources Starter Pack](18%20Free%20Guides/Free%20Guide%20-%20Free%20Tools%20and%20Resources%20Starter%20Pack.md)
- [Community Resources](19%20Resources/Community%20Resources.md): free skills, plugins, modules and asset sites, with licenses

Links between notes use Obsidian `[[wikilinks]]`, so they work in Obsidian but not on GitHub. Use Obsidian for the full experience.

## is it safe

Its notes (`.md`), images, fonts, 3D files, sounds, a few Blender Python scripts, and skill folders with text, small Luau scripts and JSON. You can open and read every script. They only run if you run them, or if you install a skill and Claude uses it. No `.exe`, no plugins, nothing runs just because you open the vault. The download zip is scanned with Windows Defender before upload. Installing skills from other people? [Check them first](19%20Resources/How%20to%20Check%20a%20Skill%20Before%20You%20Install%20It.md).

## free vs vip

This is the free version. VIP ($10 every 30 days, or $25 once for 90 days, on Whop) has the full versions of the 117 preview notes and 14 more Claude skills (one of them comes with a stud UI kit: shop, inventory, daily rewards, settings, HUD, popup and admin panel): my AI workflow, every system with full code, all the prompts, 14 playbooks (monetization, AI build system, thumbnails, game ideas, launch and ads, porting games to Roblox, AI playtesting, my AI setup, retention fixes, updates and events, TikTok and Shorts, simulator and tycoon blueprint, AI art pipeline for maps, UI and models), a new trends drop every month, private Discord channels and personal feedback on your game: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vip/

| | |
|---|---|
| ![The stud UI kit running in Roblox Studio](images/vip-4-stud-ui.png) | ![The list of 18 Claude skills for Roblox](images/vip-1-skills.png) |
| ![Playbook 04, the Game Idea System](images/vip-2-playbooks.png) | ![The shop system note with its code](images/vip-3-systems.png) |

## updates

New versions come out on Whop: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/

## links

- website: https://adamroblox.com
- discord (help, share your games): https://discord.gg/Y9DvQZGekg
- youtube: https://www.youtube.com/@adamdoesroblox
- tiktok: https://www.tiktok.com/@adamdoesroblox
- instagram: https://www.instagram.com/adamdoesrobloxx
- x: https://x.com/adamdoesrblx
- free vault on whop: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/
- free guides: https://whop.com/adam-does-roblox-llc/free-roblox-ai-guides/
- vip: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vip/
- free Roblox templates and trending games: https://bloxbase.net
- custom Roblox games by my studio: https://sendystudios.net
- portfolio: https://roport.lol/adamdoesroblx

Not affiliated with or endorsed by Roblox Corporation or Anthropic.

---

<sub>**license and credits:** Adam's free notes, the previews and the 4 free skills: CC BY-NC 4.0, share and remix with credit, don't sell them and don't take the names off (CLAUDE.md and AGENTS.md tell AI tools the same). Any code in them is free to use in any game, even paid ones. VIP notes and VIP skills are not in this repo and may not be reposted. About 1,320 deep dive notes, plus the rigs and Blender scripts: [LihFolk Vault V2](https://github.com/lihfolk-cy/v2-vault), edited, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). 125 notes in 22 Top Game Research: [Roblox-Obsidian-Vault by Filhao2019](https://github.com/Filhao2019/Roblox-Obsidian-Vault), edited, MIT (license file in that folder). Kenney, Poly Haven and rhosgfx assets: CC0. Everything in 19 Resources is linked, not copied. Full details: [LICENSE.md](LICENSE.md) and [Credits and Licenses](00%20Start%20Here/Credits%20and%20Licenses.md).</sub>
