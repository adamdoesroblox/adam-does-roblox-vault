---
tags: [roblox, free-guide, publishing]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Guide - Publish Your Roblox Game

From a finished place in Studio to a game people can play, step by step, and what it takes to open it to players under 16.

By Adam | @adamdoesroblox

Every rule here was checked in the Roblox docs on December 29, 2026. Roblox changed these rules several times in 2026, so if your screen looks different, trust your screen.

## The short version
- Publishing and releasing are two different things. After you publish, only you and your editors can play. After you **release**, players can.
- Your first release reaches players who are **16 and older**, plus your Trusted Friends. That is free.
- To reach players **under 16**, your account needs more checks, and your game needs **100 highly engaged players in 60 days**.
- You can't skip straight to everyone unless you pay a very big fee. So plan your launch in two parts.

## Who can play, and what you need

| You need | 16+ and Trusted Friends | All ages (5 and up) |
|---|---|---|
| Account in good standing, at least 2 days old | Yes | Yes |
| Age check | Face check or ID | Under 18: face check. 18 or older: government ID |
| 2-Step Verification | No | Yes |
| Content Ratings Questionnaire | First question only | All of it |
| Rating you need | Anything that isn't Restricted (18+) | Minimal, Mild or Moderate. Ages 5 to 8 only see Minimal and Mild |
| Roblox Plus or Premium for 2 months in a row, **or** 1,000 Robux once per game | No | Yes, one of the two |
| 100 highly engaged players in 60 days, plus a safety review | No | Yes |

For a group game, the **group owner** has to meet these.

## Step 1: Get your account ready
Do this first, because a brand new account has to wait.

1. Make sure your Roblox account is at least 2 days old.
2. Do the age check when Roblox asks for it. It's a face check with your camera, or an ID. The ID way is only for people 13 and older. If you're younger, do it together with a parent.
3. Turn on **2-Step Verification** in your account settings now. You need it later for all ages, and it makes your account much harder to steal.

Never do an age check for someone else, and never let someone do yours.

## Step 2: Publish it (only you can see it)
1. In Studio, click **File > Publish**.
2. Fill in the window: name, description, genre, icon, thumbnail. Everything can be changed later.
3. Click **Save**.

| Part | Size or rule |
|---|---|
| Icon | 512 x 512 pixels, one clear subject |
| Thumbnails | 1920 x 1080 pixels, up to 10, showing your real game |
| Description | First sentence says what the player does |
| Name | Short, your own, no word spam |

Don't leave the default picture. Since [December 11, 2026](https://devforum.roblox.com/t/5027988), Roblox swaps out images that break its rules, and a game that shows the default thumbnail isn't eligible for recommendations on the homepage. All sizes and picture rules are in the free vault: [[Thumbnails Icons and Store Page]]. Prompts for making the pictures: [[Free Guide - Thumbnail Prompt Pack]].

## Step 3: Test it with friends
1. In Studio, click **File > Invite early testers**.
2. Pick up to 10 friends and click **Invite**.

| Your age | Friends you can invite |
|---|---|
| 9 to 12 | 9 to 15, and under 9 if their parent says yes |
| 13 to 15 | 9 to 17 |
| 16 to 17 | 13 and older |
| 18 or older | 16 and older |

Someone outside your range has to be your **Trusted Friend** on Roblox. For a group game, the testers have to be group members. Testers need an age check too.

Watch them play and don't help. Write down where they stop, what they ask, and when they leave. Fix those things before you release.

### Check this before you release

Really check each line. Don't tick it from memory.

- [ ] Somebody who never saw your game starts playing within a minute, and you didn't explain anything
- [ ] You can do the main loop (the thing players do over and over) twice, with no red text in the Output window
- [ ] After you reset your character, everything still works
- [ ] After you leave and come back, your progress is still there, if your game saves
- [ ] Every button and text fits on a phone screen
- [ ] The server decides prices, coins and rewards, never the player's device. Not sure? The AI check below looks for this
- [ ] Every pass and product gives the right thing for the right price, if you sell something
- [ ] Test buttons, free coins and admin commands don't work for normal players
- [ ] Every model, sound and picture is yours, or you're allowed to use it
- [ ] You saved a copy of your place, so you can go back

### Let your AI check it too

Is your AI connected to Studio? Then it can play your game and look for problems. Not connected yet? See [[Free Guide - Connect AI to Roblox Studio]]. Open your game in Studio and run this before your friends come. Run it again after your last fix.

**Copy this prompt**

```text
GAME: [Name of your place]. Players [your loop, step by step, with the
numbers you expect].
It saves [what it saves, or "nothing"].
It sells [passes and products, or "nothing"].
JOB: Check my game before I release it. Use the Studio connection.
DETAILS: Start a playtest and play like a new player.
1. Join. Can I move, and is it clear what to do first?
2. Do the whole loop twice. Did the numbers change the right way on
   the server?
3. Do it wrong: [2 or 3 mistakes a player could make]. Also press
   [your main button] 5 times fast.
4. Reset my character. Does the loop still work?
5. Pick a phone in the Device Simulator. Is anything cut off or too
   small?
Then read the scripts.
6. Can a player's device decide a price, a reward or an amount?
7. Are there test cheats, free coins or shortcuts left in the game?
LEAVE ALONE: Everything. Don't change, publish, upload or buy
anything. If a test could change saved player data, ask me first.
CHECK: Make a table: test, what happened, proof, and PASS, FAIL or
NOT TESTED. No proof means NOT TESTED. Show me the red lines from the
Output window. Then list what to fix, worst first.
```

