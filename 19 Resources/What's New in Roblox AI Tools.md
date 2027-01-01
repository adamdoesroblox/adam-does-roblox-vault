---
tags: [roblox, resources, ai-workflow, mcp, news]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# What's New in Roblox AI Tools

The official Roblox AI and Studio MCP updates in 2026 that matter most when you build with Claude, newest first, with the link to the announcement. Checked December 29, 2026.

> [!info] How to use this note
> Roblox ships AI features fast and many start as **betas** (turn them on in Studio under File > Beta Features). If something here doesn't match your Studio, update Studio and read the linked post. The post always wins over this note.

> [!tip] Short on time? The four that matter most
> 1. Claude can now save and publish your place, so check its permissions first ([[Studio Permissions for Claude]]).
> 2. Claude can change things while a playtest runs.
> 3. Studio keeps running at full speed in the background while Claude works.
> 4. You can read errors from real players and give them to Claude ([[Read Real Player Errors with Claude]]).

## The big picture
- **Studio is now an MCP server.** Claude Code, Codex, Cursor and others can connect to Studio and build, test and screenshot inside your place ([[Connect Claude to Roblox Studio]], [[Free Guide - Connect AI to Roblox Studio]]).
- **The agent can now reach Open Cloud** (game passes, dev products, settings, analytics, badges) with permissions you set per game.
- **The agent can open, save and publish places** since December 16, 2026, if you allow it.
- **Generation tools** (meshes, textures, scenes, avatars, animations) work from Assistant and from your MCP client.
- **Skills** exist on both sides: Roblox Assistant has its own skill format, and Claude Code has skills ([[Community GitHub Skills and Repos]]).

