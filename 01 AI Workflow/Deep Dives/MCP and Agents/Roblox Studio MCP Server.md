---
tags: [roblox, deep-dive, ai-workflow, mcp, studio, ai, agents, tooling, type/guide, area/ai, level/intermediate, area/studio]
source: "LihFolk Vault V2 (CC BY 4.0), adapted"
---
# Roblox Studio MCP Server

> [!tldr] TL;DR
> - Avoid: Using a cached `studio_id` after a Studio restart.
> - Avoid: Calling `start_stop_play` in a Studio someone else is testing in.
> - Avoid: One huge `execute_luau` that builds a whole level in a single call.
> - Studio updated; Assistant > ... > Manage MCP Servers > Enable Studio as MCP server (local, stdio); green indicator shows the...
> - `list_roblox_studios` called; correct place id chosen.
> - `get_studio_state` read before you edit or save. Nobody else is mid-test.

Roblox Studio ships with a built-in MCP server. Turn it on, point an MCP client at it, and an AI agent can explore your data model, read and edit scripts, run Luau in Edit, Server or Client contexts, start and stop play tests, read the Output, take screenshots, simulate player input, search and insert Creator Store assets, upload images and call Roblox's generative tools. This note covers how to enable it, what each tool does, how it behaves in practice, and the gotchas the reference project hit while building a whole game through it.

For the protocol itself see [[What Is MCP]]. For client configuration see [[Setting Up MCP Clients]]. For working rules see [[Safety Rules for AI Agents in Studio]].

Setup, the tool list and the playtest rules were checked again on **December 29, 2026**. Measured numbers are from October 2026 or earlier. The tool list changes between Studio releases. Source labels: **Roblox docs** (create.roblox.com/docs/studio/mcp), **Measured** (the reference project), **Rule of thumb**.

