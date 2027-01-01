---
tags: [roblox, claude-skills, ai-workflow, skills]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Claude Skills Start Here

Our 18 skills for making Roblox games with Claude: what each one does, how to install them, and which one to use when.

## What a skill is
A skill is a folder with written steps for one job, and the main file in it is called `SKILL.md`. Claude sees the name and a short description of every installed skill, and reads the full steps only when you start one or ask for something that fits.

## All 18 skills
Four are free: their folders are in `21 Claude Skills` in every version of this vault. The other 14 come with VIP: https://adamroblox.com/vip

| When | Type this | Or just say | What you get | Vault |
|---|---|---|---|---|
| Plan | `/adr-idea-score` | "which game should I make" | A score for each idea on the same 7 rows, one pick, and the cheapest test that could prove it wrong | VIP |
| Plan | `/adr-one-page-plan` | "I have a game idea" | A one-page plan and a grey-block prototype of the main loop. You decide: keep, change or drop | **Free** |
| Build | `/adr-map-zone` | "make a lobby" | One map zone: grey shapes, a walk test, then detail compared with your reference pictures | VIP |
| Build | `/adr-stud-ui-kit` | "make me a shop" | A chunky stud UI kit with icons, sounds and seven finished screens (HUD, shop, inventory, settings, daily rewards, popup, admin panel), measured on 4 screen sizes | VIP |
| Build | `/adr-vfx-plan` | "my hit effect looks weak" | One effect, planned as a short timeline, that is clear from the player's camera and kept small enough for phones | VIP |
| Build | `/adr-sound-brief` | "my game has no sound" | A list of sounds with a length, volume and source. You pick by ear | VIP |
| Build | `/adr-game-feel-pass` | "clicking feels bad" | Faster, clearer answers for the actions players repeat most, measured before and after | VIP |
| Build | `/adr-money-setup` | "what should I sell" | Passes, products and a shop at prices you approve, with a test for every purchase | VIP |
| Build | `/adr-asset-safety` | "is this free model safe" | A verdict for each model, picture, sound or plugin before it goes into your game | VIP |
| Test | `/adr-playtest-report` | "test my game" | A real playtest, with PASS, FAIL or NOT TESTED and proof on every line | **Free** |
| Test | `/adr-remote-and-save-check` | "can people cheat in my game" | Your remotes, saving and purchases tested with bad values, and a fix list with the worst first | **Free** |
| Test | `/adr-every-device-test` | "it breaks on mobile" | One grid for phone, tablet, PC, controller, friends and slow internet | VIP |
| Launch | `/adr-thumb-and-icon` | "why does nobody click my game" | An honest picture idea, the image prompt or photo plan, and a check at phone size | VIP |
| Launch | `/adr-shorts-hooks` | "what should I film" | Hooks from real moments in your game, and a shot list you can film | VIP |
| Launch | `/adr-launch-gate` | "can I publish" | One answer, READY or NOT READY, with fresh proof for every line | VIP |
| Update | `/adr-retention-audit` | "players leave fast" | The first place where players drop off, then one fix, one number and one date | VIP |
| Update | `/adr-update-planner` | "what should I add next" | One update that is small enough to finish, keeps old saves safe and has an off switch | VIP |
| Any time | `/adr-learn-my-corrections` | "I already told you" | Corrections you keep repeating, saved as short rules after you say yes | **Free** |

## Install them in Claude Code
You need Claude Code: the **Code** tab in the Claude desktop app, or the terminal version. Skills that build or test also need Claude connected to Studio: [[Free Guide - Connect AI to Roblox Studio]].

| You want the skill in | Windows | Mac |
|---|---|---|
| All your games (best for most people) | `C:\Users\<you>\.claude\skills\` | `/Users/<you>/.claude/skills/` |
| Only one game | `.claude\skills\` in that game's project folder | `.claude/skills/` in that game's project folder |

The project folder is the folder you open in Claude Code for that game. Pick one of the two places. If the same skill is in both, the one in your user folder is used.

### The easy way: let Claude copy them
Open Claude Code, fill in the path to your vault, and send this. Have VIP? Add the names of the other skills you want.

```text
Copy these skill folders into .claude/skills in my user folder.
Make that folder if it isn't there.

From: <path to your vault>/21 Claude Skills
Folders: adr-one-page-plan, adr-playtest-report,
adr-remote-and-save-check, adr-learn-my-corrections

