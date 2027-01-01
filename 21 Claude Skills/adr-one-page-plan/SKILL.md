---
name: adr-one-page-plan
description: Turn a rough Roblox game idea into a one-page plan, then a grey-block prototype that shows if the main loop is fun before anything else gets built. Use when someone starts a new game or says "i have a game idea", "make me a whole game", "make a game like this one" or "what do i build first".
license: CC BY-NC 4.0, free to use on any game
metadata:
  author: Adam Does Roblox (adamroblox.com)
---
# One Page Plan

Plan the game on one page, build only the main loop in grey blocks, and let the owner decide if it's fun. Everything else waits.

## Rules that always apply
1. **One loop first.** Phase 1 has no shop, no saving, no art, no menus and no uploaded assets. If the loop isn't fun in grey, those won't fix it.
2. **The owner decides.** You recommend. The plan needs their yes, and KEEP, CHANGE or DROP must be typed by them.
3. **Make it their own game.** If they name a game to copy, keep only the kind of fun. Change the theme, the goal or a main rule. Never use its name, characters, map, art, sounds or code.
4. **Work in a new or copied place.** Never in a game that has players.
5. **Never publish, upload or spend Robux.** Phase 1 doesn't need it. If the owner wants it, that's a separate yes.

## Plan only, or plan and prototype
| | Plan and prototype (default) | Plan only |
|---|---|---|
| When | They want to make the game, also without Studio | They only asked for a plan |
| Steps | 1 to 4 | 1 and 2 |

Say which one you picked. If they have several ideas and no favorite, ask them to pick one first (the skill `adr-idea-score` does that, if it's installed).

## Step 1: Ask once
1. Look for a `PLAN.md` or `CLAUDE.md` in the project folder. If there is one, read it and don't ask what it already says.
2. Ask what's still missing in **one** message, 6 questions at most, each with your recommended answer. End with: "Say 'yes to all' to use my answers."

- What does the player do every 10 seconds?
- What do they get for it, and what does that change?
- What's the theme?
- Is it fun with one player in the server? New games are often empty.
- What's the one thing other games like it don't have?
- How many hours a week do you have, and what have you built before? You can't recommend an answer here. If they skip it, plan for a first game and 5 hours a week, and say so.

If the idea is huge ("an open world with everything"), recommend the smallest part that's fun on its own, and put the rest under "Not in version 1".

**Done when:** every question has an answer or a "yes".

## Step 2: Write PLAN.md
Copy `templates/PLAN.md` and fill it in. For a good loop, or for turning "like that game" into something new, open `references/loop-examples.md`.

Check it before you show it:
- 450 words or fewer, and nothing says "TBD".
- The loop has 3 to 5 steps, and each one starts with a verb.
- At least 3 things are listed as not in version 1.
- Every phase has a "done when" that somebody else could check.
- No other game's name, characters or map is in it. You can't see if the new name is free, so ask the owner to search it on Roblox once.

Show the plan and ask: "Is this the game? Yes, or what should change?"

**Done when:** all five checks are true and the owner said yes. For plan only, stop here and tell them the first thing to build.

## Step 3: Build the loop in grey
1. Write the one question this prototype has to answer, for example: "Is stacking boxes on the raft fun for 3 minutes?" Write what a **no** looks like too.
2. List the open Studio windows. Pick an empty or copied place and say its name. If you can't tell which one is safe, ask.
3. Call `list_roblox_skills` and load what fits before you write code. Use it and the Creator Docs for API facts, not your memory.
4. Show the build list, 25 lines at most: parts with sizes, config numbers, scripts with their place. Then go on, no extra yes needed.
5. Build only the loop: plain parts, one number on screen, all tuning numbers in one config module. The server owns that number. Everything else shows in the world, like an enemy that shrinks when it's hit.
6. Start a playtest and do the loop 3 times in a row like a player would, with movement, mouse and keyboard tools.
7. Fix what breaks and run it again. After 3 rounds, stop and say what still fails.

**No Studio connection?** Give the owner each script with its name and place, ask them to press Play, do the loop 3 times and paste the Output window. Until then, the prototype is NOT TESTED.

**Done when:** the loop ran 3 times in one playtest with no new errors, you quoted the output lines, and Studio is back in Edit mode.

## Step 4: The owner plays
Ask them to play for 3 minutes, then ask:
- Did you want to go again when it ended?
- When did it get boring?
- What confused you?

Then they pick one:

| Pick | What happens next |
|---|---|
| **KEEP** | Phase 2 can start, one phase at a time |
| **CHANGE** | Change one thing, then play again. After 3 changes without a KEEP, recommend a smaller loop or a DROP |
| **DROP** | Save why. Finding out now is a good result, it saved weeks |

Write the pick, the date and their reason in `PLAN.md`.

**Done when:** the owner typed the pick and it's in `PLAN.md`. Stop here. Phase 2 is a new job, and it starts when they ask for it.

## Excuses to catch yourself on
| If you think | Do this instead |
|---|---|
| "They asked for the whole game, so I'll build it all" | Plan all of it, build the loop |
| "It ran without errors, so it's a KEEP" | Running isn't fun. Only the owner can pick |
