local mainapi = {
	Categories = {},
	GUIColor = {
		Hue = 0.46,
		Sat = 0.96,
		Value = 0.52
	},
	HeldKeybinds = {},
	Keybind = {'RightShift'},
	Loaded = false,
	Libraries = {},
	Modules = {},
	Place = game.PlaceId == 6872265039 and game.PlaceId or game.GameId,
	Profile = 'default',
	Profiles = {},
	RainbowSpeed = {Value = 1},
	RainbowUpdateSpeed = {Value = 40},
	RainbowTable = setmetatable({}, {__mode = "v"}),
	Scale = {Value = 1},
	ThreadFix = setthreadidentity and true or false,
	ToggleNotifications = {},
	Version = '4.18 Lite',
	Windows = {}
}

local cloneref = cloneref or function(obj) return obj end
local inputService = cloneref(game:GetService('UserInputService'))
local textService = cloneref(game:GetService('TextService'))
local httpService = cloneref(game:GetService('HttpService'))

local notifications
local assetfunction = getcustomasset
local getcustomasset
local clickgui
local scaledgui
local tooltip
local scale
local gui

local color = {}
local uipallet = {
	Main = Color3.fromRGB(20, 20, 24),
	Panel = Color3.fromRGB(26, 26, 31),
	Text = Color3.fromRGB(225, 225, 232),
	SubText = Color3.fromRGB(155, 155, 168),
	Font = Font.fromEnum(Enum.Font.Gotham),
	FontSemiBold = Font.fromEnum(Enum.Font.Gotham, Enum.FontWeight.SemiBold)
}

local getcustomassets = {
	['newvape/assets/new/add.png'] = 'rbxassetid://14368300605',
	['newvape/assets/new/alert.png'] = 'rbxassetid://14368301329',
	['newvape/assets/new/allowedicon.png'] = 'rbxassetid://14368302000',
	['newvape/assets/new/allowedtab.png'] = 'rbxassetid://14368302875',
	['newvape/assets/new/arrowmodule.png'] = 'rbxassetid://14473354880',
	['newvape/assets/new/back.png'] = 'rbxassetid://14368303894',
	['newvape/assets/new/bind.png'] = 'rbxassetid://14368304734',
	['newvape/assets/new/bindbkg.png'] = 'rbxassetid://14368305655',
	['newvape/assets/new/blatanticon.png'] = 'rbxassetid://14368306745',
	['newvape/assets/new/blockedicon.png'] = 'rbxassetid://14385669108',
	['newvape/assets/new/blockedtab.png'] = 'rbxassetid://14385672881',
	['newvape/assets/new/close.png'] = 'rbxassetid://14368309446',
	['newvape/assets/new/closemini.png'] = 'rbxassetid://14368310467',
	['newvape/assets/new/colorpreview.png'] = 'rbxassetid://14368311578',
	['newvape/assets/new/combaticon.png'] = 'rbxassetid://14368312652',
	['newvape/assets/new/customsettings.png'] = 'rbxassetid://14403726449',
	['newvape/assets/new/dots.png'] = 'rbxassetid://14368314459',
	['newvape/assets/new/edit.png'] = 'rbxassetid://14368315443',
	['newvape/assets/new/expandicon.png'] = 'rbxassetid://14368353032',
	['newvape/assets/new/expandright.png'] = 'rbxassetid://14368316544',
	['newvape/assets/new/expandup.png'] = 'rbxassetid://14368317595',
	['newvape/assets/new/friendstab.png'] = 'rbxassetid://14397462778',
	['newvape/assets/new/guisettings.png'] = 'rbxassetid://14368318994',
	['newvape/assets/new/info.png'] = 'rbxassetid://14368324807',
	['newvape/assets/new/inventoryicon.png'] = 'rbxassetid://14928011633',
	['newvape/assets/new/legit.png'] = 'rbxassetid://14425650534',
	['newvape/assets/new/legittab.png'] = 'rbxassetid://14426740825',
	['newvape/assets/new/miniicon.png'] = 'rbxassetid://14368326029',
	['newvape/assets/new/notification.png'] = 'rbxassetid://16738721069',
	['newvape/assets/new/overlaysicon.png'] = 'rbxassetid://14368339581',
	['newvape/assets/new/overlaystab.png'] = 'rbxassetid://14397380433',
	['newvape/assets/new/pin.png'] = 'rbxassetid://14368342301',
	['newvape/assets/new/profilesicon.png'] = 'rbxassetid://14397465323',
	['newvape/assets/new/radaricon.png'] = 'rbxassetid://14368343291',
	['newvape/assets/new/range.png'] = 'rbxassetid://14368347435',
	['newvape/assets/new/rangearrow.png'] = 'rbxassetid://14368348640',
	['newvape/assets/new/rendericon.png'] = 'rbxassetid://14368350193',
	['newvape/assets/new/rendertab.png'] = 'rbxassetid://14397373458',
	['newvape/assets/new/search.png'] = 'rbxassetid://14425646684',
	['newvape/assets/new/targetinfoicon.png'] = 'rbxassetid://14368354234',
	['newvape/assets/new/textguiicon.png'] = 'rbxassetid://14368355456',
	['newvape/assets/new/utilityicon.png'] = 'rbxassetid://14368359107',
	['newvape/assets/new/vape.png'] = 'rbxassetid://14373395239',
	['newvape/assets/new/warning.png'] = 'rbxassetid://14368361552',
	['newvape/assets/new/worldicon.png'] = 'rbxassetid://14368362492'
}

local isfile = isfile or function(file)
	local suc, res = pcall(function() return readfile(file) end)
	return suc and res ~= nil and res ~= ''
end

local function safecall(func, ...)
	local args = {...}
	xpcall(function()
		func(unpack(args))
	end, function(err)
		warn('[DongJunV4 Lite] GUI Error: ' .. tostring(err))
	end)
end

local fontsize = Instance.new('GetTextBoundsParams')
fontsize.Width = math.huge
fontsize.Font = uipallet.Font

