---
tags: [roblox, engine-reference, datastore]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# DataStoreService

Reference card for saving data that must last between sessions (coins, levels, inventories). **Server only.**

## What it's for
- Permanent storage shared by every server of your experience.
- Use it for player saves, global settings, purchase history, all-time leaderboards (OrderedDataStore).
- Not for fast-changing, short-lived data like matchmaking queues. Use [[MemoryStoreService]] for that.

## Key API

| Name | What it does |
|---|---|
| `DataStoreService:GetDataStore(name, scope?)` | Returns a `DataStore` object. Cheap, no request used. |
| `DataStoreService:GetOrderedDataStore(name)` | Store that sorts integer values. Used for leaderboards. |
| `DataStoreService:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.X)` | How many requests of that type this server can make right now. |
| `store:GetAsync(key)` | Reads a value. Returns `nil` if the key was never saved. |
| `store:SetAsync(key, value, userIds?)` | Overwrites the value. No check of what was there. |
| `store:UpdateAsync(key, transform)` | Reads the current value, passes it to your function, saves what you return. Safest write. |
| `store:IncrementAsync(key, delta)` | Adds to a stored integer. |
| `store:RemoveAsync(key)` | Deletes the key (keeps an old version for a while). |
| `store:BatchGetAsync(keys)` | Reads many keys in one call. |
| `store:ListVersionsAsync(key)` / `GetVersionAsync(key, version)` | Look at or recover older versions of a key. |
| `orderedStore:GetSortedAsync(ascending, pageSize)` | Returns `DataStorePages` with top/bottom entries. |
| `game:BindToClose(fn)` | Runs `fn` when the server shuts down so you can save. |

## Example: load and save player data
Put this in a `Script` in `ServerScriptService`. It's the smallest version. For a real game use [[Player Data Saving]], and don't run both.

```lua
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local store = DataStoreService:GetDataStore("SimpleSave_v1")
local DEFAULT_DATA = { Coins = 0, Level = 1 }
local sessionData: { [Player]: any } = {}
local savesRunning = 0

local function keyFor(player: Player): string
	return "Player_" .. player.UserId
end

-- Tries a DataStore call a few times before giving up
local function tryCall(fn: () -> any, attempts: number): (boolean, any)
	for attempt = 1, attempts do
		local ok, result = pcall(fn)
		if ok then
			return true, result
		end
		warn("DataStore error (try " .. attempt .. "): " .. tostring(result))
		if attempt < attempts then
			task.wait(attempt * 2)
		end
	end
	return false, nil
end

local function onPlayerAdded(player: Player)
	local ok, saved = tryCall(function()
		return store:GetAsync(keyFor(player))
	end, 3)
	if not ok then
		-- Do NOT give them default data, it would overwrite their real save later
		player:Kick("Your data could not load. Please rejoin.")
		return
	end
	if player.Parent then -- they may have left while we were loading
		sessionData[player] = saved or table.clone(DEFAULT_DATA)
	end
end

local function save(player: Player)
	local data = sessionData[player]
	if not data then
		return -- never loaded, so never save
	end
	savesRunning += 1
	tryCall(function()
		store:UpdateAsync(keyFor(player), function(_oldData)
			return data
		end)
	end, 3)
	savesRunning -= 1
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

Players.PlayerRemoving:Connect(function(player)
	save(player)
	sessionData[player] = nil
end)

game:BindToClose(function()
	for _, player in Players:GetPlayers() do
		task.spawn(save, player)
	end
	while savesRunning > 0 do -- also waits for players who just left
		task.wait()
	end
end)
```

## Gotchas
- **Every call can fail.** Network errors and throttling happen. Always wrap calls in `pcall` and retry with a wait.
- **Studio:** turn on *File > Experience Settings > Security > Enable Studio Access to API Services* to test. Studio writes go to the **real** store for that experience. Roblox says not to turn this on for a live game: make a separate test version of the game and turn it on there. Source: https://create.roblox.com/docs/cloud-services/data-stores
- **Throttling:** each server has a request budget per minute that grows with player count. If you go over, requests queue up and then fail. Don't save on every coin pickup. Save on leave, on shutdown, and with an autosave every few minutes.
- **Don't hammer one key.** Writing the same key many times in a short burst gets throttled.
- **UpdateAsync over SetAsync** when the old value matters (it reads and writes in one step, so two servers don't silently overwrite each other). The transform function:
  - may run more than once, so keep it free of side effects;
  - must **not yield** (no `task.wait`, no other async calls inside);
  - can return `nil` to cancel the write.
- **BindToClose:** the server waits only a short time (about 30 seconds) for these functions. Save players in parallel, not one by one.
- **Keys:** use `player.UserId`, never `player.Name` (names can change).
- **What you can save:** strings, numbers, booleans, buffers, and tables made of those. Tables must be either arrays or dictionaries with string keys, not a mix. You **cannot** save Instances, `Vector3`, `CFrame`, `Color3`, or functions directly. Convert them to plain tables or numbers first, or (new December 16, 2026) turn them into a buffer with `SerializationService:SerializeValue(value)` and read them back with `DeserializeValue(buffer)`. That works for `Vector3`, `CFrame` and `Color3`, not for Instances or functions. Source: https://devforum.roblox.com/t/5035493
- **OrderedDataStore** values must be integers.
- **Session locking:** a player can join a new server before the old server finishes saving, which can roll back data. For real games, use a session-locking save module (for example ProfileStore) or build a lock into your `UpdateAsync` logic. See [[Player Data Saving]].
- **Data deletion requests:** pass the player's `UserId` in the `userIds` argument of `SetAsync`/`IncrementAsync` so the key is linked to them.
- **Rename = new store.** Changing the store name ("PlayerData_v1" to "_v2") starts everyone fresh.

## Limits
- Value size: about 4 MB per key. Key name: 50 characters. Store name: 50 characters.
- Request budgets, per-key throughput, and the total storage cap per experience change over time: check the Creator Docs for current limits.

## Related
- [[Player Data Saving]]
- [[MemoryStoreService]]
- [[Leaderboards]]
- [[Developer Products and Receipts]]
- [[Currency and Leaderstats]]
