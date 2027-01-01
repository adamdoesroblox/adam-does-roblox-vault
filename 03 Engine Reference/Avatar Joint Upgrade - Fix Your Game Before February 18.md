---
tags: [roblox, engine-reference, avatar, animation]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# Avatar Joint Upgrade - Fix Your Game Before February 18

On February 18, 2027 every R15 game gets Roblox's new avatar joints. This note shows how to check if your game is ready, find the old code and fix it.

Checked December 29, 2026. Official post: https://devforum.roblox.com/t/5011479

## Do you need to do anything?
A **joint** is the piece that connects two body parts, like the neck between head and torso. Old R15 avatars used `Motor6D` joints. New ones use an `AnimationConstraint` plus a `BallSocketConstraint` for each body joint.

1. Open your game in Studio.
2. In the **Explorer**, click **StarterPlayer**.
3. In **Properties**, find **AvatarJointUpgrade**.

| What you see | What it means |
|---|---|
| `Default` or `Enabled` | Your game already uses the new joints. Players have been on them since the rollout that began on May 27, 2026. Do the quick test below and you are done. |
| `Disabled` | Your game is opted out. That stops working on February 18, 2027. Follow the whole note. |
| The property is gone | Roblox removes it as part of the switch. Your game uses the new joints. |

Roblox says most games have already moved. Studio also shows a notification in places it thinks are affected.

**Not affected:** R6 games, and models that already have Motor6Ds in them (doors, machines, your own monsters). Roblox does not rewrite those. One catch: an NPC built from a player's look (with `HumanoidDescription`) can get the new joints, so test those NPCs too.

## Step 1: turn it on in a test copy
1. Save a copy of your game to Roblox: a separate test game, not your live one.
2. In the copy, set **StarterPlayer > AvatarJointUpgrade** to `Enabled`.
3. Press **Play**. In the Explorer, open your character and then **Head**. You should see an `AnimationConstraint` there instead of a `Motor6D`.
4. Keep the **Output** window open while you test. Old code often shows up there as a red error.

## Step 2: find the old code
Press **Ctrl+Shift+F** (Mac: **Cmd+Shift+F**) to open **Find All**, which searches every script. Search for these words one by one:

| Search for | Why it can break | What to do |
|---|---|---|
| `Motor6D` | `IsA("Motor6D")` is false for the new joints, so the script finds nothing and quietly stops working. | Look for `AnimationConstraint` first, then `Motor6D`. |
| `.C0` and `.C1` | On the new joints you can read them but not change them. Changing them gives an error. | Move the joint with `.Transform` instead. |
| `.Part0` and `.Part1` | Same: reading works, changing gives an error. | Only read them. |
| `.Transform` | Still right, but the Animator overwrites it every frame. | Set it every frame in `RunService.PreSimulation`. |
| `RigAttachment` | Moving these attachments breaks how animations fit different bodies. | Don't move them. Use `.Transform`. |
| `AccessoryWeld` | Hats and other hard accessories now use `AccessoryRigidConstraint`. | Look for the new name too. |
| `Ragdoll` and `BallSocketConstraint` | Old ragdolls switch off Motor6Ds that are no longer there. | See the ragdoll row in step 3. |

Only code that touches **player avatars** matters. A `Motor6D` in a door script is fine.

Using Claude with Studio? Paste this:

```
Search every script in this game for code that touches avatar joints:
Motor6D, C0, C1, Part0, Part1, Transform, RigAttachment, AccessoryWeld, BallSocketConstraint.
For each hit tell me the script, the line, and if it runs on an R15 player avatar
or on a separate model. Do not change anything yet. Then list what breaks when
R15 avatars use AnimationConstraint instead of Motor6D, worst first.
```

## Step 3: fix it

