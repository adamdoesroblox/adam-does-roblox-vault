# Templates

## In CLAUDE.md
One line per rule. Newest at the bottom of its group. If the file already has headings that fit, use those.

```markdown
## House rules
### Code
- [2026-12-29] When a number can be tuned, put it in the Config module. Why: balancing took an hour of searching. Example: `Config.SwordDamage`, not `25` in a script.

### Look
- [<date>] When <situation>, <what to do>. Why: <short reason>. Example: <one good example>.

### How we work
- [<date>] When <situation>, <what to do>. Why: <short reason>. Example: <one good example>.
```

## In seen-once.md
Keep this file next to `CLAUDE.md`. Don't link it with an `@` in there, or it gets loaded in every chat.

```markdown
# Seen once
- [<date>] "<the owner's words>" -> <the rule it would become>
```

When it happens again, move the line to the house rules and delete it here. Delete anything older than 60 days that never came back.

## Clean-up list
| Line | Rule in short | Word | Why |
|---|---|---|---|
| <number> | <rule> | KEEP / MERGE / MOVE / DELETE | <reason> |

**Lines:** <before> -> <after>. **Backup:** <file name>
