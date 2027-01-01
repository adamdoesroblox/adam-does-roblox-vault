---
tags: [roblox, faq, datastore, troubleshooting]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - Why Does My Data Not Save in Studio

Your coins are back to 0 after every playtest. Here is why, how to turn saving on, and how to test it without hurting real players.

## Short answer
Studio can't save by default. Your game has to be published once, and then you turn on **File > Experience Settings > Security > Enable Studio Access to API Services**. Do that in a **separate test game**, because Studio then uses the real saves of that game.

## Turn it on
1. Make a test game: in Studio, **File > Publish As** and create a **new game**. Not a new place in your old game, because places in one game share their saves. Studio stays connected to the test game after this.
2. **File > Experience Settings > Security** > turn on **Enable Studio Access to API Services** > **Save**.
3. Run the test below.

If your game has no players yet, you can use the game itself. Switch the setting off before you go live.

## Test if saving works at all
Make a **Script** in **ServerScriptService** and paste this in. Press Play, wait for the line in Output, press Stop, and press Play again.

```lua
-- SERVER: a Script in ServerScriptService. Delete it when you're done.
-- It only writes one test number. It doesn't touch player saves.
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

if not RunService:IsStudio() then
	return
end

local ok, result = pcall(function()
	local store = DataStoreService:GetDataStore("SaveTest")
	return store:UpdateAsync("runs", function(old)
		return (old or 0) + 1
	end)
end)

if ok then
	print("[SaveTest] Saving works. Number of runs:", result)
else
	warn("[SaveTest] Saving failed:", result)
end
```

| What Output says | What it means |
|---|---|
| Number of runs: 1, then 2, then 3 | Studio can save. The problem is in your own save script |
| Something with `StudioAccessToApisNotAllowed`, or that Studio access to APIs is not allowed | The switch in step 2 is off |
| `You must publish this place to the web to access DataStore` | The place was never published |
| No line at all | It's not a Script, not in ServerScriptService, or you didn't press Play |

## Saving works, but my coins don't come back

| Reason | How to check |
|---|---|
| The coins were changed on the player's side only | In a playtest, switch from **Client** to **Server** and look at the value there. Only the server number gets saved |
| The save script is a LocalScript | Data stores only work in server scripts |
| You pressed Stop before it could save | The server script needs `game:BindToClose`, so it can finish saving when the game closes. Give it a few seconds before you press Play again |
| You pressed Play again right away | Some save systems lock your data until the last session is over. Wait two minutes and try again |
| Loading failed, and the script saved 0 over your data | A good script doesn't save after a failed load. See [[Player Data Saving]] |
| You compare Studio with the live game | Some save systems, like the one in this vault, keep Studio saves apart. Different numbers are normal |

Then let Claude find it:

```text
My coins don't save in Studio. API access is on and a simple test save works.
Don't change code yet. Find the script that loads and the script that saves.
Add prints with the tag [Data] for: load started, value loaded, save started,
value saved, and every error. Playtest twice and show me the [Data] lines.
Tell me the first line that is wrong.
```

> [!warning] Real saves
> With the switch on, a test that sets everyone's coins to 0 does that to real players too, and so does an AI that runs code in Studio. Roblox also says not to turn it on for a live game. Use a test game.

Checked December 29, 2026: [data stores](https://create.roblox.com/docs/cloud-services/data-stores), [error codes](https://create.roblox.com/docs/cloud-services/data-stores/error-codes-and-limits).

## Related
- [[Player Data Saving]]
- [[DataStoreService]]
- [[Debugging DataStore Problems]]
- [[Client vs Server]]
- [[FAQ Start Here]]
