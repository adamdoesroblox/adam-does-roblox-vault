---
tags: [roblox, deep-dive, start-here, reference, glossary, type/reference, level/beginner, api/ProcessReceipt, api/SurfaceAppearance, api/DataStore]
source: "LihFolk Vault V2 (CC BY 4.0), adapted"
---
# Glossary

Cross-section terms. Animation terms (Animator, KeyframeSequence, poles, rotation vectors and so on) are in [[Animation Glossary]].

| Term | Meaning | Read more |
|---|---|---|
| **Actor** | A container whose scripts can run in parallel (Parallel Luau) | [[Parallel Luau and Actors]] |
| **Active Spender** | A paying user, the unit of [[Creator Rewards]] payouts | [[Subscriptions and Premium Payouts]] |
| **Agent (AI)** | An AI that takes actions with tools (edit scripts, run Luau, render) instead of only chatting | [[AI Agents and Autonomous Workflows]] |
| **API key** | A secret password for programs. Whoever has it can do everything you allowed it to do, so never share it or paste it into a chat | [[Open Cloud APIs]] |
| **Assembly** | Parts welded or rigidly joined into one physics body | [[Physics Assemblies and Constraints]] |
| **Attribute** | A typed custom value on an Instance; replicates and fires change events | [[Instances Attributes and Tags]] |
| **Audio API** | The newer audio graph: [[AudioPlayer]], [[AudioEmitter]], AudioListener, Wire, effects | [[The Audio API - Players Emitters Wires and Effects]] |
| **BindToClose** | Server shutdown callback; up to 30 s to save | [[Saving Correctly - Autosave and BindToClose]] |
| **Buffer** | Fixed-size mutable byte array in Luau | [[Buffers and Binary Data]] |
| **CanvasGroup** | A GUI container rendered as one image (fades, clipping) | [[ScreenGui Fundamentals]] |
| **CC0** | A license where the maker keeps no rights. You can use it in anything, also in a game that earns Robux, without credit | [[Asset License Cheat Sheet]] |
| **CCU** | Concurrent users; many quotas scale with it | [[DataStore Fundamentals]] |
| **CLAUDE.md** | A text file with your rules in your project folder. Claude Code reads it at the start of every chat | [[CLAUDE.md Starter]] |
| **CollectionService** | Tags on Instances, used to attach behaviour to groups | [[CollectionService Patterns]] |
| **CollisionFidelity** | How exact a MeshPart's physics shape is | [[Collision and Physics Geometry]] |
| **Command Bar** | A box in Studio where you run Luau code once, without making a script | [[Command Bar and Studio Scripting]] |
| **Config** | A ModuleScript with the numbers and names you may want to change, all in one place | [[ModuleScripts]] |
| **Cooldown** | The wait before a player can do something again. The server has to check it | [[Rate Limiting]] |
| **Core loop** | The repeated action players do most, with its reward | [[Core Loops and Session Design]] |
| **Creator Hub** | Roblox's website for managing your games: settings, numbers, money and ads (create.roblox.com) | [[Game Page Checklist]] |
| **D1 / D7 / D30** | Retention: share of new players returning on day 1, 7, 30 | [[Retention and Return Hooks]] |
| **DataStore** | Roblox's persistent key-value storage | [[DataStore Fundamentals]] |
| **Developer Product** | A repeatable purchase (currency, boosts), granted via ProcessReceipt | [[Developer Products and ProcessReceipt]] |
| **Device Simulator** | A Studio toolbar that shows how your game looks on a phone, a tablet or another device | [[Phone and Tablet UI]] |
| **Draw call** | One batch sent to the GPU; fewer is faster | [[Art Budgets - Triangles Draw Calls Memory]] |
| **Dropper / collector** | Tycoon parts: a dropper makes blocks, a collector turns them into coins | [[Tycoon Plots and Buttons]] |
| **Early tester** | One of up to 10 friends you invite to try your game before you release it | [[Free Guide - Publish Your Roblox Game]] |
| **[[Entity Component System\|ECS]]** | Entity Component System architecture | [[Entity Component Systems]] |
| **Flipbook** | One picture with many small frames in it. A particle plays them like a short film | [[VFX Textures and Flipbooks]] |
| **Free trial (pass)** | A player uses a game pass for one session without paying. One trial per pass | [[Pass Free Trials]] |
| **FTUE** | First-time user experience | [[First-Time User Experience and Onboarding]] |
| **Game Pass** | A one-time purchase that grants a permanent perk | [[Game Passes - Deep Dive]] |
| **Headless Studio** | Roblox Studio running without a window, so an AI can work in it. Early access | [[Headless Studio with Claude]] |
| **Highly engaged player** | A player with an age check who reached Roblox's bar for account age, playtime in your game, and buying something anywhere on Roblox in the last 60 days | [[FAQ - Why Is My Game Only for Ages 16 and Up]] |
| **Hitbox** | An invisible area that decides who gets hit | [[Combat Hitboxes]] |
| **Idempotent** | Safe to run twice with the same result (essential for receipts and installers) | [[Developer Products and ProcessReceipt]], [[Pipeline Design Principles]] |
| **Input Action System** | You name an action like Sprint, and connect keys, controller buttons and touch buttons to it | [[Input Actions and Server Authority in Plain Words]] |
| **Instance streaming** | Sending the world to clients in pieces around them | [[Instance Streaming]] |
| **Juice** | Feedback (shake, flash, sound, particles) that makes actions feel good | [[Game Feel and Juice - Deep Dive]] |
| **Kids and Select** | Two Roblox account types: Roblox Kids (ages 5 to 8) and Roblox Select (ages 9 to 15, and older players without an age check) | [[FAQ - Why Is My Game Only for Ages 16 and Up]] |
| **leaderstats** | A folder in the player that shows their numbers on the player list, like coins | [[Currency and Leaderstats]] |
| **Lease / session lock** | Marking a save as owned by one server so two can't overwrite each other | [[Session Locking and Profile Libraries]] |
| **LightingStyle** | Realistic or Soft lighting, replacing `Lighting.Technology` | [[Lighting Technologies and Settings]] |
| **LOD** | Level of detail: cheaper versions of distant things | [[Level of Detail and Model Streaming]] |
| **MaterialVariant** | A custom material that overrides or extends built-in ones | [[Materials MaterialVariants and SurfaceAppearance]] |
| **MCP** | Model Context Protocol: a standard way for AI clients to use tools such as Studio and Blender | [[What Is MCP]] |
| **MemoryStore** | Fast, temporary, cross-server storage (queues, sorted maps) | [[MemoryStore Service]] |
| **MessagingService** | Cross-server publish/subscribe messages | [[Cross-Server Messaging]] |
| **MicroProfiler** | Frame-by-frame CPU timing tool | [[MicroProfiler Guide]] |
| **Motor6D / AnimationConstraint** | The old and the new kind of joint between two body parts of an avatar | [[Avatar Joint Upgrade - Fix Your Game Before February 18]] |
| **Network ownership** | Which machine simulates a part's physics | [[Network Ownership]] |
| **Normal map** | A texture that fakes surface detail through lighting | [[Normal Maps and Detail Baking]] |
| **Open Cloud** | Roblox's web APIs (assets, data stores, publishing, Luau execution) | [[Open Cloud APIs]] |
| **Paid random item** | Something random that costs Robux, or coins you can buy with Robux, like an egg or a prize wheel. You have to show the odds | [[Paid Random Items and Odds Disclosure in Practice]] |
| **PBR** | Physically based rendering: colour, normal, roughness, metalness maps | [[Texturing and PBR Baking]] |
| **pcall** | Runs code and catches the error, so one failed call to Roblox doesn't stop your script | [[Error Handling and Retries]] |
| **Pity** | A guarantee after N unlucky rolls | [[RNG Drops and Luck Systems]] |
| **Pipeline** | A repeatable sequence of steps that turns source into in-game content | [[Pipeline Design Principles]] |
| **Playtest** | Running your game in Studio with the Play button to test it | [[The Test Loop]] |
| **Pre-roll ad** | A short video ad that plays while a player joins a game | [[Pre-Roll Ads - Fix Your Join Flow]] |
| **ProcessReceipt** | The callback that grants Developer Product purchases | [[Developer Products and ProcessReceipt]] |
| **[[ProfileStore]] / profile library** | A wrapper that adds session locking and safe saving on DataStores | [[Session Locking and Profile Libraries]] |
| **Ragdoll** | A character that goes limp and falls like a doll | [[Ragdolls]] |
| **Rebirth / prestige** | Resetting progress for a permanent multiplier | [[Progression and Pacing Design]] |
| **RemoteEvent / RemoteFunction** | Client-server messages; UnreliableRemoteEvent drops instead of queueing | [[RemoteEvents RemoteFunctions and Unreliable Remotes]] |
| **Replication** | How server changes reach clients | [[Replication Rules]] |
| **Retopology** | Rebuilding a mesh with clean, low-poly topology | [[Retopology and Decimation]] |
| **Rewarded video ad** | An ad that a player chooses to watch to get an item | [[Ads and Rewarded Video]] |
| **Rojo** | Tool that syncs files on disk with Studio, enabling Git | [[External Tooling - Rojo Wally Selene StyLua]] |
| **RunContext** | Whether a Script runs on server, client or legacy rules | [[Script Types and Run Context]] |
| **Safe area / insets** | Screen space free of notches and the top bar | [[Safe Areas and Insets]] |
| **Server & Clients** | A Studio test mode that opens one server and several players at once | [[Testing Modes - Play Run and Multi-Client]] |
| **Server authority** | The server decides outcomes; clients only request | [[Server Authority and Validation]] |
| **Server Authority (the setting)** | A Roblox setting, off unless you turn it on, where the server also decides where every player is | [[Input Actions and Server Authority in Plain Words]] |
| **Shapecast** | Sweeping a shape through space to find hits | [[Raycasts Shapecasts and Spatial Queries]] |
| **Skill** | A folder with a file called `SKILL.md`: written steps that an AI follows for one job | [[Claude Skills Start Here]] |
| **SurfaceAppearance** | PBR texture set on a MeshPart | [[Materials MaterialVariants and SurfaceAppearance]] |
| **Team Create** | Collaborative editing of one place | [[Team Create and Collaboration]] |
| **Telemetry** | Data the game reports about errors and player behaviour | [[Crash and Error Telemetry]], [[Analytics and Funnels]] |
| **Texel density** | Texture pixels per stud; keep it consistent | [[UV Unwrapping]] |
| **Topology** | How a mesh's polygons are arranged; decides how it deforms | [[Topology and Edge Flow]] |
| **Trim sheet** | One texture with reusable strips mapped onto many meshes | [[Trim Sheets Atlases and Vertex Colors]] |
| **Trusted Friend** | A closer kind of friend on Roblox, with its own friend request. Players under 13 need a parent's OK | [[FAQ - Why Is My Game Only for Ages 16 and Up]] |
| **UGC** | User-generated avatar items sold on the Marketplace | [[UGC Avatar Items and Accessories]] |
| **UserId** | The number that belongs to a Roblox account. It stays the same when the username changes | [[Players Service]] |
| **UV** | 2D coordinates mapping a texture onto a mesh | [[UV Unwrapping]] |
| **Wally** | Package manager for Luau libraries | [[External Tooling - Rojo Wally Selene StyLua]] |

See [[Vault Map]].

*Edited for this vault by Adam Does Roblox on December 29, 2026: added words that the new notes use.*
