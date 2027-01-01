---
tags: [roblox, resources, ai-workflow, skills]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Community GitHub Skills and Repos

Claude skills, MCP servers and starter projects for Roblox, from GitHub and the dev Discords. Links and licenses were checked on December 29, 2026. Most have an open license. The few that don't say so in the License column.

> [!info] Links, not copies
> Install from each project's own GitHub page so you get the latest version and the real license file.

> [!tip] Don't install the whole page
> The best pick is at the top of each table. If you only want three things, read [[Which AI Skill Pack Should I Install]]. Do the [[How to Check a Skill Before You Install It|5 minute check]] on everything. "New" means it's only weeks old and few people have tested it.

## Start here: Roblox's official plugin for Claude
| Repo | Link | What it does | License |
|---|---|---|---|
| **Roblox Studio (official)** | https://github.com/Roblox/roblox-studio-agent-plugin | Roblox's own plugin for AI assistants. In Claude Code run `/plugin`, search **Roblox Studio** and install it (Claude desktop: Customize > Plugins). Then ask "get me set up with Roblox Studio" and it walks you through the rest. | MIT |

This is now the easiest way to connect Claude to Studio ([[Connect Claude to Roblox Studio]]). The older official `studio-rust-mcp-server` repo is archived, so use the plugin instead.

## Claude skills for Roblox
Pick **one** of the first three. They teach the same topics, so two together only cost tokens.

| Repo | Link | What it does | License |
|---|---|---|---|
| **roblox-brain** | https://github.com/tabooharmony/roblox-brain | 23 short skills with the Roblox facts Claude gets wrong. Can also be added to Studio's own Assistant. v3 is a full rewrite, follow its upgrade steps if you had v2. Claude often skips skills, so add the `CLAUDE.md` lines from its README. | MIT |
| **roblox-skills** (EL4CTEO) | https://github.com/el4cteo/roblox-skills | 23 skills: code, data, gameplay, UI, testing. Has install steps for Claude Code, Codex, Cursor and many more. | MIT |
| **SyphoDev Roblox AI Skills** | https://github.com/SyphoDev-yt/roblox-ai-skills | 18 skills that also cover art: maps, 3D models, VFX, sound, animation, cutscenes, game ideas. | Custom: free to use, also in games that earn Robux. No selling, no paid bundles |
| **roblox-dev** | https://github.com/ivar-anon/roblox-dev | A small Claude Code plugin for security, DataStores, performance and architecture, with a reviewer agent. | MIT |
| **kogical skills** | https://github.com/kogical/skills | Teaches the newer Roblox systems: Input Action System, Character Controller Library, Audio API, Server Authority. New. Skip the folders that aren't about Roblox. | MIT |
| **RoDesigner skills** | https://github.com/RoDesignerAI/roblox-skills | 27 skills from planning to release. They mention RoDesigner's own service, but work without it. | MIT (text). Don't reuse its style pictures |
| **roblox-dev-skill** | https://github.com/MSayib/roblox-dev-skill | One skill that makes your agent a Roblox expert: Luau, architecture, common mistakes. | MIT |
| **roblox-skills (34 skills)** | https://github.com/AshExplained/roblox-skills | Skills for ideas, Luau architecture, gameplay systems and more. | MIT |
| **roblox-suite** | https://github.com/nonlooped/roblox-suite | A skill set focused on modern, non-deprecated Luau. | MIT |
| **ro-engineer** | https://github.com/excaldev/ro-engineer | Specialised skills for Roblox engineering tasks. | MIT |
| **roblox-agent-skills** | https://github.com/afrxo/roblox-agent-skills | Small set of Agent Skills for Roblox dev. | MIT |
| **RoClicks skills** | https://github.com/zriptic/roclicks-skills | 6 Claude Code skills (game pipeline, UI maker, VFX, trailer and more) from the RoClicks site. Small, so read each SKILL.md before installing. Skip the tip about rebuilding another game's map from a video: that's copying. | MIT |
| **Oddblock skills** | https://github.com/ralstonraphael/oddblock-skills | Cartoon-style models, animals, animation, cinematics and more. | 26 folders are MIT up to [this version](https://github.com/ralstonraphael/oddblock-skills/tree/a6bd642c0ec3beec00e985bb937f548bd1f19a40). Newer ones have their own license: free, but never in anything paid |
| **roblox-i18n-skill** | https://github.com/WhoIsTyfur/roblox-i18n-skill | Translates your game's text and has a second agent check it. Start with one language, since many agents use many tokens. | MIT |

