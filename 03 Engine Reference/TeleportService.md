---
tags: [roblox, engine-reference, teleport]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# TeleportService

Reference card for moving players between places and servers in your experience. Teleports start on the **server**; a few helpers run on the client.

## What it's for
- Lobby to match: send a group into a fresh private (reserved) server of a game place.
- Hub worlds: walk into a portal to go to another place in the same experience.
- Following a friend into their server, or sending players back to the lobby after a round.

## Key API

| Name | Side | What it does |
|---|---|---|
| `TeleportService:TeleportAsync(placeId, players, teleportOptions?)` | Server | Teleports an array of players. Yields. Returns a `TeleportAsyncResult`. |
| `TeleportOptions` (instance) | Server | Settings for one teleport (see below). |
| `options.ReservedServerId = id` | Server | Send the group to a reserved (private) server. You make the ID yourself with `HttpService:GenerateGUID(false)`. A new ID starts a new server; the same ID again sends more players to that server. |
| `options.VipServerId` | Server | Send players to a private server that a player bought. |
| `options.ServerInstanceId` | Server | Join a specific public server (by `JobId`). |
| `options:SetTeleportData(table)` | Server | Small data that travels with the players. |
| `result.PrivateServerId` | Server | ID of the server they were sent to. In a live game it matches the `ReservedServerId` you set. |
| `TeleportService.TeleportInitFailed` | Server | Event `(player, teleportResult, errorMessage, placeId, teleportOptions)` when a teleport fails. |
| `player:GetJoinData().TeleportData` | Server | Read teleport data in the new server. |
| `TeleportService:GetLocalPlayerTeleportData()` | Client | Read teleport data on the client. |
| `TeleportService:SetTeleportGui(screenGui)` | Client | Custom loading screen shown during the teleport. |
| `TeleportService:GetPlayerPlaceInstanceAsync(userId)` | Server | Find which place/server a user is in (for "join friend"). |

Set only one of `ReservedServerId`, `VipServerId` and `ServerInstanceId` on the same options. More than one errors.

## Example: send a party to a new match server
`Script` in `ServerScriptService` of the lobby.

```lua
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local MATCH_PLACE_ID = 0 -- a place inside THIS experience
local MAX_RETRIES = 3
local retries: { [Player]: number } = {}

local function sendToMatch(players: { Player })
	local options = Instance.new("TeleportOptions")
	options.ReservedServerId = HttpService:GenerateGUID(false) -- new ID = new private server
	options:SetTeleportData({ mode = "Classic" })

	local ok, result = pcall(function()
		return TeleportService:TeleportAsync(MATCH_PLACE_ID, players, options)
	end)
	if not ok then
		warn("Teleport failed to start: " .. tostring(result))
	end
	return ok
end

-- Teleports can fail after they start (server full, network). Retry a few times.
TeleportService.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage, placeId, teleportOptions)
	local count = (retries[player] or 0) + 1
	retries[player] = count
	warn(player.Name .. " teleport failed (" .. teleportResult.Name .. "): " .. errorMessage)
	if count > MAX_RETRIES then
		return
	end
	task.wait(2)
	pcall(function()
		TeleportService:TeleportAsync(placeId, { player }, teleportOptions)
	end)
end)
```

## Gotchas
- **You can test it in Studio now** (since November 5, 2026). `TeleportAsync` works in **Test** and **Team Test** without publishing: the other place opens as a new test server. It only works between places of the same experience. The old teleport methods, `VipServerId` teleports and `GetPlayerPlaceInstanceAsync` still don't work in testing. In **Test**, `game.PrivateServerId` and `game.JobId` are always empty, so check code that reads them in a live private server too. Source: https://devforum.roblox.com/t/4977640
- **Save before teleporting.** The old server sees the player leave (`PlayerRemoving`) and the new server may load their data quickly. Use session locking or save first so data doesn't roll back. See [[Player Data Saving]].
- **Teleport data passes through the client**, so an exploiter could change it. Use it for harmless info (map choice, party id). Never put coins, items, or "is admin" in it. Keep real data in a DataStore.
- **Always `pcall` and handle `TeleportInitFailed`.** Teleports fail more often than you'd think. Retry with a limit, then tell the player.
- **Games you don't own need a setting.** Teleporting to another person's experience needs *Allow Third Party Teleports* turned on in **File > Experience Settings > Security**. Teleports between games you own work with it off.
- **Players on other servers:** `TeleportAsync` can only move players in the current server. To gather players from many servers, use [[MemoryStoreService]] for the queue and [[MessagingService]] to tell each server to send its players to the same `ReservedServerId`.
- **Make the ID on the server.** Never let a client choose or send a `ReservedServerId`.
- **Reserved servers are invite-only.** Nobody can join them from the game page. When it's empty for a while, it shuts down. Friends joining a friend inside a reserved server is a beta you sign a place up for (live from December 14, 2026). Those friends skip your lobby and bring no teleport data, so give them a default. Source: https://devforum.roblox.com/t/5025081
- **Use `TeleportAsync`.** Older methods are deprecated: `Teleport`, `TeleportToPlaceInstance`, `TeleportToPrivateServer`, `TeleportPartyAsync`, `TeleportToSpawnByName`, `ReserveServer`, `ReserveServerAsync`. So are the options `ShouldReserveServer` and `ReservedServerAccessCode`. Use `ReservedServerId` for all of them. Old code keeps working in live games.
- **Clean up** your retry table in `PlayerRemoving` so it doesn't grow forever.

## Limits
- Up to 50 players per `TeleportAsync` call. Other teleport limits: check the Creator Docs, https://create.roblox.com/docs/projects/teleport

## Related
- [[MemoryStoreService]]
- [[MessagingService]]
- [[Player Data Saving]]
- [[Round System]]