You only fill in the brackets. This is how it looks for **Lava Bakery**, the made-up game from [[Free Guide - AI Roblox Game Prompts]]. The rest of the prompt stays the same.

**Example, filled in**

```text
GAME: Lava Bakery. Players grab dough at a table, hold it over a lava
pit until it's golden, and sell it at a counter before it burns. Golden
bread pays 10 coins, burnt bread pays 1.
It saves coins, Longer Tongs and Bigger Tray.
It sells a 2x coins pass, a VIP pass and a pack of 100 coins.

3. Do it wrong: sell with empty hands, sell raw dough, and buy the
   Bigger Tray without enough coins. Also press E at the counter 5
   times fast with one bread.
```

The more exact your mistakes are, the better the test. "Sell with empty hands" finds more than "check for bugs".

What to do with the answer:

- **FAIL:** write "Fix number 1 only, then run that test again." Go on when it's a PASS.
- **NOT TESTED:** nobody checked it yet. Test it yourself.
- **PASS:** look at the proof. If there isn't any, ask for it.

An AI can't tell you if your game is fun, and it can't try a real phone or a real purchase. You and your friends still have to do that.

## Step 4: Release it
1. In Studio, click **File > Publish** again, then **Continue**.
2. Roblox asks one question: does your game have age-restricted content? Most games answer **No**. Read the examples next to the question and tell the truth.
3. Click **Publish**. If Studio asks for a version name or notes, write what's new in one line.

With **No**, your game gets the label **Content May Vary** and opens to age-checked players 16 and older. With **Yes**, you fill in the whole questionnaire first.

Then check it:
- Go to **Creator Hub > your game > Publish settings > Manage Audience > Manage access**, tab **Public**. If **Friends** is on, only your friends can play. Turn it off for everyone.
- Ask a friend who isn't an editor to join on a phone.
- Play the live game once yourself. Check that it loads, and that your progress is still there after you rejoin.

> [!tip] Tip
> When you publish an update, old servers keep running the old version. Restart them in **Creator Hub > your game > Monitoring > Observability > Server Management > Restart Servers**, and pick **Restart only servers with outdated versions**.

## Step 5: Fill in the whole questionnaire
Do this early, even if you're far from 100 players. Some regions only show games that have it.

1. Go to **Creator Hub > your game > Publish settings > Content ratings**.
2. Click **Get a rating**. Set aside 15 minutes to an hour.
3. Answer for the **strongest** thing in your game, not for the average. One bloody boss counts.
4. Update your answers when an update changes your content.