### Skills for one job
| Repo | Link | What it does | License |
|---|---|---|---|
| **roblox-game-feel** | https://github.com/guus6457/roblox-game-feel | One page that reviews hits, camera shake, buttons, sounds and rewards. | MIT |
| **Xyzin's R6 Animation skill** | https://github.com/XyzinNyan/Xyzins-R6-Animation-skill | R6 animation with timing rules for hits and swings. Needs Python. | MIT |
| **animate-roblox-characters** | https://github.com/dillydog580/animate-roblox-characters | R6/R15 animations made with Blender through Claude. | MIT |
| **KanzeroG VFX animation** | https://github.com/KanzeroG/roblox-vfx-animation | Builds an effect and its animation from one sentence and checks it with screenshots. Two example folders hold values measured from other people's effects, so don't copy those. | MIT |
| **vfxmith** | https://github.com/Frxctured/roblox-vfxmith | Studies how effects are layered. Its big effect pack was collected from Discords and the Creator Store without licenses, so learn from it, but don't put the pack in your game. Always use the newest version: the author found bad scripts in the old community files and removed them. | Plugin MIT, pack not covered |
| **get-references** | https://github.com/flabagizza/get-references | Makes Claude look at real pictures before it models anything. It saves reference pictures to your PC after asking you. New. | MIT |
| **vibecheck** | https://github.com/flabagizza/vibecheck | For sounds: Claude works out what "premium" or "cozy" means before it picks a sound. Its checks need ffmpeg. New. | MIT |
| **virality-skills** | https://github.com/Intelfy-Co/virality-skills | Shows what thumbnails in your genre have in common, and has VFX and animation search. Searches go to the maker's website, and uploaded videos can be kept and used for training. Its UI pack part is offline. | MIT (code only) |
| **roblox-design-critic** | https://github.com/arcade-kitten/roblox-design-critic | Five text-only skills that review your game like a strict designer. New. | MIT |
| **roblox-monetize** | https://github.com/rpatty-dev/roblox-monetize | Creates passes and products from a list. Its guide tells you to allow every IP address on your API key. Don't: allow only your own IP, and delete the key after. | MIT |

### General skills that help with games too
| Repo | Link | What it does | License |
|---|---|---|---|
| **mattpocock/skills** | https://github.com/mattpocock/skills | Take **grill-me** (asks you questions until the plan is clear), **handoff** (a note for the next session) and **diagnosing-bugs**. | MIT |
| **superpowers** | https://github.com/obra/superpowers | Take **systematic-debugging** and **verification-before-completion** (Claude must show proof before it says done). | MIT |
| **planning-with-files** | https://github.com/OthmanAdi/planning-with-files | Keeps goal, notes and results in three files so work survives a reset. Ignore the ads in its README. The plugin version also adds hook scripts. | MIT |
| **context7** | https://github.com/upstash/context7 | Looks up current docs, Roblox included. Your questions go to their server. [[Give Claude the Official Docs]] works without an account. | MIT (client only) |
| **claude-watch-video** | https://github.com/MarcinSufa/claude-watch-video | Lets Claude look at frames from a video file. Ask about one short moment, because frames use many tokens. | MIT |
| **game-plan-map** | https://github.com/todorovmike/game-plan-map | Turns a game idea into a labelled top-down map picture. Needs Python, Chrome and Blender. Tested on Mac only. New. | MIT |

