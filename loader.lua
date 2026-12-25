--[[
	Itai Dex | Anime Pixel Legends
	Official loader - Phase 1 (free)
	Repository: https://github.com/w-spy/anime-pixel-legends

	Usage (one line):
	loadstring(game:HttpGet("https://raw.githubusercontent.com/w-spy/anime-pixel-legends/main/loader.lua"))()
]]

local LOADER_NAME = "Itai Dex"
local GAME_ID = 10774764208

local PAYLOAD_PREFIX = "ItaiDex_AnimePixel_"
local VERSION_FILE = "version.txt"
local BASES = {
	"https://raw.githubusercontent.com/w-spy/anime-pixel-legends/main/",
	"https://cdn.jsdelivr.net/gh/w-spy/anime-pixel-legends@main/",
}

local ASSETS = {
	{ name = "itai_dex_logo.png", path = "assets/itai_dex_logo.png" },
	{ name = "itai_dex_name.png", path = "assets/itai_dex_name.png" },
}

local function fail(msg)
	warn("[" .. LOADER_NAME .. "] " .. tostring(msg))
end

if game.GameId ~= GAME_ID then
	fail("this hub works only in Anime Pixel Legends. Join the game and run the loader again.")
	return
end

local hasHttpGet = (type(game) == "userdata" and type(game.HttpGet) == "function") or type(HttpGet) == "function"
if not hasHttpGet or type(writefile) ~= "function" or type(readfile) ~= "function" or type(isfile) ~= "function" or type(getcustomasset) ~= "function" or type(loadstring) ~= "function" then
	fail("unsupported executor. Required: HttpGet (game:HttpGet), writefile, readfile, isfile, getcustomasset, loadstring.")
	return
end

-- [PHASE 2] The key / access gate will be added here before anything is downloaded.
-- The loader URL stays exactly the same after that update.

local function httpGet(url)
	if type(game) == "userdata" and type(game.HttpGet) == "function" then
		return game:HttpGet(url)
	end
	if type(HttpGet) == "function" then
		local ok, res = pcall(HttpGet, game, url)
		if ok then
			return res
		end
		return HttpGet(url)
	end
	error("HttpGet is not available")
end

local function tryGet(url, attempts)
	for i = 1, attempts do
		local ok, res = pcall(httpGet, url)
		if ok and type(res) == "string" and #res > 0 then
			return res
		end
		if i < attempts then
			task.wait(0.4 * i)
		end
	end
	return nil
end

local function fetchPath(relPath, query, attempts)
	local tries = attempts or 2
	for _, base in ipairs(BASES) do
		local url = base .. relPath
		if query and query ~= "" then
			url = url .. "?" .. query
		end
		local res = tryGet(url, tries)
		if res then
			return res
		end
	end
	return nil
end

local versionRaw = fetchPath(VERSION_FILE, "t=" .. tostring(os.time()), 3)
if not versionRaw then
	fail("could not reach the update server (" .. VERSION_FILE .. "). Check your connection and try again.")
	return
end

local version = string.match(versionRaw, "^%s*(V%d+%.%d+[%d%.]*)%s*$")
if not version or string.find(version, "..", 1, true) or string.sub(version, -1) == "." then
	fail("invalid version file received from the server.")
	return
end

local payloadName = PAYLOAD_PREFIX .. version .. ".lua"
local payload = fetchPath("payload/" .. payloadName, nil, 3)
if not payload then
	fail("could not download the hub payload (" .. payloadName .. "). Try again in a moment.")
	return
end

for _, asset in ipairs(ASSETS) do
	local data = fetchPath(asset.path, nil, 3)
	if data then
		local okRead, existing = pcall(readfile, asset.name)
		if not (okRead and type(existing) == "string" and existing == data) then
			local okWrite, writeErr = pcall(writefile, asset.name, data)
			if not okWrite then
				fail("could not save " .. asset.name .. ": " .. tostring(writeErr))
			end
		end
	else
		fail("could not download " .. asset.path .. " (the hub will use its text fallback).")
	end
end

local okWrite, writeErr = pcall(writefile, payloadName, payload)
if not okWrite then
	fail("could not save the hub payload (" .. payloadName .. "): " .. tostring(writeErr))
	return
end

local chunk, compileErr = loadstring(payload)
if not chunk then
	fail("the hub payload failed to compile: " .. tostring(compileErr))
	return
end

local okRun, runErr = xpcall(chunk, function(e)
	return tostring(e) .. "\n" .. debug.traceback("", 2)
end)
if not okRun then
	fail("the hub stopped with an error: " .. tostring(runErr))
end
