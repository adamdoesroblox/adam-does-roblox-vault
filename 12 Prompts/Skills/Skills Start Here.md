---
cssclasses: [vault-hub]
tags: [roblox, deep-dive, prompts, index, start, ai, agents, ai-skill, type/hub, area/ai, level/beginner]
source: "LihFolk Vault V2 (CC BY 4.0), adapted"
---
# Skills Start Here

> [!note] The skill files are not in this vault
> The notes in this folder explain ten skills, but the `SKILL.md` files themselves are not included. You can make a skill from a note with one message to Claude (see "How to use these notes"), or use the ready ones in [[Claude Skills Start Here]].

This section describes ten **agent skills**: instruction files that an AI coding agent loads when a task matches, so it builds and reviews Roblox code the way these notes say to, instead of from half-remembered tutorials. Each one is distilled from the vault's own notes and tells the agent which notes to read, so the vault stays the source of truth and the skill stays short.

## What an agent skill is

A skill is a folder containing a file named `SKILL.md`. The file starts with a small header:

```
---
name: roblox-secure-remotes
description: What the skill does and when to use it, with trigger phrases.
---
```

followed by plain instructions: numbered steps, hard rules, checks before finishing, and a list of vault notes to read. An agent that supports skills reads only the `name` and `description` of every installed skill up front. When your request matches a description ("review my remotes", "players lost their data", "make a shop menu"), it loads the full file and follows it. Skills cost almost nothing until they are needed, which is why ten narrow skills beat one giant instruction file.

Each note in this folder is named `Skill - <Title>` and explains one skill for people. The original skill files belong to the source project, linked in [[Credits and Licenses]]. They point to note paths in that project's own vault, so they do not fit this vault without changes.

## How to use these notes

**Make a skill from a note (Claude Code).** Open Claude Code in your game's project folder, fill in the path to your vault, and send this. The example uses the remotes note. For another one, change the note name and the folder name (both are in the table below).

```text
Read the note "Skill - Roblox Secure Remotes" in
<path to your vault>/12 Prompts/Skills, and the notes it links to.

Write a skill from it and save it in this project as
.claude/skills/roblox-secure-remotes/SKILL.md
- Header: name (the same as the folder) and description (what it does,
  and the words I would use to ask for it).
- Then numbered steps, hard rules, and checks before finishing.
- End with "Read these vault notes": the notes to read, with their
  real paths in my vault.
- Use only what the notes say. Mark anything you add yourself.
Show me the whole file before you save it.
```

Type `/` in Claude Code and the new skill is in the list. If it isn't, type `/reload-skills`. A skill in `.claude/skills/` works in that project. To use it in every project, copy the whole skill folder to `~/.claude/skills/` (on Windows that is `%USERPROFILE%\.claude\skills\`).

**Other agents and editors.** Many AI coding tools have a rules, instructions or skills folder. Put your `SKILL.md` there (renamed if the tool expects a different file name). Or skip the file and paste the "What it does" part of the note into the tool's project instructions. The steps are plain English.

Make only the skills you use. [[Skill - Roblox Vault Research]] is a good first one, because the others rely on its search habits.

## How each skill uses the vault

1. Give the agent the vault path when you ask (for example `the vault is at <path>, review my remotes`), or put it in your project's agent instructions file once.
2. The skill's last section, "Read these vault notes", lists notes by their path inside the vault, such as `05 Security/Deep Dives/Anti-Exploit/Threat Modeling a Roblox Game.md`. The agent reads those before acting. The notes in this folder name them under "Notes behind it".
3. The agent answers with the vault's labels intact: Roblox docs, measured in the reference project, rule of thumb, or unverified. Facts marked "as of October 2026" (prices, policies, limits) should be rechecked against official docs before shipping.
4. When a fact is disputed, the skill gives both sides and points at the official docs instead of picking a side silently.

The skills never edit vault notes. They read the vault and act on your game.

## The skills

The last column names the ready skill in `21 Claude Skills` that does a similar job. It is our own skill, not the same one.