## UI skills and kits
| Repo | Link | What it does | License |
|---|---|---|---|
| **figma-to-roblox-ui** | https://github.com/xtrair/figma-to-roblox-ui | A Claude skill that turns Figma frames into Roblox UI using Scale and anchor points, so it works on phones. | MIT |
| **Stud UI Clean** | https://github.com/TemporaryLooker22/Stud-UI-Clean-Roblox | A skill + tested Luau kit for chunky stud-style simulator UI. Built for Claude Code (other agents may skip the skill). The look was measured from a released game and some pictures belong to that game's creator, so change the colours and use your own art. In our test 12 pictures were private and didn't load. | MIT (code) |
| **roblox-ui-skill** | https://github.com/isaiahagi/roblox-ui-skill | Design rules for Roblox UI. The author says the newer tools in it haven't been run yet. | MIT |
| **3d-ui-pack** | https://github.com/momentumcash/3d-ui-pack | Menus that float in 3D and tilt with the mouse: HUD, shop, pet index, daily rewards. It's display only, so you write the saving and the server checks. | MIT |
| **roblox-ui-kits** | https://github.com/EvannT-acc/roblox-ui-kits | Ready menus, HUDs, shops and skill trees as model files. Check every script inside first. | MIT |
| **Steal a Template** | https://github.com/imafreakandyalldontknowit67/steal-a-template | Editable UI kits for people and AI agents. Its docs say which files are really MIT, so read that page. | MIT, with exceptions |
| **UI Sentinel** | https://github.com/realmadafaka/ui-sentinel-roblox | Studio plugin that shows your UI at six screen sizes and marks cut-off text and small buttons. Alpha version. | MIT |
| **penui** | https://penui.dev | Lets Claude build UI from ready-made packs. | **Mostly paid.** Free plan: 4 packs and about 4 screens a month. Paid from 12.99 euros a month |

## Studio connection
| Repo | Link | What it does | License |
|---|---|---|---|
| **robloxstudio-mcp** | https://github.com/Chrrxs/robloxstudio-mcp | A community MCP server for Studio: playtest control, screenshots, input, multiplayer testing and runtime debugging. Start it with `--compact` or `--defer-tools` to use fewer tokens (v3.7.0 or newer). | MIT |
| **rbx-studio-mcp** | https://github.com/EL4CTEO/rbx-studio-mcp | Community Studio MCP with undo-safe batched script edits, real input in playtests, screenshots, and syncing scripts to disk. v1.5.0 (December 28, 2026) fixes the plugin not connecting, so update and install the plugin again. It can publish your game: keep that permission off. | MIT |
| **roblox-studio-mcp-doctor** | https://github.com/edemarest/roblox-studio-mcp-doctor | Finds and fixes common "Studio MCP won't connect" problems ([[FAQ - The Studio MCP Stopped Working]]). | MIT |
| **BloxBot** | https://github.com/paralov/app-bloxbot-ai | Desktop app that connects Claude, ChatGPT or other models to Studio, with your Explorer in the chat. Get it only from its GitHub releases. It sends usage data by default, and its own site says using your Claude login with it is at your own risk. If Windows blocks a file, don't turn your antivirus off for it. | MIT |
| **Studio Lite** | https://github.com/PookiePepelsss/Studio-Lite | Sits between Claude and Roblox's MCP and shortens the answers to save tokens. Slower per step. Windows only. New. | MIT |
| **Gizmo** | https://github.com/V4IN-GLORY/Gizmo | Gives Claude one tool instead of twenty, to save tokens. New. | MIT, plus a file with other licenses |
| **driveblox** | https://github.com/tdotlab/driveblox | Control a playtest from the command line or Python through Roblox's own MCP. | MIT |

Experimental, only for experienced devs: **rust-roblox-mcp** https://github.com/rodaxx03/rust-roblox-mcp (Apache-2.0), a Windows replacement for the Studio MCP server. It's days old and one person made it.

Start with the official plugin above. Try the community server if you need extra playtest control or screenshots. Docs for the built-in Studio MCP: https://create.roblox.com/docs/studio/mcp

