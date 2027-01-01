---
tags: [roblox, engine-reference, badges]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# BadgeService

Reference card for awarding badges (achievements that show on a player's Roblox profile). Awarding is **server only**.

## What it's for
- Rewarding milestones: "Welcome", "Beat level 10", "Found the secret room", "Played during the launch event".
- Badges are created on the Creator Dashboard for your experience. Your script only awards them by ID.

## Key API

| Name | What it does |
|---|---|
| `BadgeService:AwardBadgeAsync(userId, badgeId)` | Gives the badge. Returns `true` if it was awarded. Yields, can error. Server only. |
| `BadgeService:UserHasBadgeAsync(userId, badgeId)` | `true` if they already own it. Yields, can error. |
| `BadgeService:GetUserBadgesAsync(userId, badgeIds)` | Checks up to 100 badges for one user in a single call. Returns a list with one entry per badge they own: `BadgeId` and `AwardedDate` (a `DateTime`). Yields, can error. |
| `BadgeService:GetBadgeInfoAsync(badgeId)` | Table with `Name`, `Description`, `IconImageId`, `IsEnabled`, `AwardCount`, `PastDayAwardCount` and `Rarity` (0 to 1, the share of players who earned it in the past day). |

`GetUserBadgesAsync` and the last three `GetBadgeInfoAsync` fields were announced on December 10, 2026: https://devforum.roblox.com/t/5026424

## Example: award a badge safely
`Script` in `ServerScriptService`.

```lua
local BadgeService = game:GetService("BadgeService")
local Players = game:GetService("Players")

local WELCOME_BADGE_ID = 0 -- your badge id from the Creator Dashboard

local function awardBadge(player: Player, badgeId: number)
	-- 1. Skip the award call if they already have it
	local okHas, hasBadge = pcall(function()
		return BadgeService:UserHasBadgeAsync(player.UserId, badgeId)
	end)
	if not okHas then
		warn("Badge check failed: " .. tostring(hasBadge))
		return
	end
	if hasBadge then
		return
	end

	-- 2. Award it
	local okAward, result = pcall(function()
		return BadgeService:AwardBadgeAsync(player.UserId, badgeId)
	end)
	if not okAward then
		warn("Badge award failed: " .. tostring(result))
	end
end

Players.PlayerAdded:Connect(function(player)
	awardBadge(player, WELCOME_BADGE_ID)
end)
```

Award on an in-game milestone (from your own server code):

```lua
local LEVEL_10_BADGE_ID = 0 -- your badge id

local function onLevelReached(player: Player, level: number)
	if level == 10 then
		task.spawn(awardBadge, player, LEVEL_10_BADGE_ID)
	end
end
```

## Gotchas
- **Server only.** A LocalScript can't award badges. The server must decide the player earned it (never award just because a client fired a remote saying "I beat the boss").
- **Wrap every call in `pcall`.** Web calls fail sometimes. A failed badge call must never break your join code or round logic.
- **Calls yield.** Use `task.spawn` so awarding a badge doesn't pause the rest of your code.
- **Check before awarding** to save requests, and cache the result for the session (store owned badges in a table or attribute).
- **The badge must be enabled** and belong to this experience. Disabled or wrong-experience badges fail.
- **Badge IDs are numbers.** Keep them in one config ModuleScript so you don't paste wrong IDs around.
- **Don't spam awards** inside `Touched` handlers. A touch fires many times a second. Debounce per player.
- **On the client you can only check yourself.** `UserHasBadgeAsync` and `GetUserBadgesAsync` from a LocalScript work for the local player only.
- **Deprecated:** `AwardBadge`, `UserHasBadge`, `IsDisabled`, `IsLegal`. Use the `Async` versions above. `CheckUserBadgesAsync` still works but is deprecated since December 10, 2026: use `GetUserBadgesAsync`.

## Limits
- `AwardBadgeAsync`: 50 + 35 x players, per minute.
- `GetUserBadgesAsync`: 10 + 5 x players, per minute in each server, up to 100 badge IDs per call.
- Creating badges: 5 free per game per day, then 100 Robux each. Check the Creator Docs for current limits: https://create.roblox.com/docs/production/publishing/badges
- To see how your badges are doing, open the Creator Hub, pick your game, then **Monitoring > Badges**.

## Related
- [[Retention]]
- [[Quests System]]
- [[Players Service]]
- [[Never Trust the Client]]
