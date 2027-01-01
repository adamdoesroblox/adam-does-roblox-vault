---
name: adr-playtest-report
description: Playtest a Roblox game through the Studio MCP and report what works, what broke and what was not tested, with proof for every line. Use after building or changing a feature, or when someone says "test my game", "does this work", "make sure it works", "check for bugs" or "is it done".
license: CC BY-NC 4.0, free to use on any game
metadata:
  author: Adam Does Roblox (adamroblox.com)
---
# Playtest Report

Run the game for real, then report what you saw. Code that was only read is not tested.

## Rules that always apply
1. **No proof, no PASS.** Every row gets one verdict: PASS, FAIL or NOT TESTED. A row without a console line, a value you read, or a screenshot is NOT TESTED.
2. **Read the server for anything that matters.** Coins, items, damage and saves can look right on the player's screen and be wrong on the server.
3. **Test like a player.** Walk, click and press keys with the input tools. Calling a function yourself only proves the function runs, not that a player can reach it.
4. **Report first, fix second.** Fix only what the owner asked you to fix. Everything else goes in the report.
5. **Say what you changed to get further.** When one bug blocks the next test, you may work around it inside the playtest (hide a cover, set 20 coins on the server). The blocked row stays FAIL. Test the rest in a new row with a `*` at its number, and write down what you did. That row can be a PASS. Later rows that were only blocked by the same bug get one line, with the `*`.
6. **Never publish, spend Robux or touch live player data.** If a test needs one of those, mark it NOT TESTED and say why.

## Quick or full
| | Quick (default) | Full |
|---|---|---|
| When | One change, one button, one bug | New system, a whole small game, "test my game" without a named change, "is it ready?" |
| Rows | 4-6 | 8-12 |
| Fix rounds, only when you were asked to fix | 1 | Up to 3, then report whatever is still broken |

Ask which one only if you can't tell. Say which one you picked.

## Step 1: Know what you are testing
1. List the open Studio windows and pick the right place. If more than one is open and it isn't clear which, ask.
2. Write down the place name and what changed. If the owner didn't say, read the scripts (in a small game all of them) and ask in one question what should happen when you play it.
3. If a script uses `GetDataStore` and PlaceId isn't 0, ask if API access is on (File > Experience Settings > Security). If it is, a playtest can change the live saves. Use a separate test game, or ask the owner to turn it off first.
4. Read the scripts behind it, so you know which values to watch. A likely bug you only saw in the code goes under "Not tested", with the script line and how to test it. One exception: a remote that takes a price or an amount from the player goes in the fix list. `adr-remote-and-save-check` tests it properly.
5. If you'll be fixing things too, make sure there's a way back: a saved copy, or a version in Window > Version History.

**Done when:** the place name and the thing being tested are written at the top of the report.

## Step 2: Write the rows before pressing play
Copy `templates/test-report.md`. Each row says what you do and what should happen, in numbers when you can ("coins go from 0 to 10", not "coins work").

Always include these four:
- **Join:** the player spawns, the screen is usable, no red errors.
- **Main loop:** the thing players repeat, done twice.
- **Wrong action:** too early, too poor, too far away, or the same button five times fast. It only counts if the action really arrived. To see that for a RemoteEvent, connect one more listener to it in the **Server** view. It's gone when you stop. When the right action is a FAIL, "nothing happened" proves nothing: NOT TESTED until you get past that bug.
- **Reset:** the player resets, and the feature still works after respawning. Real way: press Escape, R, Return with the keyboard tool.

Something you notice outside your rows goes under "Small things". For ideas that fit the game type, open `references/what-to-test-by-genre.md`.

**Done when:** every row has an expected result written before the test starts.

## Step 3: Play it
1. Start the playtest and wait until the character exists.
2. Do each row with movement, mouse and keyboard tools. In our tests the walk tool stopped short and walked around things. So read the position. For a door or a wall, stand in front, point `workspace.CurrentCamera` at it in the Client view, hold W for 2 seconds, and check that you came out on the other side. Wait 2 seconds before you read a value on the server.
3. After each row, collect one piece of proof:

| Checking | Good proof |
|---|---|
| Coins, items, levels, damage | The value read in the **Server** view, before and after |
| Something on screen | A screenshot |
| A button | A real mouse click made something happen. If not, `PlayerGui:GetGuiObjectsAtPosition(x, y)` lists what's there, top one first: another button on top takes the click, even an invisible one. After you hide something, check again in a new call |
| A door, pad or part | Its position or state before and after |
| Errors | The exact console line, and whether it came from the client or the server |

4. Count errors **and warnings**, client and server separately: `LogService:GetLogHistory()` in each view tells them apart, the console tool mixes them with old lines. Leave out lines from Studio plugins and say so. A warning like "Infinite yield possible" usually means something never loaded.
5. Stop the playtest.

**Done when:** every row has a verdict with proof, or says NOT TESTED with a reason, and Studio is back in Edit mode.

## Step 4: Fix, only if you were asked to
1. Look up the API in Studio's own Roblox skills (`list_roblox_skills`) before you change code.
2. Fix the first broken row with the smallest change.
3. Run that row again, **and** the main loop row.
4. Stop after 3 rounds. If it's still broken, say what you tried.

**Done when:** every fixed row was run again after the last change.

## Step 5: Report
Fill in the template. The first line answers the owner's question (ready or not, works or not) and names the worst problem in words a beginner understands. Save it as `reports/adr-playtest-report-<date>.md` in the project folder.

These always need a person or a real device, so never mark them PASS from Studio alone: how it feels, real phones, several real players at once, real purchases, and saves on the live game.

## Excuses to catch yourself on
| If you think | Do this instead |
|---|---|
| "It's a small change, I can skip the reset test" | Run it. Respawning often breaks scripts |
| "The tool failed, but it would probably pass" | NOT TESTED, and name the tool |