## Bigger toolkits
| Repo | Link | What it does | License |
|---|---|---|---|
| **awesome-gamedev-agent-skills** | https://github.com/gamedev-skills/awesome-gamedev-agent-skills | 82 game-dev skills (design, art, audio, testing) for many engines, Roblox included. | Apache-2.0 |
| **roblox-hub** | https://github.com/rodrigo-guerraa/roblox-hub | A Rojo template plus saving, shop, quests, daily rewards and codes. Many skills inside are copies of roblox-brain, so don't install both. | MIT, with parts from others |
| **Crusherfire skills** | https://github.com/Crusherfire-Media/roblox-skills | Plugin plus starter template. Claude can't edit Luau until it has loaded the right skill. Built around their own module loader. | MIT |
| **roblox-devkit-ai** | https://github.com/PROROBLOX43/roblox-devkit-ai | About 20 skills and 15 agents, plus a check for exploits and backdoors. The author hasn't tested the live Studio connection. | MIT |
| **scenario-labs skills** | https://github.com/scenario-labs/skills | Skills for making images, sound, skyboxes and 3D with Scenario's AI service. The skills are free, but making things uses that service. | MIT (skills) |
| **Roqer** | https://github.com/S4US/Roqer | An open-source AI agent that builds, scripts and playtests in Studio on your own Claude or ChatGPT plan. It has a detailed VFX and animation skill, and its Studio tools can run as a separate MCP server. The Windows installer isn't signed, so Windows shows a warning. | AGPL-3.0 |
| **dev-hub** | https://github.com/momentumcash/dev-hub | A small app on your own PC for your game ideas, an inspiration board and Roblox charts. Needs Python. | MIT |

More Luau modules (data, networking, combat, UI) are in [[Open Source Modules and Libraries]].

## Starter projects and modules
| Repo | Link | What it does | License |
|---|---|---|---|
| **roblox-game-boilerplate** | https://github.com/frrazer/roblox-game-boilerplate | A clean project layout made for AI agents: Rojo, Wally, typed networking, strict Luau. Since December 19, 2026 it saves with **Accord**, which its own author calls a beta. For a real game, use the last version with ProfileStore: commit `0c9da872be60d8ac26dc013c677cab13fe4fba67`. Delete the author's team rules in `AGENTS.md`. | Unlicense (public domain) |
| **ViewportStencil** | https://github.com/sebasvcx/ViewportStencil | Show models "inside" surfaces with ViewportFrames: ground cracks, holes, portals, without cutting parts. | MIT |
| **Rokit** | https://github.com/rojo-rbx/rokit | Installs and pins versions of Rojo, Wally, StyLua and the rest. | MIT |

## Make Claude check before it codes
| Repo | Link | What it does | License |
|---|---|---|---|
| **roblox-devforum-mcp** | https://github.com/EL4CTEO/roblox-devforum-mcp | Read-only MCP: Claude searches DevForum bug reports, the Creator Docs and the API list before writing Luau, so it stops using old APIs. | MIT |
| **Brickwise (roblox-logics-mcp)** | https://github.com/EL4CTEO/roblox-logics-mcp | A lookup MCP for how Roblox systems really work now, with sources. | MIT |
| **luaudit** | https://github.com/TabooHarmony/luaudit | Luau checks plus hooks that run as soon as Claude writes a file, so mistakes get caught right away. | MPL-2.0 |
| **studio-kits agent skills** | https://github.com/studio-kits/roblox-agent-skills | 39 skills with scripts that look for old APIs, made-up functions, purchase bugs and UI that doesn't fit phones. Needs Python 3.9 or newer. New. | MIT |
| **Plut** | https://github.com/XopoIII/Plut | Checks a whole project, a place file or your open Studio for problems, and has an MCP mode. New. | MIT or Apache-2.0 |
| **roblox-agents.md** | https://github.com/nheidloff/roblox-agents.md | A ready-made AGENTS.md for Roblox projects (Rojo, MCP for docs and tests). Use it next to [[CLAUDE.md Starter]]. | MIT |
| **rbx-precheck** | https://github.com/arnavsingh0418/rbx-checker-and-watcher | Scans images on your PC before you upload them ([[Check Your Images Before You Upload]]). | MIT |

