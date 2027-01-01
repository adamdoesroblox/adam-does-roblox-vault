---
tags: [roblox, resources, assets, events]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Free Seasonal Assets

Free props, icons, sounds and textures for holiday updates, sorted by season. Every page was opened and its license read on December 29, 2026.

## When to start
| Event | Date in 2027 | Start building |
|---|---|---|
| Lunar New Year | February 6 | mid January |
| Valentine's Day | February 14 | last week of January |
| St. Patrick's Day | March 17 | end of February |
| Easter | March 28 | start of March |
| Halloween | October 31 | start of October |
| Christmas | December 25 | mid November |

Plan the update itself with [[Updates and Events]].

## Fastest: props already on Roblox
These are free Creator Store packs by TrippingDawg (Decompiled Studios). Click **Get Model**, then insert them from your Toolbox. None of them were marked as having scripts when we checked.

| Season | Pack |
|---|---|
| Lunar New Year | https://create.roblox.com/store/asset/99363142942040 |
| Valentine's | https://create.roblox.com/store/asset/81997102027562 |
| St. Patrick's | https://create.roblox.com/store/asset/109310392978643 |
| Easter | https://create.roblox.com/store/asset/72290088423353 and the giant version https://create.roblox.com/store/asset/138485699371160 |
| Cherry blossom | https://create.roblox.com/store/asset/110073867527647 |
| Fourth of July | https://create.roblox.com/store/asset/90736361954582 |
| Autumn harvest | https://create.roblox.com/store/asset/73324787861718 |
| Halloween | https://create.roblox.com/store/asset/91511804532151 |
| Christmas | https://create.roblox.com/store/asset/108179763774313 |

- Take only the props you need. The Christmas pack has about 240,000 triangles in total, which is a lot for a phone if you place all of it.
- They are free samples of bigger paid packs. You don't need the paid ones.
- The full list of 39 packs, not only holidays, is in the maker's post: https://devforum.roblox.com/t/5005552

Always look for scripts in anything you insert ([[Safety Rules for AI Agents in Studio]]).

## Winter and Christmas
| What | Link | License |
|---|---|---|
| **Kenney Holiday Kit**: 100 low-poly models, trees, a cabin and more | https://kenney.nl/assets/holiday-kit | CC0 |
| **KayKit Holiday Bits**: 55+ free low-poly models | https://kaylousberg.itch.io/holiday-bits | CC0. The maker asks you not to resell the files unchanged |
| **Holiday Texture Pack**: 60 textures, each in 3 sizes | https://screamingbrainstudios.itch.io/holiday-texture-pack | CC0 |
| **Filwarka Winter Icons**: 20 free icons (80 icons cost $1) | https://filwarka.itch.io/winter-icon-pack | Free in your games. No sharing or reselling the files, or putting them in a template you sell |

## New Year
| What | Link | License |
|---|---|---|
| **25 bang and firework sounds** | https://opengameart.org/content/25-cc0-bang-firework-sfx | CC0 |
| **Animated Fireworks**: 2D pixel fireworks. Some users say the frames don't line up evenly, so check them before you use the sheet as a flipbook | https://stealthix.itch.io/animated-fireworks | CC0 |

You don't need a picture for simple fireworks. A `ParticleEmitter` with a short burst works ([[Particles]]).

## Valentine's Day
| What | Link | License |
|---|---|---|
| **30 Valentine's icons**, 32x32 pixel art | https://albhedos-workshop.itch.io/30-free-32x32-pixel-art-valentines-icons | Free in commercial games. No sharing or reselling the files |
| **Pixel hearts**, made for health bars | https://opengameart.org/node/182538 | CC0 |

Small pixel art looks blurry when Roblox stretches it. On the `ImageLabel`, set `ResampleMode` to `Pixelated`.

## Halloween
| What | Link | License |
|---|---|---|
| **Kenney Graveyard Kit**: 90 models, some animated | https://kenney.nl/assets/graveyard-kit | CC0 |
| **KayKit Halloween Bits**: 60+ free models. An extra set costs $3.95 | https://kaylousberg.itch.io/halloween-bits | CC0. Please don't resell the files unchanged |

## Useful for any event
| What | Link | License |
|---|---|---|
| **Kenney Cube Pets**: 45 cube animals, good base for an event pet | https://kenney.nl/assets/cube-pets | CC0 |
| **Kenney Food Kit**: 200 models for candy, cakes and snacks | https://kenney.nl/assets/food-kit | CC0 |
| **Kenney Nature Kit**: 330 trees, rocks and plants. Recolour the leaves for autumn or snow | https://kenney.nl/assets/nature-kit | CC0 |
| **Kenney Music Jingles**: 85 short win and reward tunes | https://kenney.nl/assets/music-jingles | CC0 |

## Put a downloaded model into your game
1. Unzip the download in its own folder. You want the `.fbx`, `.obj` or `.gltf` files.
2. In Studio, click **File > Import** and pick the model.
3. Check the size and colours in the preview, then import.
4. Drop it next to a character. Fix the scale before you make copies.

More detail is in [[Importing Assets into Roblox]].

## Let Claude decorate, but keep an undo
Work on a copy of your place, insert the packs you want into `ServerStorage`, and paste this:

```text
Decorate my lobby for <season>. Use only the models in
ServerStorage.SeasonProps. Put every copy in a new folder called
SeasonDecor in Workspace, so I can delete all of it in one click.
Anchor everything, turn off CanCollide and CanTouch on small props,
and don't block spawns, doors, shops or paths.
Show me screenshots from the spawn point when you're done.
```

After the event, delete the `SeasonDecor` folder. If players earned an event item, keep it in their inventory, and only stop selling or dropping it.

## Two rules
- **Paid luck must show its odds.** If players can get a random egg, box or gift with Robux, show the chances before they buy ([[Monetization Rules]]).
- **Don't use characters from films, cartoons or other games** in your holiday art, even if a "free" pack has them.

## Related
- [[Updates and Events]]
- [[Asset License Cheat Sheet]]
- [[Free UI Icon Sound and 3D Packs]]
- [[Importing Assets into Roblox]]
