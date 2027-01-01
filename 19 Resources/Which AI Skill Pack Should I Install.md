---
tags: [roblox, resources, ai-workflow, skills]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Which AI Skill Pack Should I Install

A short pick for each job, with the reason. The full list is in [[Community GitHub Skills and Repos]], but you don't need the full list.

## Start with these three
| Order | Install | Why |
|---|---|---|
| 1 | **Roblox Studio plugin** (official, MIT): https://github.com/Roblox/roblox-studio-agent-plugin | Made by Roblox. It connects Claude to Studio, so Claude can see, build and playtest your game. Nothing else on this page matters until this works ([[Connect Claude to Roblox Studio]]). |
| 2 | **roblox-brain** (MIT, 23 skills): https://github.com/TabooHarmony/roblox-brain | Short facts Claude often gets wrong about Roblox. In the author's own test on 85 Roblox tasks, Claude passed 52% without skills and 79% with them. |
| 3 | **grill-me**, one skill from mattpocock/skills (MIT): https://github.com/mattpocock/skills | Before building, Claude asks you questions until the plan is clear. This stops the "that's not what I meant" builds. |

Build something small with these first. Add one more only when you hit a problem it solves.

## Pick by problem
| Your problem | Best pick | Why this one |
|---|---|---|
| Claude says "fixed" but it isn't | **verification-before-completion** and **systematic-debugging** from https://github.com/obra/superpowers (MIT) | The first makes Claude show proof before it says done. The second makes it find the cause before it changes code. Take only these two, not the whole pack. |
| I use Codex or another AI, not Claude | **roblox-skills** by EL4CTEO (MIT, 23 skills): https://github.com/EL4CTEO/roblox-skills | Has install steps for Codex, Cursor, Gemini CLI and more. Use it **instead of** roblox-brain, not next to it. |
| My sessions get long and Claude forgets | **handoff** from https://github.com/mattpocock/skills (MIT) | Writes a note the next session can continue from ([[Handoff Between Sessions]]). |
| I want 3D models | **MCP for Blender** (GPL-3.0): https://github.com/ahujasid/mcp-for-blender | Connects Claude to Blender. Follow [[Connect Claude to Blender]]. |
| My models look lumpy | **roblox-model** (MIT): https://github.com/twinplayz-yt/roblox-model for pets and creatures, or **3d-model-skill** (MIT): https://github.com/momentumcash/3d-model-skill for props and cars | Both make Claude work from reference pictures. The second one checks the shape in plain gray before it adds colour. Both need Blender. |
| My menus look AI-made | **figma-to-roblox-ui** (MIT): https://github.com/xtrair/figma-to-roblox-ui if you can design in Figma. If not, start with [[FAQ - How Do I Make UI That Does Not Look AI-Made]] | A skill can't pick a style for you. A picture you made yourself helps more than any UI pack. |
| I want effects without code | **EasyVFX** (MIT): https://github.com/VuxSussy/EasyVFX | This is a Studio plugin, not a skill. Pick an effect, change the colour and size, done. |
| R6 animations look stiff | **Xyzin's R6 Animation skill** (MIT): https://github.com/XyzinNyan/Xyzins-R6-Animation-skill | Made only for R6, with timing rules for hits and swings. Needs Python. |
| Every sound is a generic beep | **earshot** (MIT): https://github.com/Leonxlnx/earshot | Describe a sound in words and it makes one on your PC. |
| I need a thumbnail idea | **virality-skills** (MIT code): https://github.com/Intelfy-Co/virality-skills | Shows what thumbnails in your genre have in common. Read the privacy warning below first. |

> [!warning] Before you use virality-skills
> Its makers run a website that does part of the work. Their privacy page says gameplay videos you upload can be kept and used for training, including voices, chat and usernames. Don't upload clips that show other people's names or your friends' voices.

## One big pack instead of many small ones
**SyphoDev Roblox AI Skills** (https://github.com/SyphoDev-yt/roblox-ai-skills) has 18 skills in one place: code, UI, maps, models, VFX, sound, animation and more. It's free to use in your games, including games that earn Robux, but the license doesn't let you sell it or put it in a paid bundle.

Choose it if you want one install that covers art and code. If you do, leave out roblox-brain, because both teach Claude the same coding topics.

## Why not install everything
- **Two packs on the same topic can disagree.** Claude then mixes both answers.
- **Every skill costs tokens.** Claude reads the short description of each one in every session ([[Saving Usage and Tokens]]).
- **More skills means more to check.** Each one can tell Claude to run commands on your PC. Do the [[How to Check a Skill Before You Install It|5 minute check]] for every single one.

A good limit is one pack that knows Roblox, plus two or three skills for problems you really have.

## Install one skill, not the whole repo
Paste this to Claude and fill in the two blanks:

```text
I want only the skill called <skill name> from <repo link>.
First read its files without installing or running anything, and tell me
what it does and every command it runs. Wait for my OK.
Then put only that skill in this project's .claude/skills folder.
Don't install the other skills from that repo.
```

## Make sure Claude uses it
Claude often skips skills on small jobs. Add a line to your `CLAUDE.md` ([[CLAUDE.md Starter]]):

```markdown
Before you change, fix or review anything in this game, load the skill
that fits the task and tell me which one you loaded.
```

## Is it helping? Test it
1. Make a copy of your place.
2. Give Claude one small task without the skill. Save the result.
3. Give it the same task in a new session with the skill on.
4. Compare the two. If you can't see a difference, delete the skill folder.

Do the same test again after a big Claude update. A newer model may not need the skill anymore.

## Related
- [[Community GitHub Skills and Repos]]
- [[How to Check a Skill Before You Install It]]
- [[Claude Skills Start Here]]
- [[Skills Start Here]]
- [[Connect Claude to Roblox Studio]]
