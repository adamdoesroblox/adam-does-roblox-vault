---
tags: [roblox, resources, modules, libraries]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# Open Source Modules and Libraries

Free modules the Roblox dev community actually uses, sorted by the job they do. Pulled from GitHub, the awesome-roblox list and the most-liked DevForum Community Resources. Last checked December 29, 2026. "New" means it came out in the last weeks and few games use it, so try it in a test place first.

> [!info] How to use this note
> - Pick **one** module per job. Two data savers or two networking libraries in one game = bugs.
> - GitHub links show the license. DevForum posts: read the post for its terms (most say free to use in any game).
> - Tell Claude which modules your game uses in your `CLAUDE.md` ([[CLAUDE.md Starter]]) so it uses them instead of writing its own.
> - Already covered in [[Tools and Libraries]]: ProfileStore, Promise, RbxUtil, Fusion, Iris, Cmdr, TopbarPlus.

## Player data
| Module | Link | Why | License |
|---|---|---|---|
| **ProfileStore** | https://github.com/MadStudioRoblox/ProfileStore | Session locking, the safe default ([[Player Data Saving]]) | Apache-2.0 |
| **Lyra** | https://github.com/paradoxum-games/lyra | Player data with migrations and a simple API | MIT |
| **Lapis** | https://github.com/nezuo/lapis | DataStore wrapper with schema checks | MIT |
| **Scribe** | https://devforum.roblox.com/t/4738905 | Typed, auto-replicated player data built on ProfileStore | see post |
| **DataScope** | https://devforum.roblox.com/t/4334183 | Plugin to search and edit DataStores, with version history | see post |
| **Carry** | https://devforum.roblox.com/t/4888339 | One-module DataStore system with session locking and autosave | Apache-2.0 |
| **Replica** | https://github.com/MadStudioRoblox/Replica | Keeps coins and inventory in sync between server and client. Same author as ProfileStore, so they fit together. Its docs aren't finished | Apache-2.0 |
| **KeepBlox** | https://github.com/XopoIII/KeepBlox | Uses the same save format as ProfileStore, so you can switch and go back. Adds data checks and safe trades. New | MIT |
| **Geode** | https://github.com/qvyra/geode | One API for DataStore, MemoryStore and messaging, made for games where players hop between servers. New, not 1.0 yet | MIT |
| **Accord** | https://github.com/frrazer/accord | Safe trades between players on different servers. **Beta: its author says not to run it in a real game yet** | MIT |

For a real game, stay with ProfileStore. The new ones are for learning and test places.

## Networking (faster remotes)
| Module | Link | Why | License |
|---|---|---|---|
| **Blink** | https://github.com/1Axen/blink | Write your remotes once, get fast typed code | MIT |
| **Zap** | https://github.com/red-blox/zap | Same idea as Blink | MIT |
| **ByteNet** | https://github.com/ffrostfall/ByteNet | Buffer-based networking library | MIT |
| **Packet** | https://devforum.roblox.com/t/3573907 | Simple, fast networking library | see post |
| **BlinkBlox** | https://devforum.roblox.com/t/4898948 | Blink fork that also checks everything the client sends ([[Never Trust the Client]]) | MIT |
| **QuickNet** | https://github.com/breadboardengineer1234/QuickNet | Packs data small without a separate definition file. Still marked beta | MIT |
| **Chrono** | https://github.com/Parihsz/Chrono | Replaces how character movement is sent, for fast PvP. Advanced. Look at Roblox's own Server Authority first | MIT |

Only worth it once you send lots of data every frame (shooters, big simulators). Normal RemoteEvents are fine to start ([[RemoteEvents and RemoteFunctions]]).

## Combat, hitboxes and projectiles
| Module | Link | Why |
|---|---|---|
| **FastCast2** | https://devforum.roblox.com/t/4093890 | Bullets and projectiles with travel time, parallel Luau |
| **Raycast Hitbox** | https://devforum.roblox.com/t/374482 | Melee weapon hitboxes |
| **ClientCast** | https://devforum.roblox.com/t/895217 | Client-side hitboxes with server checks |
| **RollbackHitbox** | https://devforum.roblox.com/t/4553295 | Server-side lag compensation for shooters |
| **RagdollService** | https://devforum.roblox.com/t/4255978 | All-in-one ragdolls |
| **BetterRagdoll** | https://github.com/jaeymo/better-ragdoll | R6, R15 and custom rigs. Works with the old and the new R15 joints, which matters from February 18, 2027. New (MIT) |
| **Vetra** | https://github.com/Vel136/Vetra | Bullets with real travel time and weight (MIT) |
| **SwiftCast** | https://github.com/Brawldude2/SwiftCast | Small, fast projectile module (LGPL-3.0: use it as it is, don't copy its code into something you sell) |
| **XSF** | https://devforum.roblox.com/t/4893234 | Free first and third person gun framework with add-ons. Read this first: the main code can't be read, you need an account and a license key, and the maker can switch your license off |

