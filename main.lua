repeat task.wait() until game:IsLoaded()
if shared.vape then shared.vape:Uninject() end

local args = ...
if type(args) == "table" and args.Username then
	shared.ValidatedUsername = args.Username
end

if type(args) == "table" and args.Closet then
	getgenv().Closet = true
elseif getgenv().Closet == nil then
	getgenv().Closet = false
end

getgenv().isSkidPaid = true

local _realLoadstring = clonefunction(loadstring)
local vape
local loadstring = function(src, chunkname)
	local res, err = _realLoadstring(src, chunkname)
	if err and vape and vape.CreateNotification then
		pcall(function()
			vape:CreateNotification('DongJunV4', 'Failed to load : '..err, 30, 'alert')
		end)
	end
	return res
end

local queue_on_teleport = queue_on_teleport or function() end
local isfile = isfile or function(file)
	local suc, res = pcall(function() return readfile(file) end)
	return suc and res ~= nil and res ~= ''
end
local delfile = delfile or function(file) writefile(file, '') end
local cloneref = cloneref or function(obj) return obj end
local playersService = cloneref(game:GetService('Players'))
local httpService = cloneref(game:GetService('HttpService'))

local function normalizeGuiMode(mode)
	if type(mode) ~= 'string' then
		return nil
	end
	local clean = mode:gsub('%s+', ''):lower()
	if clean == 'lite' then
		return 'lite'
	elseif clean == 'new' or clean == 'v4' then
		return 'new'
	end
	return nil
end

local function readSavedGuiMode()
	local paths = {'newvape/profiles/guimode.txt', 'newvape/profiles/gui.txt'}
	for _, path in ipairs(paths) do
		if isfile(path) then
			local normalized = normalizeGuiMode(readfile(path))
			if normalized then
				return normalized
			end
		end
	end
	return nil
end

local function saveGuiMode(mode)
	local normalized = normalizeGuiMode(mode) or 'new'
	pcall(writefile, 'newvape/profiles/guimode.txt', normalized == 'lite' and 'Lite' or 'V4')
	shared.DongJunGuiMode = normalized == 'lite' and 'Lite' or 'V4'
	return normalized
end

local function getRepositoryRefs()
	local refs = {}
	local seen = {}
	local function add(ref)
		if type(ref) == 'string' then
			ref = ref:gsub('%s+', '')
			if ref ~= '' and not seen[ref] then
				seen[ref] = true
				table.insert(refs, ref)
			end
		end
	end
	pcall(function() add(readfile('newvape/profiles/commit.txt')) end)
	-- commit.txt may contain a stale/deleted commit SHA. Always try live branches too.
	add('main')
	add('master')
	return refs
end

local function fetchRepositoryFile(repoPath)
	local lastError = 'no repository refs available'
	for _, ref in ipairs(getRepositoryRefs()) do
		local url = 'https://raw.githubusercontent.com/Roh-MooHyun/DongJunV4/' .. ref .. '/' .. repoPath
		for attempt = 1, 2 do
			local suc, result = pcall(function()
				return game:HttpGet(url, true)
			end)
			if suc and type(result) == 'string' and result ~= '' and result ~= '404: Not Found' and not result:match('^<!DOCTYPE html') then
				return result, url
			end
			lastError = suc and ('empty/404 response from ' .. url) or tostring(result)
			task.wait(0.25)
		end
	end
	return nil, lastError
end

local function downloadFile(path, func)
	if isfile(path) then
		local cachedOk, cached = pcall(readfile, path)
		if cachedOk and type(cached) == 'string' and cached ~= '' then
			return (func or readfile)(path)
		end
		pcall(delfile, path)
	end

	local repoPath = select(1, path:gsub('^newvape/', ''))
	local res, source = fetchRepositoryFile(repoPath)
	if not res then
		warn('[DongJunV4] Download failed: ' .. repoPath .. ' (' .. tostring(source) .. ')')
		return ''
	end
	if path:match('%.lua$') then
		res = '--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.\n' .. res
	end
	local writeOk = pcall(writefile, path, res)
	if not writeOk then
		warn('[DongJunV4] Could not cache file: ' .. path)
		return res
	end
	return (func or readfile)(path)
end

