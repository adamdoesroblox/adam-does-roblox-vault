---
tags: [roblox, engine-reference, monetization]
author: "Adam Does Roblox (adamroblox.com)"
license: "CC BY-NC 4.0: credit Adam Does Roblox, don't sell it (LICENSE.md)"
---

# MarketplaceService

Reference card for selling game passes and developer products. Prompts can start on **client or server**; granting rewards happens on the **server only**.

## What it's for
- **Game passes:** bought once and kept (VIP, 2x coins, a special tool). Since December 2, 2026 you can also turn on a **free trial** for a pass, which lasts one game session.
- **Developer products:** bought again and again (coin packs, revives, skips).
- Showing the purchase pop-up, checking ownership, and getting told when a product was paid for.

## Key API

| Name | What it does |
|---|---|
| `PromptGamePassPurchase(player, gamePassId)` | Shows the buy pop-up for a game pass. |
| `PromptProductPurchase(player, productId)` | Shows the buy pop-up for a developer product. |
| `UserOwnsGamePassAsync(userId, gamePassId)` | `true` if they own the pass **or are in a free trial of it**. Yields, can error. |
| `GetPassOwnershipAsync(player, gamePassId)` | Table that tells a buyer from a trial: `Owned` (they bought it), `Active` (they have access now), plus `StartTime` and `EndTime` during a trial. On the client it only works for the local player. Yields, can error. |
| `PromptGamePassPurchaseFinished` (event) | `(player, gamePassId, wasPurchased)`. Use it to give a pass perk right away in the same session. It also fires with `true` when a **free trial** starts. |
| `PromptVIPServerPurchase(player)` | Shows the pop-up to buy a private server (new December 3, 2026). Private servers must be turned on for the game. |
| `ProcessReceipt` (callback) | Roblox calls this on the server when a developer product is paid for. You grant the item and return a decision. |
| `GetProductInfoAsync(id, Enum.InfoType.Product)` | Name, price, icon of a product or pass (use `Enum.InfoType.GamePass` for passes). |
| `PromptProductPurchaseFinished` (event) | Only tells you the pop-up closed. **Never** grant items from this. |

`ProcessReceipt` must return one of:
- `Enum.ProductPurchaseDecision.PurchaseGranted`: you gave the item and saved it. Roblox stops asking.
- `Enum.ProductPurchaseDecision.NotProcessedYet`: something went wrong. Roblox will call again later (for example when the player joins again).

## Example: developer product receipt
`Script` in `ServerScriptService`. Uses the `DataService` module from [[Player Data Saving]]: `DataService.Get(player)` returns the loaded table and `DataService.Save(player)` returns `true` when the save worked. Only one script in the whole game may set `ProcessReceipt`; in a full game, use the `ReceiptService` from [[Developer Products and Receipts]] instead of this standalone version.

```lua
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

local DataService = require(ServerScriptService:WaitForChild("Services"):WaitForChild("DataService"))

local COINS_100_PRODUCT_ID = 0 -- put your developer product id here

local grants: { [number]: (data: any) -> () } = {
	[COINS_100_PRODUCT_ID] = function(data)
		data.Currency.Coins += 100
	end,
}

MarketplaceService.ProcessReceipt = function(receiptInfo)
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
	local data = player and DataService.Get(player)
	if not data then
		-- Player left or data not loaded yet. Roblox will try again later.
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local grant = grants[receiptInfo.ProductId]
	if not grant then
		warn("No grant function for product " .. receiptInfo.ProductId)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- PurchaseId is unique per purchase. Saving it stops double grants.
	if data.Receipts[receiptInfo.PurchaseId] then
		-- Already given. Only say "granted" when it is really saved.
		local saved = DataService.Save(player)
		return if saved then Enum.ProductPurchaseDecision.PurchaseGranted else Enum.ProductPurchaseDecision.NotProcessedYet
	end

	grant(data)
	data.Receipts[receiptInfo.PurchaseId] = os.time()
	DataService.Sync(player, "Currency") -- shows the new coins on their screen

	if not DataService.Save(player) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
```