Use one projectile module per game. Never trust hits the client reports without checking on the server ([[Never Trust the Client]]).

## Zones, NPCs and movement
| Module | Link | Why | License |
|---|---|---|---|
| **ZonePlus** | https://github.com/1ForeverHD/ZonePlus | "Player entered this area" without Touched bugs | MIT |
| **QuickZone** | https://github.com/LDGerrits/QuickZone ([forum post](https://devforum.roblox.com/t/4369336)) | Fast "is the player in this area" checks for huge numbers of areas, without physics parts | MIT |
| **SimplePath** | https://devforum.roblox.com/t/1196762 | Easy NPC pathfinding ([[PathfindingService]]) | see post |
| **Lightweight NPCs** | https://devforum.roblox.com/t/4224897 | Many NPCs without lag | see post |
| **Jecs** | https://github.com/Ukendio/jecs | Entity Component System for games with thousands of things | MIT |
| **roblox-movement-system** | https://github.com/luaupawed/roblox-movement-system | Sprint with stamina, crouch, slide, vault, fall rolls and feet that follow the ground. The feet, edge and vault parts are for R6. You add your own animation IDs. Still in progress | MIT |
| **rbx-wallstick** | https://github.com/EgoMoose/rbx-wallstick | Lets characters walk on walls and ceilings | MIT |
| **ink-luau** | https://github.com/yuna0x0/ink-luau | Write NPC talks with choices as plain text. Comes with a free plugin and a sample place. Made by the community, not by the ink team. New | MIT |

## UI
| Module | Link | Why | License |
|---|---|---|---|
| **Satchel** | https://github.com/ryanlua/satchel | Modern replacement for the default backpack | MPL-2.0 |
| **Vide** | https://github.com/centau/vide | Reactive UI from code (like Fusion) | MIT |
| **Flux** | https://devforum.roblox.com/t/4998408 | Strictly typed reactive UI library | MIT |
| **Facet** | https://github.com/josha/Facet | Declarative, testable UI library | MIT |
| **Ripple** | https://github.com/littensy/ripple | Springs and tweens for smooth UI animation ([[Animating UI]]) | MIT |
| **ExpressivePrompts** | https://devforum.roblox.com/t/4513598 | Custom animated ProximityPrompt UI ([[ProximityPrompt]]) | see post |
| **HyperText** | https://devforum.roblox.com/t/4176619 | Animated text effects | see post |
| **Twinkle** | https://devforum.roblox.com/t/4512304 | UI animation module | see post |
| **SpotlightUI** | https://devforum.roblox.com/t/4267581 | Tutorial "focus here" highlight ([[The First 30 Seconds]]) | see post |
| **Free Gamepass and Badge Icons** | https://devforum.roblox.com/t/4603719 | 100+ icons with vector files | see post |
| **Text+** | https://github.com/AlexanderLindholt/TextPlus | Use your own font files and style single letters. Check the license of every font you add | MIT |
| **SVG Icon Renderer** | https://github.com/peanut-ui/svg-icon-renderer | Sharp UI icons at any size without uploading images. Comes with about 60 icons | MIT (code). The icons come from Google and are Apache-2.0 |

## Zones, worlds and vehicles
| Module | Link | Why | License |
|---|---|---|---|
| **ZoneService** | https://devforum.roblox.com/t/4901073 | Fast zone queries, an alternative to ZonePlus | MIT |
| **Infinite Ocean** | https://devforum.roblox.com/t/4906646 | Endless scriptable ocean plus a setup plugin | MIT |
| **A-Chassis** | https://github.com/lisphm/A-Chassis | The standard car chassis for driving games | MPL-2.0 |
| **alyanum** | https://github.com/evilbocchi/alyanum | Huge numbers for simulator currencies (past the normal number limit) | MIT |
| **Roblox Runtime Terrain** | https://github.com/maddoxbouldin/roblox-runtime-terrain | Endless terrain with caves that grows around players. You add your own rocks and trees | CC0 |
| **queue-based-matchmaking (official)** | https://github.com/Roblox/queue-based-matchmaking | Roblox's module for matching players from different servers. Beta | MIT |