## Let the AI test and see its work
| Repo | Link | What it does | License |
|---|---|---|---|
| **rocale-cli (official)** | https://github.com/Roblox/rocale-cli | Roblox's CLI that runs your place's Luau in the cloud through Open Cloud, so tests run without opening Studio. | MIT |
| **Rehearse** | https://github.com/alexander-michaelides/rehearse | Multiplayer end-to-end tests (up to 8 players) that Claude can run through the Studio MCP. Ships an AGENTS.md. | MIT |
| **r-engine** (was roblox-engine-emulator) | https://github.com/Anime-Vanguards/r-engine | Runs your game's own Luau offline in an emulated engine, much faster than real time. Lets an agent playtest hours of content in minutes ([[Community Tips for Building with AI]]). Physics is off until you add `--physics on`, and springs, ropes and rods don't work. | GPL-2.0-or-later |
| **r-interface** (was roblox-ui-renderer) | https://github.com/Anime-Vanguards/r-interface | Renders Roblox UI outside Studio the way Studio shows it, with a storybook and live preview, so Claude can check UI without opening Studio. It can also play a place in a window. | GPL-2.0-or-later |
| **r-object** (was roblox-object-renderer) | https://github.com/Anime-Vanguards/r-object | Renders models and places outside Studio the way Studio draws them, and can estimate how heavy they are on a phone. Leave its Roblox cookie option off. | GPL-2.0-or-later |
| **roblox-headless-renderer** | https://github.com/TabooHarmony/roblox-headless-renderer | Renders places, models, UI and VFX from the command line, so an agent can look at its work. | Apache-2.0 |
| **rbx-headless** | https://github.com/Intelfy-Co/rbx-headless | Tests your Luau from the terminal with fake players and forced save failures. You build it yourself with Rust and C++, so it's not for beginners. | MIT |
| **LuneTest** | https://github.com/AustinBarikdar/LuneTest | Tests from the terminal with fake DataStores and a fake network. Early version, mostly tested on Mac. | MIT |
| **rbxtest** | https://github.com/Virtualdesign0/rbxtest | Tests your scripts without Studio, from a saved `.rbxl` or a Rojo project. New. | MIT |
| **Aura Autopilot** | https://github.com/ramenvr/autopilot | An AI plays your game with real inputs and writes a bug report. Needs an Aura account or your own API key. | Apache-2.0 |
| **open-game-eval (official)** | https://github.com/Roblox/open-game-eval | Roblox's own benchmark for AI agents doing Studio tasks. Good for seeing what models still get wrong. | MIT |

The three Anime Vanguards tools got new names, and the old names stopped working in December 2026. If you used an old one, install it again from the new link and pin a version. They're GPL: free to use, but don't copy their code into anything you sell.

None of these replace a real playtest in Studio. More on this: [[FAQ - How Do I Let Claude See What It Built]].

