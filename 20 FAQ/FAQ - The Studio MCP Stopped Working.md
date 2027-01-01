---
tags: [roblox, faq, mcp, troubleshooting]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - The Studio MCP Stopped Working

A checklist for when Claude can't reach Roblox Studio, or the connection works but nothing happens.

## Try these in order
1. **Studio is open, signed in and not minimized.** It can sit behind other windows. You don't need a place open first: since December 16, 2026, Claude can list your places from the start page and open one. Skills, uploads, stats and products still need an open place.
2. **The server is on.** In Studio, open **Assistant** > **...** > **Manage MCP Servers** (or **...** > **Settings** > **MCP Servers**). **Enable Studio as MCP server** must be on, and the green dot shows how many AI tools are connected. No green dot means your AI tool isn't connected yet.
3. **Restart your AI client** (Claude Code, Claude desktop, Cursor), and Studio too. It's the first fix in Roblox's own docs.
4. **Update both sides.** Many "it suddenly broke" problems were fixed by updating Studio or the AI client. Check the Roblox DevForum bug reports for your exact error first.
5. **Ask Claude to list Studios.** "List my open Roblox Studio windows." If it sees none, the connection is the problem, not your prompt. If you have several Studios open, tell it which one.
6. **Check the permissions** if Claude can look and build, but can't upload, read stats or make products. Click **MCP** in the bottom-right corner of Studio and open the **MCP Permissions** tab. Turn on only what this job needs. Claude can ask you for a permission, but only you can say yes.
7. **Publish the place once** if uploads, stats or products still fail. Those permissions are saved per published game, so a local file can't use them. You have to do the very first save of a new place yourself.
8. **Windows path with spaces:** if a setup script fails, try a folder path with no spaces.
9. **Reinstall the official plugin** in Claude Code (`/plugin`, search Roblox Studio) and run its setup again ([[Free Guide - Connect AI to Roblox Studio]]).

## "It's connected but won't make scripts"
- Ask Claude to use the `multi_edit` tool for scripts. It makes a new script if there isn't one at that path. The `execute_luau` tool is for running code, not for writing your game's scripts.
- Web requests and saved data need their own switch in **MCP Permissions**, and web requests also need the website on the allow list there. That's a Studio rule, not Claude refusing. Careful with saved data: Studio uses the real saves of your live game.
- Claude's edit is gone after the playtest? Then it changed the running game. Ask it to make the change in Edit mode.
- Check Studio's Output for red errors after each change.

## "It burns through my usage"
- Reading the Output every frame floods Claude with text. Remove spammy `print()` calls in loops, and ask for errors only.
- Screenshots are cheaper than videos. Use video only when motion matters.
- Script Sync or Rojo lets Claude read scripts as files instead of through many MCP calls ([[FAQ - Do I Need Rojo]]).
- More: [[Saving Usage and Tokens]].

## Where to look for fixes
- Roblox DevForum, Bug Reports and Announcements: search "Studio MCP".
- Official docs: https://create.roblox.com/docs/studio/mcp
- [[What's New in Roblox AI Tools]] for what changed recently.

## Related
- [[Connect Claude to Roblox Studio]]
- [[What's New in Roblox AI Tools]]
- [[FAQ - How Do I Let Claude See What It Built]]
- [[FAQ Start Here]]
