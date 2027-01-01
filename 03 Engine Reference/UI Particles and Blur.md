---
tags: [roblox, engine-reference, ui, vfx]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# UI Particles and Blur

Two new objects for nicer menus: `ParticleEmitter2D` (sparkles and bursts on your UI) and `UIBlur` (a frosted glass background).

Checked December 29, 2026.

| Object | Can you use it in a live game? | Source |
|---|---|---|
| `ParticleEmitter2D` | **Yes.** Fully released December 9, 2026. Roblox's guide page still tells you to turn on a beta feature first. You don't have to. | https://devforum.roblox.com/t/4996850 |
| `UIBlur` | **Not yet.** Studio beta since December 9, 2026. You can't publish a live game that uses it. | https://devforum.roblox.com/t/5025072 |

## Your first UI particles (no code)
1. In the **Explorer**, find a button or frame inside a **ScreenGui**.
2. Click the **+** next to it and add **ParticleEmitter2D**.
3. Particles start right away with a default picture. Nothing else is needed.
4. Click the emitter and change these in **Properties**:

| Property | What it does | Good first value for a small sparkle |
|---|---|---|
| `Rate` | Particles per second. | `20` (the burst below uses `160`) |
| `Lifetime` | How many seconds each particle lives. | `0.4` to `0.8` |
| `Speed` | How fast it flies, in pixels per second. | `150` to `300` |
| `SpreadAngle` | `0` is a thin beam, `360` goes in every direction. | `360` |
| `Size` | **Half** the size in pixels: `10` draws a 20 x 20 particle. | from `10` to `0` |
| `Acceleration` | A constant push. A positive second number pulls down, like gravity. | `0, 400` |
| `Color` and `Transparency` | How it changes over its life. | gold, then fade out |
| `Blend` | `0` is normal, `1` glows. | `0.5` |
| `EmissionMode` | `Point` is the middle, `BoundingBox` is anywhere on the object. | `Point` |
| `TextureContent` | Your own picture. | leave the default first |

These "good first values" are ours, not from Roblox. Change them until it looks right.

## A burst when a button is clicked
Set the emitter's `Rate` to `160`, turn **Enabled** off and name it `Sparkle`.

```lua
-- CLIENT: LocalScript inside a TextButton or ImageButton
-- The button also has a ParticleEmitter2D named "Sparkle" inside it
local GuiService = game:GetService("GuiService")

local button = script.Parent
local sparkle = button:WaitForChild("Sparkle")

button.Activated:Connect(function()
	if GuiService.ReducedMotionEnabled then
		return -- this player asked Roblox for less movement on screen
	end
	-- on for a moment, then off: 160 a second for 0.1 seconds is about 16 particles
	sparkle.Enabled = true
	task.wait(0.1)
	sparkle.Enabled = false
end)
```

Roblox also has `:Emit(16)` for a burst, but it drew nothing when we tried it in Studio on December 29, 2026. `:Clear()` removes all particles right away. This is only for looks. Coins, items and purchases still belong on the server.

## Ideas that work
- **Coins:** `Speed` high, `Acceleration` pulling down, so they fly up and drop.
- **Reward banner:** `EmissionMode` on `BoundingBox`, so sparkles come from the whole banner.
- **Different pieces of confetti:** one picture with a grid of images (a sprite sheet). Set `FlipbookLayout` to the grid, `FlipbookStartRandom` to `true` and `FlipbookFramerate` to `0`. Each particle then keeps one random image. How to make one: [[VFX Textures and Flipbooks]].
- **Slow motion:** `TimeScale` at `0.5`. At `0` the particles freeze.

## Limits of UI particles
- They sit **on top of** the object they are in, not behind it.
- When the object leaves the screen, its particles vanish at once.
- On a sign or name tag in the world (`SurfaceGui`, `BillboardGui`) they are not cut off at the edge.
- StyleSheets don't work on them yet.
- Extra effects (a detail texture, warping and alpha erosion) are a separate Studio beta (December 4, 2026). A published game shows the particles without them. Source: https://devforum.roblox.com/t/5016333
- Keep bursts small. A cheap phone has to draw every particle, so test on a real one.

## Try UIBlur in a test place
1. **File > Beta Features**, tick **UIBlur**, and restart Studio.
2. Use a new test place, not your live game.
3. Add a **UIBlur** inside a Frame that is inside a **ScreenGui**.
4. Set the Frame's `BackgroundTransparency` to about `0.5`. At `0` the background hides the blur.
5. Pick a `Strength`: `Light`, `Medium` or `Heavy` (the default).

| Property | What it does |
|---|---|
| `Strength` | How blurry. |
| `Color` | A tint. White means no tint. |
| `Transparency` | `0` is full blur, `1` is no blur. Tween it to fade a menu in. |
| `Enabled` | On or off without deleting it. |

Good to know about the beta:
- It works together with `UICorner`. For a gradient, put a `UIGradient` **inside** the UIBlur.
- One UIBlur per object. At most 10 on screen, covering up to 1.5 times the screen.
- It does nothing in a `SurfaceGui` or `BillboardGui`, or on objects inside a `CanvasGroup`.

**For your live game today:** put a dark Frame with `BackgroundTransparency` around `0.4` behind the menu. It separates the menu from the game well and works on every device.

## Related
- [[Particles]]
- [[VFX Textures and Flipbooks]]
- [[Animating UI]]
- [[What Changed on Roblox - December 2026]]
