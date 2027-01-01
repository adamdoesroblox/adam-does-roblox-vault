---
tags: [roblox, free-guide, prompts]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Guide - AI Roblox Game Prompts

How to write prompts that work, plus a ready one for every phase of your game. No coding needed.

By Adam | @adamdoesroblox

## How this works

The biggest mistake people make is asking AI to build a whole game in one prompt. It gets lost, breaks things, and you end up with a mess you can't fix. Instead, you build in phases: one piece at a time, testing each piece before moving on.

### What you need

- Roblox Studio (free).
- An AI coding tool connected to Roblox Studio. I use Claude Code, which needs a paid Claude plan. Setup steps: [[Free Guide - Connect AI to Roblox Studio]].
- No paid plan, or under 18? Roblox's own Assistant is already inside Studio and needs no extra plan. Any AI chat works too, you just paste the code in yourself: see "No AI that connects to Studio?" below.
- An idea. Phase 0 helps you find one.

### The rules

1. Save before every phase with **File > Save to Roblox with Notes**, so you can go back.
2. Paste one prompt at a time. Wait for the AI to finish.
3. Test it before moving on. If something is broken, fix it now, not later.
4. Fill in anything in [brackets] with your own game's details.
5. If something breaks, use the Fix-It prompt at the end of this guide.
6. Have the free vault? The **In the free vault** line under a phase names a note. You don't have to read it yourself. Add a line like this to your prompt: `First read the note "HUD Design" in my vault.` How to connect the vault is Step 4 in [[Free Guide - Connect AI to Roblox Studio]].

**First day?** Read the next section, then do Phase 0 and Phase 1 and stop there. The other phases can wait.

> [!tip] Tip
> Check the age rule before you sign up. Claude is for ages 18 and up. ChatGPT is for ages 13 and up, and under 18 you need a parent's OK. More: [[FAQ - Which AI Plan Should I Use]].

## How to write a prompt that works

The AI can't see the game in your head. Everything you leave out, it guesses. So tell it these 5 things, in this order:

1. **GAME:** what you're building, and what already works.
2. **JOB:** the one thing you want now. Only one.
3. **DETAILS:** exactly how it behaves, with numbers.
4. **LEAVE ALONE:** what it must not touch.
5. **CHECK:** how it shows you that it's done.

Every phase below uses these 5 words. After a few phases you can write your own.

### Same job, two prompts

All examples use one made-up game, **Lava Bakery**. You grab dough from a table and hold it over a lava pit until it's golden. Then you sell it at a counter before it burns. The coins buy longer tongs and a bigger tray.

Now say you want players to see when the bread is ready. You can ask for that in two ways.

**Weak prompt**

```text
make the baking look better
```

**Good prompt**

```text
GAME: Lava Bakery. Grabbing, baking and selling bread already work.
JOB: Add a small bar above the bread that shows how done it is.
DETAILS: Over the lava, the bar fills up in 6 seconds. Then it turns gold
and runs empty in 8 seconds. When it's empty, the bread is burnt.
LEAVE ALONE: The baking times, the prices and the coins.
CHECK: Bake one bread and let one burn. Show me a screenshot of the bar
while it fills and one while it's gold.
```

"Better" can mean a hundred things, so the AI picks one for you. It can't know that you meant a bar. The good prompt names the thing and the numbers, and you can check it in a minute.

> [!tip] Tip
> Don't know a number? Write "pick a number and tell me which one". You can change it after you play.

### When the AI gets it wrong

Don't write "it doesn't work, fix it". Send one of these:

| What the AI did | What to answer |
|---|---|
| It built too much | "I only asked for [the one thing]. Take out the rest and tell me what you removed." |
| It says done, but nothing happens | "Don't change anything. Play it like a player and show me proof: a screenshot, or the coins before and after." |
| It broke something that worked | "[Feature] worked before your last change. Show me what you changed there and put it back." |
| It looks ugly or cut off on a phone | "Look at it at phone size. Bigger text, fewer words, nothing outside the screen. Change only the looks." |
| It keeps guessing at the same bug | "Stop fixing. Name 2 possible causes, test both and show me the results. Then fix the real one." |

More on this: [[FAQ - Claude Says It Is Done but It Is Not]].

## No AI that connects to Studio?

You can still use every prompt here. Let any AI chat write the code, and put it into Studio by hand. Add this under your prompt:

**Copy this prompt**