| Your feature | The fix |
|---|---|
| Head look, leaning, recoil | Change `Transform` on each player's own screen, like the example below. |
| Hand or head reaching for a point | Use an `IKControl`. It works with the new joints, but follows their human-like limits. |
| Other players should see where you aim | Send only the direction (an attribute or an `UnreliableRemoteEvent`). Each client then moves the joints itself. Don't move joints on the server. |
| Ragdoll | Switch off the `AnimationConstraint` instead of a `Motor6D`. The new joints already include a `BallSocketConstraint` with limits. Details: [[Ragdolls and Physics-Based Animation]]. |
| A weapon you attach with your own `Motor6D` | The weapon's own `Motor6D` keeps working. Check only the code that moves the arms. |
| A game that must keep Motor6Ds on players | Roblox's answer is a custom character. Motor6D stays, but gets no more updates. |

Example: the head looks up and down with the camera. It works with old and new joints. Only you see your own head move here. To show others, send the angle to them.

```lua
-- CLIENT: LocalScript in StarterPlayer > StarterCharacterScripts (R15 only)
local RunService = game:GetService("RunService")

local MAX_TILT = math.rad(35)

local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local animator = humanoid:WaitForChild("Animator")

local function findJoint(part)
	-- new joints first, old joints as a backup
	return part:FindFirstChildWhichIsA("AnimationConstraint")
		or part:FindFirstChildWhichIsA("Motor6D")
end

RunService.PreSimulation:Connect(function()
	if animator.EvaluationThrottled then
		return -- the Animator skipped this frame, so don't add the tilt twice
	end

	local head = character:FindFirstChild("Head")
	local neck = head and findJoint(head)
	if not neck then
		return
	end

	local lookY = workspace.CurrentCamera.CFrame.LookVector.Y
	local tilt = math.clamp(lookY, -1, 1) * MAX_TILT
	neck.Transform = CFrame.Angles(tilt, 0, 0) * neck.Transform
end)
```

**Using Server Authority?** Then `Workspace.UseFixedSimulation` is on, and Roblox's December 2026 example uses `RunService:BindToSimulation` instead of `PreSimulation`. See [[Input Actions and Server Authority in Plain Words]].

## Step 4: test
Roblox names these things to test. Do them in your test copy with the upgrade on:

- [ ] Walk, run, jump, sit and climb. Play every custom animation.
- [ ] Ragdolls: on death and on knockback. Do limbs stay attached? Does the player get up again?
- [ ] Accessories: hats, hair, back items, and any hats your game adds.
- [ ] Weapons and tools: hold, aim, shoot, reload.
- [ ] Custom rigs, and NPCs made from a player's look.
- [ ] Die and respawn a few times, and reset your character. Joints are rebuilt each time.
- [ ] VR, if your game supports it.
- [ ] Two players: use the **Server & Clients** test mode and check that each one sees the other correctly.

Everything good? Set `AvatarJointUpgrade` to `Enabled` in your live game and publish at a quiet hour, so you find problems before February 18 and not on it. If something is broken that is not your code, report it on the DevForum as its own bug thread, with steps and a small test place.

## Ragdolls that fall through the floor
That can be a different change. Since December 7, 2026, games using **Consistent Gameplay** or **Single Collider** in Avatar Settings keep the arms, legs and torso non-solid as long as the player is alive. Roblox's fix: set `Humanoid.EvaluateStateMachine` to `false` while the body is limp, and back to `true` after. Source: https://devforum.roblox.com/t/5022403

## Good to know
- **The date is February 18, 2027.** We have seen other dates in community posts. The official post is the one that counts.
- **Nothing ragdolls by itself.** The new joints act like the old ones until your code changes them.
- **We have not run this in every kind of game.** Test your own copy.
- More detail and Roblox's older advice: https://devforum.roblox.com/t/4656414 and the class page https://create.roblox.com/docs/reference/engine/classes/AnimationConstraint

## Related
- [[Rigs R6 vs R15]]
- [[AnimationConstraint and Physically Simulated Characters]]
- [[Ragdolls and Physics-Based Animation]]
- [[What Changed on Roblox - December 2026]]
- [[Update Day Checklist]]