## 3D models: Blender and Blockbench
| Repo | Link | What it does | License |
|---|---|---|---|
| **Roblox Blender plugin (official)** | https://github.com/Roblox/roblox-blender-plugin | Upload meshes from Blender straight to Roblox. | MIT |
| **MCP for Blender** (was Blender MCP) | https://github.com/ahujasid/mcp-for-blender | The popular way to connect Claude to Blender. If you have uv, run `uvx mcp-for-blender setup`. Follow [[Connect Claude to Blender]]. | GPL-3.0 |
| **roblox-model** (TwinPlayz) | https://github.com/twinplayz-yt/roblox-model | One skill for pets and creatures in Blender. | MIT |
| **3d-model-skill** | https://github.com/momentumcash/3d-model-skill | Works from reference pictures, checks the shape in gray first, then paints it. Has cards for cars and for matching the look in Studio. | MIT |
| **Kitbash Method** | https://github.com/IloveCreatingSkills/Roblox-Claude-Code-Kitbash-Method | Builds from a kit of reusable parts, so models don't look like a box plus a cylinder. New. | MIT |
| **blender-skills** (arjun988) | https://github.com/arjun988/blender-skills | A very large set of general Blender skills. Install only the ones you need. | MIT |
| **blender-skills** (EL4CTEO) | https://github.com/EL4CTEO/blender-skills | Blender workflows as skills, for making models and rigs with Claude. Use this set **or** the one above, not both. | MIT |
| **meshvet** | https://github.com/riouou/meshvet | Checks and fixes models and VFX flipbooks before you import them. The 3D checks need Blender 5.3 or newer. New. | MIT |
| **Roblox-BlenderBridge** | https://github.com/TylerAtStarboard/Roblox-BlenderBridge | Live-syncs meshes, textures and rigs from Blender into Studio, then bulk uploads. | MIT |
| **roblox-mcp-workflow** | https://github.com/dazacode/roblox-mcp-workflow | A Claude Code workflow on top of the Studio MCP: headless Blender asset pipeline, triangle budgets, previews. | MIT |
| **polyfork-agents** | https://github.com/lucas-martinic/polyfork-agents | Lets Claude search the free Polyfork models and see their size and triangles. Choose GLB or FBX files for Roblox. | MIT (models have their own license) |
| **Blender skill by VynoxGames** | https://github.com/VynoxGames/claude-roblox-blender-skill-uiverse | Turns a picture into a creature with a local AI model. Needs an NVIDIA card with 8 GB. That AI model's license leaves out the EU, the UK and South Korea. | MIT (skill only) |
| **MifBlender** | https://github.com/mifsopo1/MifBlender | Hundreds of ready Blender tools, so Claude writes less raw code. There's also a paid version for another engine. | Mixed: add-on MIT, server free but not open source |
| **blockbench-mcp** | https://github.com/sosadly/blockbench-mcp | Lets Claude build, texture and animate blocky low-poly models in Blockbench (https://blockbench.net, free). Made for Minecraft, but works for Roblox: export glTF/glb or OBJ, not FBX. Its `execute_script` tool runs code inside Blockbench, so turn it off unless you need it. | MIT |
| **sand3d to Roblox (gist)** | https://gist.github.com/WarforgeTech/da2502c043b1cbc82dadf7f1b2ecdda7 | Instructions for bringing 3D props into Studio through Blender. The props come from a CC BY 4.0 collection, so you must credit their makers. Can use a lot of tokens. | none stated (read it, don't re-share) |

