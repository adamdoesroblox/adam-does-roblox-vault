---
tags: [roblox, engine-reference, platform-changes]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# What Changed on Roblox - December 2026

What will change or break in your game from January to May 2027, what to do about it, and what Roblox added in December.

Every line was checked against the linked official Roblox post or docs page on December 29, 2026. Dates can move, so open the link before you plan around one.

## The five that hit the most games
1. Your game has **custom chat, chat tags or a chat log**: [[TextChatService]].
2. Your game has **ragdolls, head movement, custom weapons or accessories** on R15 avatars: [[Avatar Joint Upgrade - Fix Your Game Before February 18]].
3. Your game **starts something dangerous the second a player joins**: [[Pre-Roll Ads - Fix Your Join Flow]].
4. You **update animations by uploading a new version**: [[Playing Animations from Scripts]].
5. You **sell game passes** and use a script that reads `ProductId`: [[MarketplaceService]].

None of these? Read the table once and carry on building.

## Dates: January to May 2027

| Date | What changes | What to do |
|---|---|---|
| **January 12** | The server ignores a player's device when it deletes a character, or a part of one like the head. `Workspace.RejectCharacterDeletions` can't be turned off any more. ([post](https://devforum.roblox.com/t/2196175)) | If a LocalScript destroys a character or a body part, do that in a server Script. |
| **January 14** | New games get game IDs that don't count up. Existing games keep theirs. ([post](https://devforum.roblox.com/t/5038569)) | Nothing. |
| **January 15** | `PlayerOwnsBundleAsync` in a LocalScript respects private inventories. Checking another player can give an error. ([post](https://devforum.roblox.com/t/5034023)) | Check on the server and wrap it in `pcall`. |
| **Mid January** | Places saved to the cloud use the new `.rbx` file format. ([post](https://devforum.roblox.com/t/5027517)) | Nothing in Studio. If a tool downloads your places, check that it can read `.rbx`. |
| **January 19** | Meshes and images can have versions. An ID without a version keeps showing the version it had. ([post](https://devforum.roblox.com/t/4977769)) | Nothing for most games. Code that cuts the number out of an asset ID can break on IDs that end in `&version=3`. |
| **January 21** | `GetProductInfoAsync` gives `ProductId` = 0 for game passes and assets. ([post](https://devforum.roblox.com/t/5027794)) | Use the pass ID you already have. Developer products are not affected. |
| **January 29** | Planned start of Ban Lists: one ban list for several of your games. ([post](https://devforum.roblox.com/t/4984348)) | Optional. Only link a list you own or trust: everyone on it is banned from your game, and you can't make an exception. |
| **February 2** | Games in Roblox Kids and Select need an accepted IARC age rating form to stay playable in Australia. ([post](https://devforum.roblox.com/t/4985897)) | Roblox fills it in. Open your game's settings in Creator Hub, check the answers and accept. Other games: nothing. |
| **February** (no day yet) | Platform-integrated chat is turned on for every game. Scripts can no longer read what players type. You can turn it off for now. ([post](https://devforum.roblox.com/t/4948433)) | Test it now. Steps in [[TextChatService]]. |
| **February 15** | Pre-roll ads also reach games that Roblox expects to need a join change. ([post](https://devforum.roblox.com/t/5032249)) | Test joining your game with an ad: [[Pre-Roll Ads - Fix Your Join Flow]]. |
| **February 17** | Audio and video can have versions, same rules as January 19. ([post](https://devforum.roblox.com/t/4977769)) | Nothing for most games. |
| **February 18** | All R15 avatars get the new joints. No way to opt out. ([post](https://devforum.roblox.com/t/5011479)) | Test ragdolls, animations, weapons and accessories: [[Avatar Joint Upgrade - Fix Your Game Before February 18]]. |
| **End of February** | Players who left and old characters are always destroyed. `Workspace.PlayerCharacterDestroyBehavior` is removed. ([post](https://devforum.roblox.com/t/4975616)) | In `PlayerRemoving`, copy the values you need **before** any wait. See [[Players Service]]. |
| **Early 2027** (estimate) | Roblox's movement and camera scripts switch to Input Actions. ([post](https://devforum.roblox.com/t/4678416)) | Only a risk if you changed those scripts. See [[Input Actions and Server Authority in Plain Words]]. |
| **March 1** | Roblox starts taking a share of brand deals inside games. ([post](https://devforum.roblox.com/t/4527365)) | Only if a brand pays you: use the Viewability Tracking API by then. |
| **March 31** | An animation ID without a version stays on the version of that day. ([post](https://devforum.roblox.com/t/4977769)) | If you update animations by uploading a new version, switch to version numbers. See [[Playing Animations from Scripts]]. |
| **May 2027** | Platform-integrated chat becomes required for everyone. ([post](https://devforum.roblox.com/t/4948433)) | Be done with custom chat before this. |

**No exact day yet: scoped user IDs.** Roblox's [November 9 post](https://devforum.roblox.com/t/4984348) points to January 2027. Players who join your game for the first time after the rollout get a user ID that only counts in your game. Everyone who played before keeps their ID, and saves by `UserId` keep working. It only matters if you share saves, bans or admin lists between games, or with an outside tool, by user ID. ([docs](https://create.roblox.com/docs/players/users), [post](https://devforum.roblox.com/t/4677155))

**Do you run a website, bot or tool that reads Roblox data?** More web addresses need a login on January 8 (Favorites) and January 15 (Inventory), group role descriptions disappear on January 6, and game pass creator data on January 12. Roblox's answer is Open Cloud with an API key that you keep secret. [Official list](https://devforum.roblox.com/t/62889).

## Rules that already count
- **Player text outside the chat:** signs, boards, pet names and similar may change at most once per minute. Players must not be able to chat with them. Roblox says games that ignore this can be suspended. ([post](https://devforum.roblox.com/t/4948433))
- **Icons and thumbnails:** since December 11, images that break the rules are replaced. A game left with the default thumbnail is not shown in Home recommendations. Not allowed, for example: heavy blood, a gun pointed at the viewer or a character, gambling. ([post](https://devforum.roblox.com/t/5027988), [rules](https://create.roblox.com/docs/production/publishing/experience-icons))
- **Drawing games are 16+:** if players can draw, paint or spray something that others see, your game is only for ages 16 and up, and you must say so in the content form. Building with ready-made parts is fine. ([post](https://devforum.roblox.com/t/5027988), [rules](https://create.roblox.com/docs/production/promotion/content-ratings))
- **Getting into Kids and Select:** Roblox began lowering the bar from 250 to 100 highly engaged players on November 19, 2026. See your number in Creator Hub > your game > Publish Settings > Manage Audience. ([post](https://devforum.roblox.com/t/4930524))

## New in December: for your game

| New | In plain words | Date and source |
|---|---|---|
| Pass free trials | Players try a pass for one session. You turn it on per pass. See [[MarketplaceService]]. | [December 2](https://devforum.roblox.com/t/4995943) |
| Private server pop-up | `PromptVIPServerPurchase` offers a private server inside your game. | [December 3](https://devforum.roblox.com/t/5014427) |
| Better badge functions | Check 100 badges at once, see when a badge was earned and how rare it is. See [[BadgeService]]. | [December 10](https://devforum.roblox.com/t/5026424) |
| UI particles | Sparkles on buttons and menus. See [[UI Particles and Blur]]. | [December 9](https://devforum.roblox.com/t/4996850) |
| Fog further away | `Atmosphere.StartDistance` keeps the area near the player clear. See [[Lighting]]. | [December 9](https://devforum.roblox.com/t/5025106) |
| Save Roblox values easily | `SerializeValue` turns a table with colors and positions into something you can save. See [[DataStoreService]]. | [December 16](https://devforum.roblox.com/t/5035493) |
| Short names for modules | Your own names like `@Shared` when you load a module. See [[ModuleScripts]]. | [December 7](https://devforum.roblox.com/t/5022154) |
| More free music | Tens of thousands of new songs in the Creator Store. | [December 2](https://devforum.roblox.com/t/5012645) |
| Spawn Effects | Plus members can play an effect when they spawn. **On by default in every game.** Turn it off in File > Avatar Settings if it hides your spawn or intro. | [December 8](https://devforum.roblox.com/t/5022561) |
| Scheduled notifications | Send a game notification at a time you pick. | [December 15](https://devforum.roblox.com/t/5033731) |
| Fairer avatars | Fixes for games using Consistent Gameplay or Single Collider. Scripted ragdolls and `HumanoidRootPart.Touched` can break there. | [December 7](https://devforum.roblox.com/t/5022403) |

## New in December: for building and testing

| New | In plain words | Date and source |
|---|---|---|
| Player error logs | Creator Hub > Monitoring > Observability > Sessions shows the errors real players got. See [[Read Real Player Errors with Claude]]. | [December 7](https://devforum.roblox.com/t/5022158) |
| Better Studio for AI | Claude can edit during a playtest, ask you for permissions, and open and save places. See [[Studio Permissions for Claude]]. | [December 16](https://devforum.roblox.com/t/5035671) |
| Studio without a window | Early access, you have to apply. While you're in it, don't open or change a live game, and you can't join public games ([docs](https://create.roblox.com/docs/early-access-programs)). See [[Headless Studio with Claude]]. | [December 18](https://devforum.roblox.com/t/5038555) |
| Several Team Tests | You and a friend can test different things in the same place. | [December 16](https://devforum.roblox.com/t/5035727) |
| Play in Chrome | Players can join from Chrome on Windows, Mac and Android. It is rolling out slowly. | [December 1](https://devforum.roblox.com/t/5011667) |

One more, from November 5: teleports between your places can now be tested in Studio. See [[TeleportService]] ([post](https://devforum.roblox.com/t/4977640)).

## Not ready for live games yet
Fun to try in a test place. Don't build your real game on these today.

- **UIBlur** (Studio beta): frosted glass behind menus. [[UI Particles and Blur]]
- **AnimatedImage** (Studio beta): sprite animations and GIFs on an ImageLabel. ([post](https://devforum.roblox.com/t/5012654))
- **High-Fidelity Motion** (Studio beta): over 150 new movement animations. ([post](https://devforum.roblox.com/t/5023799))
- **Next Generation Physics Solver** (Studio beta): steadier physics. ([post](https://devforum.roblox.com/t/5012672))
- **Draft Status** (beta): uploads stay private to your team until you publish, with a warning first for small rule problems. You can use this one for a real game, but pictures that a script loads by ID have to be published by hand: [[Check Your Images Before You Upload]]. ([post](https://devforum.roblox.com/t/5023769))
- **Improved Navigation** (early access): new paths for NPCs. [[PathfindingService]]

## Let Claude check your game
Paste this into Claude with Studio connected, in a **copy** of your game:

```
Read every script and check it against this list. Only report, change nothing.
1. PrefixText, OnIncomingMessage, SendAsync, Player.Chatted, or TextChatMessage.Text
2. Motor6D, C0, C1 or AccessoryWeld used on R15 player avatars
3. ProductId read from GetProductInfoAsync for a game pass or asset
4. PlayerRemoving code that waits before it reads the player's values
5. A LocalScript that destroys a character or a body part
6. PlayerOwnsBundleAsync in a LocalScript
7. Code that cuts a number out of an asset ID
For each hit: script name, line, what breaks, and on which date.
```

## Related
- [[Avatar Joint Upgrade - Fix Your Game Before February 18]]
- [[Pre-Roll Ads - Fix Your Join Flow]]
- [[Input Actions and Server Authority in Plain Words]]
- [[Roblox Changes 2025-2026]]
- [[Update Day Checklist]]
