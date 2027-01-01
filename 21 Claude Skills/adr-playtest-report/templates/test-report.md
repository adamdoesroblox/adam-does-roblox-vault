**<Ready / not ready, or works / doesn't work>.** <The worst problem in one plain sentence, or "no problem found in these rows">

# Test report: <place name>

- **Tested:** <what changed or what was asked>
- **Date:** <date and time>
- **Type:** quick / full
- **Result:** <x> PASS (<n> with a workaround, marked `*`), <y> FAIL, <z> NOT TESTED

## What to fix, worst first
1. **<problem>** <why it happens, and the smallest fix>

| # | What I did | What should happen | What happened | Proof | Verdict |
|---|---|---|---|---|---|
| 1 | Joined | Character spawns, no red errors | | | |
| 2 | Main loop, twice | | | | |
| 3 | Wrong action | Nothing is given, no error | | | |
| 4 | Reset, then main loop again | Still works | | | |
| 5* | <example: row 2 again, with the cover hidden> | | | | |

\* Changed only during the test, to get past a bug: <what>. No workaround? Remove this line and row 5.

## Console
| | Errors | Warnings |
|---|---|---|
| Client | | |
| Server | | |

New lines worth reading:
-

## Small things
- <seen in passing, not part of a row>

## Fixed and tested again
- <row number, what was changed, new proof>, or "nothing was changed"

## Not tested
- [ ] <what, why, and who can do it: Claude next time, or a real person. For example: 5 minutes on a real phone, you>