Copy each whole folder and change nothing in the files. If a folder with
the same name is already there, stop and ask me. Then list what you copied.
```

Claude may ask before it writes in the `.claude` folder. That's normal. Check the folder names, then say yes.

For only one game, write "in this project" instead of "in my user folder".

### By hand on Windows
1. Open your vault in File Explorer, then open `21 Claude Skills`.
2. Select the skill folders you want and press `Ctrl+C`. Take the whole folders, not only `SKILL.md`.
3. Press `Windows+R`, type `%USERPROFILE%` and press Enter. Your user folder opens.
4. Open `.claude`, then `skills`. If one isn't there, make it with right click > New > Folder. The dot is part of the name.
5. Press `Ctrl+V`.

### By hand on Mac
1. Open the Terminal app, paste this line and press Return. It makes the folder and opens it in Finder.

```bash
mkdir -p ~/.claude/skills && open ~/.claude/skills
```

2. Open `21 Claude Skills` from your vault in a second Finder window.
3. Select the skill folders you want and press `Cmd+C`. Take the whole folders, not only `SKILL.md`.
4. Click in the first window and press `Cmd+V`.

### Check that it worked
Type `/adr` in Claude Code. Your skills show up in the list. You don't have to restart, because Claude Code notices new skills while a chat is open.

| Problem | Fix |
|---|---|
| Nothing in the list | Type `/reload-skills`. Still nothing? Close Claude Code and open it again |
| Still nothing after that | Look for this exact path: `skills/adr-playtest-report/SKILL.md`. Often there is a folder inside a folder with the same name, or the whole `21 Claude Skills` folder was copied in |
| Claude still uses the old version | Type the command again. If that doesn't help, the skill is in both places from the table above. Delete one |
| It's missing in a cloud chat or in Cowork | Those don't read the skills folder on your computer. Use a local chat |

## Use one
1. Put the command at the very start of your message, with the job behind it: `/adr-playtest-report test the new shop button`
2. Asking in normal words works too, but Claude can miss it. The command is the sure way.
3. One skill, one job. Finish it before you start the next.
4. Read the proof. NOT TESTED means nobody checked it. It doesn't mean it works.

The skills tell Claude to ask you before it uploads anything, and never to publish. Publishing stays your job.

## How they work together
1. **Plan.** `adr-idea-score` picks an idea, and `adr-one-page-plan` turns it into a plan and a small prototype. Don't go on until you'd play it again yourself.
2. **Build.** One zone, screen, effect or shop at a time, each with its own skill. Run `adr-playtest-report` after each one, and `adr-asset-safety` before a free model goes in.
3. **Test.** Before other people play: `adr-remote-and-save-check` and `adr-every-device-test`.
4. **Launch.** Make the picture with `adr-thumb-and-icon` and plan clips with `adr-shorts-hooks`. Run `adr-launch-gate` last. It uses the reports from steps 2 and 3, and a report from before your last change doesn't count.
5. **Update.** `adr-retention-audit` finds one problem, and `adr-update-planner` plans one update. Then test and run the gate again.

**Game lags?** None of these skills finds out why. Start with [[Symptom Finder]], or ask Claude to load Roblox's own `rbx-perf-profiling` skill. It comes with the Studio connection.

**Only have the four free ones?** Plan with `adr-one-page-plan`, run `adr-playtest-report` after every change, and run `adr-remote-and-save-check` before you go public. Use `adr-learn-my-corrections` whenever you say the same thing twice.

The test skills, `adr-money-setup`, `adr-asset-safety` and `adr-retention-audit` save their report in a `reports` folder in your project folder, and `adr-launch-gate` looks there. For the other skills, ask Claude to save it. A new chat can't see what an old chat found, but it can read a file.

## Change one to fit your game
**Facts about one game** go in that game's `CLAUDE.md`, not in the skill: the main loop, the name of your test place, your colors. The skill is used in all your games.

**Change the skill** when you want a job done differently every time. What's in the folder:

| In the folder | What it is | Good to change? |
|---|---|---|
| `SKILL.md` | The steps and the rules | Add steps. Keep the rules that say stop, ask or show proof |
| `templates` | The tables and pages Claude fills in | Yes, the easiest place to start |
| `references` | Extra info Claude opens when it needs it | Yes, add your own rows |
| `scripts` | Small Luau checks that Claude runs in Studio. Not every skill has them | Only if you know Luau |
| `evals` | Example requests for testing the skill itself | Leave it |

Let Claude make the change:

```text
Read all files of the skill adr-playtest-report in my .claude/skills folder.
I want one extra row in every test: open the biggest menu on the smallest
phone in the Device Simulator and check that no text is cut off.
Add it where it fits. Don't remove a rule that says to stop, ask me or
show proof. Show me the exact lines before you save.
```

- Change the copy in `.claude/skills`. The one in the vault stays as your original.
- Then type the command again, so Claude reads the new version.
- Want your own version next to ours? Copy the folder and give the folder and the `name:` line in `SKILL.md` the same new name, with lowercase letters, numbers and hyphens only.
- New vault version? Don't copy over a skill you changed. Ask Claude to compare the two first.
- You may use all of them for any game, also one that earns money. The free skills may be shared with credit, but not sold. VIP skills may not be reposted, even after you changed them. Details: [[Credits and Licenses]].

## Use them in other AI tools
| Tool | What to do |
|---|---|
| Codex | Copy the skill folders to `.agents/skills` in your project or in your user folder. In Codex CLI, type `$` and pick the skill ([docs](https://learn.chatgpt.com/docs/build-skills)) |
| Cursor, Gemini CLI, GitHub Copilot and more | They can read the same `SKILL.md` format. Each tool has its own folder for skills: look it up from [this list](https://agentskills.io/clients) |
| Claude chat (website or Chat tab) | You can upload one skill folder as a ZIP. Follow [Claude's own steps](https://support.claude.com/en/articles/12512180-use-skills-in-claude) |
| Any other AI chat | Open `SKILL.md`, copy all of it, and paste it into the project instructions or your first message. Write your job under it. When it names a file from `references` or `templates`, paste that file too |

An AI that isn't connected to Studio can't run the playtests or scripts. It can still plan, read code you paste and write the report. Everything it couldn't run has to say NOT TESTED.

## What they can't do
They can't tell you if your game is fun, test it on a real phone or promise you players. Claude can also skip a step, so keep the permission prompts on and read the proof.

Install steps checked on December 29, 2026 in the [Claude Code skills docs](https://code.claude.com/docs/en/skills). Installing skills from other people? Check them first, and feel free to check ours the same way.

## Related
- [[How to Check a Skill Before You Install It]]
- [[Which AI Skill Pack Should I Install]]
- [[Skills Start Here]]
- [[CLAUDE.md Starter]]
- [[Free Guide - Connect AI to Roblox Studio]]