```text
You can't see my Studio, so I'll paste your code in by hand. For every
script, tell me its name, its type (Script, LocalScript or ModuleScript)
and its folder. Always give me the full script. Do you need to see a
script we already have? Ask me to paste it. If we need parts, folders,
RemoteEvents or anything else that isn't a script, give me code for
Studio's Command Bar that makes them. I'll do all the playing and testing
myself, so tell me each step and what I should see.
```

1. In Studio's Explorer, point at that folder, click **+** and pick the script type.
2. Delete everything that's already in it, paste the code and rename the script.
3. Code for parts goes into the **Command Bar** (in the **Script** tab). Click **Run**. No Run button? Turn on **File > Beta Features > Multi-line Command Bar**.
4. Press Play. Tell the AI what you saw, and paste any red text from **Window > Output**.
5. Stay in the same chat for the whole game. Starting a new one? Paste all your scripts in first, because the new chat doesn't know them.

Nothing happens and there's no red text? The script is probably in the wrong folder. A Script goes in **ServerScriptService**. A LocalScript goes in **StarterPlayer > StarterPlayerScripts**, or inside its ScreenGui if it runs a menu. All folders: [[Where Scripts Go]].

Have the free vault? Drag the 2 or 3 notes you need into the chat. Don't want to copy code at all? Try Roblox's own Assistant inside Studio: [[FAQ - Which AI Tool Should I Use]].

## Phase 0: Find the idea

**Already picked an idea?** Skip this and go to Phase 1.

