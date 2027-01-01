---
tags: [roblox, resources, learning, open-source]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Learn from Open Source Games

Real games whose creators made the place or code public on purpose. Open them in Studio, see how a finished game is put together, and ask Claude to explain the parts you don't get.

> [!warning] Learn from them, don't re-upload them
> "Uncopylocked" means you can open and study it. It does **not** mean you can publish it as your game. Use them to learn how systems are built, then build your own ([[Porting a Game Idea the Right Way]]). Some have licenses (shown below) that say exactly what you may reuse.

## Start here: samples made by Roblox
Small, clean projects from Roblox itself, so nothing is hidden inside. They're all in one place: https://github.com/Roblox/resources/tree/main/experiences . The code is MIT, so you may use it in your own game. Checked December 29, 2026.

| Sample | What to study |
|---|---|
| [Gold Rush](https://github.com/Roblox/resources/tree/main/experiences/gold-rush) | The best first one: a simple game that shows UI and saves progress |
| [Dialog System](https://github.com/Roblox/resources/tree/main/experiences/dialog-system) | NPCs you can talk to, with choices |
| [NPC State Machine](https://github.com/Roblox/resources/tree/main/experiences/npc-state-machine) | Guards that patrol, wait and attack |
| [Animation Events](https://github.com/Roblox/resources/tree/main/experiences/animation-events) | Footsteps that sound like the ground you walk on. Some parts don't work on R6 |
| [Weather Island](https://github.com/Roblox/resources/tree/main/experiences/weather-island) | Rain, mist and wind that stay outside buildings |
| [Glass Lake](https://github.com/Roblox/resources/tree/main/experiences/glass-lake) | A world that never ends, made for strong PCs |
| [High Fidelity Motion course](https://github.com/Roblox/resources/tree/main/experiences/high-fidelity-motion-obstacle-course) | Climbing, crouching and sprinting with the new character movement |
| [Glider](https://github.com/Roblox/resources/tree/main/experiences/glider) | Jump off a ledge and glide |

**How to open one:** on its GitHub page, look for a file that ends in `.rbxl` or `.rbxlx`, press the download button and open it in Studio. If there's no such file, the README says how to build it.

**Harder, and still changing:** [2.5D Demo](https://github.com/Roblox/resources/tree/main/experimental/2.5d-demo), a pixel-art RPG in a 3D world. It uses features that aren't open to everyone yet, and some of its files have other licenses, so read its README before you reuse anything.

## Places and projects
| Game / project | Link | What to study | License |
|---|---|---|---|
| **Mass Uncopylocked** (35 games and projects) | https://devforum.roblox.com/t/2880269 | Lots of complete small games in one post | see post |
| **asimo3089's uncopylocked games** | https://devforum.roblox.com/t/4908296 | How an experienced dev structures games | see post |
| **Miner's Haven** | https://devforum.roblox.com/t/350767 | A full factory / tycoon game | see post |
| **Ruddev's Battle Royale** | https://devforum.roblox.com/t/340548 | Weapons, rounds and a shrinking zone | see post |
| **Lots of free and open-sourced games** | https://devforum.roblox.com/t/525670 | A collection thread | see post |
| **Slither** | https://github.com/littensy/slither | A modern codebase (roblox-ts) for a casual game | MIT |
| **Price Point** | https://github.com/Fizzyhex/price-point | A small guessing game, clean structure | GPL-3.0 (if you reuse code, your game's code must be shared too) |
| **Mass open-sourcing (farewell post)** | https://devforum.roblox.com/t/4524124 | A dev's whole library of systems | see post |
| **Roblox gear archive** | https://roblox.github.io/gear/ | How Roblox's own classic swords, launchers and tools were scripted. Old code, so some calls are outdated | Roblox's own limited license: for Roblox games only, don't re-share the files |

## How to study one with Claude
1. Open the place in Studio with Claude connected ([[Connect Claude to Roblox Studio]]).
2. Ask: "Map this game for me. List every script, what it does, and how the scripts talk to each other."
3. Pick one system (shop, rounds, data). Ask: "Explain how this works step by step, and what would break if I removed X."
4. Write down what you learned in your own notes, then build your version in your own place.
5. Never copy their models, UI art, names or sounds into your game.

## Free models are not the same thing
Toolbox free models are uploaded by anyone and can hide scripts that break or backdoor your game. Check every script inside before you keep one ([[Importing Assets into Roblox]]).

## Related
- [[Open Source Modules and Libraries]]
- [[Porting a Game Idea the Right Way]]
- [[Community Resources]]
- [[Core Loop]]