Checking a game pass on join and on every spawn (server). Checking again matters because a free trial can end, and no event tells you when it does:

```lua
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local VIP_PASS_ID = 0 -- your game pass id

local function updateVip(player: Player)
	local before = player:GetAttribute("IsVIP")
	local ok, owns = pcall(function()
		return MarketplaceService:UserOwnsGamePassAsync(player.UserId, VIP_PASS_ID)
	end)
	if not ok then return end -- no answer is not a "no", so an owner keeps the perk
	-- Did they buy it while we waited? Then this "no" is out of date, so skip it
	if owns or player:GetAttribute("IsVIP") == before then
		player:SetAttribute("IsVIP", owns)
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		updateVip(player)
	end)
	updateVip(player)
end)

MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, wasPurchased)
	-- true for a purchase AND for the start of a free trial: temporary perks only
	if wasPurchased and passId == VIP_PASS_ID then
		player:SetAttribute("IsVIP", true)
	end
end)
```

Giving something they keep (coins, a saved item)? Ask if they really bought the pass first:

```lua
-- Server, same script as above. True only for a real purchase, never for a free trial.
local function reallyBoughtPass(player: Player, passId: number): boolean
	local ok, ownership = pcall(function()
		return MarketplaceService:GetPassOwnershipAsync(player, passId)
	end)
	return ok and ownership ~= nil and ownership.Owned == true
end
```

## Gotchas
- **Only one `ProcessReceipt` can exist.** Assigning it again in another script replaces the first one. Keep a single receipt script that routes every product ID.
- **Always return a decision.** If your function errors or returns nothing, the item isn't marked as granted and Roblox retries. Returning `PurchaseGranted` before you actually saved the item means the player can lose what they paid for.
- **Grant once per `PurchaseId`.** Receipts can be delivered more than once. Store the `PurchaseId` with the player's data and check it first. Trim old IDs if the list grows large.
- **Player may not be in the server.** Return `NotProcessedYet` and let Roblox retry.
- **Never trust the client** to say "I bought it". The client may call `PromptProductPurchase`, but only `ProcessReceipt` (server) proves payment.
- **Game passes have no receipt.** Check `UserOwnsGamePassAsync` (with `pcall`) on join, on spawn and whenever the perk is used, and also listen to `PromptGamePassPurchaseFinished` for buys during the session. Roblox caches the answer, so asking again is cheap. Don't store "owns the pass" in save data or once for the whole session: after a free trial or a refund it would stay `true`.
- **Free trials are off by default** for new passes. Turn them on in the Creator Hub: your game, then **Monetization > Shop > Free Trials**. Before you do, make sure no pass gives something permanent when a trial starts. In a live game a trial lasts one game session. In Studio it ends after a while (Roblox's docs say one hour, the announcement says at least 10 minutes), so you can test the end of it too. Source: https://create.roblox.com/docs/production/monetization/passes
- **Studio purchases are test purchases.** No Robux is spent. Test the full flow there.
- **`ProductId` in `GetProductInfoAsync` changes on January 21, 2027.** For passes and assets it will return `0`. If your code reads `info.ProductId`, use the ID you passed in instead. Developer products and `receiptInfo.ProductId` are not affected. Source: https://devforum.roblox.com/t/5027794
- **Newer API:** `MarketplaceService:BindReceiptHandler(Enum.ReceiptType.DeveloperProduct, handler, filter?)` also exists. Its handlers return `Enum.ReceiptDecision` instead. Pick one approach; read the Creator Docs before mixing it with `ProcessReceipt`.
- **Deprecated:** `GetProductInfo` (use `GetProductInfoAsync`), `PlayerOwnsAsset` (use `PlayerOwnsAssetAsync`).

## Related
- [[Developer Products and Receipts]]
- [[Game Passes]]
- [[Safe Purchases]]
- [[Passes vs Products]]
- [[Shop System]]