| Folder name | Use it for | Note | Similar ready skill |
|---|---|---|---|
| `roblox-vault-research` | Answering any Roblox question from the vault with citations | [[Skill - Roblox Vault Research]] | - |
| `roblox-secure-remotes` | Writing and reviewing RemoteEvents, UnreliableRemoteEvents and RemoteFunctions | [[Skill - Roblox Secure Remotes]] | `adr-remote-and-save-check` (free) |
| `roblox-anti-exploit-review` | Defensive audit: threat model, detection, fair enforcement | [[Skill - Roblox Anti-Exploit Review]] | `adr-remote-and-save-check` (free) |
| `roblox-datastore-safety` | Session locking, retries, BindToClose, migrations, receipts | [[Skill - Roblox DataStore Safety]] | `adr-remote-and-save-check` (free) |
| `roblox-monetization-compliance` | Products, passes, ProcessReceipt, prices, odds disclosure, PolicyService | [[Skill - Roblox Monetization Compliance]] | `adr-money-setup` (VIP) |
| `roblox-performance-audit` | MicroProfiler, memory leaks, bandwidth, instance counts, mobile | [[Skill - Roblox Performance Audit]] | - |
| `roblox-debugging` | Reproduce, isolate, bisect; errors, desync, races, live servers | [[Skill - Roblox Debugging]] | `adr-playtest-report` (free) finds the bugs |
| `roblox-ui-builder` | Responsive UI, safe areas, motion, LihFolk UI, accessibility | [[Skill - Roblox UI Builder]] | `adr-stud-ui-kit` (VIP) |
| `roblox-asset-import` | Models, rigs, kits, scale, triangle budgets, collision, PBR textures | [[Skill - Roblox Asset Import]] | `adr-asset-safety` (VIP) checks source, scripts and size |
| `roblox-system-builder` | Building a full feature the way the Worked Builds do | [[Skill - Roblox System Builder]] | - |

## Which skill for which job

- **Starting a feature:** `roblox-system-builder`, which calls the remotes, data, monetization and UI skills as it goes, if you made those too.
- **Before a release:** `roblox-anti-exploit-review`, `roblox-monetization-compliance` and `roblox-performance-audit`, then the [[QA Checklists Before Release]].
- **Something is broken:** `roblox-debugging`; for lag or memory growth, `roblox-performance-audit`.
- **Bringing in art:** `roblox-asset-import`.

## Using skills safely

Skills make an agent more consistent, not infallible. Keep the habits from [[Safety Rules for AI Agents in Studio]]: work in Edit mode, snapshot before bulk changes, never let an agent touch live data stores from Studio, and review what it changed. Ask the agent to end each task with the notes it used and what it could not verify. For the wider picture, see [[AI in Roblox Development Overview]], [[AI Code Assistants for Luau]], [[Prompting and Verifying AI Output]], [[Agent Review Loops and Guardrails in Practice]] and [[Working with AI Assistants in Studio]].

The exact sizes, colours, components and motion of the LihFolk UI design system are in [[UI Spec]]. A `roblox-ui-builder` skill uses those values and adds the vault's layout, motion and accessibility rules on top.

## Using skills from other sources

Skills from elsewhere can sit beside these. Before installing one, do the check in [[How to Check a Skill Before You Install It]]: read its instructions in full, check what it is allowed to run, and test it on a copy of your place or vault. Keep the vault's rules in charge: a skill that changes how an agent writes or talks does not change Edit-mode safety, server authority or DataStore discipline. Measure any token-saving claim on your own work ([[Token Cost Benchmarks]]).

## Writing your own

Copy the shape of a ready skill in `21 Claude Skills`: a `description` that names the task and the phrases people actually type, numbered steps in the imperative, hard rules, a "checks before finishing" list, and the vault notes to read. Keep the file between roughly 600 and 1,500 words; push depth into notes and point at them. Label every number with its source, exactly as the notes do.

*Edited for this vault by Adam Does Roblox on December 29, 2026: the skill files are not included, so the install steps now show how to make a skill from a note, and the dead links are gone.*
