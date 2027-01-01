---
tags: [roblox, engine-reference, input, networking]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# Input Actions and Server Authority in Plain Words

What these two Roblox systems do, which one you need, and how to make your first action that works on keyboard, controller and phone.

Checked December 29, 2026.

| System | In one sentence | Status |
|---|---|---|
| **Input Action System** | You name an action ("Sprint") and hang the keys, controller buttons and phone buttons under it. | Fully released June 11, 2026: https://devforum.roblox.com/t/4678416 |
| **Server Authority** | The server decides where everyone is, and your screen guesses ahead so it still feels fast. | Fully released July 9, 2026, off unless you turn it on: https://devforum.roblox.com/t/4727993 |

**Which one do you need?** Input Actions: yes, for anything new. Server Authority: only if cheating at movement would ruin your game (shooters, racing, sports, fighting). A tycoon, obby or simulator is usually fine without it.

## Input Actions: how it fits together
Three objects inside each other:

```
Inputs (Folder in ReplicatedStorage)
  PlayContext (InputContext)      <- a group you can switch on and off
    Sprint (InputAction)          <- what the player does
      KeyboardBinding (InputBinding)   <- KeyCode = LeftShift
      GamepadBinding (InputBinding)    <- KeyCode = ButtonY
      TouchBinding (InputBinding)      <- UIButton = your on-screen button
```

Your script only listens to **Sprint**. It never cares which device the player has.

## Make a sprint button, step by step
1. In **ReplicatedStorage**, add a **Folder** and name it `Inputs`.
2. In it, add an **InputContext** named `PlayContext`.
3. In that, add an **InputAction** named `Sprint`. Leave **Type** on `Bool` (pressed or not pressed).
4. In `Sprint`, add an **InputBinding** named `KeyboardBinding`. Set **KeyCode** to `LeftShift`.
5. Add a second one named `GamepadBinding`. Set **KeyCode** to `ButtonY`.
6. In **StarterGui**, add a **ScreenGui**, and in it a **TextButton** named `SprintButton`. Place it where a right thumb can reach it.
7. Back in `Sprint`, add a third binding named `TouchBinding`. Click its **UIButton** property, then click `SprintButton`.
8. Click **StarterPlayer** and turn off **EnableMouseLockOption**. Otherwise Left Shift also locks the mouse.
9. Add this script:

```lua
-- CLIENT: LocalScript in StarterPlayer > StarterCharacterScripts
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local NORMAL_SPEED = 16
local SPRINT_SPEED = 26

local humanoid = script.Parent:WaitForChild("Humanoid")
local playContext = ReplicatedStorage:WaitForChild("Inputs"):WaitForChild("PlayContext")
local sprint = playContext:WaitForChild("Sprint")

sprint.Pressed:Connect(function()
	humanoid.WalkSpeed = SPRINT_SPEED
end)

sprint.Released:Connect(function()
	humanoid.WalkSpeed = NORMAL_SPEED
end)
```

**Test it:** press **Play** and hold Left Shift. Then open the **Device Simulator**, pick a phone and hold your button. For a controller, use Studio's **Controller Emulator**.

This is fine for a friendly game. The speed is set on the player's own device, so a cheater can change it. In a game with competition the server has to check it, or you use Server Authority.

## Good to know about Input Actions
- **Switch a whole group off:** `playContext.Enabled = false` while a menu is open. No key in that group does anything until you turn it back on.
- **Same key, two meanings:** the context with the higher `Priority` goes first. With `Sink` on, it keeps the key for itself.
- **Not just buttons:** `Type` can also be `Direction1D` (a pedal), `Direction2D` (a stick or the mouse), `Direction3D` or `ViewportPosition` (where the mouse points). Those use the `StateChanged` event. `Pressed` and `Released` only work for `Bool`.
- **Phone button does nothing?** Check that `TouchBinding` has your button in **UIButton**. If a script makes the button, set `UIButton` from a LocalScript to the button inside `PlayerGui`.
- **Showing the right key on screen:** `InputActionLabel` does that by itself, but it is still a Studio beta. Until it is out, read `InputAction.PreferredBinding`.
- **Your old code still works.** Scripts with [[UserInputService]] and [[ContextActionService]] keep running, so you don't have to rewrite a finished game.

### Coming in 2027
Roblox's own movement and camera scripts are moving to Input Actions. The setting is `Workspace.PlayerScriptsUseInputActionSystem`.

| When (Roblox's estimate) | What happens |
|---|---|
| Early 2027 | `Default` starts to mean **on**. You can still switch it off. |
| Around mid 2027 | The setting is removed and everyone uses the new scripts. |

**What to do:** set it to `Enabled` in a test copy now and play for ten minutes. Games at risk are those that copied and changed Roblox's player scripts, or that call `PlayerModule:GetControls()`. Source: https://devforum.roblox.com/t/4678416

## Server Authority: the idea
Think of a referee.

- **Without it:** each player's device moves its own character and tells the server "I'm here now". A cheater can lie: flying, speed, teleporting.
- **With it:** each device only tells the server which buttons were pressed. The server, the referee, works out where everyone is.
- **Why it doesn't feel slow:** your device guesses the result right away. If the referee disagrees, your screen jumps back a little and replays the last moments. That is called **rollback**.

It stops movement cheats. It does **not** protect your remotes, coins or purchases. You still need [[Never Trust the Client]].

## What changes when you turn it on
One setting, `Workspace.AuthorityMode` = `Server`, also turns on five others: the new replication, Input Actions for player scripts, deferred signals, fixed simulation and streaming. That can break an older game, so:

- **Every input that moves something must be an Input Action.** `UserInputService.InputBegan` is not allowed in that part of the game.
- **The `Inputs` folder has to sit inside each player**, so Roblox knows whose buttons they are. A server script copies it in (below).
- **Movement code runs on both sides.** It goes in one ModuleScript, inside `RunService:BindToSimulation()`, and both the server and the client start it.
- **Inside that code only some things are allowed.** Save values as attributes. `Destroy()` and changing a `Parent` give an error there.
- **Tools are not fully supported yet**, and neither are tracked VR hands.

```lua
-- SERVER: Script in ServerScriptService. Only needed with Server Authority.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local inputsTemplate = ReplicatedStorage:WaitForChild("Inputs")

local function giveInputs(player)
	if player:FindFirstChild("Inputs") then
		return -- this player already has a copy
	end
	local copy = inputsTemplate:Clone()
	copy.Parent = player
end

Players.PlayerAdded:Connect(giveInputs)
for _, player in Players:GetPlayers() do
	giveInputs(player)
end
```

After this, scripts must read the copy inside the player, not the one in ReplicatedStorage. The rest of the setup is in Roblox's guide: https://create.roblox.com/docs/projects/server-authority

## Should you switch an existing game?
Try it in a separate test copy, never first in the live game.

1. Copy the game. Set `AuthorityMode` to `Server` in the copy.
2. Ask Studio's **Assistant** to check the game for Server Authority. Since December 16, 2026 it has a skill for building, checking and converting these games.
3. Play with two people on real internet, not only alone in Studio.
4. In the Roblox app press **Ctrl+Shift+F6**. **Input Latency** should be `0`. If **Resim Steps** reaches **Max Resim Steps**, that device can't keep up with the connection. Lighter movement code helps.

December's update also made it respond faster and fixed several bugs. Source: https://devforum.roblox.com/t/5035614

## Related
- [[Server Authority and Input Migration 2026]]
- [[Client vs Server]]
- [[Never Trust the Client]]
- [[Phone and Tablet UI]]
- [[What Changed on Roblox - December 2026]]