Things that keep a game at 16 and older: letting players draw or publish anything they want (free-form creation), a game that is mainly for hanging out and chatting (with private rooms it's even 18+), and any rating above Moderate.

## Step 6: Reach 100 highly engaged players
Roblox wants proof that real people play your game, not bots. A **highly engaged player** has:

- an age check, and an account that isn't brand new
- real playtime in **your** game
- bought something **anywhere** on Roblox in the last 60 days. It doesn't have to be in your game, so your game can be completely free

Roblox doesn't share the exact playtime or amount. You need 100 different players like that inside 60 days. The number was 500, then 250, and Roblox started lowering it to [100 on November 19, 2026](https://devforum.roblox.com/t/4930524).

See your count in **Creator Hub > your game > Publish settings > Manage Audience**. It updates every hour.

### A plan for the 60 days
This is a way to work, not a promise.

| When | Do this | Why |
|---|---|---|
| Week 1 | Fix the first minute. Look at where people leave | Someone who quits after 30 seconds probably doesn't count |
| Week 2 | Bring in people who are 16 or older: older friends, their friends, your group, your Discord | Younger players can't join yet, so posts aimed at them are wasted now |
| Weeks 3 to 6 | One small update a week. Post a short clip of each one | Gives people a reason to come back and play longer |
| Weeks 4 to 8 | Compare the count every week. Do more of what moved it | The 60 days keep moving. Old plays drop out |

- **Ads can help.** Ads Manager has a goal called **Roblox Kids and Select**. It shows your game to players who count, costs more per play, and stops when you reach the number. The goal **Only longer plays** doesn't do that job. You need to be 13 or older for Ads Manager, and 18 or older to pay by card. Fix your first minute before you pay for anything. What to check first is in the free vault: [[FAQ - I Ran Ads but Nobody Plays]].
- **Don't fake it.** No alts, no bots, no "I play yours, you play mine", no Robux for joining. Roblox looks for exactly that, and you can lose the game.
- **After you pass,** your game needs at least 25 highly engaged players to stay open for all ages. So keep updating.

## Step 7: Open it for all ages
1. Open **Manage Audience**. It shows which requirements are still missing.
2. Choose Roblox Plus or Premium (2 months in a row), or the 1,000 Robux fee.
3. When everything is checked off and the safety review is fine, your game can show up for younger players.

You also need the subscription or the fee when you **update** a game that's open to all ages. If your subscription ends, the game stays up.

## What it costs

| Thing | Price | Do you need it? |
|---|---|---|
| Publish and release to 16+ | Free | Yes |
| Publishing fee | 1,000 Robux per game, once, refundable | Only for all ages, and only without the subscription |
| Expedited review (skips the wait for 100) | 50,000 Robux per game, refundable | No. It's for big timed launches |
| Ads | You choose | No |

> [!warning] Watch out
> Paying 1,000 Robux does **not** open your game to everyone. You still need the 100 players and the safety review. Also read the refund rule on the pay screen first. One Roblox page says the fee comes back by itself after 90 days, another says after your game keeps 25 highly engaged players for 60 days. If your game gets removed for breaking the rules, the fee is gone.

## Stuck?

| Problem | What it usually is |
|---|---|
| Friends can't find or join my game | You published but didn't release (step 4), or they have no age check, or they're under 16 |
| My friends are all under 16 | Invite them as early testers (step 3) |
| My under-16 account can't see other new games | Same rule. Those games aren't open to all ages yet |
| Lots of plays, but the count doesn't move | Those players have no age check, didn't play long enough, or didn't buy anything on Roblox in 60 days |
| The count went down | Plays older than 60 days dropped out |
| The rating takes days | That can happen if your account isn't verified as 18 or older |
| I can't find where to pay | The docs say **Audience > Reach**. Newer screens have it under **Manage Audience** |
| My icon disappeared | Roblox replaced it because it broke the image rules. Make a new one, don't upload the same one again |
| Roblox shows me ratings to accept | Read them, then accept in **Publish settings > Content ratings**. Games open to all ages have to do this by [February 2, 2027](https://devforum.roblox.com/t/4985897) to stay available in Australia |

## Checklist
- [ ] Account is 2 days old, age check done, 2-Step Verification on
- [ ] Name, description, genre, icon and thumbnails are mine
- [ ] Tested by friends, on a phone
- [ ] Went through the list in step 3, and fixed what was broken
- [ ] Released, and a friend who isn't an editor could join
- [ ] Whole questionnaire filled in truthfully
- [ ] I know my highly engaged player count today

Is your game out? [[Free Guide - Monetize Your Roblox Game]] shows what you can sell, and when to show it.

## Use it with the free vault

This guide gets your game online. The free vault helps you make your game page and the first minute better, and has skills that test your game for you. A skill is a set of written steps that your AI follows for one job.

| When you're here | Open this in the vault | What it gives you |
|---|---|---|
| Step 2: your game page | [[Thumbnails Icons and Store Page]] | Sizes, picture rules, and how to write a name and description |
| Step 3: testing | `adr-playtest-report` (skill) | A real playtest, with proof on every line |
| Step 3: coins, saving or a shop | `adr-remote-and-save-check` (skill) | Tries to cheat and to lose progress, then lists what to fix |
| Step 6: the first minute | [[Onboarding and First Session]] | A plan for the first 60 seconds |
| Step 6: before you pay for ads | [[FAQ - I Ran Ads but Nobody Plays]] | What to check, in the right order |
| Later: before a big update | [[QA Checklists Before Release]] | A longer checklist, for when you have some experience |

**Copy this prompt**

```text
The Adam Does Roblox Vault is in this folder: [path to the folder]
Read only these 2 notes in it: "Thumbnails Icons and Store Page" and
"Onboarding and First Session".

My game: [name + what players do, in one sentence]
A new player's first minute: [what they see and do, step by step]

1. Write 3 short names and one description. The first sentence says
   what the player does. Only name things that are in my game.
2. Tell me what my icon and 2 thumbnails should show.
3. Compare my first minute with the plan in the note. What's missing?
4. List the 3 things I should fix before I release, worst first.
Don't change my game yet. Wait for my OK.
```

Your AI needs to know where the vault folder is. That's Step 4 in [[Free Guide - Connect AI to Roblox Studio]]. Only have an AI chat in your browser? Drag the two notes into the chat instead, and leave out the first line.

The two skills do nothing until you add them to your AI tool. The steps are in [[Claude Skills Start Here]].

Get the vault here (free): https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/

Stuck? Ask in the help channel of the Adam Does Roblox Discord.

Sources, all Roblox docs: [publishing](https://create.roblox.com/docs/production/publishing/publish-games-and-places), [all ages](https://create.roblox.com/docs/production/publishing/kids-and-select), [content ratings](https://create.roblox.com/docs/production/promotion/content-ratings), [ads](https://create.roblox.com/docs/production/promotion/ads-manager)

*Not affiliated with or endorsed by Roblox Corporation, Anthropic, or OpenAI.*

## Related
- [[FAQ - Why Is My Game Only for Ages 16 and Up]]
- [[FAQ - I Ran Ads but Nobody Plays]]
- [[Thumbnails Icons and Store Page]]
- [[QA Checklists Before Release]]
- [[Free Guide - Monetize Your Roblox Game]]
