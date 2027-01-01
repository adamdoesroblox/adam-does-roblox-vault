---
tags: [roblox, faq, testing, troubleshooting]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---
# FAQ - Claude Says It Is Done but It Is Not

Why "done" often isn't done, how to find the reason in a few minutes, and what to say so it happens less.

## Short answer
Claude usually means "I wrote the code", not "I saw it work". Don't ask "are you sure?". Ask it to **play the feature and show you proof**. If it still does nothing, check the list below. It's often the wrong window or an old playtest, not bad code.

## Ask for proof

```text
Don't change anything. Prove that [the shop] works.
1. Tell me the name and place ID of the place you're working in.
2. Start a new playtest and do it like a player: walk there, click, buy.
3. Show me the value before and after (for example Coins 100 -> 50), read on
   the server.
4. Show me every red line from Output and one screenshot.
5. Give each step PASS, FAIL or NOT TESTED. If you didn't see it happen, it's
   NOT TESTED.
```

| This is proof | This isn't |
|---|---|
| "Coins were 100, now 50, on the server" | "The code looks correct" |
| A line in Output that only prints when it works | "No errors" (a script that never runs has no errors either) |
| A screenshot of the open shop | "I've fixed the issue" |
| You did it yourself in a playtest | A test where Claude set the value with code |

## Nothing changed at all? Check these first

| Check | How | Fix |
|---|---|---|
| Wrong Studio window | "List my open Studios with name and place ID" | Close the others, or name the right one |
| Old playtest | Were you still playing when it changed the script? | **Stop**, then press **Play** again. Running scripts keep the old code |
| Changed inside the playtest | The change was there, and gone after **Stop** | Ask for it again while the game is stopped |
| Script in the wrong place | "Where did you put each script, and what type is it?" | Compare with [[Where Scripts Go]] |
| Only a file on your computer changed | You use Script Sync or Rojo, and the script in Studio looks old | Connect the sync again |
| You look at the live game | It works in Studio, but not on Roblox | Save, **publish**, and restart the servers |

## It keeps "fixing" the same bug
After **two** failed tries, stop it. A third try is usually a guess on top of a guess.

```text
Stop fixing. Tell me:
- what you expected and what really happened
- the first place where the value is wrong, server or client
- two possible reasons, and one small test for each
Run the tests, show me the results, and only then change code.
```

If that fails too, go back to the version from before the first try ([[FAQ - How Do I Undo What Claude Did]]). Then ask for the feature in smaller pieces. If the chat is very long and Claude mixes things up, have it write a handoff note and continue in a new chat: [[Handoff Between Sessions]].

## Put this in your CLAUDE.md

```text
"Done" means: you tested it in a fresh playtest and showed me the result.
Never say done, fixed or working for something you didn't test. Say
NOT TESTED and tell me how I can test it.
After two failed fixes, stop and explain instead of trying again.
```

These lines help a lot, but they aren't a guarantee. Play every feature once yourself. Claude can't feel lag on your phone, and it can't tell you if it's fun.

## Related
- [[The Test Loop]]
- [[The Fix-It Loop]]
- [[Prompt - Test My Game]]
- [[Make Claude Prove It Works]]
- [[FAQ Start Here]]
