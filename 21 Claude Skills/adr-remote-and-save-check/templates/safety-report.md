# Safety report: <place name>

- **Date:** <date>
- **Type:** quick / full
- **Data:** TEST DATA / NO SAVES / LIVE DATA, because <what you saw>
- **Remotes:** <x> found, <y> in the table
- **Result:** <x> PASS, <y> FAIL, <z> NOT TESTED

**Worst problem:** <one plain sentence, or "none found in these rows">

## Remotes
| # | Remote | What the player asks for | Server script | Bad value that did the most | Server value before and after | Verdict |
|---|---|---|---|---|---|---|
| 1 | | | | | | |

## Broken for honest players
- <a normal request that does nothing, and what you set by hand to keep testing>, or "none"

## Saving
No script saves anything? Replace the table with "Not in this game: progress is gone when you leave", and don't count it.

| Row | Proof | Verdict |
|---|---|---|
| Stop and play again, 3 times | <before and after, each time> | |
| Leave while the server keeps running | | |
| Loading fails, nothing gets wiped | <script and line> | |

## Purchases (full only)
Nothing for sale? Replace the table with "Not in this game", and don't count it.

| Row | Proof | Verdict |
|---|---|---|
| Every product has a handler | | |
| Only one script sets `ProcessReceipt` | | |
| The same receipt twice gives one reward | | |
| "Granted" only after the save | | |
| Nothing is given when the window closes | | |

## Fix in this order
1. <problem, who gets hurt, script and line, smallest fix>

## Fixed and tested again
- <row, what changed, new proof>, or "nothing was changed"

## Not tested
- <what, and why>

## Needs a real person
- [ ] Join, earn, leave and rejoin on a real server of the test game
- [ ] Check every product id in the Creator Hub
