---
tags: [roblox, free-guide, monetization]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Guide - Monetize Your Roblox Game

Gamepasses, dev products, subscriptions, and when to show them.

By Adam | @adamdoesroblox

## How Roblox games make money

Players spend Robux in your game, and you earn a cut. The trick isn't charging more. It's giving players things they actually want, at the moment they want them.

### The 4 main ways

| Type | What it is | Best for |
|---|---|---|
| **Developer products** | Small buys players can make again and again | Skips, currency, boosts, revives |
| **Gamepasses** | Bought once, owned forever | 2x cash, VIP, extra speed, special items |
| **Subscriptions** | Monthly payment that auto-renews. You pick: Robux (49 or more) or real money ($2.99, $4.99, $7.99, $9.99 or $14.99) | VIP perks, daily bonuses |
| **Private servers** | Players pay to have their own server | Games people play with friends |

> [!tip] Tip
> Start with 1 to 2 developer products and 2 to 3 gamepasses. That's enough for your first game.

> [!info] More about subscriptions
> Roblox pays you in Robux either way. To sell one for real money, your account must be verified by ID or phone number, and some countries can't buy it. A Robux subscription works everywhere, so it's the easier start. ([Roblox docs](https://create.roblox.com/docs/production/monetization/subscriptions))

## The big secret: sell at the right moment

Where and when you show the buy button matters more than the price.

- **Right after they fail:** "Skip this stage?" or "Revive and keep your progress?"
- **Right before a goal:** "You're 50 coins away, grab a boost?"
- **When they see something cool:** a VIP area, a rare item, a faster player.
- **After the first reward and the first upgrade:** a cheap starter pack, as a small button on the screen. Never a popup when they spawn.

### What NOT to do

- Don't lock the main game behind Robux. If free players can't have fun, they leave and never buy anything.
- Don't spam popups. One well-timed offer beats five annoying ones.
- If you sell random rewards like eggs or crates, show the odds in percent. Roblox requires it. In some countries players can't buy them, so tell your AI: "Check `ArePaidRandomItemsRestricted` for each player and hide the offer if it's true." ([Roblox's rules](https://create.roblox.com/docs/production/monetization/paid-random-items))
- Never promise things your game can't give.

## Pricing: a simple price ladder

Give players cheap, mid, and big options so everyone has something they can afford.

| Item | Starting price idea |
|---|---|
| Small skip / small boost | 15 to 49 Robux |
| Starter pack | 49 to 99 Robux |
| 2x cash or 2x speed gamepass | 99 to 299 Robux |
| VIP gamepass | 199 to 499 Robux |
| Big currency pack | 499+ Robux |

> [!tip] Tip
> These are starting points, not rules. Check what similar top games charge, then adjust based on what sells in your Creator Dashboard.

## Build it: the monetization prompt

Paste this into your AI coding tool once your core game **and saving** work. Without saving, players lose the coins they paid for when they leave.

Did you already do Phase 4 of [[Free Guide - AI Roblox Game Prompts]]? Then only write down what you still want to add or change, and put this on top of the prompt: `My game already has a shop. Read it first and change it. Don't build a second shop or a second ProcessReceipt.`

**Copy this prompt**

```text
Add monetization to my Roblox game [Game name]:
- A developer product for [price] Robux that [skips / revives /
  gives currency]
- A 2x [cash / speed / luck] gamepass for [price] Robux
- A VIP gamepass for [price] Robux that gives [perks]

Show the purchase prompt at these moments: [when they fail /
before a goal / when they press a shop button].
Never open a purchase prompt or a popup when a player spawns.

Use placeholder IDs and tell me exactly which products and passes
to create in the Creator Dashboard, with their names and prices.
Give every reward on the server: developer products with
ProcessReceipt, gamepasses by checking who owns the pass. One
purchase gives one reward, never two and never zero.
On shop buttons, get the price from Roblox with
GetProductInfoAsync in a LocalScript, so each player sees their
own price. Don't type prices into the buttons.
Log every purchase with print() so I can see it in the Output
window.
```

Here is the same prompt for **Lava Bakery**, a made-up game. Players grab dough from a table, hold it over a lava pit until it's golden, and sell it at a counter before it burns. The coins buy longer tongs and a bigger tray. The 100 coins, 2x Coins and VIP come from Phase 4 in the prompts guide. "Save my bread" is new here.

**Example, filled in**

```text
Add monetization to my Roblox game Lava Bakery:
- A developer product called "Save my bread" for 19 Robux. It turns
  the bread that just burned golden again, and the 8 seconds start
  over. One buy saves one bread. If that bread is already gone, the
  buy saves the next one that burns.
- A developer product called "100 Coins" for 29 Robux. It gives the
  player 100 coins.
- A "2x Coins" gamepass for 149 Robux. Every sale at the counter
  pays double: 20 for golden bread, 2 for burnt bread. Nothing else
  gets doubled.
- A VIP gamepass for 299 Robux that gives a golden chef hat and a
  VIP chat tag. It only looks cool and gives no extra coins.

Show the purchase prompt at these moments:
- When bread burns: show a small "Save my bread" button for 8
  seconds, with an X to close it. The purchase prompt opens only
  when the player presses the button.
- In the shop: when the player presses Buy on 100 Coins, 2x Coins
  or VIP.
Never open a purchase prompt or a popup when a player spawns.

Use placeholder IDs and tell me exactly which products and passes
to create in the Creator Dashboard, with their names and prices.
Give every reward on the server: developer products with
ProcessReceipt, gamepasses by checking who owns the pass. One
purchase gives one reward, never two and never zero.
On shop buttons, get the price from Roblox with
GetProductInfoAsync in a LocalScript, so each player sees their
own price. Don't type prices into the buttons.
Log every purchase with print() so I can see it in the Output
window.
```

> [!tip] Tip
> Every item in the example has a name, a price, what it does and when it shows up. Leave one out and the AI has to guess.

> [!info] Why not type the price on the button?
> Roblox can show a lower price to players in some countries. A typed price stays the same, so it would be wrong for them. ([Roblox docs](https://create.roblox.com/docs/production/monetization/regional-pricing))

When the AI is done:

1. Publish your game if you haven't yet. Roblox wants that before you make products or passes. How: [[Free Guide - Publish Your Roblox Game]].
2. Create the products and passes in the Creator Dashboard under your game's Monetization tab.
3. Give the real IDs to your AI, or paste them into the game yourself. Without them, nothing can be bought.
4. Test every purchase in Studio before players get the update. Purchases in Studio are pretend, so they don't cost Robux.
5. Watch your Monetization stats and change what isn't selling.

## Use it with the free vault

This guide shows what to sell and when. The free vault has longer notes on every part, so your AI can read how it works instead of guessing.

| When you're here | Open this in the vault | What it gives you |
|---|---|---|
| Choosing what to sell | [[Monetization Overview]] | A yes or no table: pass, product or subscription? |
| Picking prices | [[Robux Price Points and Offer Design]] | Price steps from small to big, and which offer fits which moment |
| Making the shop screen | [[Pricing and Store Design]] | What goes on a shop card, and code that shows the real price |
| Coding a product, like "Save my bread" | [[Developer Products and ProcessReceipt]] | A full script for "one purchase, one reward" |
| Coding a pass, like "2x Coins" | [[MarketplaceService]] | Short code that checks who owns a pass |
| Before real players buy | `adr-remote-and-save-check` | A test of your purchases and saving, and a list of what to fix first |

Some of these notes are long and written for people who already code. Let your AI read them, and ask it to explain what you don't get.

First connect the vault to your AI. You only do that once, and it's Step 4 in [[Free Guide - Connect AI to Roblox Studio]]. Using a chat in your browser? Drag in the 2 notes from the prompt instead. Then send this **before** the big build prompt. It helps you fill in the brackets.

**Copy this prompt**

```text
Open my Adam Does Roblox Vault and read only these 2 notes:
- Monetization Overview
- Robux Price Points and Offer Design

Then look at my game in Studio. If you can't see it, ask me what
players do over and over, and what makes them fail.

Suggest 1 or 2 developer products and 2 or 3 gamepasses for my game.
Put them in a table: name, what the player gets, starting price in
Robux, and the moment to offer it. Say which note each idea is from.

No random rewards, nothing that locks the main game, and no popup
when a player spawns. Only suggest things my game can really give.
Don't build anything yet. Wait for my OK.
```

Like the table? Put those names, prices and moments into the build prompt, and add this line at the end: `Follow 2 vault notes: "MarketplaceService" for the passes, "Developer Products and ProcessReceipt" for the products. Use the save script my game already has. Don't add a second one.`

When it's built, ask for the **full** check from `adr-remote-and-save-check`, because the quick one skips purchases. It's a free skill. How to install it: [[Claude Skills Start Here]].

Get the vault (free): https://whop.com/adam-does-roblox-llc/adam-does-roblox-vault/

Stuck? Ask in the help channel of the Adam Does Roblox Discord. Follow @adamdoesroblox for more free resources.

*Not affiliated with or endorsed by Roblox Corporation, Anthropic, or OpenAI.*

## Related

- [[Free Guide - AI Roblox Game Prompts]]
- [[Monetization Overview]]
- [[Developer Products and ProcessReceipt]]
- [[Robux Price Points and Offer Design]]
- [[Subscriptions and Premium Payouts]]