## Studio MCP updates
| Date | What changed | Link |
|---|---|---|
| 2026-12-25 | An agent can also publish a place that already uses Team Create. The steps are in the December 25 update near the top of the post. | https://devforum.roblox.com/t/5035671 |
| 2026-12-18 | **Headless Studio** (early access, very early preview): Studio runs without a window, made for agents and automatic tests. You have to apply for it. See [[Headless Studio with Claude]]. | https://devforum.roblox.com/t/5038555 |
| 2026-12-17 | **Game Server API** (beta): start a Team Test server from outside Studio, run Luau on it and read its logs. It stops after 3 minutes without activity. For experienced devs. | https://devforum.roblox.com/t/5035788 |
| 2026-12-16 | Agents can edit during a playtest (only changes on the Edit side stay), ask you for permissions, and open, save and publish places. They can also build, reload and test plugins. Studio starts with up to 18% less memory and keeps full speed in the background while an agent works, as long as it isn't minimized. | https://devforum.roblox.com/t/5035671 |
| 2026-12-16 | One place can run several Team Tests at once, and agents can start, stop, list and join them. | https://devforum.roblox.com/t/5035727 |
| 2026-12-16 | Creating assets from code is out of beta: `AssetService:CreateAssetAsync` and `CreateAssetVersionAsync`, plus the new `CreatePlatformContentAsync`. Local plugins need **Allow Local Plugins To Create Assets** in File > Studio Settings > Advanced. | https://devforum.roblox.com/t/5035325 |
| 2026-12-03 | More Open Cloud access (older APIs like badges work), new permissions show up live, analytics access back, new auto-loaded `rbx-ugc-validation` skill that explains and fixes UGC upload errors. Roblox said publishing through MCP was next, and it came on December 16. | https://devforum.roblox.com/t/5014640 |
| 2026-11-20 | `screen_capture` can record **video** of a playtest (screenshots are still the default, they're cheaper). `save_place` saves with a version note without publishing. `submit_feedback` lets the agent report tool problems. | https://devforum.roblox.com/t/4998177 |
| 2026-11-04 | New `open_cloud_invoke` tool: the agent can create dev products and game passes, change settings and read analytics, inside the access level you pick per game (Safe, Balanced, Full or Custom). Your login details are never shown to the AI. New skills for Open Cloud and importing models. | https://devforum.roblox.com/t/4975849 , docs: https://create.roblox.com/docs/studio/mcp-open-cloud |
| 2026-08-19 | Every tool call names which Studio window it targets, so several Studios and agents can work at once. Assistant Settings > MCP Servers shows connected clients. Restart your AI client once after Studio updates. | https://devforum.roblox.com/t/4820583 |
| 2026-05-28 | Testing APIs for agents: StudioTestService, VirtualInput, device simulator service. | https://devforum.roblox.com/t/4657854 |
| 2026-04-24 | Quick Connect for MCP clients and a data-model search subagent. | https://devforum.roblox.com/t/4596579 |
| 2026-04-09 | Playtest Agent (beta): a subagent that playtests for you and runs on Roblox's model, not your tokens. | https://devforum.roblox.com/t/4566767 |
| 2026-03-05 | The MCP server is built into Studio, so there's no separate download. Agents can start and stop playtests, click and press keys. | https://devforum.roblox.com/t/4474643 |
| 2026-02-21 | Bring your own Claude, OpenAI or Gemini key to Roblox Assistant. | https://devforum.roblox.com/t/4415631 |

> [!warning] Publishing by AI
> If Claude may publish, a mistake goes live for real players. Let it save, and press Publish yourself. If you do let it publish, make it name the game and the place first and wait for your OK.

## Generation tools (mostly betas)
| Date | Tool | What it does | Link |
|---|---|---|---|
| 2026-11-05 | Prompt to Animation | R15 animations from text (up to about 10 seconds), and converts R6 clips to R15. `/generate_animation` in Assistant or the MCP `generate_animation` tool. Hard moves (sports, swimming) still struggle. | https://devforum.roblox.com/t/4977709 |
| 2026-10-30 | Scene Generation | An editable scene (models, textures, terrain) from a prompt and/or an image. `/generate_scene` or right-click > Generate > Scene. | https://devforum.roblox.com/t/4966611 |
| 2026-10-29 | Prompt-to-Avatar | Game characters (R15) from text, via Avatar Setup, Assistant or MCP. | https://devforum.roblox.com/t/4964945 |
| 2026-10-22 | Text-to-Speech assets | Bake voice lines in Studio with `AssetService:CreateAssetAsync`. | https://devforum.roblox.com/t/4950480 |
| 2026-10-16 | Texture Quality mode | Fast mode: quick 1K colour texture. Quality mode: 4K PBR. Try ideas on Fast, finish on Quality. | https://devforum.roblox.com/t/4938282 |
| 2026-09-23 | Texture tools + Segment Any Mesh | Restyle meshes with generated textures, split imported meshes into parts. | https://devforum.roblox.com/t/4890084 |
| 2026-05-18 | Procedural Models (full release) | 3D models that rebuild themselves when you resize them or change their attributes. `/generate_procedural_model` in Assistant, or ask through the MCP. | https://devforum.roblox.com/t/4642542 |

## Other useful changes
| Date | Change | Why it matters for AI | Link |
|---|---|---|---|
| 2026-12-18 | December recap: 350+ new Open Cloud endpoints, OBJ export (beta) and more | A good page to give Claude when you ask "what's new" | https://devforum.roblox.com/t/5038569 |
| 2026-12-09 | UI particles (full release) | Sparkles and confetti inside menus with the new `ParticleEmitter2D`. Claude may not know it yet, so give it the link | https://devforum.roblox.com/t/4996850 |
| 2026-12-08 | Draft Status (beta) | You can test an image, sound or model before you publish it ([[Check Your Images Before You Upload]]). Animations aren't included yet | https://devforum.roblox.com/t/5023769 |
| 2026-12-07 | Observability | Errors and logs from real players, in Creator Hub > Monitoring. Claude can read them too ([[Read Real Player Errors with Claude]]) | https://devforum.roblox.com/t/5022158 |
| 2026-12-04 | New particle options for detail, warp and erosion (Studio beta) | Better looking effects, but they don't show in published games yet | https://devforum.roblox.com/t/5016333 |
| 2026-12-01 | Web Play (public beta, rolling out slowly) | People can play games in Chrome on Windows, Mac and Android without installing Roblox. More players on weak devices, so keep your game light | https://devforum.roblox.com/t/5011667 |
| 2026-11-18 | Copy and paste instances as JSON | Paste AI-made JSON straight into Studio to create or batch-edit instances, attributes and tags | https://devforum.roblox.com/t/4996012 |
| 2026-10-16 | Device Simulator and Network Simulator (full release) | Test your UI on phone sizes and your game on a slow connection | https://devforum.roblox.com/t/4861695 |
| 2026-09-01 | Auto-generated publish notes | Version notes written for you on publish | https://devforum.roblox.com/t/4844461 |
| 2026-07-09 | Creator-authored Assistant skills | Write your own skills for Roblox Assistant (`/rbx-create-skill`) | https://devforum.roblox.com/t/4728447 , docs: https://create.roblox.com/docs/assistant/skills |
| 2026-06-17 | Script Sync (full release) | Your scripts as real files on disk without Rojo, so Claude Code can edit them as files ([[FAQ - Do I Need Rojo]]) | https://devforum.roblox.com/t/4688454 , docs: https://create.roblox.com/docs/scripting/sync |

Changes that aren't about AI, like the avatar joint upgrade on February 18, 2027 and the new pre-roll ads, are in [[What Changed on Roblox - December 2026]].

## Skills inside Roblox Assistant
Assistant loads these by itself when they fit, or you type `/` and the name. They're made by Roblox, so there's nothing to install.

| Skill | Use it when |
|---|---|
| `rbx-debug` | Something is broken and you don't know why |
| `rbx-perf-profiling` | The game lags |
| `rbx-scene-analysis` | You want to know which parts of your map are heavy |
| `rbx-device-simulator-lua` | You want to see your UI on phone, tablet and console |
| `rbx-unit-test` | You want small tests for your code |
| `rbx-docs-search` | You want an answer from the official docs |
| `rbx-instrument-analytics` | You want to measure what players do ([[Analytics Basics]]) |
| `rbx-configs-experimentation` | You want to test two versions against each other |
| `rbx-create-skill` | You want to save your own way of working as a skill |

You can write your own too. The name can't start with `rbx-`. Full list: https://create.roblox.com/docs/assistant/skills

## Coming next (announced, not shipped)
- **NPC behaviour from prompts, and branch and merge:** from the RDC 2026 and fall roadmap posts. Track them at https://create.roblox.com/updates/roadmap .
- **Headless Studio for everyone:** it's early access only right now (see above).
- **More AI building tools:** Roblox bought two AI companies, Customuse and Flowstate, in December 2026. The new features aren't out yet: https://about.roblox.com/newsroom/2026/12/roblox-expands-ai-capabilities-through-acquisition-of-customuse-and-flowstate

## Also worth knowing
- **Roblox Build** is a separate prompt-to-game tool on mobile, inside the Roblox app. It's simpler than Studio + Claude and gives you less control: https://create.roblox.com/docs/ai/build
- **AI training opt-out:** Creator Hub has data-sharing settings for whether your work can be used to train Roblox AI ([[FAQ - Can Using AI Get My Game Banned]]).
- **OpenGameEval** is Roblox's own test of AI models on Studio tasks. Its leaderboard was last changed on June 10, 2026, so the newest models aren't on it: https://github.com/Roblox/open-game-eval
- Official overview of every AI feature: https://create.roblox.com/docs/ai/accelerated-workflows

## Related
- [[Connect Claude to Roblox Studio]]
- [[Free Guide - Connect AI to Roblox Studio]]
- [[Studio Permissions for Claude]]
- [[Community GitHub Skills and Repos]]
- [[FAQ - The Studio MCP Stopped Working]]
- [[Community Resources]]