local function migrateProfiles()
	if isfile('newvape/profiles/migrated_placeid.txt') then return end
	local oldId = tostring(game.GameId)
	local newId = tostring(game.PlaceId)
	if oldId == newId then
		pcall(writefile, 'newvape/profiles/migrated_placeid.txt', 'done')
		return
	end
	local suffix = oldId .. '.txt'
	for _, path in ipairs(listfiles('newvape/profiles')) do
		local name = path:gsub('\\', '/')
		if name:sub(-#suffix) == suffix then
			local newPath = name:sub(1, -#suffix - 1) .. newId .. '.txt'
			if not isfile(newPath) then
				pcall(function() writefile(newPath, readfile(path)) end)
			end
		end
	end
	if isfolder('newvape/profiles/premade') then
		for _, path in ipairs(listfiles('newvape/profiles/premade')) do
			local name = path:gsub('\\', '/')
			if name:sub(-#suffix) == suffix then
				local newPath = name:sub(1, -#suffix - 1) .. newId .. '.txt'
				if not isfile(newPath) then
					pcall(function() writefile(newPath, readfile(path)) end)
				end
			end
		end
	end
	pcall(writefile, 'newvape/profiles/migrated_placeid.txt', 'done')
end
pcall(migrateProfiles)

local requestedMode = 'lite'
local guiMode = 'lite'
saveGuiMode('lite')
-- The same GUI engine owns both presentations. Switching mode must never reload main.lua.
local gui = 'new'
-- Load the dedicated Lite entry point; keep the legacy V4 GUI source untouched.
local guiSourceName = 'lua_lite'

local function switchGuiMode(nextMode)
	local normalized = 'lite'
	guiMode = normalized
	saveGuiMode('lite')
	if vape and vape.SetGuiMode then pcall(function() vape:SetGuiMode('Lite') end) end
end

local function attachGuiModeSwitcher(ui)
	if not ui then return end
	ui.GetGuiMode = function()
		return guiMode == 'lite' and 'Lite' or 'V4'
	end
	ui.SwitchGuiMode = function(_, mode)
		if mode then
			switchGuiMode(mode)
		else
			switchGuiMode('lite')
		end
	end
end

local function finishLoading()
	vape.Init = nil
	if not vape.Load then
		warn('[DongJunV4] vape.Load is nil skipping load')
		return
	end
	
	pcall(function() vape:Load() end)
	-- Do not inherit the legacy ClickGui's visibility during startup.
	vape.GuiOpen = false
	if vape.InitLiteUI then pcall(vape.InitLiteUI, vape) end
	if vape.SetGuiMode then pcall(vape.SetGuiMode, vape, 'Lite') end
	if vape.LiteWindow then pcall(function() vape.LiteWindow.Visible = false end) end
	if vape.LiteOverlayLayer then pcall(function() vape.LiteOverlayLayer.Visible = false end) end
	attachGuiModeSwitcher(vape)
	
	vape:Clean(task.spawn(function()
		repeat
			pcall(vape.Save, vape)
			task.wait(10)
		until vape.Loaded == nil
	end))
	
	local teleportedServers
	vape:Clean(playersService.LocalPlayer.OnTeleport:Connect(function()
		if (not teleportedServers) and (not shared.VapeIndependent) then
			teleportedServers = true
			local teleportScript = [[
				loadstring(game:HttpGet('https://raw.githubusercontent.com/Roh-MooHyun/DongJunV4/'..readfile('newvape/profiles/commit.txt')..'/loader.lua', true), 'loader')()
			]]
			if shared.VapeDeveloper then
				teleportScript = 'shared.VapeDeveloper = true\n' .. teleportScript
			end
			if shared.VapeCustomProfile then
				teleportScript = 'shared.VapeCustomProfile = "' .. shared.VapeCustomProfile .. '"\n' .. teleportScript
			end
			if shared.ValidatedUsername then
				teleportScript = 'shared.ValidatedUsername = "' .. shared.ValidatedUsername .. '"\n' .. teleportScript
			end
			pcall(function() vape:Save() end)
			queue_on_teleport(teleportScript)
		end
	end))
	
	if true then
		local name = shared.ValidatedUsername and ('wsg, ' .. shared.ValidatedUsername .. ' :D ') or 'welcome '
		pcall(function()
			if vape.CreateNotification then
				vape:CreateNotification('[DongJunV4] Finished Loading', name .. (vape.VapeButton and 'Press the button in the top right to open GUI' or 'Press Shift / Keybind to open GUI'), 5)
			end
		end)
	end
end

local ASSETS_NEW = {
	'blockedtab.png', 'blockedicon.png', 'blatanticon.png',
	'bindbkg.png', 'bind.png', 'back.png', 'arrowmodule.png',
	'allowedtab.png', 'allowedicon.png', 'alert.png', 'add.png',
	'combaticon.png', 'colorpreview.png', 'closemini.png', 'close.png',
	'blurnotif.png', 'blur.png',
	'dots.png', 'discord.png', 'customsettings.png', 'edit.png',
	'expandicon.png', 'worldicon.png', 'warning.png', 'vape.png',
	'utilityicon.png', 'textvape.png', 'textv4.png', 'textguiicon.png',
	'targetstab.png', 'targetplayers2.png', 'targetplayers1.png',
	'targetnpc2.png', 'targetnpc1.png', 'targetinfoicon.png',
	'search.png', 'rendertab.png', 'rendericon.png', 'rangearrow.png',
	'range.png', 'rainbow_4.png', 'rainbow_3.png', 'rainbow_2.png',
	'rainbow_1.png', 'radaricon.png', 'profilesicon.png', 'pin.png',
	'overlaystab.png', 'overlaysicon.png', 'notification.png',
	'module.png', 'miniicon.png', 'legittab.png', 'legit.png',
	'inventoryicon.png', 'info.png', 'guivape.png', 'guiv4.png',
	'guisliderrain.png', 'guislider.png', 'guisettings.png',
	'friendstab.png', 'expandup.png', 'expandright.png',
	'guiicon.png', 'settingsicon.png', 'checkbox.png', 'barlogo.png'
}

if not isfolder('newvape/assets/' .. gui) then
	makefolder('newvape/assets/' .. gui)
end

task.spawn(function()
	for _, name in ipairs(ASSETS_NEW) do 
		pcall(downloadFile, 'newvape/assets/new/' .. name) 
	end
end)

-- Use a separate cache/source path for Lua Lite. Never delete or overwrite guis/new.lua.
local guiSource = downloadFile('newvape/guis/' .. guiSourceName .. '.lua')
if not guiSource or guiSource == '' then
	error('[DongJunV4] Failed to fetch guiSource')
end

local guiFunc, guiErr = _realLoadstring(guiSource, 'gui')
if not guiFunc then
	error('[DongJunV4] syntax error in ' .. guiSourceName .. '.lua\n' .. tostring(guiErr))
end

vape = guiFunc()
if not vape then
	error('[DongJunV4] GUI returned nil file may be corrupted try deleting newvape/guis/' .. gui .. '.lua and reinjecting.')
end
if not vape.Load then
	if delfile then pcall(function() delfile('newvape/guis/' .. guiSourceName .. '.lua') end) end
	error('[DongJunV4] gui file corrupted (missing load) reinject..')
end

shared.vape = vape
task.wait(0.1)

if getgenv().Closet then
	local LogService = cloneref(game:GetService('LogService'))
	local originals = {}
	local function hook(funcName)
		if typeof(getgenv()[funcName]) == 'function' then
			local original = hookfunction(getgenv()[funcName], function() end)
			originals[funcName] = original
		end
	end
	hook('print')
	hook('warn')
	hook('error')
	hook('info')
	pcall(function() LogService:ClearOutput() end)
	local conn = LogService.MessageOut:Connect(function() LogService:ClearOutput() end)
	getgenv()._vape_log_connection = conn
	getgenv()._vape_originals = originals
end

if not shared.VapeIndependent then
	pcall(function()
		_realLoadstring(downloadFile('newvape/games/universal.lua'), 'universal')()
	end)
	
	local gameFileId = (game.GameId == 2619619496) and (game.PlaceId == 6872265039 and 6872265039 or 6872274481) or game.PlaceId
	
	if isfile('newvape/games/' .. gameFileId .. '.lua') then
		pcall(function()
			_realLoadstring(downloadFile('newvape/games/' .. gameFileId .. '.lua'), tostring(gameFileId))()
		end)
	else
		if not shared.VapeDeveloper then
			local suc, res = pcall(function()
				return game:HttpGet('https://raw.githubusercontent.com/Roh-MooHyun/DongJunV4/' .. (readfile('newvape/profiles/commit.txt') or 'main') .. '/games/' .. gameFileId .. '.lua', true)
			end)
			if suc and res and res ~= '404: Not Found' then
				pcall(function()
					_realLoadstring(downloadFile('newvape/games/' .. gameFileId .. '.lua'), tostring(gameFileId))()
				end)
			end
		end
	end
	
	finishLoading()
else
	vape.Init = finishLoading
	return vape
end
