-- Lists every remote, and the script lines that matter for a safety check.
-- Read only: it changes nothing. Run it with execute_luau, datamodel_type "Edit".
-- Good to know: a networking library can hide many messages behind one remote.

local ScriptEditorService = game:GetService("ScriptEditorService")

local MAX_REMOTES = 400
local MAX_LINES = 60 -- per group of script lines, so the answer stays readable

local PLACES = {
	"Workspace", "ReplicatedStorage", "ReplicatedFirst", "ServerScriptService", "ServerStorage",
	"StarterGui", "StarterPack", "StarterPlayer", "Lighting", "SoundService", "Teams",
}

-- Each group is a title and the text patterns to look for in the scripts.
local GROUPS = {
	{ title = "SERVER HANDLERS", find = { "OnServerEvent", "OnServerInvoke" } },
	{ title = "WHO SENDS TO THE SERVER", find = { "FireServer", "InvokeServer" } },
	{ title = "REMOTES MADE BY CODE", find = { "Instance%.new%(%s*[\"']%a*Remote%a+[\"']" } },
	{ title = "SAVING", find = { "GetDataStore", "GetGlobalDataStore", "GetOrderedDataStore", "BindToClose" } },
	{ title = "PURCHASES", find = { "ProcessReceipt", "BindReceiptHandler", "PromptProductPurchase", "PromptGamePassPurchase" } },
	{ title = "SENDS THINGS OUT", find = { "PostAsync", "RequestAsync", "PublishAsync" } },
}

local remotes, found = {}, {}
local scriptCount, unreadable, prompts = 0, 0, 0
for i in GROUPS do
	found[i] = {}
end

local function readScript(item)
	local path = item:GetFullName()
	local ok, source = pcall(ScriptEditorService.GetEditorSource, ScriptEditorService, item)
	if not ok then
		unreadable += 1
		return
	end
	for lineNumber, line in string.split(source, "\n") do
		local text = string.match(line, "^%s*(.-)%s*$")
		if string.sub(text, 1, 2) ~= "--" then -- skip comments
			for i, group in GROUPS do
				for _, pattern in group.find do
					if string.find(text, pattern) then
						table.insert(found[i], `{path}:{lineNumber}  {string.sub(text, 1, 120)}`)
						break
					end
				end
			end
		end
	end
end

for _, serviceName in PLACES do
	for index, item in game:GetService(serviceName):GetDescendants() do
		if item:IsA("BaseRemoteEvent") or item:IsA("RemoteFunction") then
			table.insert(remotes, `{item.ClassName}  {item:GetFullName()}`)
		elseif item:IsA("LuaSourceContainer") then
			scriptCount += 1
			readScript(item)
			if scriptCount % 20 == 0 then
				task.wait() -- reading code takes longer than counting parts
			end
		elseif item:IsA("ProximityPrompt") or item:IsA("ClickDetector") then
			prompts += 1
		end
		if index % 5000 == 0 then
			task.wait() -- lets Studio breathe in big places
		end
	end
end
table.sort(remotes)

local out = {
	`PLACE: {game.Name} (PlaceId {game.PlaceId}, GameId {game.GameId}; 0 means not published)`,
	`Scripts read: {scriptCount - unreadable} of {scriptCount}. Prompts and click detectors: {prompts}.`,
}

local function addGroup(title, lines, limit)
	table.insert(out, `\n{title}: {#lines}`)
	for i = 1, math.min(#lines, limit) do
		table.insert(out, "  " .. lines[i])
	end
	if #lines > limit then
		table.insert(out, `  ...and {#lines - limit} more. Raise the limit at the top to see them.`)
	end
end

addGroup("REMOTES", remotes, MAX_REMOTES)
for i, group in GROUPS do
	addGroup(group.title, found[i], MAX_LINES)
end

return table.concat(out, "\n")