## Ready game systems
| System | Link | Why | License |
|---|---|---|---|
| **Building System** (Vanta) | https://devforum.roblox.com/t/5011649 | Snap, stack, paint and undo, with checks on the server. New | see post |
| **Fishing System** (Vanta) | https://devforum.roblox.com/t/5021423 | 25 fish and a boss, with rolls on the server. You must log in on the seller's site to get it, and that shop also sells paid systems. New | Free to use in your games. The post says nothing about reselling |

Read every script in a ready system before you use it. Learning how it works is worth more than dropping it in.

## Effects and polish
| Module | Link | Why |
|---|---|---|
| **Lightning Beams** | https://devforum.roblox.com/t/843534 | Animated lightning |
| **Wind Shake** | https://devforum.roblox.com/t/1039806 | Leaves and grass that move in the wind |
| **SmartBone 2** | https://devforum.roblox.com/t/2728928 | Physics on hair, capes, tails |
| **Realism** | https://devforum.roblox.com/t/898642 | Head look and footstep sounds |
| **EZ Camera Shake V2** | https://devforum.roblox.com/t/4671745 | Camera shake for hits and explosions ([[Game Feel and Juice]]) |
| **coolTransitions** | https://devforum.roblox.com/t/4556340 | Animated screen transitions |
| **Dynamic Culling System** | https://devforum.roblox.com/t/4322958 | Hide far-away parts for more FPS ([[Performance and Streaming]]) |
| **Prisma** | https://github.com/spectralwiz/Prisma | Particles made of real parts and meshes, with gravity and collisions (MIT). Test it on a phone |
| **Prometheus FX** | https://github.com/HappyWizardRTFX/prometheus-fx | Runtime and free plugin for particle effects with curves and a timeline (MIT). New |
| **Blood Engine** | https://github.com/rotntake/BloodEngine | Drops that leave flat splats: paint, water, slime (MIT). Not updated since 2024. Blood raises your content maturity label |

## Admin and moderation
| Module | Link | License |
|---|---|---|
| **Adonis** | https://github.com/Epix-Incorporated/Adonis | MIT |
| **Kohl's Admin** | https://github.com/kohls-admin/kohls-admin | MIT |
| **Centurion** (build your own commands in code) | https://github.com/paradoxuum/centurion | MIT |
| **HD Admin** | https://github.com/nanoblox/hd-admin | Its own license since August 2026: use the official model, don't re-upload it |

Give admin commands only to your own UserId or group ranks, never "everyone".

## Small helpers
| Module | Link | Why | License |
|---|---|---|---|
| **Janitor** | https://github.com/howmanysmall/Janitor | Clean up connections and parts in one call | MIT |
| **t** | https://github.com/osyrisrblx/t | Check remote arguments are the right type ([[Validating Remotes]]) | MIT |
| **Charm** | https://github.com/littensy/charm | Shared state between scripts | MIT |
| **rbx-cryptography** | https://github.com/daily3014/rbx-cryptography | Has a random generator that players can't predict, for valuable loot rolls ([why it matters](https://devforum.roblox.com/t/4962011)) | MIT |
| **Ro_Bin** | https://github.com/saltlua/Ro_Bin | Reuses objects and cleans up connections. Only comes as a model file, so read its scripts in Studio first. New | MIT |
| **VibeCore** | https://github.com/kalidrios/VibeCore | Helpers against common AI bugs: cleanup, signals, safe table use. Released December 29, 2026, so nobody has tested it at scale. Don't use its random rolls for valuable loot | MIT |
| **Luau Reference** | https://devforum.roblox.com/t/4887964 | One document of lesser-known Luau features with examples. Good to give Claude as a reference file | MIT |

## Related
- [[Tools and Libraries]]
- [[Community GitHub Skills and Repos]]
- [[Learn from Open Source Games]]
- [[Community Resources]]
- [[Free Guide - Free Tools and Resources Starter Pack]]