Popular but copyleft (fine to use, don't copy their code into anything you sell): MCP for Blender above, and the Blockbench MCP plugin https://github.com/jasonjgardner/blockbench-mcp-plugin (GPL-3.0). See [[FAQ - Can Claude Make 3D Models for Roblox]].

Experimental: **Sculta** https://github.com/wrong-nebula/sculta (MIT) makes hard shapes like gears and crates without Blender. It isn't made for Roblox, so check the triangle count. Websites that use its name aren't theirs.

## Animation, VFX and maps
| Repo | Link | What it does | License |
|---|---|---|---|
| **EasyVFX** | https://github.com/VuxSussy/EasyVFX | A Studio plugin with 40+ ready effects you change with sliders, no code. | MIT |
| **Keywright** | https://github.com/Barenton/keywright | Claude animates your R15 rig, and you can open the result in the Animation Editor. Public beta, tested on Windows only. Needs Node.js 22. | MIT |
| **OpenRig Studio** | https://github.com/hildlabs/openrig-studio | Text to R15 and R6 animations with your own Claude or ChatGPT plan. | MIT |
| **Bloodbank** | https://github.com/NoxLoveYa/bloodbank | Map maker for you and Claude together. You accept or reject each change in a 3D window. A few days old and the program isn't signed. | MIT |

## Sound, voice and images
| Repo | Link | What it does | License |
|---|---|---|---|
| **earshot** | https://github.com/Leonxlnx/earshot | Gives your coding agent sound effects: describe a sound in plain words and it makes it, so your game isn't full of generic AI beeps. It tells you when it has no good match. Install the skill with `npx skills add Leonxlnx/earshot` and the tool with `pip install "earshot @ git+https://github.com/Leonxlnx/earshot"`. The package called "earshot" on PyPI is a different project. | MIT |
| **VoiceStudio** | https://github.com/debpalash/voicestudio | Open-source, fully local voice tool (voice design, cloning, dubbing). An ElevenLabs alternative for NPC voice lines. Its default voice is for non-commercial use only, so pick a voice model that allows commercial use before you make lines for a game that earns Robux. | AGPL-3.0 (app) |
| **codex-image-in-cc** | https://github.com/KingGyuSuh/codex-image-in-cc | Claude Code plugin that lets you generate images through the Codex CLI's image tool. Needs Codex. | Apache-2.0 |

Only clone voices you have the right to use, and remember every uploaded sound goes through Roblox moderation.

## Numbers and Open Cloud
| Repo | Link | What it does | License |
|---|---|---|---|
| **rbxoc** | https://github.com/Gareji-AI/rbxoc | Unofficial Open Cloud CLI made for agents (JSON output). New project, so check it before giving it an API key. | MIT |
| **Roblox-MCP-Analytics** | https://github.com/Haydebug/Roblox-MCP-Analytics | Claude reads your own game's analytics: retention, funnels, revenue, performance. | MIT |
| **roblox-portfolio-mcp** | https://github.com/OK-ORCO/roblox-portfolio-mcp | Keeps your games' numbers in a file on your PC. The part that sorts Discord feedback needs a bot token and a paid API key, and sends messages to Claude. | MIT |
| **Glitchless** | https://github.com/glitchless-gg/glitchless | Records errors, stutters and where players quit, and lets Claude read it. It sends play data to an outside server, so check Roblox's rules on player data first. | MIT |
| **Flaming Fox Creative tools** | https://flamingfoxcreative.com/tools | Free web tools (image editor, converter, compressor) plus Roblox tools, including creating game passes and dev products in bulk. | site terms |

The Studio MCP can now do most Open Cloud jobs itself ([[What's New in Roblox AI Tools]]). Any tool that asks for an Open Cloud API key can change your games: give it a key with only the permissions it needs, for one experience, and delete the key when you're done.

## Lists with even more
| List | Link | Good to know |
|---|---|---|
| **Dev District skills** | https://devdistrict.xyz/skills and https://github.com/dev-district/awesome-roblox-skills | A very long list, only for Roblox. Being on it doesn't mean someone checked the skill, and most entries have no stars yet. No license, so link to it, don't copy it |
| **Claude Skills Registry** | https://github.com/majiayu000/claude-skill-registry | A huge automatic index. It also lists copies, so look for the original owner |
| **Skills Library** | https://sokolinski.com/skille/en | A search site that shows a skill's license and if it contains scripts |

## Keep skills safe
| Repo | Link | What it does | License |
|---|---|---|---|
| **SkillSpector** | https://github.com/nvidia/skillspector | Scans third-party AI skills for malicious patterns, prompt injection and risky commands before you install them. | Apache-2.0 |

How to use it, with uv and Python 3.12 or 3.13:

```text
uv tool install --python 3.13 skillspector
skillspector scan <folder or GitHub link> --no-llm
```

On Windows, leave out the `--output` option. It doesn't check if a license label is true, so still open the `LICENSE` file.

> [!warning] Skills run with your permissions
> A skill can tell Claude to run commands on your computer. Only install skills from a repo you can read, read the `SKILL.md` first, and scan anything from a zip someone posted in Discord.

> [!danger] Fake "MCP" and "skill" repos
> GitHub search is full of new repos with names like "Best Roblox Studio MCP Server 2026" or "Roblox Profile Tracker 2026": no license, a few weeks old, stars that appeared overnight, and a download button for an .exe or zip. Treat those as malware. Stick to the repos listed here, or ones that have a real license, a long commit history and code you can read.
>
> Two more reasons to look closer: an app that promises a lot while its public code is tiny, and a README that tells you to click past the Windows warning. Both can be harmless, but check before you run it.

## How to add one to your project
1. Open the repo and read the README + license.
2. Tell Claude: "install the skill from <repo link> into this project" (or clone it into your `.claude/skills` folder).
3. Add one line to your `CLAUDE.md` saying the skill exists and when to use it ([[CLAUDE.md Starter]]).
4. Test it on a copy of your place first.

## Related
- [[Which AI Skill Pack Should I Install]]
- [[How to Check a Skill Before You Install It]]
- [[Community Resources]]
- [[Tools and Libraries]]
- [[Connect Claude to Roblox Studio]]
- [[CLAUDE.md Starter]]
