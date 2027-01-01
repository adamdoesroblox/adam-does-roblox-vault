---
tags: [roblox, resources, tips, ai-workflow]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Community Tips for Building with AI

Good tips shared by devs in the Roblox dev Discord servers, rewritten short and tested against the vault's own notes. For Adam's own tips see [[Tips from the Discord]].

## 1. Let Claude research what you can't explain
Don't know the words for the style or system you want? Ask Claude to research it first: animation techniques, building styles, UI references, model shapes, whatever your game needs. Then:
1. Have it **save the findings as notes** in an Obsidian vault for your project (for example a `refs/` or `research/` folder).
2. Tell it to **study those notes and references** before building, so it understands your vision.
3. **Every time you approve something** (a style, a layout, a mechanic), have Claude write it down in the project vault. Next session it reads those notes instead of you explaining again.

The vault grows with your game, and the back-and-forth gets shorter every week. This works great with a style file ([[Playbook 14 - AI Art Pipeline for Maps UI and Models]]) and a handoff note ([[Handoff Between Sessions]]).

```text
Research [low-poly fantasy village architecture] for my Roblox game.
Save what you find as short notes in vault/research/, with links to sources.
Then summarise the 5 ideas that fit my game best and wait for my pick.
After I approve one, write it into vault/project/style.md.
```

## 2. A "kid test" design review
A design checklist that went around the servers, in our words. Ask Claude to go through your game with it:
- Find every action that has no visual or sound feedback (buying, levelling up, collecting) and add some ([[Game Feel and Juice]]).
- Can a new player tell what the game is about in 30 seconds? ([[The First 30 Seconds]])
- Does progress feel rewarding? Cut dead time and waiting.
- Is there a reason to play with friends?
- Pretend you're an **8 year old** with all the rewards removed. Is the core gameplay still fun?
- Pretend a **14 year old** is showing the game to their **8 year old** sibling. Where does the younger one get stuck without help? Simplify that.
- Pretend a kid has played **every day for a month**. What still excites them, what feels repetitive? Improve the progression there ([[Retention]]).

## 3. Check skills before you install them
Skills are a new way for bad actors to hijack your AI: a skill can tell Claude to run commands on your computer. Scan untrusted ones with SkillSpector (https://github.com/nvidia/skillspector , Apache-2.0) and read the `SKILL.md` yourself. More in [[Community GitHub Skills and Repos]].

## 4. Read player segments when they join
`AnalyticsService:GetPlayerSegmentsAsync` tells your server if a player is new, returning after a break, highly engaged or a spender, and how they found your game. Full note with code: [[AnalyticsService Player Segments]].

## 5. Speed up long AI playtests
If your game takes hours to finish, AI playtesting it in real time is slow and burns tokens. An offline engine emulator can run your game's Luau much faster than real time, so an agent can play hours of content in minutes. One option is Anime Vanguards' **r-engine** (it was called roblox-engine-emulator until December 2026, GPL-2.0-or-later, see [[Community GitHub Skills and Repos]]). Physics is off until you turn it on, and springs, ropes and rods don't work in it. Your code may need changes to run in it, and it's not the real engine, so always do a final playtest in Studio.

## 6. A good starting structure for non-coders
If AI writes most of your code, start from a clean project layout instead of a blank place, so the AI keeps things organised: roblox-game-boilerplate (https://github.com/frrazer/roblox-game-boilerplate , Unlicense). Read its row in [[Community GitHub Skills and Repos]] first: the newest version uses a save system that's still in beta, so take the older version we link there for a real game.

## 7. Write bug reports in four parts
"The shop is broken, fix it" makes Claude guess and change too much. Give it four things instead:
1. **Where:** the script or object by name.
2. **What's wrong:** what happens now, and what should happen.
3. **What it may change**, and what it must leave alone.
4. **What test proves it's fixed.**

```text
Bug: in ServerScriptService.ShopServer, buying the Speed Boost takes the coins
but the player doesn't get faster.
Should happen: WalkSpeed goes from 16 to 24 for 30 seconds.
You may change: ShopServer only. Don't touch the UI or the data saving.
Proof: start a playtest, give me 100 coins, buy it once, and show me
WalkSpeed before and after, plus the Output window.
```

If Claude found nothing after two tries, make it print values first and read them, instead of trying a third guess ([[Make Claude Prove It Works]]).

## 8. When something happens twice, look for a second script
Two coins instead of one, a sound that plays double, a shop that opens and closes again: that's often an old copy of the script that Claude left behind. Ask: "Search the whole game for every script that touches [coins]. List them with their full path. Don't change anything yet."

## 9. One Studio, one builder
Claude can use helper agents, but two agents that edit the same Studio place get in each other's way. Let helpers read, search and check. Let only one agent build. If you want two builders, give each its own place file.

## 10. "Looks safe" from an AI isn't proof
Asking Claude to check a free model for bad scripts is a good first step, but it can miss things or blame the wrong script. Open every script in the model yourself **before** you press Play, delete the ones you don't need, and use models without scripts when you can ([[Let Claude Pick Your 3D Models]]).

## 11. Camera stuck after a cutscene
Code that moves the camera sets `CameraType` to `Scriptable`. If the cutscene stops early (the player dies, or an error happens), nobody sets it back and the player is stuck. Tell Claude: "Set `CameraType` back to `Custom` in every way the cutscene can end, also when the player dies." Then test it by resetting your character in the middle of the cutscene.

## Related
- [[Tips from the Discord]]
- [[Make Claude Prove It Works]]
- [[Community Resources]]
- [[Handoff Between Sessions]]
- [[Saving Usage and Tokens]]
