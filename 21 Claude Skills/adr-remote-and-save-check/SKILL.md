---
name: adr-remote-and-save-check
description: Test the remotes, saving and purchases in your own Roblox game by sending bad values and rejoining, then list what to fix first, with proof. Use when someone has just added a RemoteEvent, trading or saving, is worried about cheaters or lost progress, or asks "is my game safe", "can people cheat", "does my saving work" or "why is my data gone".
license: CC BY-NC 4.0, free to use on any game
metadata:
  author: Adam Does Roblox (adamroblox.com)
---
# Remote and Save Check

Act like a cheater, and like a player with bad luck.

## Rules that always apply
1. **Only the owner's own game, only in Studio.** If it's somebody else's place, or they want this done on a live server, stop and say no.
2. **Find out where it saves before you press Play.** With API access on, Studio reads and writes the same saved data as the live game. One test can overwrite real players.
3. **Reading isn't testing.** PASS needs a server value from before and after. A missing check that would let a cheater gain or break something is a FAIL when you can point to the script and line. Code that only looks right is NOT TESTED.
4. **Report first, fix after a yes.**
5. **Leave nothing behind.** Send test calls with `execute_luau` inside the running playtest. Never save a test script or a test remote in the place.
6. **Never publish, and never click a purchase window.** The owner does that.

## Quick or full
| | Quick (default) | Full |
|---|---|---|
| When | One new feature, or one save problem | Before publishing, "is my game safe", "can people cheat" |
| Covers | Only that feature's remotes, and one save test | Every remote, all save rows, all purchase rows |

Say which one you picked.

## Step 1: Make it safe to test
1. List the open Studio windows and pick the right place. Ask if it isn't clear.
2. Run `scripts/list-remotes.luau` in **Edit**.
3. Read the saving lines. PlaceId 0 and SAVING 0 is NO SAVES, don't ask. Otherwise ask the owner two things: is this the game real players use, and is API access on (File > Experience Settings > Security)? Write one of these at the top of the report:

| Data | Meaning | What you may do |
|---|---|---|
| **TEST DATA** | A separate test game, or every store has a name only Studio uses | Everything |
| **NO SAVES** | Not published, API access is off, or the game doesn't save | Remotes only. Save rows are NOT TESTED, or "not in this game" when no script saves. If the game won't start without saves, it needs a test game |
| **LIVE DATA** | The same game and store that real players use | Don't press Play. Read the code only |

For LIVE DATA, ask the owner to publish a private copy and test there, or to turn API access off for now. Wait for them.

4. If a script sends messages to another site, ask before you play.

**Done when:** the place, the data word and the number of remotes are in the report.

## Step 2: Match every remote to its handler
Copy `templates/safety-report.md`. For each remote write: what the player asks for, which server script answers, and what it can change.
- No handler: write "none found". Nobody sends it: ask if it's still used.
- Made by code while the game runs: look again in the **Server** view during a playtest. Skip Roblox's own (`DefaultChatSystemChatEvents`, `RobloxReplicatedStorage`).
- One remote that carries many kinds of messages: each message gets its own row.

**Done when:** remotes in the table equals remotes found.

## Step 3: Send bad values
Open `references/bad-values.md` for the checks, the values, the proof and a faster way to send many. For each remote:
1. Read the handler and mark the missing checks. A price, reward, amount or "I won" sent by the player is the worst sign.
2. Send one **good** request first, like a player would. If that does nothing, write it under "Broken for honest players", and set what's missing in the **Server** view, for this playtest only.
3. For each bad value that fits: read the server value, send it from the **Client** view, read the server value again, then the console.
4. Send 20 good requests as fast as you can, and count the rewards.

| What happened | Verdict |
|---|---|
| Nothing changed, no error | PASS |
| Something was given, taken or changed that shouldn't be, or 20 quick requests paid more than the limit allows | FAIL, serious |
| It only hurts the player who sent it, or something odd was stored that gives nothing and nobody else sees | FAIL, medium |
| Nothing changed, but the handler errored | FAIL, small |
| No limit, but all 20 were paid for correctly | PASS, with a note |
| Needs a second player | NOT TESTED. The owner can use Server & Clients |

**Done when:** every remote has a verdict with proof, or NOT TESTED with a reason.

## Step 4: Test saving (only with TEST DATA)
Quick does row 1. Full does all three.

1. Earn something, note the server value, stop, play again and compare, 3 times.
2. Leaving while the server keeps running: the owner starts Server & Clients and closes one client window, then you check the server's output. Not possible? NOT TESTED.
3. Read what happens when loading **fails**. If the player gets empty data and that can be saved later, it's a FAIL.

**Done when:** each row you ran has a verdict. In row 1 the value came back 3 out of 3 times, or it's a FAIL.

## Step 5: Check purchases (full only)
Use the purchase rows in `references/bad-values.md`, and rule 3 for what you can only read. For a test purchase, open the window and let the owner click.

**Done when:** every product in the game has a handler written next to it, or a FAIL.

## Step 6: Report, then fix after a yes
1. Sort by harm: lost saves and paid items not given, then free money or items, then harm to other players, then errors and lag.
2. Save it as `reports/adr-remote-and-save-check-<date>.md` in the project folder. Say the worst one first, in one plain sentence. Ask: "Should I fix these, starting at the top?"
3. After a yes, make sure there's a way back (a saved copy, or Window > Version History). Read `get_best_practices` for the topic. If the fair price or reward isn't clear, ask. Then fix, and for each fix run its bad values again **and** the good request.
4. Run the list script again. The number of remotes should match step 1, minus any you removed after a yes.
5. Worked on a copy? List the changed scripts for the owner.

**Done when:** every fixed row was tested again, and Studio is in Edit mode.

**No Studio connection?** Ask the owner to paste the scripts for remotes, saving and purchases. You can still find FAILs by reading. Everything else is NOT TESTED.

## Excuses to catch yourself on
| If you think | Do this instead |
|---|---|
| "The button is hidden, nobody can send that" | Cheaters don't need the button. Test it |
| "I found nothing, so it's safe" | Say what you tested. Never say "safe" or "can't be hacked" |