> [!info] What changed in November and December 2026
> - **Nov 4:** agents can call Open Cloud with the permissions you turn on ([post](https://devforum.roblox.com/t/4975849)).
> - **Nov 20:** `screen_capture` records video, `save_place` saves with a note ([post](https://devforum.roblox.com/t/4998177)).
> - **Dec 16:** agents edit the place while a playtest runs, open and close places, playtest across teleports, and ask you for permissions ([post](https://devforum.roblox.com/t/5035671)).
> - **Dec 18:** headless Studio in early access, by application, not for a live game ([post](https://devforum.roblox.com/t/5038555), [[Headless Studio with Claude]]).

---

## 1. History: from a plugin bridge to a built-in server

Two generations exist, and old tutorials describe the first:

| | Open-source reference server (2025) | Built-in Studio MCP server (current) |
|---|---|---|
| Where | GitHub repo `Roblox/studio-rust-mcp-server` | Inside Roblox Studio |
| Status | **Archived on 3 April 2026**, read-only; Roblox says it moved its engineering investment to the built-in server | Maintained, updated with Studio |
| Architecture | A Rust binary: an `rmcp` stdio server for the client, plus an `axum` web server that a Studio plugin **long-polls** over HTTP | Built into Studio; the client runs a small launcher over stdio |
| Tools | 6: `run_code`, `insert_model`, `get_console_output`, `start_stop_play`, `run_script_in_play_mode`, `get_studio_mode` | More than 35, and growing (tables below) |
| Install | Download the release binary, run it; it configures Claude Desktop or Cursor and installs the plugin | Toggle in Assistant settings |

The old design is still worth understanding because it is exactly the pattern you use to write your own bridge: an MCP server on one side, a Studio plugin polling localhost on the other. See [[Studio Plugins and Local HTTP Bridges]] and [[Writing Your Own MCP Server]].

Community servers also exist (several "roblox studio mcp" projects with their own plugins). They are not official; read their source before connecting them to a place you care about ([[Creator Store and Toolbox Safety]] applies to tools too).

---

## 2. Enabling it

**Shortest route for Claude:** Roblox's own plugin, https://github.com/Roblox/roblox-studio-agent-plugin. Install it from the plugin list in Claude Code or Claude desktop, then ask "get me set up with Roblox Studio". Steps in [[Connect Claude to Roblox Studio]].

By hand, from the Roblox docs:

1. Install the latest Studio and your MCP client.
2. In Studio, open **Assistant**, click the **...** menu, choose **Manage MCP Servers** (in some versions: **Settings > MCP Servers**).
3. Turn on **Enable Studio as MCP server**. A green indicator shows how many clients are connected.
4. Connect a client by **Quick connect** (Assistant Settings > MCP Servers > Quick connect; listed clients include Antigravity, Codex CLI, Claude Code, Claude Desktop, Cursor, Gemini CLI and Visual Studio Code), by a JSON entry, or by a CLI command.
5. Restart the client after adding the configuration.

The JSON entry the docs give for Windows:

```json
{
  "mcpServers": {
    "Roblox_Studio": {
      "command": "cmd.exe",
      "args": ["/c", "%LOCALAPPDATA%\\Roblox\\mcp.bat"]
    }
  }
}
```

and for macOS:

```json
{
  "mcpServers": {
    "Roblox_Studio": {
      "command": "/Applications/RobloxStudio.app/Contents/MacOS/StudioMCP"
    }
  }
}
```

The server name `Roblox_Studio` is why tools show up in hosts as `mcp__Roblox_Studio__execute_luau` and similar: hosts prefix tool names with the server name. Per-client details (Claude Code's `claude mcp add`, Cursor's `mcp.json`, VS Code's different key name) are in [[Setting Up MCP Clients]].

**Verify it works:** the green indicator in Manage MCP Servers shows a connected client; in the client, ask for `list_roblox_studios` and check your place appears.

> [!warning] The connection covers more than the open place
> Roblox docs: a connected client can read and change content in **any place you can open in Studio**, not only the one you have open. Connect only clients you trust, and name the place in every task.

---

## 3. The tool set

The docs group the tools as below. Descriptions are paraphrased from the docs plus behaviour measured in the reference project. Some tools (`generate_scene`, `generate_texture`, `segment_mesh`, `auto_setup_avatar`) are named in the README of Roblox's own plugin but are **not on the docs page** (December 29, 2026). Ask your agent to list its tools to see which ones your Studio has.

### 3.1 Session and places

| Tool | What it does | Notes |
|---|---|---|
| `list_roblox_studios` | Lists connected Studio windows with name, instance id and place id | **Every other tool takes a `studio_id`.** The id changes every time Studio restarts (Measured), and can change when a place closes (Roblox docs). Call this first in every session. Use the place id to pick the right window when names collide |
| `list_place` | Lists the places you can open: recent ones, your games, group games, local files, templates | Only works on the Studio start page, so an open place gets closed first |
| `open_place` | Opens a place by its place id, or a local `.rbxl` or `.rbxlx` by its full path | One place per Studio window |
| `save_place` | Saves like **File > Save**, with an optional note for Version History | Never publishes. You do the first save of a new place yourself. Not possible while a playtest runs. Needs permissions, see [[Studio Permissions for Claude]] |
| `close_place` | Closes the place and goes back to the start page | With unsaved changes, Studio asks you and the tool waits up to 60 seconds |
| `submit_feedback` | Sends Roblox a short report when a tool fails | The agent can send it without asking, but tells you. Tell it to stop if you don't want that |

### 3.1b Permissions and Open Cloud

| Tool | What it does | Notes |
|---|---|---|
| `get_permissions` | Shows which permissions are on for this game | Good first call before an upload or a save |
| `request_permission_change` | Asks you for a permission | Nothing changes until you approve it in Studio |
| `open_cloud_invoke` | Calls Roblox's Open Cloud: uploads, stats, badges, products and more | Only with the permissions you turned on. No API key needed |

Which switches to turn on, and which ones to leave off: [[Studio Permissions for Claude]].

### 3.2 Data model exploration

| Tool | What it does | Notes |
|---|---|---|
| `search_game_tree` | Returns the instance hierarchy as a flat JSON array, with filters and depth limits | Always filter (path, class, name, depth). Unfiltered dumps of a large place are huge |
| `inspect_instance` | Returns one instance's properties, attributes and a child summary | Cheap, exact; ideal for checking an edit landed |
| `subagent` | Launches an `explore` or `playtest` subagent for multi-step tasks | Delegates a chain of calls; the main agent gets the summary. Good for "find every place X is used" |

### 3.3 Scripts

| Tool | What it does | Notes |
|---|---|---|
| `script_read` | Reads a script by dot-notation path, whole or by line range | Read ranges of big scripts; a 190k-character script in one result is wasteful |
| `script_search` | Fuzzy search of scripts by name (up to 10 results) | Finding "the shop controller" when you do not know its path |
| `script_grep` | Searches all script sources for a pattern (up to 50 matches) | The single most useful audit tool: "every `RegisterKeyframeSequence`", "every `:Connect(` in this module" |
| `multi_edit` | Applies several edits to one script in one operation; creates the script if the path does not exist | Exact-match find/replace style. Re-read before editing: another agent or the user may have changed the source |

### 3.4 Luau execution

| Tool | What it does | Notes |
|---|---|---|
| `execute_luau` | Runs Luau in the Edit, Server or Client datamodel and returns output | The workhorse. In Edit it is like the command bar with a return channel. See gotchas: `require` caching, call length, camera resets |

### 3.5 Playtesting and observation

| Tool | What it does | Notes |
|---|---|---|
| `get_studio_state` | Returns play state and which datamodels are available | Check before editing and saving. While a test runs, edits to the place stay, but saving is not possible (see 5.1) |
| `start_stop_play` | Starts or stops a play test | In a shared Studio this ends **everyone's** test, including the human's (see [[Multiple Agents in One Studio]]) |
| `get_console_output` | Returns the Output log | Read after a play test or after running code that warns |
| `screen_capture` | Captures the viewport, optionally from a camera position toward a target. During a play test it can also record video | Screenshots are the default because they cost much less. Video is for motion and timing. Several gotchas below |
| `character_navigation` | Moves the player character to a position or instance at a chosen speed | Play mode only |
| `user_keyboard_input` | Sends ordered key, text or wait actions | For testing input handlers, menus, abilities |
| `user_mouse_input` | Sends ordered move, click, button, scroll or wait actions | For clicking UI during play tests |

A play test can follow a teleport: the agent can move a player to another place in the same game with `TeleportAsync` and read that server's output, without publishing (Roblox docs).

### 3.6 Assets and generation

| Tool | What it does | Notes |
|---|---|---|
| `search_asset` | Searches the Creator Store and your Creator Inventory with filters | Same safety concerns as the Toolbox |
| `insert_asset` | Inserts an asset by numeric id | Inserts whatever that id is; verify ownership and contents |
| `upload_image` | Uploads images from **HTTP URLs** and returns a map of path to asset id | Needs a URL, not a file path. Serve local files from a localhost HTTP server (Measured; see [[Studio Plugins and Local HTTP Bridges]]) |
| `store_image` | Loads a local image and returns a URI other tools can use | |
| `generate_mesh` | Creates a textured mesh from a text prompt | Roblox generative AI; see [[Roblox Generative AI - Cube Mesh and Texture Generation]] |
| `generate_material` | Creates a custom MaterialVariant | Measured: failed almost every job in the reference project. Unverified whether that is general |
| `generate_procedural_model` | Builds an object from primitive parts, with attributes, reference images and custom schemas | Runs as a job |
| `wait_job_finished` | Waits for a generation job and returns its status | Pair with the generate tools |
| `generate_animation` | Makes an R15 animation from a text prompt (up to 10 seconds), or turns an R6 animation into R15 | |
| `generate_avatar` | Makes a rigged R15 avatar with body, head and clothing from a text prompt | |
| `generate_scene`, `generate_texture`, `segment_mesh`, `auto_setup_avatar` | In the plugin README, not on the MCP docs page | Behaviour not checked here |

### 3.7 Documentation

| Tool | What it does | Notes |
|---|---|---|
| `http_get` | Fetches allowed Roblox documentation pages, with keyword search | Lets the agent check an API instead of guessing. It is not a general web fetch |
| `skill` | Retrieves reference material for skills such as debugging and device simulation | Roblox-authored guidance the agent can pull in |

---

## 4. Multiple Studio windows

One client can drive several Studio windows at once (Roblox docs). Each call carries a `studio_id`. Practical consequences:

- After every Studio restart the id changes. An agent that cached yesterday's id gets errors or, worse, talks to a different open place. Rule from the reference project: **always call `list_roblox_studios` at the start and pick by place id**, not by window title (titles can be stale or duplicated).
- Keep a scratch test place open beside the real one for experiments. The `studio_id` makes it explicit which one you are touching.
- Several **agents** sharing **one** Studio is a different and harder problem: see [[Multiple Agents in One Studio]].

---

## 5. Gotchas measured in the reference project

These cost real time. Each says what you see and what to do.

### 5.1 Editing during Play works now, saving doesn't
**What changed.** Until December 16, 2026, Edit calls failed while a play test ran. Since then agents can edit the place while it runs, and those edits stay ([Roblox post](https://devforum.roblox.com/t/5035671)).
**What to watch for.** Changes to the running **Server** or **Client** datamodel are still lost when the test stops. Scripts that already started keep their old code, so restart the test before you judge a fix. `save_place` does not work until the test stops.
**Do.** Check `get_studio_state` first, and say which datamodel each edit goes to. If you still see "Edit datamodel is not available", update Studio. If someone else is testing, do **not** stop their test. Wait with saving, or do offline work (write code to disk, render in Blender) and check again in a few minutes (the reference project used about 3 minutes).

### 5.2 `require` returns a stale copy
**What you see.** You edit a ModuleScript, then `require` it from `execute_luau`, and the old values come back.
**Why.** `require` caches the result per ModuleScript instance; the tool's context keeps that cache across calls. Also, a module required from the tool context is a separate copy from the one running services use.
**Do.** Clone-require: clone the ModuleScript, parent the clone beside the original (so relative `script.Parent` lookups still work), require the clone, destroy it.

```lua
-- Read the CURRENT state of a module edited in this session.
local function freshRequire(module: ModuleScript): any
	local clone = module:Clone()
	clone.Parent = module.Parent -- keep relative requires and script.Parent lookups working
	local ok, result = pcall(require, clone)
	clone:Destroy()
	if not ok then
		error("fresh require failed: " .. tostring(result))
	end
	return result
end

local Config = freshRequire(game.ReplicatedStorage.GameConfig)
return Config.Version
```

One measured trap: if the module itself waits on children of the clone (`WaitForChild`) after you destroyed it, the call hangs. Keep the clone parented until the work is done when the module does lazy lookups.

### 5.3 Long calls freeze Studio for everyone
**What you see.** Studio stops repainting; other agents' calls queue; the human's Studio feels dead.
**Why.** A tool call runs on Studio's main thread. A 20-second loop blocks everything.
**Do.** Keep each call short. The reference project's rule was **under about 1.5 s per call, one call at a time** after Studio froze for about 25 minutes while around 18 offline solver processes ran alongside in-Studio simulations (Measured). Break loops into budgeted chunks that return a resume index:

```lua
-- Budgeted batch: processes items until the time budget is spent, then reports where to resume.
local BUDGET = 1.2 -- seconds; leave headroom under the 1.5 s rule
local function processFrom(items: {Instance}, startIndex: number): string
	local t0 = os.clock()
	for i = startIndex, #items do
		local item = items[i]
		item:SetAttribute("Checked", true) -- the real work goes here
		if os.clock() - t0 > BUDGET then
			return ("stopped early i0=%d of %d"):format(i + 1, #items)
		end
	end
	return ("done %d"):format(#items)
end
```

### 5.4 `screen_capture` surprises
- **Black image or timeout.** Before December 2026 this happened whenever Studio was not the front window (Measured). Studio now keeps its full frame rate in the background while an agent works: until about 30 seconds after the last action, or up to 30 minutes in a play test ([Roblox post](https://devforum.roblox.com/t/5035671)). It must be open and **not minimized**. Still black? Ask the user to bring Studio to the front, retry once, then verify numerically and say you did.
- **[[AlwaysOnTop]] BillboardGuis are not drawn** (health bars, name tags). Their absence in a capture is not a bug in your game.
- **Capturing with a camera position leaves the Edit camera `Scriptable`**, and camera changes made inside `execute_luau` can be reverted by the tooling. Fix in one call with a delayed reset, then confirm in a second call:

```lua
task.delay(0.6, function()
	workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end)
return "camera reset scheduled"
```

- **Particles in Edit** only step when Studio renders, so captures of short bursts often show nothing. Emit bursts with `:Emit(n)` right before capture, or verify by counting instead.
- **After a large terrain write**, move the camera and wait about 3 seconds before capturing, or you photograph stale terrain (Measured).

### 5.5 Getting local files into Studio
`execute_luau` cannot read your disk, and the importer window is not exposed. There are two ways to get a model in:

1. **By hand:** File > **Import**. You see the preview and the warnings, and the agent takes over once the model is in the place. The reference project did every GLB this way.
2. **By the agent, through Open Cloud:** approve one upload folder and turn on `asset:read` and `asset:write` in MCP Permissions. The agent can then upload a `.fbx` or `.glb` from that folder and insert it ([docs](https://create.roblox.com/docs/studio/mcp-open-cloud#upload-folders)). An upload is permanent and belongs to the owner of the game, so look at each file first ([[Studio Permissions for Claude]]).

Images go through `upload_image` from an HTTP URL. Large Luau sources (setup scripts of 100 to 370 KB) did not fit through tool calls comfortably: either the human pasted them into the command bar, or Studio fetched them from a local HTTP server with `HttpService:GetAsync` and `loadstring` ([[Studio Plugins and Local HTTP Bridges]]).

### 5.6 Script size and compile checks
- Script `Source` has a hard limit of 200,000 characters (Measured). One combat service sat at about 199,600 characters; the rule became "never grow it, extend through a separate module".
- Before saving any edit, compile it: `loadstring(src)` must return a function. The reference project also ran a custom "use before definition" scan (calling a local function before its `local function` line compiles fine but crashes at runtime). See [[MCP Workflows for Scripting and Debugging]].

### 5.7 Some properties are not readable
In the reference project, `Workspace` settings such as the 2022 materials toggle and `Terrain.Decoration` could not be read through the tools, and `CollisionFidelity` cannot be changed on an existing MeshPart (it needs `AssetService:CreateMeshPartAsync`). When a property read fails, check the API reference: some properties are not scriptable at the security level the tool runs at.

### 5.8 Host permission classifiers can block calls
Hosts with automatic permission modes may refuse some calls (in the reference project: some script writes, chunked simulations, a deletion). When a call is denied, stop and report rather than finding a workaround; the human can add an allow rule if they agree.

---

## 6. What the server is good and bad at

| Good at | Weak at |
|---|---|
| Reading and auditing a whole codebase (`script_grep`) | Anything that needs your disk (imports need an approved folder, large files are slow) |
| Small, exact edits with immediate verification | Long computations (freeze risk) |
| Numeric checks of the world (positions, counts, sizes) | Judging how something looks (screenshots are unreliable) |
| Driving play tests with simulated input | Play tests in a Studio other people are using |
| Placing and configuring many instances from data | Art direction without a human looking |

The pattern that worked: **Studio is an I/O device and a ground-truth oracle; heavy logic lives outside** (offline Python, Blender, your own tools), connected by short calls. The Animation section describes the same split for clip baking in [[Studio Tooling Architecture]].

---

## 7. Common mistakes

- Using a cached `studio_id` after a Studio restart.
- Calling `start_stop_play` in a Studio someone else is testing in.
- One huge `execute_luau` that builds a whole level in a single call.
- Trusting `require` in the tool context to show edited module values.
- Accepting a black screenshot as evidence of anything.
- Inserting Creator Store assets without checking their scripts.
- Letting the agent call ChangeHistory undo in a shared place (see [[Safety Rules for AI Agents in Studio]]).

## 8. Checklist before an agent session in Studio

- [ ] Studio updated; Assistant > ... > Manage MCP Servers > Enable Studio as MCP server (local, stdio); green indicator shows the client.
- [ ] `list_roblox_studios` called; correct place id chosen.
- [ ] `get_studio_state` read. Nobody else is mid-test.
- [ ] MCP Permissions show only what this task needs.
- [ ] Version History has a recent save (`save_place` with a note, or File > Save to Roblox with Notes).
- [ ] Agent has the working rules (short calls, no Play, no undo, snapshot first).
- [ ] A local HTTP server is ready if large files or images must move in.

## See also

- [[What Is MCP]], [[Setting Up MCP Clients]], [[Blender MCP]]
- [[MCP Workflows for Building Worlds]], [[MCP Workflows for Scripting and Debugging]]
- [[Safety Rules for AI Agents in Studio]], [[Multiple Agents in One Studio]]
- [[Studio Assistant and AI Tools]], [[Roblox Studio Assistant]], [[Command Bar and Studio Scripting]]
- [[Case Study - Building a Game with AI Agents]]


## Related
[[Built-In Studio MCP vs Community MCP Servers - Migration Guide]] · [[Agent Review Loops and Guardrails in Practice]] · [[Batch Processing Tools in Studio]] · [[Agent Handoff Notes - Project State and Resume Templates]] · [[AI in Roblox Development Overview]] · [[AI-Ready Project Boilerplate - Repo Layout Agents Navigate Well]]
