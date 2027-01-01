# Checks, bad values and proof

## What a good handler checks, in order
| # | Check | Ask yourself |
|---|---|---|
| 1 | Type | Is it really a number, text or object? |
| 2 | Range | Whole, not negative, not huge, a real number? Is text short enough? |
| 3 | Exists | Is this item id in the server's own list? |
| 4 | Owns it | Does **this** player own the pet, plot or item? |
| 5 | Right moment | Alive, data loaded, round running, not claimed already? |
| 6 | Distance | Is the character close enough, measured on the server? |
| 7 | How often | Is there a limit per player? |
| 8 | Act | Does the server look up the price and reward itself, with no waiting between the check and the change? |
| 9 | Filtered | Can other players read text that this player typed (pet names, signs, messages)? Then the server has to run it through `TextService:FilterStringAsync` first |

The first value a handler gets is the real player, filled in by Roblox. A cheater can choose everything after that.

## Values to send
Pick the ones that fit. A remote that takes an item name doesn't need a fraction.

| Send | In Luau | Finds |
|---|---|---|
| Nothing | `nil` | No type check |
| Wrong type | `true`, `{}`, `"abc"` for a number | No type check |
| Not a number | `0/0` | Range checks that only block bad numbers. Every comparison with it is false |
| Endless | `math.huge` | No upper limit |
| Negative | `-1` | Buying minus one item and getting money back |
| Fraction | `0.5` | Half an item, half the price |
| Too big | `1e9` | No upper limit |
| Long text | `string.rep("a", 10000)` | No length limit |
| Made-up id | `"does_not_exist"` | No check against the list |
| Fake object | `{ Name = "Sword", Price = 0 }` | A table accepted as if it were an item |
| Somebody else's thing | Another player's item or plot id | No owner check. Needs two players |
| Too far away | A good request from across the map | No distance check |
| Too soon | The same good request 20 times | No limit, or a reward given twice |
| Wrong moment | A good request right after joining, while dead, or when the round is over | No check for loaded data, alive, or round running |

**A faster way for a RemoteEvent with many values.** In the **Server** view, connect one more listener that prints what arrived, and the server value 0.3 seconds later. It's gone when the playtest stops. Then send all the values in one Client call, 0.5 seconds apart. If a call hangs, don't send it again: stop, start a new playtest and send fewer at once.

For a RemoteFunction, also check the answer: it should be "no", not a list of other players' data. If a call can hang, start it in `task.spawn`.

## Good proof
- The server value before and after, for example `Coins 100 -> 100`.
- How many rewards came from 20 quick requests, and how many the limit should allow.
- The exact console line, and whether it came from the server.

No filter on text that others can read is a FAIL from reading, with the script and line. With a filter it's NOT TESTED until somebody tried it on a real server. Nobody else can see the text yet? Write that it needs the filter before the game shows it.

Prompts, click detectors and touched parts can be triggered from far away or very fast too. If one gives something, give it a row.

## Purchase rows
| # | Row | FAIL when |
|---|---|---|
| 1 | Every product has a handler | A product is for sale and nothing handles its receipt |
| 2 | One owner for `ProcessReceipt` | More than one script sets it. The last one wins and the others stop working |
| 3 | The same receipt twice gives one reward | `PurchaseId` isn't saved, or isn't checked before giving |
| 4 | It says "granted" only after the save worked | It returns granted first, or no matter what |
| 5 | Nothing is given when the window closes | Rewards come from `PromptProductPurchaseFinished` or from a player's remote |

To run row 3, call the game's own handler twice in the **Server** view with the same made-up `PurchaseId`. That only works when the handler is in a module you can reach, and only with TEST DATA. If you can't reach it, judge the code: missing is FAIL, looks right is NOT TESTED.

## Facts behind these rows
Checked December 29, 2026.
- Studio can't use data stores until you turn on **Enable Studio Access to API Services** in File > Experience Settings. Then it uses the same data as the live game, so Roblox says to turn it on only in a separate test version. [Data stores](https://create.roblox.com/docs/cloud-services/data-stores.md)
- A newly published game is private: only you and people with edit access can open it. That makes it a good test copy. [Publish games](https://create.roblox.com/docs/production/publishing/publish-games-and-places.md)
- `0/0` counts as a number and gets past checks like `if amount > max`. `math.isfinite()` catches it, and endless numbers too. [Client-server boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary.md)
- If the game has no receipt handler, purchases are marked as done anyway, and that can't be taken back. A receipt that wasn't granted comes back when the player rejoins or buys again, not after a set time. [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService.md)
- `BindReceiptHandler` is the newer way. It can have one handler per product, it goes before `ProcessReceipt`, and it answers `Processed` instead of `PurchaseGranted`. Seeing both in one game isn't a bug by itself. Same page as above.
- A purchase is only handled when it's new, given, and saved. [Player data and purchasing](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing.md)
- Purchases in Studio are pretend, and they don't check that the product belongs to this game. Compare every product id with the Creator Hub. [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService.md)
- Text that players type has to be filtered before others see it. Roblox can take a game down until the filter is in. [Text filtering](https://create.roblox.com/docs/ui/text-filtering.md)
- The server waits at most 30 seconds for `BindToClose` before it shuts down. [DataModel](https://create.roblox.com/docs/reference/engine/classes/DataModel.md)

"20 requests" and "3 rejoins" are our own numbers, not Roblox rules.

If the vault is open, use these notes for the fixes: "Validating Remotes", "Rate Limiting", "Player Data Saving", "Developer Products and Receipts" and "Never Trust the Client". For movement cheats, load the Roblox skill `rbx-server-authority`.
