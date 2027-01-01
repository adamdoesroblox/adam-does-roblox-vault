---
tags: [roblox, faq, setup, ai-skill]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - How Do I Install a Skill

Where a skill folder goes, how to see that it loaded, and what to do when it doesn't.

## Short answer
A skill is a **folder** with a file called `SKILL.md` in it. Copy the whole folder into your Claude skills folder, then type `/` in Claude Code. If the name of the skill is in the list, it works.

Check every skill from the internet first, before you copy it: [[How to Check a Skill Before You Install It]].

## Claude Code: step by step
1. Open the skill and look for `SKILL.md`. The folder that has this file directly inside is the one you copy.
2. Open your skills folder. If there's no `skills` folder yet, make one.
   - **Windows:** paste `%USERPROFILE%\.claude` into the address bar of File Explorer.
   - **Mac:** in Finder, **Go > Go to Folder**, then type `~/.claude`.
3. Copy the skill folder into `skills`. It has to look like this:

```text
.claude
  skills
    my-skill
      SKILL.md
```

4. In Claude Code, type `/`. You should see `/my-skill`. In the terminal, `/skills` shows the whole list.
5. Not there? Close Claude Code and open it again.

Want the skill in one project only? Put it in the `.claude/skills` folder **inside that project** instead.

## How do I use it?
- Type `/my-skill` and what you want, for example `/my-skill check my shop`.
- Or just ask. Claude reads the short description of every skill and picks one that fits.
- Not sure if it used it? Ask: "Which skill did you use for this?"

## It doesn't show up

| Problem | Fix |
|---|---|
| Folder in a folder: `skills/my-skill/my-skill/SKILL.md` | Move the inner folder up. Unzipping often does this |
| Only the file was copied: `skills/SKILL.md` | Put it in its own folder |
| The file is called `SKILL.md.txt` or `skill (1).md` | Rename it to `SKILL.md`. In Windows, turn on **View > Show > File name extensions** |
| Something comes before the first `---` in the file | The first line has to be `---` |
| It's there, but Claude never picks it | Type `/my-skill` yourself. The description is probably too vague |

## Other tools

| Tool | How |
|---|---|
| **Codex** | Same folder, but in `.agents/skills` in your project, or `.agents/skills` in your user folder |
| **Roblox Assistant** | **Assistant > ... > Assistant Settings > Skills > Add**. Paste the name, description and text. Extra files in the folder don't come along. You see **Loaded skill** when it's used |
| **Normal Claude chat** | Zip the folder, then **Plugins > Add > Upload plugin** |

## How many should I have?
A few that you really use. Two skills for the same job fight each other, and every description takes a bit of Claude's memory. Remove one by deleting its folder.

A skill is a set of instructions, not magic. It can still get things wrong, so test what it built.

Checked December 29, 2026: [Claude Code skills](https://code.claude.com/docs/en/skills), [Assistant skills](https://create.roblox.com/docs/assistant/skills).

## Related
- [[Skills Start Here]]
- [[Which AI Skill Pack Should I Install]]
- [[How to Check a Skill Before You Install It]]
- [[FAQ - How Do I Set Up the Vault with Claude]]
- [[FAQ Start Here]]