No idea yet? [[Free Guide - Trending Roblox Game Ideas]] has a list to start from. Don't guess what players want. Look at what's already blowing up on [Roblox's own charts](https://www.roblox.com/charts) and on sites like [RoTrends](https://www.rotrends.com/), then copy the loop and change the theme. The loop is what players do over and over.

**Copy this prompt**

```text
GAME: I don't have one yet. This Roblox game is popular right now:
[game name + one sentence on what players do].
JOB: Give me 5 ideas with the same kind of loop, but a new theme.
DETAILS: For each one: a name, the loop in 3 steps, and why a kid would
click it. I have [number] hours a week and I've built [what] before.
LEAVE ALONE: The other game's name, characters, map and art.
CHECK: Pick the one that's easiest to build and tell me why.
```

**Example, filled in**

```text
GAME: I don't have one yet. This Roblox game is popular right now:
Soup Rush. Players cook soup and serve it before time runs out.
JOB: Give me 5 ideas with the same kind of loop, but a new theme.
DETAILS: For each one: a name, the loop in 3 steps, and why a kid would
click it. I have 5 hours a week and I've built nothing before.
LEAVE ALONE: The other game's name, characters, map and art.
CHECK: Pick the one that's easiest to build and tell me why.
```

Soup Rush is made up too. Use a real game from the charts.

**You're done when:** you can say your game in one sentence and a friend gets it right away. Search the name on Roblox too. If it's taken, pick another one.

**In the free vault:** the skill `adr-one-page-plan` makes a one-page plan with you, then builds the loop in grey blocks. A skill is a set of written steps your AI follows for one job. Once it's installed, type `/adr-one-page-plan` and your idea in Claude Code. It already does Phase 1, so if you like playing the result, go straight to Phase 2.

> [!tip] Tip
> Pick the idea a 10-year-old would understand from the name alone.

## Phase 1: Build the core loop

The core loop is the one thing players do over and over. Build only that first. If it isn't fun with grey blocks, a nice map won't fix it.

Words like ModuleScript and, later, pcall are for the AI. You don't have to know them.

Open a new, empty place in Studio first. Then open **Window > Output**. That's where the game prints what happens.

**Copy this prompt**

```text
GAME: We're starting a new Roblox game called [game name].
JOB: Build only the core loop: [what the player does, step by step].
DETAILS:
- [How the player does each step, and how many seconds it takes]
- [What the player earns, in numbers]
- [What goes wrong, and what happens then]
- [What the player sees change]
- The server checks every step and gives the rewards.
- Keep all numbers together in one ModuleScript.
- Print a line in the Output window at every step.
LEAVE ALONE: No menus, shop, saving or map yet. Grey blocks are fine.
CHECK: Play the loop 3 times and show me what Output says.
```

**Example, filled in**

```text
GAME: We're starting a new Roblox game called Lava Bakery.
JOB: Build only the core loop: grab dough from a table, hold it over a
lava pit until it's golden, sell it at a counter before it burns.
DETAILS:
- Press E or tap at the table to grab 1 dough. I can only carry 1.
- Stand within 4 studs of the lava's edge to bake it (ignore the height).
  It's golden after 6 seconds. If I step away too early, the timer waits
  until I'm back.
- Once it's golden, it burns 8 seconds later, wherever I am.
- Press E or tap at the counter to sell it. The counter is 60 studs from
  the lava.
- Golden bread pays 10 coins. Burnt bread pays 1 coin.
- Raw dough can't be sold. If I touch the lava, I respawn without it.
- Dough is white, golden bread is orange, burnt bread is black.
- The server checks every step and gives the rewards.
- Keep all numbers together in one ModuleScript.
- Print a line in the Output window at every step. When I sell, print my
  total coins too.
LEAVE ALONE: No menus, shop, saving or map yet. Grey blocks are fine.
CHECK: Play the loop 3 times and show me what Output says.
```

A stud is how Roblox measures length. A normal character walks 16 studs per second.

**You're done when:** you do the loop 3 times in Play mode, and Output shows the right reward each time with no red text. In Lava Bakery that's 3 golden breads and 30 coins.

**In the free vault:** [[Core Loops and Session Design]] has a quick test for your loop.

> [!tip] Tip
> Ask for printed lines in every phase. When something breaks, the Output window tells you where.

## Phase 2: Add the UI

UI is everything on the screen: buttons, counters and feedback, so players know what's happening.

**Copy this prompt**

```text
GAME: [Game name]. The core loop works: [the loop in one sentence].
JOB: Add the UI.
DETAILS:
- A counter that always shows [cash / score / level].
- A [button name] button that [what it does].
- A short effect when the player [wins / levels up / gets a reward].
- Made for phones: big text, big buttons, nothing on the jump button.
- The server checks everything a button spends or gives.
LEAVE ALONE: The core loop. You may only change [one thing, or "nothing"].
CHECK: Press every button in a playtest and show me a screenshot at
phone size.
```

**Example, filled in**

```text
GAME: Lava Bakery. The core loop works: grab dough, bake it, sell it.
JOB: Add the UI.
DETAILS:
- A counter that always shows my coins.
- An Upgrades button that opens a window with 2 things to buy, once each:
  Longer Tongs, 50 coins: bake from 8 studs away instead of 4.
  Bigger Tray, 75 coins: carry 2 doughs instead of 1. Each dough has its
  own timer. One press at the counter sells everything that isn't raw.
- A short effect when the player sells bread: the coins I got jump up,
  like "+10".
- Made for phones: big text, big buttons, nothing on the jump button.
- The server checks everything a button spends or gives.
LEAVE ALONE: The core loop. You may only change how far away I can bake
and how many doughs I can carry.
CHECK: Press every button in a playtest and show me a screenshot at
phone size.
```

**You're done when:** you can read everything on a phone, and every button does its job. Click **Phone** in the **Device Simulator**, the toolbar above your game view in Studio. (Not there? Turn on **File > Beta Features > New Device Simulator** and restart Studio.) Then buy each thing once. In Lava Bakery, 50 coins are gone and you can bake from 8 studs away. Don't want to earn the coins first? Ask the AI to give you 200 coins for this playtest only.

**In the free vault:** [[HUD Design]] shows what goes where on the screen. Looks boring? [[FAQ - How Do I Make UI That Does Not Look AI-Made]].

## Phase 3: Save progress

If players lose their stuff when they leave, they won't come back.

> [!warning] Do this first
> Studio can't save until you switch it on. Publish the game once with **File > Publish**. Players can't join until you release it. Then open **File > Experience Settings > Security**, turn on **Enable Studio Access to API Services** and click **Save**. If you skip this, the game asks you to rejoin every time you press Play. Switch it off again before you release the game. Can players already join? Then test in a separate game, because Studio uses the same saved data as the live one. How: [[FAQ - Why Does My Data Not Save in Studio]].

**Copy this prompt**

```text
GAME: [Game name]. The core loop and the UI work.
JOB: Save every player's progress with DataStoreService.
DETAILS:
- Save [everything a player must keep].
- A new player starts with [start values].
- Load when a player joins. Save when they leave, every [number] minutes,
  and when the server shuts down (BindToClose).
- Use the player's UserId as the key.
- Put every DataStore call in a pcall. Print errors, try up to 3 times.
- No earning or buying until the player's save has loaded.
- If loading fails, don't save for that player. Ask them to rejoin.
LEAVE ALONE: How the game plays. Only add saving.
CHECK: Earn something, stop, play again. Show me both numbers.
```

**Example, filled in**

```text
GAME: Lava Bakery. The core loop and the UI work.
JOB: Save every player's progress with DataStoreService.
DETAILS:
- Save coins, Longer Tongs (yes or no) and Bigger Tray (yes or no).
- A new player starts with 0 coins and no upgrades.
- Load when a player joins. Save when they leave, every 3 minutes,
  and when the server shuts down (BindToClose).
- Use the player's UserId as the key.
- Put every DataStore call in a pcall. Print errors, try up to 3 times.
- No earning or buying until the player's save has loaded.
- If loading fails, don't save for that player. Ask them to rejoin.
LEAVE ALONE: How the game plays. Only add saving.
CHECK: Earn coins and buy Longer Tongs, stop, play again. Show me the
coins and the tongs before and after.
```

**You're done when:** you earn something, press Stop, press Play again, and it's still there. Do it 3 times.

**In the free vault:** [[DataStoreService]] has a small save script. The skill `adr-remote-and-save-check` tries to cheat and to lose your data, then lists what to fix.

## Phase 4: Add monetization

Give players ways to spend Robux that feel fair: skipping, boosting, or showing off. A **game pass** is bought once and kept forever. A **developer product** can be bought again and again, like a pack of coins.

**Copy this prompt**

```text
GAME: [Game name]. The core loop, the UI and saving work.
JOB: Add things to buy with Robux.
DETAILS:
- A developer product that [skips / gives a boost / gives currency].
- A 2x [cash / speed / luck] game pass.
- A VIP game pass that gives [perks].
- Players see them [where and when]. Never when they spawn.
- Products: one ProcessReceipt script on the server. Save the item and
  the PurchaseId together in the player's save, then return
  PurchaseGranted.
- Passes: the server asks UserOwnsGamePassAsync when a player joins,
  spawns or uses the perk. The perk also starts right after buying.
  Don't save who owns a pass.
- Shop buttons read the price with GetProductInfoAsync in a LocalScript.
  Don't type prices in.
LEAVE ALONE: Players must still get [the main goal] without paying.
CHECK: Use 0 for the IDs. List what I must create in the Creator
Dashboard, with a name and a starting price for each, and how I test each
one in Studio.
```

**Example, filled in**

```text
GAME: Lava Bakery. The core loop, the UI and saving work.
JOB: Add things to buy with Robux.
DETAILS:
- A developer product that gives 100 coins.
- A 2x coins game pass. Every sale at the counter pays double: 20 for
  golden bread, 2 for burnt bread. Nothing else gets doubled.
- A VIP game pass that gives a golden chef hat and a VIP chat tag.
- Players see them in a Shop window, and the 100 coins also when they
  can't pay for an upgrade. Never when they spawn.
- Products: one ProcessReceipt script on the server. Save the item and
  the PurchaseId together in the player's save, then return
  PurchaseGranted.
- Passes: the server asks UserOwnsGamePassAsync when a player joins,
  spawns or uses the perk. The perk also starts right after buying.
  Don't save who owns a pass.
- Shop buttons read the price with GetProductInfoAsync in a LocalScript.
  Don't type prices in.
LEAVE ALONE: Players must still get both upgrades without paying.
CHECK: Use 0 for the IDs. List what I must create in the Creator
Dashboard, with a name and a starting price for each, and how I test each
one in Studio.
```

You create the products and passes in the [Creator Dashboard](https://create.roblox.com/dashboard/creations), then give their IDs to the AI. Some guides call that website Creator Hub. Your game has to be published once before Roblox lets you make them.

**You're done when:** you buy everything once in a Studio playtest and get it right away. In Lava Bakery: 100 more coins, golden bread pays 20, and the hat is on your head. Then press Stop and Play. The 100 coins must still be there. Studio purchases are only tests, so no Robux is spent.

**In the free vault:** [[MarketplaceService]] explains passes and products, with code. Prices and good moments to sell: [[Free Guide - Monetize Your Roblox Game]].

## Phase 5: Polish it

Everything works now, but it's still grey blocks. First make it look like a real place, then add the rest.

### First: turn the grey blocks into a real place

Do one area at a time, and send this again for the next one.

**Copy this prompt**

```text
GAME: [Game name]. Everything works, but it's still grey blocks.
JOB: Make only [one area] look good.
DETAILS:
- It should look like [the place, in one sentence].
- Use [3 or 4 colors] and [smooth or studded] parts.
- Keep the way free, so players see where to go.
- Keep every part that a script uses. Build around it.
LEAVE ALONE: All scripts, all distances and all other areas.
CHECK: Take a screenshot from where the player stands. Name 3 things that
look wrong and fix them. Then play the loop once.
```

**Example, filled in**

```text
GAME: Lava Bakery. Everything works, but it's still grey blocks.
JOB: Make only the lava pit look good.
DETAILS:
- It should look like an old stone oven in a cave.
- Use orange, dark grey and warm yellow, and smooth parts.
- Keep the way free, so players see where to go.
- Keep every part that a script uses. Build around it.
LEAVE ALONE: All scripts, all distances and all other areas.
CHECK: Take a screenshot from where the player stands. Name 3 things that
look wrong and fix them. Then play the loop once.
```

Have a picture of the look you want? Add it to the prompt. Use it for the style only, never copy somebody's map.

**You're done when:** a friend can tell from one screenshot what this place is, and the loop still works.

**In the free vault:** [[FAQ - Why Do My AI Maps Look Bad]] has the usual mistakes and how to fix them.

### Then: sounds, effects and a daily reward

This is what makes a game feel finished: sounds, effects, and a reason to come back. A daily reward is one of the easiest ways to get that. These are 4 jobs, so the AI has to stop after each one.

**Copy this prompt**

```text
GAME: [Game name]. Everything works and looks good, but it feels empty.
JOB: Add these 4 things. Stop after each one and wait for my OK.
DETAILS:
1. Sounds for [clicks, rewards, wins].
2. A small effect when the player [gets a reward / levels up].
3. A top 10 leaderboard for [top stat], with players from all servers.
4. A daily reward: [what they get], with a Claim button. Once a day, by
   the server's clock.
Don't make up sound IDs. Search the Creator Store or ask me.
LEAVE ALONE: The loop, the prices and everything that's already saved.
CHECK: After each one, play the loop and tell me if it still works.
```

**Example, filled in**

```text
GAME: Lava Bakery. Everything works and looks good, but it feels empty.
JOB: Add these 4 things. Stop after each one and wait for my OK.
DETAILS:
1. Sounds for baking (sizzle), golden bread (ding) and selling (coins).
2. A small effect when the player sells golden bread: a few sparks.
3. A top 10 leaderboard for breads sold, with players from all servers.
4. A daily reward: 30 coins, with a Claim button. Once a day, by the
   server's clock.
Don't make up sound IDs. Search the Creator Store or ask me.
LEAVE ALONE: The loop, the prices and everything that's already saved.
CHECK: After each one, play the loop and tell me if it still works.
```

**You're done when:** every reward has a sound and an effect, you're on the leaderboard, and you can't take the daily reward twice. Try that again after you press Stop and Play.

**In the free vault:** [[Free Asset and Audio Sites]] for sounds, and [[Daily Rewards System End to End]].

## Phase 6: Playtest and fix

Let the AI test the game for you instead of clicking around for hours. It reports first, then you choose what it fixes.

**Copy this prompt**

```text
GAME: [Game name]. All phases are built.
JOB: Playtest the whole game and tell me what's broken.
DETAILS: Act like a new player. If my save already has coins or items,
ask me if you may reset it first. Then press Play:
- Do the loop twice: [the loop, with the numbers you expect].
- Do it wrong: [too early, not enough money, 5 fast clicks].
- Reset your character and do the loop again.
- Read every red and orange line in the Output window.
LEAVE ALONE: All scripts, until I say what to fix.
CHECK: Make a table: what you did, what should happen, what happened,
and WORKS, BROKEN or NOT TESTED. No proof (a number before and after, or
a screenshot) means NOT TESTED. Worst problem first.
```

**Example, filled in**

```text
GAME: Lava Bakery. All phases are built.
JOB: Playtest the whole game and tell me what's broken.
DETAILS: Act like a new player. If my save already has coins or items,
ask me if you may reset it first. Then press Play:
- Do the loop twice: bake and sell 2 golden breads, 10 coins each.
- Do it wrong: sell raw dough, buy the 75 coin tray with 20 coins, press
  E at the counter 5 times fast with one bread.
- Reset your character and do the loop again.
- Read every red and orange line in the Output window.
LEAVE ALONE: All scripts, until I say what to fix.
CHECK: Make a table: what you did, what should happen, what happened,
and WORKS, BROKEN or NOT TESTED. No proof (a number before and after, or
a screenshot) means NOT TESTED. Worst problem first.
```

Then answer: "Fix number 1 only. Test it again and show me."

**You're done when:** nothing says BROKEN, and you tried everything that says NOT TESTED yourself.

**In the free vault:** the skill `adr-playtest-report` does the same test and shows proof for every line. Installed it? Use it instead of the prompt above: type `/adr-playtest-report test my whole game`.

> [!tip] Tip
> Do one last test yourself on a real phone before you publish.

## Bonus: The Fix-It prompt

When something breaks, don't start over. Give the AI the exact error and let it find the problem.

**Copy this prompt**

```text
GAME: [Game name]. It worked until [the last thing that changed].
JOB: Find and fix this one bug.
DETAILS:
- What I did: [your steps].
- What I expected: [what should happen].
- What happened: [what happened instead].
- Red text from the Output window: [paste it, or "none"].
LEAVE ALONE: Everything that already works.
CHECK: Tell me the cause before you fix it. Then do the same steps again
and show me that it works.
```

**Example, filled in**

```text
GAME: Lava Bakery. It worked until we added saving.
JOB: Find and fix this one bug.
DETAILS:
- What I did: I bought the Bigger Tray for 75 coins. I had 80 coins.
- What I expected: 5 coins left, and I can carry 2 doughs.
- What happened: 5 coins left, but I still carry only 1 dough.
- Red text from the Output window: ServerScriptService.BakeServer:42:
  attempt to index nil with 'TraySize'
LEAVE ALONE: Everything that already works.
CHECK: Tell me the cause before you fix it. Then do the same steps again
and show me that it works.
```

**You're done when:** you repeat your steps yourself and get what you expected.

Still broken after 2 tries? Go back to your last save. In Studio, open **Window > Version History**, click the three dots next to an older version and pick **Open Local Copy**. Copy the part that still works from there into your game. More ways to undo: [[FAQ - How Do I Undo What Claude Did]].

**In the free vault:** [[Symptom Finder]] and [[Common Luau Errors]] list hundreds of problems. Let your AI look yours up. Add this to the prompt: `Search "Symptom Finder" and "Common Luau Errors" in my vault for this problem first.`

## Use it with the free vault

The prompts tell the AI what to build. The free vault is a folder of Roblox notes that shows it how.

| When you're here | Open this in the vault | What it gives you |
|---|---|---|
| Phase 0 and 1 | `adr-one-page-plan` | A one-page plan and a grey-block test |
| Phase 2 | [[HUD Design]] | What goes where on the screen |
| Phase 3 | `adr-remote-and-save-check` | A test for cheating and lost data |
| Phase 4 | [[MarketplaceService]] | Passes and products, with code |
| Phase 6 | `adr-playtest-report` | A real playtest with proof |
| Something broke | [[Symptom Finder]] | The likely cause and the fix |

The names with `adr-` are skills: written steps the AI follows for one job. Install them first: [[Claude Skills Start Here]].

This prompt makes the AI fill in the brackets with you. Use it for Phase 1 to 5. If a phase names two notes, write down both. For Phase 0 and 6, start the skill instead: type `/adr-one-page-plan` or `/adr-playtest-report` and one sentence about your game.

**Copy this prompt**

```text
The Adam Does Roblox Vault is in this folder: [path to the folder].
Read only these notes: "Free Guide - AI Roblox Game Prompts",
"Where Scripts Go" and "[the note named under your phase]".
My game: [one sentence]. What works: [list]. Next is Phase [number].
Fill in the prompt for that phase. Ask me for every number you need, in
one message. Show me the finished prompt and build it after I say yes.
```

Your AI needs to know where the vault folder is: Step 4 in [[Free Guide - Connect AI to Roblox Studio]]. Only have an AI chat in your browser? Drag the notes in instead, and leave out the first line.

Get the vault here, it's free: https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/

## What's next: go build your first game

Start with Phase 0 today. When your game is built, go on with these, in this order:

1. [[Free Guide - Thumbnail Prompt Pack]]: make the picture people click.
2. [[Free Guide - Publish Your Roblox Game]]: get it online, step by step.
3. [[Free Guide - Monetize Your Roblox Game]]: what to sell, and when.

Stuck or want feedback? Post in the help and feedback channels of the Adam Does Roblox Discord.

*Not affiliated with or endorsed by Roblox Corporation.*

## Related

- [[Free Guide - Connect AI to Roblox Studio]]
- [[Free Guide - Trending Roblox Game Ideas]]
- [[Free Guide - Monetize Your Roblox Game]]
- [[Prompting and Verifying AI Output]]
- [[Claude Skills Start Here]]
- [[DataStoreService]]
