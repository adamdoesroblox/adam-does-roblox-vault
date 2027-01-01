---
tags: [roblox, resources, assets, lighting]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Skies for Roblox

Where to get a sky you're allowed to use, and how to turn a normal sky picture into one Roblox can show.

## What Roblox needs
A `Sky` object in **Lighting** uses **six square pictures**, one for each side of a cube:

| Property | Side |
|---|---|
| `SkyboxFt` | front |
| `SkyboxBk` | back |
| `SkyboxLf` | left |
| `SkyboxRt` | right |
| `SkyboxUp` | up |
| `SkyboxDn` | down |

Most free skies come as **one** picture, so you have to cut them first. That takes about 5 minutes (steps below).

## Free sky packs
Pages and licenses read on December 29, 2026.

| Pack | What you get | License |
|---|---|---|
| **Kenney Skyboxes**: https://kenney.nl/assets/skyboxes | 5 clean skies with clouds, space and stars | CC0 |
| **Kenney Skyboxes Space**: https://kenney.nl/assets/skyboxes-space | 5 space skies with galaxies and nebulas | CC0 |
| **Cloudy Skyboxes**: https://screamingbrainstudios.itch.io/cloudy-skyboxes-pack | 25 cloudy skies: sunny days, sunrises, sunsets and nights | CC0 |
| **Planet Surface Skyboxes**: https://screamingbrainstudios.itch.io/planet-surface-skyboxes | 32 skies that look like you're standing on another planet, some in day and night versions | CC0 |
| **Skybox Pack v1**: https://github.com/momentumcash/momentums-skybox-pack-v1 | 15 ready `Sky` objects (day, sunset, night, fog, storm, space, cartoon). No cutting needed | "Free to use in your games". The page doesn't say who made the pictures, so pick a CC0 pack if you want to be sure |

CC0 means you can use it in a game that earns Robux, with no credit needed ([[Asset License Cheat Sheet]]).

Which one should you pick?
- **Cartoon or simulator game:** Kenney. Simple skies don't fight with your map.
- **Open world or shooter:** Cloudy Skyboxes.
- **Space game:** Kenney Space or Planet Surface.

## Turn one picture into six
First look at what's in the download:

| The picture looks like | It's called | Do this |
|---|---|---|
| One wide picture, twice as wide as it is tall | panorama | Use method A |
| A cross made of six squares | cube cross | Use method A or B |
| Six separate squares | already cut | Skip to the next section |

The two Screaming Brain packs come both ways, as `.rar` files. If your PC can't open them, use the free program [7-Zip](https://www.7-zip.org). The cross is 2048 x 1536, which is six squares of 512 x 512.

### Method A: a free website
1. Open https://www.rblxai.com/generate/skybox-preview. It takes a panorama or a cube cross.
2. Add your picture. You can look around inside the sky before you save it.
3. Download the six pictures. They're named after the sides, like `Ft` and `Up`.

The page says it's free, runs in your browser and doesn't upload your picture. The AI image makers on that site cost credits, and you don't need them here.

### Method B: ask Claude
Put the picture in your project folder and paste this:

```text
sky.png is a cube cross: 4 squares wide and 3 squares tall.
Write a small script that cuts out the six squares and saves them as
Ft, Bk, Lf, Rt, Up and Dn PNG files. Don't resize or repaint anything.
Then open the six pictures and check that the edges between
Ft, Rt, Bk and Lf line up, and that Up and Dn fit the sides next to them.
```

## Put it in your game
1. Check the six pictures with [[Check Your Images Before You Upload]].
2. In Studio, open **Window > Asset Manager**, click **Import** and pick all six.
3. In the Explorer, open **Lighting**. If there's already a `Sky`, delete it. Two skies in Lighting only cause confusion.
4. Add a new `Sky` object to Lighting.
5. In Properties, set each side to the matching picture.
6. Look around in all directions, also straight up and straight down.

Want to do it with code? Paste your six IDs here and run it once in the **Command Bar** while you're editing, not in a live game:

```lua
-- Command Bar, edit mode. Replace each 0 with your own image ID.
local Lighting = game:GetService("Lighting")

local faces = {
	SkyboxFt = "rbxassetid://0",
	SkyboxBk = "rbxassetid://0",
	SkyboxLf = "rbxassetid://0",
	SkyboxRt = "rbxassetid://0",
	SkyboxUp = "rbxassetid://0",
	SkyboxDn = "rbxassetid://0",
}

local oldSky = Lighting:FindFirstChildOfClass("Sky")
if oldSky then
	oldSky:Destroy()
end

local sky = Instance.new("Sky")
for property, id in faces do
	sky[property] = id
end
sky.Parent = Lighting
```

## Fix common problems
| Problem | Fix |
|---|---|
| You can see lines where the sides meet | Two sides are swapped. Try swapping `SkyboxLf` and `SkyboxRt` first |
| Only the top or bottom doesn't fit | Turn that one picture by 90 degrees, import it again and look again. It can take up to three tries |
| There are two suns | Your picture already has a sun. Set `SunAngularSize` to `0`, or turn off `CelestialBodiesShown` to hide the sun, moon and stars |
| The sky is gray or washed out | An `Atmosphere` object in Lighting is covering it. Lower its `Density` and `Haze` |
| Clouds move in front of your sky | There's a `Clouds` object under Terrain. Turn it off or delete it |
| The sky is blank for other players | The pictures may still be in review, or your game has no permission to use them |
| It's too heavy on phones | Use 512 x 512 or 1024 x 1024 sides. Bigger is rarely worth it for a background |

A sky alone doesn't set the mood. Set the time of day and the light to match it: [[Lighting Presets]].

Source for the `Sky` settings: https://create.roblox.com/docs/environment/skybox

## Related
- [[Lighting]]
- [[Lighting Presets]]
- [[Asset License Cheat Sheet]]
- [[Free Asset and Audio Sites]]
