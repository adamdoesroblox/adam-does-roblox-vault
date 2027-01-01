---
tags: [roblox, faq, launch, ads, retention]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - I Ran Ads but Nobody Plays

What to check when your game gets few players, in the order that usually matters.

## First: who can play it?
A new public game starts with players who are 16 or older (and Trusted Friends). If your game is made for younger kids, most of them can't join yet, and a better thumbnail won't change that.

See who can play in **Creator Hub > your game > Publish Settings > Manage Audience**. To open it for players under 16 you need 100 plays from different highly engaged players in 60 days, plus the other steps on [Roblox's page](https://create.roblox.com/docs/production/publishing/kids-and-select). Step by step, with what it costs: [[Free Guide - Publish Your Roblox Game]].

Your ads have the same limit. While the game is 16+ only, an ad can't bring you 10-year-olds. The ad goal called **Roblox Kids and Select** looks for players who count toward the 100. It costs more per play than normal ads, you don't have to use it, and the campaign stops by itself once your game qualifies. ([Roblox docs](https://create.roblox.com/docs/production/promotion/ads-manager))

## Check in this order
| Step | Question | Where to look | Note |
|---|---|---|---|
| 1 | Do people click? | Creator Hub analytics: impressions vs plays (click-through rate) | [[Thumbnails and Icons]], [[Game Page Checklist]] |
| 2 | Do they stay past the first minute? | Session length, how many leave in the first minute | [[The First 30 Seconds]] |
| 3 | Do they come back tomorrow? | Day 1 retention | [[Retention]] |
| 4 | Is there a reason to come back? | Updates, events, daily rewards | [[Updates and Events]] |
| 5 | Does the game earn from the players it has? | Revenue per player | [[Passes vs Products]] |

Roblox recommends games that keep and bring back players. Ads only buy a test. If steps 1-3 are weak, more ad money won't fix it.

## The usual problems
- **Thumbnail doesn't show the game.** A kid should know what they do in it in one second.
- **Tutorial shows menus, not the fun.** Show the core action first. Daily spins, shops and codes can wait until minute 2 or 3.
- **Too simple to repeat.** Players need something to grow: upgrades, new areas, collections ([[Core Loop]]).
- **Looks outdated.** UI and map quality is the first thing players judge ([[FAQ - How Do I Make UI That Does Not Look AI-Made]]).
- **No updates.** A game that never changes gives no reason to return.

## About ads
- Run a small test first and look at click-through and session length before spending more.
- Pausing ads doesn't always kill a game. If your numbers are good, Roblox can keep sending players on its own.
- More: [[Ads Basics]], [[Analytics Basics]].

## Know who's playing
`AnalyticsService:GetPlayerSegmentsAsync` tells your server if a player is new, coming back after a break or already hooked, and whether they came from ads, search, friends or the home page. Use it to give new players a short tutorial and returning players a welcome-back reward: [[AnalyticsService Player Segments]].

## Get honest feedback
Post in get-feedback in the Adam Does Roblox Discord with your game link, what you want feedback on (thumbnail, first minute, UI) and your numbers. Specific questions get useful answers.

## Related
- [[Pre-Publish Checklist]]
- [[Analytics Basics]]
- [[Retention]]
- [[FAQ Start Here]]