local function getfontsize(text, size, font)
	fontsize.Text = tostring(text or '')
	fontsize.Size = size or 13
	if typeof(font) == 'Font' then
		fontsize.Font = font
	end
	local ok, res = pcall(function()
		return textService:GetTextBoundsAsync(fontsize)
	end)
	return ok and res or Vector2.new(#tostring(text or '') * (size or 13) * 0.55, size or 13)
end

local function addCorner(parent, radius)
	local c = Instance.new('UICorner')
	c.CornerRadius = radius or UDim.new(0, 6)
	c.Parent = parent
	return c
end

local function addStroke(parent, col, trans)
	local s = Instance.new('UIStroke')
	s.Color = col or Color3.fromRGB(48, 48, 58)
	s.Transparency = trans or 0.4
	s.Thickness = 1
	s.Parent = parent
	return s
end

local function addMaid(object)
	object.Connections = {}
	function object:Clean(callback)
		if typeof(callback) == 'Instance' then
			table.insert(self.Connections, {
				Disconnect = function()
					callback:ClearAllChildren()
					callback:Destroy()
				end
			})
		elseif type(callback) == 'function' then
			table.insert(self.Connections, {Disconnect = callback})
		else
			table.insert(self.Connections, callback)
		end
	end
end
addMaid(mainapi)

function color.Dark(col, num)
	local h, s, v = col:ToHSV()
	return Color3.fromHSV(h, s, math.clamp(v - (num or 0.1), 0, 1))
end

function color.Light(col, num)
	local h, s, v = col:ToHSV()
	return Color3.fromHSV(h, s, math.clamp(v + (num or 0.1), 0, 1))
end

function mainapi:Color(h)
	return h, 0.8, 1
end

function mainapi:TextColor(h, s, v)
	local c = Color3.fromHSV(h, s, v)
	local lum = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
	return lum > 0.6 and Color3.fromRGB(20, 20, 24) or Color3.new(1, 1, 1)
end

local tween = {}
function tween:Tween(obj, _, goal)
	if not obj or not obj.Parent then return end
	for k, v in pairs(goal) do
		obj[k] = v
	end
end
function tween:Cancel() end

local function downloadFile(path, func)
	if not isfile(path) then
		local suc, res = pcall(function()
			return game:HttpGet('https://raw.githubusercontent.com/MostOpps/DongJunV4/' .. (isfile('newvape/profiles/commit.txt') and readfile('newvape/profiles/commit.txt') or 'main') .. '/' .. select(1, path:gsub('newvape/', '')), true)
		end)
		if not suc or res == '404: Not Found' then
			error(tostring(res))
		end
		if path:find('.lua') then
			res = '--This watermark is used to delete the file if its cached, remove it to make the file persist after vape updates.\n' .. res
		end
		writefile(path, res)
	end
	return (func or readfile)(path)
end

getcustomasset = not inputService.TouchEnabled and assetfunction and function(path)
	return downloadFile(path, assetfunction)
end or function(path)
	return getcustomassets[path] or ''
end

local function getTableSize(tab)
	local n = 0
	for _ in pairs(tab) do n += 1 end
	return n
end

local function loopClean(tab)
	for i, v in pairs(tab) do
		if type(v) == 'table' then
			loopClean(v)
		end
		tab[i] = nil
	end
end

local function loadJson(path)
	local suc, res = pcall(function()
		return httpService:JSONDecode(readfile(path))
	end)
	return suc and type(res) == 'table' and res or nil
end

local function makeDraggable(target, handle)
	local dragTarget = handle or target
	dragTarget.InputBegan:Connect(function(inputObj)
		if inputObj.UserInputType == Enum.UserInputType.MouseButton1 or inputObj.UserInputType == Enum.UserInputType.Touch then
			local startPos = target.Position
			local startInput = inputObj.Position
			local moveConn, endConn
			moveConn = inputService.InputChanged:Connect(function(inp)
				if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
					local delta = (inp.Position - startInput) / scale.Scale
					target.Position = UDim2.fromOffset(startPos.X.Offset + delta.X, startPos.Y.Offset + delta.Y)
				end
			end)
			endConn = inputObj.Changed:Connect(function()
				if inputObj.UserInputState == Enum.UserInputState.End then
					if moveConn then moveConn:Disconnect() end
					if endConn then endConn:Disconnect() end
				end
			end)
		end
	end)
end

local function addTooltip(obj, text)
	if not text or text == '' then return end
	obj.MouseEnter:Connect(function(x, y)
		if not tooltip then return end
		tooltip.Text = text
		local sz = getfontsize(text, 12, uipallet.Font)
		tooltip.Size = UDim2.fromOffset(sz.X + 14, sz.Y + 10)
		tooltip.Position = UDim2.fromOffset((x + 14) / scale.Scale, (y + 14) / scale.Scale)
		tooltip.Visible = true
	end)
	obj.MouseLeave:Connect(function()
		if tooltip then tooltip.Visible = false end
	end)
end

local function checkKeybinds(compare, target, key)
	if type(target) == 'table' and table.find(target, key) then
		for _, v in ipairs(target) do
			if not table.find(compare, v) then
				return false
			end
		end
		return true
	end
	return false
end

mainapi.Libraries = {
	color = color,
	getcustomasset = getcustomasset,
	getfontsize = getfontsize,
	tween = tween,
	uipallet = uipallet
}

local components = {
	Button = function(optionsettings, children, api)
		local btn = Instance.new('TextButton')
		btn.Name = optionsettings.Name .. 'Button'
		btn.Size = UDim2.new(1, 0, 0, 32)
		btn.BackgroundColor3 = uipallet.Panel
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Visible = optionsettings.Visible == nil or optionsettings.Visible
		btn.Text = optionsettings.Name
		btn.TextColor3 = uipallet.Text
		btn.TextSize = 12
		btn.FontFace = uipallet.Font
		btn.Parent = children
		addCorner(btn, UDim.new(0, 5))
		addTooltip(btn, optionsettings.Tooltip)
		btn.MouseButton1Click:Connect(optionsettings.Function or function() end)
	end,
	Toggle = function(optionsettings, children, api)
		local optionapi = {
			Type = 'Toggle',
			Enabled = false,
			Default = optionsettings.Default or false,
			Index = getTableSize(api.Options)
		}
		local row = Instance.new('TextButton')
		row.Name = optionsettings.Name .. 'Toggle'
		row.Size = UDim2.new(1, 0, 0, 30)
		row.BackgroundColor3 = uipallet.Panel
		row.BorderSizePixel = 0
		row.AutoButtonColor = false
		row.Visible = optionsettings.Visible == nil or optionsettings.Visible
		row.Text = '  ' .. optionsettings.Name
		row.TextXAlignment = Enum.TextXAlignment.Left
		row.TextColor3 = uipallet.Text
		row.TextSize = 12
		row.FontFace = uipallet.Font
		row.Parent = children
		addCorner(row, UDim.new(0, 5))
		addTooltip(row, optionsettings.Tooltip)

		local pill = Instance.new('Frame')
		pill.Name = 'Knob'
		pill.Size = UDim2.fromOffset(26, 14)
		pill.Position = UDim2.new(1, -34, 0.5, -7)
		pill.BackgroundColor3 = Color3.fromRGB(52, 52, 62)
		pill.BorderSizePixel = 0
		pill.Parent = row
		addCorner(pill, UDim.new(1, 0))

		local dot = Instance.new('Frame')
		dot.Name = 'Dot'
		dot.Size = UDim2.fromOffset(10, 10)
		dot.Position = UDim2.fromOffset(2, 2)
		dot.BackgroundColor3 = Color3.new(1, 1, 1)
		dot.BorderSizePixel = 0
		dot.Parent = pill
		addCorner(dot, UDim.new(1, 0))

		function optionapi:Save(tab)
			tab[optionsettings.Name] = {Enabled = self.Enabled}
		end
		function optionapi:Load(tab)
			if tab and tab.Enabled ~= nil and self.Enabled ~= tab.Enabled then
				self:Toggle()
			end
		end
		function optionapi:Color(h, s, v)
			if self.Enabled then
				pill.BackgroundColor3 = Color3.fromHSV(h, s, v)
			end
		end
		function optionapi:Toggle()
			self.Enabled = not self.Enabled
			pill.BackgroundColor3 = self.Enabled and Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value) or Color3.fromRGB(52, 52, 62)
			dot.Position = UDim2.fromOffset(self.Enabled and 14 or 2, 2)
			safecall(optionsettings.Function or function() end, self.Enabled)
		end

		if optionsettings.Default then
			optionapi:Toggle()
		end
		row.MouseButton1Click:Connect(function() optionapi:Toggle() end)
		optionapi.Object = row
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	Slider = function(optionsettings, children, api)
		local minVal = optionsettings.Min or 0
		local maxVal = optionsettings.Max or 100
		local dec = optionsettings.Decimal or 1
		local optionapi = {
			Type = 'Slider',
			Value = optionsettings.Default or minVal,
			Max = maxVal,
			Default = optionsettings.Default or minVal,
			Index = getTableSize(api.Options)
		}

		local frame = Instance.new('Frame')
		frame.Name = optionsettings.Name .. 'Slider'
		frame.Size = UDim2.new(1, 0, 0, 44)
		frame.BackgroundColor3 = uipallet.Panel
		frame.BorderSizePixel = 0
		frame.Visible = optionsettings.Visible == nil or optionsettings.Visible
		frame.Parent = children
		addCorner(frame, UDim.new(0, 5))
		addTooltip(frame, optionsettings.Tooltip)

		local title = Instance.new('TextLabel')
		title.Size = UDim2.new(0.65, -8, 0, 18)
		title.Position = UDim2.fromOffset(8, 4)
		title.BackgroundTransparency = 1
		title.Text = optionsettings.Name
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = uipallet.Text
		title.TextSize = 11
		title.FontFace = uipallet.Font
		title.Parent = frame

		local valLbl = Instance.new('TextLabel')
		valLbl.Size = UDim2.new(0.35, -8, 0, 18)
		valLbl.Position = UDim2.new(0.65, 0, 0, 4)
		valLbl.BackgroundTransparency = 1
		valLbl.Text = tostring(optionapi.Value)
		valLbl.TextXAlignment = Enum.TextXAlignment.Right
		valLbl.TextColor3 = uipallet.SubText
		valLbl.TextSize = 11
		valLbl.FontFace = uipallet.FontSemiBold
		valLbl.Parent = frame

		local track = Instance.new('TextButton')
		track.Size = UDim2.new(1, -16, 0, 6)
		track.Position = UDim2.fromOffset(8, 28)
		track.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
		track.BorderSizePixel = 0
		track.AutoButtonColor = false
		track.Text = ''
		track.Parent = frame
		addCorner(track, UDim.new(1, 0))

		local fill = Instance.new('Frame')
		fill.Size = UDim2.fromScale(math.clamp((optionapi.Value - minVal) / math.max(maxVal - minVal, 0.0001), 0, 1), 1)
		fill.BackgroundColor3 = Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
		fill.BorderSizePixel = 0
		fill.Parent = track
		addCorner(fill, UDim.new(1, 0))

		function optionapi:Save(tab)
			tab[optionsettings.Name] = {Value = self.Value, Max = self.Max}
		end
		function optionapi:Load(tab)
			if tab and tab.Value ~= nil and self.Value ~= tab.Value then
				self:SetValue(tab.Value, nil, true)
			end
		end
		function optionapi:Color(h, s, v)
			fill.BackgroundColor3 = Color3.fromHSV(h, s, v)
		end
		function optionapi:SetValue(v, _, final)
			if type(v) ~= 'number' or v ~= v or v == math.huge then return end
			self.Value = math.clamp(v, minVal, maxVal)
			local ratio = math.clamp((self.Value - minVal) / math.max(maxVal - minVal, 0.0001), 0, 1)
			fill.Size = UDim2.fromScale(ratio, 1)
			valLbl.Text = tostring(self.Value) .. (optionsettings.Suffix and (' ' .. tostring(optionsettings.Suffix)) or '')
			safecall(optionsettings.Function or function() end, self.Value, final)
		end

		local dragging = false
		track.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				local r = math.clamp((inp.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
				local newV = math.floor((minVal + (maxVal - minVal) * r) * dec) / dec
				optionapi:SetValue(newV, r, false)
			end
		end)
		inputService.InputChanged:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
				local r = math.clamp((inp.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
				local newV = math.floor((minVal + (maxVal - minVal) * r) * dec) / dec
				optionapi:SetValue(newV, r, false)
			end
		end)
		inputService.InputEnded:Connect(function(inp)
			if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
				dragging = false
				optionapi:SetValue(optionapi.Value, nil, true)
			end
		end)

		optionapi.Object = frame
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	Dropdown = function(optionsettings, children, api)
		local list = optionsettings.List or {'None'}
		local optionapi = {
			Type = 'Dropdown',
			Value = list[1] or 'None',
			Index = getTableSize(api.Options)
		}
		local idx = 1
		local btn = Instance.new('TextButton')
		btn.Name = optionsettings.Name .. 'Dropdown'
		btn.Size = UDim2.new(1, 0, 0, 32)
		btn.BackgroundColor3 = uipallet.Panel
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Visible = optionsettings.Visible == nil or optionsettings.Visible
		btn.Text = '  ' .. optionsettings.Name .. ': ' .. tostring(optionapi.Value)
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.TextColor3 = uipallet.Text
		btn.TextSize = 12
		btn.FontFace = uipallet.Font
		btn.Parent = children
		addCorner(btn, UDim.new(0, 5))
		addTooltip(btn, optionsettings.Tooltip)

		function optionapi:Save(tab)
			tab[optionsettings.Name] = {Value = self.Value}
		end
		function optionapi:Load(tab)
			if tab and tab.Value and self.Value ~= tab.Value then
				self:SetValue(tab.Value)
			end
		end
		function optionapi:Change(newList)
			list = newList or {'None'}
		end
		function optionapi:SetValue(val, mouse)
			if not table.find(list, val) then
				val = list[1] or 'None'
			end
			self.Value = val
			idx = table.find(list, val) or 1
			btn.Text = '  ' .. optionsettings.Name .. ': ' .. tostring(self.Value)
			safecall(optionsettings.Function or function() end, self.Value, mouse)
		end

		btn.MouseButton1Click:Connect(function()
			if #list == 0 then return end
			idx = (idx % #list) + 1
			optionapi:SetValue(list[idx], true)
		end)

		optionapi.Object = btn
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	ColorSlider = function(optionsettings, children, api)
		local optionapi = {
			Type = 'ColorSlider',
			Hue = optionsettings.DefaultHue or 0.46,
			Sat = optionsettings.DefaultSat or 0.96,
			Value = optionsettings.DefaultValue or 0.52,
			Opacity = optionsettings.DefaultOpacity or 1,
			Rainbow = false
		}
		local btn = Instance.new('TextButton')
		btn.Name = optionsettings.Name .. 'Color'
		btn.Size = UDim2.new(1, 0, 0, 30)
		btn.BackgroundColor3 = uipallet.Panel
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Visible = optionsettings.Visible == nil or optionsettings.Visible
		btn.Text = '  ' .. optionsettings.Name .. ' (Click Hue)'
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.TextColor3 = uipallet.Text
		btn.TextSize = 11
		btn.FontFace = uipallet.Font
		btn.Parent = children
		addCorner(btn, UDim.new(0, 5))

		local swatch = Instance.new('Frame')
		swatch.Size = UDim2.fromOffset(18, 18)
		swatch.Position = UDim2.new(1, -26, 0.5, -9)
		swatch.BackgroundColor3 = Color3.fromHSV(optionapi.Hue, optionapi.Sat, optionapi.Value)
		swatch.BorderSizePixel = 0
		swatch.Parent = btn
		addCorner(swatch, UDim.new(0, 4))

		function optionapi:Save(tab)
			tab[optionsettings.Name] = {Hue = self.Hue, Sat = self.Sat, Value = self.Value, Opacity = self.Opacity, Rainbow = self.Rainbow}
		end
		function optionapi:Load(tab)
			if tab then
				self:SetValue(tab.Hue or self.Hue, tab.Sat or self.Sat, tab.Value or self.Value, tab.Opacity or self.Opacity)
			end
		end
		function optionapi:SetValue(h, s, v, o)
			self.Hue = h or self.Hue
			self.Sat = s or self.Sat
			self.Value = v or self.Value
			self.Opacity = o or self.Opacity
			swatch.BackgroundColor3 = Color3.fromHSV(self.Hue, self.Sat, self.Value)
			safecall(optionsettings.Function or function() end, self.Hue, self.Sat, self.Value, self.Opacity)
		end

		btn.MouseButton1Click:Connect(function()
			optionapi:SetValue((optionapi.Hue + 0.1) % 1)
		end)
		optionapi.Object = btn
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	TextBox = function(optionsettings, children, api)
		local optionapi = {Type = 'TextBox', Value = optionsettings.Default or ''}
		local box = Instance.new('TextBox')
		box.Name = optionsettings.Name .. 'Box'
		box.Size = UDim2.new(1, 0, 0, 30)
		box.BackgroundColor3 = uipallet.Panel
		box.BorderSizePixel = 0
		box.Visible = optionsettings.Visible == nil or optionsettings.Visible
		box.Text = optionapi.Value
		box.PlaceholderText = optionsettings.Placeholder or optionsettings.Name
		box.TextColor3 = uipallet.Text
		box.TextSize = 12
		box.FontFace = uipallet.Font
		box.ClearTextOnFocus = false
		box.Parent = children
		addCorner(box, UDim.new(0, 5))
		function optionapi:Save(tab) tab[optionsettings.Name] = {Value = self.Value} end
		function optionapi:Load(tab) if tab and tab.Value then self.Value = tab.Value; box.Text = tab.Value end end
		box.FocusLost:Connect(function(enter)
			optionapi.Value = box.Text
			safecall(optionsettings.Function or function() end, enter)
		end)
		optionapi.Object = box
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	TextList = function(optionsettings, children, api)
		local optionapi = {Type = 'TextList', List = optionsettings.Default or {}, ListEnabled = optionsettings.Default or {}}
		local btn = Instance.new('TextButton')
		btn.Name = optionsettings.Name .. 'List'
		btn.Size = UDim2.new(1, 0, 0, 30)
		btn.BackgroundColor3 = uipallet.Panel
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Visible = optionsettings.Visible == nil or optionsettings.Visible
		btn.Text = '  ' .. optionsettings.Name .. ' (' .. #optionapi.List .. ')'
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.TextColor3 = uipallet.Text
		btn.TextSize = 12
		btn.FontFace = uipallet.Font
		btn.Parent = children
		addCorner(btn, UDim.new(0, 5))
		function optionapi:Save(tab) tab[optionsettings.Name] = {List = self.List, ListEnabled = self.ListEnabled} end
		function optionapi:Load(tab)
			if tab then
				self.List = tab.List or {}
				self.ListEnabled = tab.ListEnabled or {}
				btn.Text = '  ' .. optionsettings.Name .. ' (' .. #self.List .. ')'
			end
		end
		optionapi.Object = btn
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	Font = function(optionsettings, children, api)
		local optionapi = {Type = 'Font', Value = Font.fromEnum(Enum.Font.Gotham)}
		local btn = Instance.new('TextButton')
		btn.Name = optionsettings.Name .. 'Font'
		btn.Size = UDim2.new(1, 0, 0, 30)
		btn.BackgroundColor3 = uipallet.Panel
		btn.BorderSizePixel = 0
		btn.AutoButtonColor = false
		btn.Visible = optionsettings.Visible == nil or optionsettings.Visible
		btn.Text = '  ' .. optionsettings.Name .. ': Gotham'
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.TextColor3 = uipallet.Text
		btn.TextSize = 12
		btn.FontFace = uipallet.Font
		btn.Parent = children
		addCorner(btn, UDim.new(0, 5))
		function optionapi:Save(tab) tab[optionsettings.Name] = {Value = optionapi.Value.Name} end
		function optionapi:Load(tab) end
		optionapi.Object = btn
		api.Options[optionsettings.Name] = optionapi
		return optionapi
	end,
	Targets = function(optionsettings, children, api)
		local optionapi = {
			Type = 'Targets',
			Players = {Enabled = optionsettings.Players or true, Toggle = function(self) self.Enabled = not self.Enabled end},
			NPCs = {Enabled = optionsettings.NPCs or false, Toggle = function(self) self.Enabled = not self.Enabled end},
			Invisible = {Enabled = optionsettings.Invisible or false, Toggle = function(self) self.Enabled = not self.Enabled end},
			Walls = {Enabled = optionsettings.Walls or false, Toggle = function(self) self.Enabled = not self.Enabled end}
		}
		function optionapi:Save(tab)
			tab.Targets = {Players = self.Players.Enabled, NPCs = self.NPCs.Enabled, Invisible = self.Invisible.Enabled, Walls = self.Walls.Enabled}
		end
		function optionapi:Load(tab)
			if tab then
				self.Players.Enabled = tab.Players ~= nil and tab.Players or self.Players.Enabled
				self.NPCs.Enabled = tab.NPCs ~= nil and tab.NPCs or self.NPCs.Enabled
				self.Invisible.Enabled = tab.Invisible ~= nil and tab.Invisible or self.Invisible.Enabled
				self.Walls.Enabled = tab.Walls ~= nil and tab.Walls or self.Walls.Enabled
			end
		end
		api.Options.Targets = optionapi
		return optionapi
	end,
	Divider = function(children, text)
		local lbl = Instance.new('TextLabel')
		lbl.Size = UDim2.new(1, 0, 0, 20)
		lbl.BackgroundTransparency = 1
		lbl.Text = (text and text:upper() or '')
		lbl.TextColor3 = uipallet.SubText
		lbl.TextSize = 10
		lbl.FontFace = uipallet.FontSemiBold
		lbl.Parent = children
	end
}

mainapi.Components = setmetatable(components, {
	__newindex = function(self, ind, func)
		for _, v in pairs(mainapi.Modules) do
			rawset(v, 'Create' .. ind, function(_, settings)
				return func(settings, v.Children, v)
			end)
		end
		rawset(self, ind, func)
	end
})

gui = Instance.new('ScreenGui')
gui.Name = 'DongJunV4LiteGui'
gui.DisplayOrder = 9999999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
gui.IgnoreGuiInset = true
gui.Parent = mainapi.ThreadFix and cloneref(game:GetService('CoreGui')) or cloneref(game:GetService('Players')).LocalPlayer:WaitForChild('PlayerGui')
mainapi.gui = gui

scaledgui = Instance.new('Frame')
scaledgui.Name = 'ScaledGui'
scaledgui.Size = UDim2.fromScale(1, 1)
scaledgui.BackgroundTransparency = 1
scaledgui.Parent = gui

scale = Instance.new('UIScale')
scale.Scale = math.max(gui.AbsoluteSize.X / 1920, 0.7)
scale.Parent = scaledgui
mainapi.guiscale = scale

clickgui = Instance.new('Frame')
clickgui.Name = 'ClickGui'
clickgui.Size = UDim2.fromScale(1, 1)
clickgui.BackgroundTransparency = 1
clickgui.Visible = false
clickgui.Parent = scaledgui

notifications = Instance.new('Folder')
notifications.Name = 'Notifications'
notifications.Parent = scaledgui

tooltip = Instance.new('TextLabel')
tooltip.Name = 'Tooltip'
tooltip.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
tooltip.TextColor3 = uipallet.Text
tooltip.TextSize = 12
tooltip.FontFace = uipallet.Font
tooltip.Visible = false
tooltip.ZIndex = 20
tooltip.Parent = scaledgui
addCorner(tooltip, UDim.new(0, 4))

local liteWindow = Instance.new('Frame')
liteWindow.Name = 'LiteWindow'
liteWindow.Size = UDim2.fromOffset(520, 340)
liteWindow.Position = UDim2.new(0.5, -260, 0.5, -170)
liteWindow.BackgroundColor3 = uipallet.Main
liteWindow.BorderSizePixel = 0
liteWindow.Parent = clickgui
addCorner(liteWindow, UDim.new(0, 8))
addStroke(liteWindow, Color3.fromRGB(60, 60, 75), 0.3)

local topBar = Instance.new('Frame')
topBar.Size = UDim2.new(1, 0, 0, 36)
topBar.BackgroundColor3 = uipallet.Panel
topBar.BorderSizePixel = 0
topBar.Parent = liteWindow
addCorner(topBar, UDim.new(0, 8))
makeDraggable(liteWindow, topBar)

local brandLbl = Instance.new('TextLabel')
brandLbl.Size = UDim2.new(0, 160, 1, 0)
brandLbl.Position = UDim2.fromOffset(14, 0)
brandLbl.BackgroundTransparency = 1
brandLbl.Text = 'VAPE LITE'
brandLbl.TextXAlignment = Enum.TextXAlignment.Left
brandLbl.TextColor3 = Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
brandLbl.TextSize = 14
brandLbl.FontFace = uipallet.FontSemiBold
brandLbl.Parent = topBar

local sideTabs = Instance.new('ScrollingFrame')
sideTabs.Size = UDim2.new(0, 130, 1, -44)
sideTabs.Position = UDim2.fromOffset(8, 40)
sideTabs.BackgroundTransparency = 1
sideTabs.ScrollBarThickness = 2
sideTabs.CanvasSize = UDim2.new()
sideTabs.AutomaticCanvasSize = Enum.AutomaticSize.Y
sideTabs.Parent = liteWindow

local sideLayout = Instance.new('UIListLayout')
sideLayout.Padding = UDim.new(0, 4)
sideLayout.Parent = sideTabs

local moduleList = Instance.new('ScrollingFrame')
moduleList.Size = UDim2.new(1, -152, 1, -44)
moduleList.Position = UDim2.fromOffset(144, 40)
moduleList.BackgroundTransparency = 1
moduleList.ScrollBarThickness = 2
moduleList.CanvasSize = UDim2.new()
moduleList.AutomaticCanvasSize = Enum.AutomaticSize.Y
moduleList.Parent = liteWindow

local modLayout = Instance.new('UIListLayout')
modLayout.Padding = UDim.new(0, 5)
modLayout.Parent = moduleList

local settingsModal = Instance.new('Frame')
settingsModal.Size = UDim2.fromOffset(260, 280)
settingsModal.Position = UDim2.new(1, -270, 0, 42)
settingsModal.BackgroundColor3 = uipallet.Panel
settingsModal.BorderSizePixel = 0
settingsModal.Visible = false
settingsModal.ZIndex = 10
settingsModal.Parent = liteWindow
addCorner(settingsModal, UDim.new(0, 6))
addStroke(settingsModal, Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value), 0.4)

local settingsScroll = Instance.new('ScrollingFrame')
settingsScroll.Size = UDim2.new(1, -12, 1, -12)
settingsScroll.Position = UDim2.fromOffset(6, 6)
settingsScroll.BackgroundTransparency = 1
settingsScroll.ScrollBarThickness = 2
settingsScroll.CanvasSize = UDim2.new()
settingsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
settingsScroll.Parent = settingsModal

local settingsLayout = Instance.new('UIListLayout')
settingsLayout.Padding = UDim.new(0, 4)
settingsLayout.Parent = settingsScroll

local activeCategoryName = nil
local categoryFrames = {}
local tabButtons = {}

local function selectCategory(catName)
	activeCategoryName = catName
	for name, frame in pairs(categoryFrames) do
		frame.Visible = (name == catName)
	end
	for name, tBtn in pairs(tabButtons) do
		local active = (name == catName)
		tBtn.BackgroundColor3 = active and Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value) or uipallet.Panel
		tBtn.TextColor3 = active and mainapi:TextColor(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value) or uipallet.Text
	end
end

function mainapi:CreateGUI()
	local catApi = {Type = 'MainWindow', Buttons = {}, Options = {}}
	function catApi:CreateButton(s)
		local b = {Enabled = false, Name = s.Name}
		function b:Toggle()
			self.Enabled = not self.Enabled
			if s.Name == 'Settings' or s.Name == 'GUI' then
				settingsModal.Visible = not settingsModal.Visible
			elseif categoryFrames[s.Name] then
				selectCategory(s.Name)
			end
		end
		catApi.Buttons[s.Name] = b
		return b
	end
	function catApi:CreateDivider() end
	function catApi:CreateOverlayBar()
		return {Toggles = {}, CreateToggle = function(_, ts)
			return {Enabled = false, Toggle = function(self) self.Enabled = not self.Enabled; if ts.Function then ts.Function(self.Enabled) end end}
		end}
	end
	function catApi:CreateSettingsDivider() end
	function catApi:CreateSettingsPane(s)
		local pane = {}
		for k, comp in pairs(components) do
			pane['Create' .. k] = function(_, optSettings)
				return comp(optSettings, settingsScroll, catApi)
			end
		end
		return pane
	end
	function catApi:CreateGUISlider(s)
		return components.ColorSlider(s, settingsScroll, catApi)
	end
	function catApi:CreateBind()
		return {Bind = {'RightShift'}, SetBind = function(self, t) if t and #t > 0 then self.Bind = table.clone(t); mainapi.Keybind = self.Bind end end}
	end
	self.Categories.Main = catApi
	return catApi
end

function mainapi:CreateCategory(categorysettings)
	local catName = categorysettings.Name
	local catApi = {Type = 'Category', Expanded = true, Options = {}}

	local holder = Instance.new('Frame')
	holder.Name = catName .. 'Holder'
	holder.Size = UDim2.new(1, 0, 0, 0)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundTransparency = 1
	holder.Visible = false
	holder.Parent = moduleList
	categoryFrames[catName] = holder

	local list = Instance.new('UIListLayout')
	list.Padding = UDim.new(0, 5)
	list.Parent = holder

	local tabBtn = Instance.new('TextButton')
	tabBtn.Name = catName .. 'Tab'
	tabBtn.Size = UDim2.new(1, 0, 0, 30)
	tabBtn.BackgroundColor3 = uipallet.Panel
	tabBtn.BorderSizePixel = 0
	tabBtn.AutoButtonColor = false
	tabBtn.Text = '  ' .. catName
	tabBtn.TextXAlignment = Enum.TextXAlignment.Left
	tabBtn.TextColor3 = uipallet.Text
	tabBtn.TextSize = 12
	tabBtn.FontFace = uipallet.FontSemiBold
	tabBtn.Parent = sideTabs
	addCorner(tabBtn, UDim.new(0, 5))
	tabButtons[catName] = tabBtn

	tabBtn.MouseButton1Click:Connect(function()
		selectCategory(catName)
	end)

	function catApi:CreateModule(modulesettings)
		local modApi = {
			Enabled = false,
			Options = {},
			Bind = {},
			Index = getTableSize(mainapi.Modules),
			ExtraText = modulesettings.ExtraText,
			Name = modulesettings.Name,
			Category = catName,
			KeybindMode = 'Toggle',
			HoldCount = 0
		}

		local modCard = Instance.new('Frame')
		modCard.Name = modulesettings.Name
		modCard.Size = UDim2.new(1, 0, 0, 34)
		modCard.AutomaticSize = Enum.AutomaticSize.Y
		modCard.BackgroundColor3 = uipallet.Panel
		modCard.BorderSizePixel = 0
		modCard.Parent = holder
		addCorner(modCard, UDim.new(0, 6))
		addTooltip(modCard, modulesettings.Tooltip)

		local toggleBtn = Instance.new('TextButton')
		toggleBtn.Size = UDim2.new(1, -32, 0, 34)
		toggleBtn.BackgroundTransparency = 1
		toggleBtn.Text = '  ' .. modulesettings.Name
		toggleBtn.TextXAlignment = Enum.TextXAlignment.Left
		toggleBtn.TextColor3 = uipallet.Text
		toggleBtn.TextSize = 12
		toggleBtn.FontFace = uipallet.FontSemiBold
		toggleBtn.Parent = modCard

		local optBtn = Instance.new('TextButton')
		optBtn.Size = UDim2.fromOffset(28, 34)
		optBtn.Position = UDim2.new(1, -28, 0, 0)
		optBtn.BackgroundTransparency = 1
		optBtn.Text = '+'
		optBtn.TextColor3 = uipallet.SubText
		optBtn.TextSize = 14
		optBtn.FontFace = uipallet.FontSemiBold
		optBtn.Parent = modCard

		local optContainer = Instance.new('Frame')
		optContainer.Name = modulesettings.Name .. 'Children'
		optContainer.Size = UDim2.new(1, -12, 0, 0)
		optContainer.Position = UDim2.fromOffset(6, 36)
		optContainer.AutomaticSize = Enum.AutomaticSize.Y
		optContainer.BackgroundTransparency = 1
		optContainer.Visible = false
		optContainer.Parent = modCard
		modApi.Children = optContainer

		local optLayout = Instance.new('UIListLayout')
		optLayout.Padding = UDim.new(0, 4)
		optLayout.Parent = optContainer

		local pad = Instance.new('UIPadding')
		pad.PaddingBottom = UDim.new(0, 6)
		pad.Parent = optContainer

		local function refreshState()
			if modApi.Enabled then
				modCard.BackgroundColor3 = Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
				toggleBtn.TextColor3 = mainapi:TextColor(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
			else
				modCard.BackgroundColor3 = uipallet.Panel
				toggleBtn.TextColor3 = uipallet.Text
			end
			if not modApi.Enabled then
				for _, conn in ipairs(modApi.Connections) do
					pcall(function() conn:Disconnect() end)
				end
				table.clear(modApi.Connections)
			end
			mainapi:UpdateTextGUI()
			task.spawn(modulesettings.Function or function() end, modApi.Enabled)
		end

		function modApi:SetEnabled(state)
			if self.Enabled == state then return end
			self.Enabled = state
			refreshState()
		end
		function modApi:Toggle()
			self.Enabled = not self.Enabled
			refreshState()
		end
		function modApi:SetBind(t)
			self.Bind = type(t) == 'table' and table.clone(t) or {}
		end

		for k, comp in pairs(components) do
			modApi['Create' .. k] = function(_, optSettings)
				return comp(optSettings, optContainer, modApi)
			end
		end

		toggleBtn.MouseButton1Click:Connect(function() modApi:Toggle() end)
		optBtn.MouseButton1Click:Connect(function()
			optContainer.Visible = not optContainer.Visible
			optBtn.Text = optContainer.Visible and '-' or '+'
		end)

		modApi.Object = modCard
		mainapi.Modules[modulesettings.Name] = modApi
		if not activeCategoryName then
			selectCategory(catName)
		end
		return modApi
	end

	catApi.Object = holder
	catApi.Children = holder
	self.Categories[catName] = catApi
	return catApi
end

function mainapi:CreateOverlay(s)
	return {
		Type = 'Overlay',
		Expanded = false,
		Pinned = false,
		Options = {},
		Children = Instance.new('Frame'),
		Button = {Enabled = false, Toggle = function(self) self.Enabled = not self.Enabled; if s.Function then s.Function(self.Enabled) end end},
		CreateDropdown = function(_, os) return components.Dropdown(os, settingsScroll, {Options = {}}) end,
		CreateFont = function(_, os) return components.Font(os, settingsScroll, {Options = {}}) end,
		CreateColorSlider = function(_, os) return components.ColorSlider(os, settingsScroll, {Options = {}}) end,
		CreateSlider = function(_, os) return components.Slider(os, settingsScroll, {Options = {}}) end,
		CreateToggle = function(_, os) return components.Toggle(os, settingsScroll, {Options = {}}) end,
		CreateTextList = function(_, os) return components.TextList(os, settingsScroll, {Options = {}}) end,
		CreateTextBox = function(_, os) return components.TextBox(os, settingsScroll, {Options = {}}) end
	}
end

function mainapi:CreateCategoryList(s)
	local catApi = {Type = 'CategoryList', Expanded = false, List = {}, ListEnabled = {}, Options = {}, Object = {Position = UDim2.fromOffset(0, 0), Children = {Add = {AddButton = {ImageColor3 = Color3.new(1, 1, 1)}}}}}
	function catApi:ChangeValue() end
	function catApi:GetValue() return nil end
	function catApi:CreateToggle(os) return components.Toggle(os, settingsScroll, catApi) end
	function catApi:CreateColorSlider(os) return components.ColorSlider(os, settingsScroll, catApi) end
	function catApi:CreateButton(os) return components.Button(os, settingsScroll, catApi) end
	self.Categories[s.Name] = catApi
	return catApi
end

function mainapi:CreateSearch()
	local box = Instance.new('TextBox')
	box.Size = UDim2.fromOffset(170, 24)
	box.Position = UDim2.new(1, -220, 0.5, -12)
	box.BackgroundColor3 = uipallet.Main
	box.BorderSizePixel = 0
	box.PlaceholderText = 'Search...'
	box.Text = ''
	box.TextColor3 = uipallet.Text
	box.TextSize = 11
	box.FontFace = uipallet.Font
	box.ClearTextOnFocus = false
	box.Parent = topBar
	addCorner(box, UDim.new(0, 5))

	box:GetPropertyChangedSignal('Text'):Connect(function()
		local q = box.Text:lower()
		for name, mod in pairs(mainapi.Modules) do
			if mod.Object then
				mod.Object.Visible = (q == '' or name:lower():find(q, 1, true) ~= nil)
			end
		end
	end)
end

function mainapi:CreateLegit()
	self.Legit = {Modules = {}, Window = {Visible = false}}
	return self.Legit
end

function mainapi:CreateNotification(title, text, duration)
	if getgenv().Closet then return end
	if self.Notifications and self.Notifications.Enabled == false then return end
	task.spawn(function()
		local idx = #notifications:GetChildren() + 1
		local card = Instance.new('Frame')
		card.Size = UDim2.fromOffset(260, 52)
		card.Position = UDim2.new(1, -272, 1, -(64 * idx))
		card.BackgroundColor3 = uipallet.Panel
		card.BorderSizePixel = 0
		card.Parent = notifications
		addCorner(card, UDim.new(0, 6))
		addStroke(card, Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value), 0.3)

		local tLbl = Instance.new('TextLabel')
		tLbl.Size = UDim2.new(1, -12, 0, 18)
		tLbl.Position = UDim2.fromOffset(6, 4)
		tLbl.BackgroundTransparency = 1
		tLbl.Text = tostring(title or 'DongJunV4')
		tLbl.TextXAlignment = Enum.TextXAlignment.Left
		tLbl.TextColor3 = uipallet.Text
		tLbl.TextSize = 12
		tLbl.FontFace = uipallet.FontSemiBold
		tLbl.Parent = card

		local bLbl = Instance.new('TextLabel')
		bLbl.Size = UDim2.new(1, -12, 0, 24)
		bLbl.Position = UDim2.fromOffset(6, 22)
		bLbl.BackgroundTransparency = 1
		bLbl.Text = tostring(text or ''):gsub('<[^<>]->', '')
		bLbl.TextXAlignment = Enum.TextXAlignment.Left
		bLbl.TextColor3 = uipallet.SubText
		bLbl.TextSize = 11
		bLbl.FontFace = uipallet.Font
		bLbl.TextWrapped = true
		bLbl.Parent = card

		task.wait(duration or 3)
		if card and card.Parent then card:Destroy() end
	end)
end

function mainapi:UpdateTextGUI() end
function mainapi:UpdateGUI()
	brandLbl.TextColor3 = Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
	if activeCategoryName then
		selectCategory(activeCategoryName)
	end
	for _, mod in pairs(mainapi.Modules) do
		if mod.Object and mod.Enabled then
			mod.Object.BackgroundColor3 = Color3.fromHSV(mainapi.GUIColor.Hue, mainapi.GUIColor.Sat, mainapi.GUIColor.Value)
		end
	end
end

function mainapi:LoadOptions(object, savedoptions)
	if not object or not object.Options or type(savedoptions) ~= 'table' then return end
	for k, v in pairs(savedoptions) do
		if object.Options[k] and object.Options[k].Load then
			pcall(function() object.Options[k]:Load(v) end)
		end
	end
end

function mainapi:SaveOptions(object)
	if not object or not object.Options then return {} end
	local out = {}
	for k, v in pairs(object.Options) do
		if v and v.Save then
			pcall(function() v:Save(out) end)
		end
	end
	return out
end

function mainapi:Load(_, profile)
	self.Profile = profile or self.Profile or 'default'
	local profileFile = 'newvape/profiles/' .. self.Profile .. self.Place .. '.txt'
	if isfile(profileFile) then
		local data = loadJson(profileFile)
		if data and type(data.Modules) == 'table' then
			for modName, modSave in pairs(data.Modules) do
				local mod = self.Modules[modName]
				if mod then
					self:LoadOptions(mod, modSave.Options)
					if modSave.Bind then mod:SetBind(modSave.Bind) end
					if modSave.Enabled ~= nil and mod.Enabled ~= modSave.Enabled then
						mod:Toggle()
					end
				end
			end
		end
	end
	self.Loaded = true
end

function mainapi:Save(newprofile)
	if not self.Loaded then return end
	if newprofile then self.Profile = newprofile end
	local savedata = {Modules = {}, Categories = {}, Legit = {}}
	for name, mod in pairs(self.Modules) do
		savedata.Modules[name] = {
			Enabled = mod.Enabled,
			Bind = mod.Bind,
			Options = self:SaveOptions(mod),
			Pinned = false,
			KeybindMode = mod.KeybindMode or 'Toggle'
		}
	end
	writefile('newvape/profiles/' .. self.Profile .. self.Place .. '.txt', httpService:JSONEncode(savedata))
end

function mainapi:Remove(name)
	if self.Modules[name] then
		if self.Modules[name].Object then self.Modules[name].Object:Destroy() end
		self.Modules[name] = nil
	end
end

function mainapi:Uninject()
	pcall(function() self:Save() end)
	self.Loaded = nil
	for _, mod in pairs(self.Modules) do
		if mod.Enabled then pcall(function() mod:Toggle() end) end
	end
	for _, conn in ipairs(self.Connections) do
		pcall(function() conn:Disconnect() end)
	end
	if gui and gui.Parent then gui:Destroy() end
	loopClean(self)
	shared.vape = nil
end

mainapi:Clean(inputService.InputBegan:Connect(function(inputObj)
	if inputService:GetFocusedTextBox() or inputObj.KeyCode == Enum.KeyCode.Unknown then return end
	table.insert(mainapi.HeldKeybinds, inputObj.KeyCode.Name)
	if checkKeybinds(mainapi.HeldKeybinds, mainapi.Keybind, inputObj.KeyCode.Name) then
		clickgui.Visible = not clickgui.Visible
	end
	for _, mod in pairs(mainapi.Modules) do
		if checkKeybinds(mainapi.HeldKeybinds, mod.Bind, inputObj.KeyCode.Name) then
			mod:Toggle()
		end
	end
end))

mainapi:Clean(inputService.InputEnded:Connect(function(inputObj)
	local idx = table.find(mainapi.HeldKeybinds, inputObj.KeyCode.Name)
	if idx then table.remove(mainapi.HeldKeybinds, idx) end
end))

return mainapi
