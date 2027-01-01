---
tags: [roblox, engine-reference, players]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# Players Service

Reference card for the `Players` service and `Player` objects: who is in the server, when they join and leave, and their characters. Used on **both** sides.

## What it's for
- Running code when a player joins or leaves (load data, make leaderstats, save data).
- Finding a player from a character, a UserId, or a touched part.
- On the client, `Players.LocalPlayer` is "me".

## Key API: Players

| Name | What it does |
|---|---|
| `Players.PlayerAdded` | Event `(player)` when someone joins. |
| `Players.PlayerRemoving` | Event `(player, reason)` just before someone leaves. `reason` is an `Enum.PlayerExitReason`. |
| `Players:GetPlayers()` | Array of everyone in the server now. |
| `Players.LocalPlayer` | The local player. **Client only** (it is `nil` on the server). |
| `Players:GetPlayerFromCharacter(model)` | Player for a character model, or `nil` (great for `Touched`). |
| `Players:GetPlayerByUserId(userId)` | Player in this server with that UserId, or `nil`. |
| `Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)` | Avatar picture for an ImageLabel. Yields. |
| `Players:GetNameFromUserIdAsync(id)` / `GetUserIdFromNameAsync(name)` | Look up users who may be offline. Yields, can error. |
| `Players:BanAsync(config)` / `UnbanAsync(config)` | Official ban system. Server only. |
| `Players.CharacterAutoLoads` | Turn off to control spawning yourself. |
| `Players.RespawnTime` | Seconds before respawn. |
| `Players.MaxPlayers` | Server size (read only for scripts). You set it on the Creator Dashboard: your game > Configurations > Places > your place > Access > Maximum Visitor Count. |

## Key API: Player

| Name | What it does |
|---|---|
| `player.UserId` | Unique number that never changes. Use it for saving. |
| `player.Name` / `player.DisplayName` | Username / display name (display names are not unique). |
| `player.Character` | Their current character Model, or `nil` while dead or loading. |
| `player.CharacterAdded` / `CharacterRemoving` | Events each time a character spawns / is removed. |
| `player.CharacterAppearanceLoaded` | Fires once accessories and clothes are loaded. |
| `player:LoadCharacterAsync()` | Spawn or respawn the character. Server only. |
| `player:Kick(message)` | Removes the player with a message. |
| `player:IsInGroupAsync(groupId)` | `true` if in the group. Yields, can error. |
| `player:GetJoinData()` | Server only. Info about how they arrived (teleport data and more). |
| `player.Team` | Their `Team`, if you use teams. |
| `player.Presence` | `Enum.PlayerPresence.Loading` or `Connected`. It stays `Loading` while the player watches an ad before your game starts, then changes to `Connected` once. Read only. |

## Example: safe join handling
`Script` in `ServerScriptService`.

```lua
local Players = game:GetService("Players")

local function onCharacterAdded(character: Model)
	local humanoid = character:WaitForChild("Humanoid") :: Humanoid
	humanoid.Died:Connect(function()
		print(character.Name .. " died")
	end)
end

local function onPlayerAdded(player: Player)
	print(player.Name .. " joined (UserId " .. player.UserId .. ")")
	player.CharacterAdded:Connect(onCharacterAdded)
	if player.Character then
		onCharacterAdded(player.Character)
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
-- Players who joined before this script started running:
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

Players.PlayerRemoving:Connect(function(player: Player)
	print(player.Name .. " left")
end)
```

Client (`LocalScript`):

```lua
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
```

## Gotchas
- **PlayerAdded can fire before your script connects** (common in Studio, and when your script yields first). Always also loop `GetPlayers()` after connecting.
- **Characters respawn.** Each respawn is a brand-new Model. Old references to the character, Humanoid, or parts are dead. Re-grab them in `CharacterAdded`.
- **Parts may not exist yet** in `CharacterAdded`. Use `WaitForChild("Humanoid")` and `WaitForChild("HumanoidRootPart")`.
- **`player.Character` can be `nil`.** Check before using it, especially in loops and remotes.
- **Save with `UserId`, not `Name`.** Usernames can change.
- **`LocalPlayer` is client only.** On the server, you get the player from events (`PlayerAdded`, `OnServerEvent`, `Touched` + `GetPlayerFromCharacter`).
- **PlayerRemoving + shutdown:** when the last player leaves, the server may close quickly. Also save in `game:BindToClose`. See [[DataStoreService]].
- **Kicking from the client** only works on yourself. Kick other players from the server.
- **Read what you need first in `PlayerRemoving`.** Since November 11, 2026 Roblox destroys the Player object 5 seconds after your `PlayerRemoving` handlers run, and the character right after `CharacterRemoving`. Copy `UserId`, attributes and leaderstats into variables before the first line that waits (a save, a `task.wait`). Source: https://devforum.roblox.com/t/4975616
- **A LocalScript can't delete a character, or a part of one, for everyone.** From January 12, 2027 this is blocked in every game (`Workspace.RejectCharacterDeletions`). If your reset button destroys the character on the client, fire a RemoteEvent and set `Humanoid.Health = 0` on the server instead. Test it now by setting that Workspace property to Enabled. Source: https://devforum.roblox.com/t/2196175
- **Start timers when the player can really play.** With an ad before the game, `PlayerAdded` fires while they still can't see or move. Wait for `player.Presence` to be `Connected` before intros, spawn protection or round joins. How: [[Pre-Roll Ads - Fix Your Join Flow]].
- **Deprecated:** `LoadCharacter` (use `LoadCharacterAsync`), `IsInGroup` (use `IsInGroupAsync`), `GetRankInGroup`, `NumPlayers`.

## Related
- [[Currency and Leaderstats]]
- [[Player Data Saving]]
- [[Teams]]
- [[Events and Connections]]
- [[Client vs Server]]
