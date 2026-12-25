-- rk_hub_completed.lua
-- Bản hoàn chỉnh từ các phần đọc được trong Readability pass của RealKid
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local CollectionService = game:GetService("CollectionService")

local LP = Players.LocalPlayer
local env = (type(getgenv) == "function" and getgenv()) or _G
if env._RK_COMPLETED then
	pcall(function() env._RK_COMPLETED:Destroy() end)
	env._RK_COMPLETED = nil
end

local CFG_DIR = "RKCompleted"
local CFG_FILE = CFG_DIR .. "/config.json"

local S = {
	FarmLevel = false, AutoQuest = false, AutoAttack = false, AutoClick = false,
	AutoBoss = false, BossName = "Bandit", AutoMaterial = false, MaterialName = "Leather",
	AutoElite = false, AutoBerry = false, AutoBone = false, BringMob = false,
	AutoMastery = false, SkillZ = true, SkillX = true, SkillC = true, SkillV = true,
	AutoStoreFruit = false, AutoRandomFruit = false, AutoBuyFruit = false, FruitName = "Flame-Flame",
	AutoChest = false, AutoEcto = false,
	AutoFish = false, AutoSellFish = false, AutoBuyBait = false, BaitName = "Basic Bait",
	AutoRaid = false, AutoHop = false, HopDelay = 0.5,
	AutoHaki = true, AutoObs = false, AutoRaceV3 = false, AutoRaceV4 = false,
	NoClip = false, NoSeat = false, AntiAfk = true,
	ESP = false, ESPDist = 500,
	Radius = 400, AttackDelay = 0.12, TweenSpeed = 180,
	AutoDojo = false, AutoDragoV3 = false, AutoDragonHunter = false,
	AutoTushita = false, AutoSlapDodge = false, AutoSecretQuest = false,
	AutoCraftEnchant = false, AutoPirateRaid = false,
	SelectedTab = "FARM",
}

local function SaveCfg()
	pcall(function()
		if type(writefile) ~= "function" then return end
		if type(isfolder) == "function" and not isfolder(CFG_DIR) then makefolder(CFG_DIR) end
		writefile(CFG_FILE, HttpService:JSONEncode(S))
	end)
end
local function LoadCfg()
	pcall(function()
		if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
		if not isfile(CFG_FILE) then return end
		local raw = readfile(CFG_FILE)
		if not raw or raw == "" then return end
		local d = HttpService:JSONDecode(raw)
		if type(d) == "table" then
			for k, v in pairs(d) do if S[k] ~= nil then S[k] = v end end
		end
	end)
end
LoadCfg()

local C = {
	Bg = Color3.fromRGB(14, 16, 22), Bg2 = Color3.fromRGB(22, 25, 34), Bg3 = Color3.fromRGB(31, 35, 47),
	Border = Color3.fromRGB(56, 65, 86), Text = Color3.fromRGB(240, 244, 255), Sub = Color3.fromRGB(142, 152, 174),
	Accent = Color3.fromRGB(82, 182, 255), Good = Color3.fromRGB(60, 220, 150), Bad = Color3.fromRGB(240, 90, 90),
}

local function New(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end
local function Corner(r, p) return New("UICorner", { CornerRadius = UDim.new(0, r) }, p) end
local function Stroke(c, t, p) return New("UIStroke", { Color = c or C.Border, Transparency = t or 0.4, Thickness = 1 }, p) end
local function Lbl(props, parent)
	props.BackgroundTransparency = 1
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.Font = props.Font or Enum.Font.GothamMedium
	return New("TextLabel", props, parent)
end

local gui = New("ScreenGui", { Name = "RKCompletedHub", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999 })
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
local okh, h = pcall(function() return gethui and gethui() end)
gui.Parent = (okh and h) or LP:WaitForChild("PlayerGui")
env._RK_COMPLETED = gui

local W, H = 700, 520
local holder = New("Frame", { Size = UDim2.fromOffset(W, H), Position = UDim2.fromOffset(60, 60), BackgroundTransparency = 1 }, gui)
local fit = New("UIScale", { Parent = holder })
local function Refit()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	fit.Scale = math.min(1, (vp.X - 24) / W, (vp.Y - 24) / H)
end
Refit()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Refit) end

local main = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.Bg, BorderSizePixel = 0 }, holder)
Corner(14, main)
Stroke(C.Border, 0.25, main)

local topBar = New("Frame", { Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, main)
Corner(14, topBar)
New("Frame", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 1, -14), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, topBar)
Lbl({ Size = UDim2.new(1, -140, 1, 0), Position = UDim2.fromOffset(16, 0), Text = "RK Completed Hub", TextSize = 16, Font = Enum.Font.GothamBold }, topBar)
local statsLbl = Lbl({ Size = UDim2.new(0, 90, 1, 0), Position = UDim2.new(1, -106, 0, 0), Text = "Lv 0", TextSize = 12, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right }, topBar)

local closeBtn = New("TextButton", { Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -34, 0, 7), BackgroundColor3 = Color3.fromRGB(190, 55, 55), Text = "X", TextColor3 = C.Text, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false }, topBar)
Corner(8, closeBtn)
closeBtn.MouseButton1Click:Connect(function()
	pcall(function() gui:Destroy() end)
	env._RK_COMPLETED = nil
end)

local dragging, dragStart, startPos
topBar.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = i.Position
		startPos = holder.Position
		i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
UserInputService.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		local d = (i.Position - dragStart) / fit.Scale
		holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)

local tabBar = New("Frame", { Size = UDim2.new(0, 140, 1, -42), Position = UDim2.fromOffset(0, 42), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, main)
New("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4), HorizontalAlignment = Enum.HorizontalAlignment.Center }, tabBar)
New("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, tabBar)

local content = New("Frame", { Size = UDim2.new(1, -140, 1, -42), Position = UDim2.fromOffset(140, 42), BackgroundColor3 = C.Bg, BorderSizePixel = 0, ClipsDescendants = true }, main)
New("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 10) }, content)

local scroll = New("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = C.Border }, content)
New("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, scroll)

local pages, tabButtons = {}, {}

local function SelectTab(name)
	S.SelectedTab = name
	for n, p in pairs(pages) do p.Visible = (n == name) end
	for n, b in pairs(tabButtons) do
		local on = (n == name)
		b.BackgroundColor3 = on and C.Accent or C.Bg3
		b.TextColor3 = on and C.Bg or C.Text
	end
	SaveCfg()
end

local function MakeTab(name)
	local btn = New("TextButton", { Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = C.Bg3, Text = name, TextColor3 = C.Text, Font = Enum.Font.GothamSemiBold, TextSize = 10, AutoButtonColor = false }, tabBar)
	Corner(8, btn)
	tabButtons[name] = btn
	btn.MouseButton1Click:Connect(function() SelectTab(name) end)
	local page = New("Frame", { Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false }, scroll)
	New("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }, page)
	pages[name] = page
	return page
end

local function MakeToggle(parent, labelText, key)
	local row = New("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, parent)
	Corner(8, row)
	Lbl({ Size = UDim2.new(1, -70, 1, 0), Position = UDim2.fromOffset(12, 0), Text = labelText, TextSize = 13 }, row)
	local btn = New("TextButton", { Size = UDim2.fromOffset(50, 22), Position = UDim2.new(1, -60, 0.5, -11), BackgroundColor3 = S[key] and C.Good or Color3.fromRGB(60, 65, 80), Text = S[key] and "ON" or "OFF", TextColor3 = C.Text, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false }, row)
	Corner(11, btn)
	btn.MouseButton1Click:Connect(function()
		S[key] = not S[key]
		btn.BackgroundColor3 = S[key] and C.Good or Color3.fromRGB(60, 65, 80)
		btn.Text = S[key] and "ON" or "OFF"
		SaveCfg()
	end)
	return row
end

local function MakeButton(parent, labelText, cb)
	local btn = New("TextButton", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = C.Accent, Text = labelText, TextColor3 = C.Bg, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false }, parent)
	Corner(8, btn)
	btn.MouseButton1Click:Connect(cb)
	return btn
end

local function MakeSlider(parent, labelText, key, min, max, step)
	local row = New("Frame", { Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, parent)
	Corner(8, row)
	local lbl = Lbl({ Size = UDim2.new(1, -20, 0, 18), Position = UDim2.fromOffset(12, 4), Text = labelText .. ": " .. tostring(S[key]), TextSize = 12 }, row)
	local bar = New("Frame", { Size = UDim2.new(1, -24, 0, 6), Position = UDim2.fromOffset(12, 28), BackgroundColor3 = Color3.fromRGB(52, 58, 74), BorderSizePixel = 0 }, row)
	Corner(3, bar)
	local fill = New("Frame", { Size = UDim2.new((S[key] - min) / (max - min), 0, 1, 0), BackgroundColor3 = C.Accent, BorderSizePixel = 0 }, bar)
	Corner(3, fill)
	bar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			local x = math.clamp((i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
			local raw = min + (max - min) * x
			local val = math.floor(raw / step + 0.5) * step
			S[key] = val
			lbl.Text = labelText .. ": " .. tostring(val)
			fill.Size = UDim2.new(x, 0, 1, 0)
			SaveCfg()
		end
	end)
	return row
end

local function MakeInput(parent, labelText, key, placeholder)
	local row = New("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = C.Bg2, BorderSizePixel = 0 }, parent)
	Corner(8, row)
	Lbl({ Size = UDim2.fromOffset(120, 1), Position = UDim2.fromOffset(12, 0), Text = labelText, TextSize = 12 }, row)
	local box = New("TextBox", { Size = UDim2.new(1, -140, 1, -8), Position = UDim2.new(1, -132, 0, 4), BackgroundColor3 = C.Bg3, Text = tostring(S[key] or ""), PlaceholderText = placeholder or "", PlaceholderColor3 = C.Sub, TextColor3 = C.Text, TextSize = 12, Font = Enum.Font.GothamMedium, ClearTextOnFocus = false }, row)
	Corner(6, box)
	box.FocusLost:Connect(function()
		S[key] = box.Text
		SaveCfg()
	end)
	return row
end

local function MakeLabel(parent, text)
	return Lbl({ Size = UDim2.new(1, 0, 0, 20), Text = text, TextSize = 11, TextColor3 = C.Sub }, parent)
end

local function FireComm(...)
	local comm = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommF_")
	if not comm then return false end
	local ok, res = pcall(function() return comm:InvokeServer(...) end)
	return ok, res
end
local function GetChar()
	local c = LP.Character
	if not c then return nil, nil end
	return c, c:FindFirstChild("HumanoidRootPart")
end
local function GetTool()
	local c = LP.Character
	if c then local t = c:FindFirstChildOfClass("Tool") if t then return t end end
	return LP.Backpack:FindFirstChildOfClass("Tool")
end

local function FindEnemy(radius, filter)
	local char, hrp = GetChar()
	if not (char and hrp) then return nil, math.huge end
	local enemies = workspace:FindFirstChild("Enemies")
	if not enemies then return nil, math.huge end
	local best, bestD = nil, radius or math.huge
	for _, e in ipairs(enemies:GetChildren()) do
		local hh = e:FindFirstChildOfClass("Humanoid")
		local root = e:FindFirstChild("HumanoidRootPart")
		if hh and root and hh.Health > 0 then
			local okName = true
			if filter and filter ~= "" then okName = e.Name:lower():find(filter:lower(), 1, true) ~= nil end
			if okName then
				local d = (root.Position - hrp.Position).Magnitude
				if d < bestD then best = e bestD = d end
			end
		end
	end
	return best, bestD
end

local function AttackOnce(target)
	local char, hrp = GetChar()
	if not (char and hrp) then return end
	local root = target and target:FindFirstChild("HumanoidRootPart")
	if not root then return end
	hrp.CFrame = CFrame.lookAt(hrp.Position, root.Position)
	local tool = GetTool()
	if tool then
		pcall(function()
			VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		end)
		if tool:FindFirstChild("MouseClick") then pcall(function() tool.MouseClick:FireServer() end) end
	end
end

local function SendSkill(k)
	local tool = GetTool()
	if tool then
		pcall(function()
			VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		end)
		pcall(function() keypress(Enum.KeyCode[k]) end)
	end
end

-- Tabs

local Farm = MakeTab("FARM")
MakeLabel(Farm, "Auto farm level, quest, bone, berry, material")
MakeToggle(Farm, "Auto Farm Level", "FarmLevel")
MakeToggle(Farm, "Auto Accept Quest", "AutoQuest")
MakeToggle(Farm, "Auto Attack Nearest", "AutoAttack")
MakeToggle(Farm, "Auto Click", "AutoClick")
MakeToggle(Farm, "Auto Bone", "AutoBone")
MakeToggle(Farm, "Auto Berry", "AutoBerry")
MakeToggle(Farm, "Auto Material", "AutoMaterial")
MakeInput(Farm, "Material Name", "MaterialName", "Leather")
MakeToggle(Farm, "Auto Elite", "AutoElite")
MakeSlider(Farm, "Attack Delay", "AttackDelay", 0.05, 0.5, 0.01)
MakeSlider(Farm, "Radius", "Radius", 100, 600, 10)

local Combat = MakeTab("COMBAT")
MakeLabel(Combat, "Boss hunting, skills, bring mob")
MakeToggle(Combat, "Auto Boss", "AutoBoss")
MakeInput(Combat, "Boss Name", "BossName", "Bandit")
MakeToggle(Combat, "Bring Mobs", "BringMob")
MakeButton(Combat, "Attack Nearest", function()
	local t = FindEnemy(S.Radius) if t then AttackOnce(t) end
end)
MakeButton(Combat, "Skill Z", function() SendSkill("Z") end)
MakeButton(Combat, "Skill X", function() SendSkill("X") end)
MakeButton(Combat, "Skill C", function() SendSkill("C") end)
MakeButton(Combat, "Skill V", function() SendSkill("V") end)

local Mastery = MakeTab("MASTERY")
MakeLabel(Mastery, "Auto mastery")
MakeToggle(Mastery, "Auto Mastery", "AutoMastery")
MakeToggle(Mastery, "Skill Z", "SkillZ")
MakeToggle(Mastery, "Skill X", "SkillX")
MakeToggle(Mastery, "Skill C", "SkillC")
MakeToggle(Mastery, "Skill V", "SkillV")

local Fruit = MakeTab("FRUIT")
MakeLabel(Fruit, "Fruit store, random, buy")
MakeToggle(Fruit, "Auto Store Fruit", "AutoStoreFruit")
MakeToggle(Fruit, "Auto Random Fruit", "AutoRandomFruit")
MakeToggle(Fruit, "Auto Buy Fruit", "AutoBuyFruit")
MakeInput(Fruit, "Fruit Name", "FruitName", "Flame-Flame")

local Special = MakeTab("SPECIAL")
MakeLabel(Special, "Dojo, Draco, Tushita, Slap Dodge, Secret Quest")
MakeToggle(Special, "Auto Dojo Trainer", "AutoDojo")
MakeToggle(Special, "Auto Drago V3", "AutoDragoV3")
MakeToggle(Special, "Auto Dragon Hunter", "AutoDragonHunter")
MakeToggle(Special, "Auto Tushita Sword", "AutoTushita")
MakeToggle(Special, "Auto Slap Dodge", "AutoSlapDodge")
MakeToggle(Special, "Auto Secret Quest", "AutoSecretQuest")
MakeToggle(Special, "Auto Craft Enchant", "AutoCraftEnchant")

local Misc = MakeTab("MISC")
MakeLabel(Misc, "Movement, safety, ESP")
MakeToggle(Misc, "Anti AFK", "AntiAfk")
MakeToggle(Misc, "Noclip", "NoClip")
MakeToggle(Misc, "Auto Unseat", "NoSeat")
MakeToggle(Misc, "Auto Haki", "AutoHaki")
MakeToggle(Misc, "Auto Observation", "AutoObs")
MakeToggle(Misc, "Auto Race V3", "AutoRaceV3")
MakeToggle(Misc, "Auto Race V4", "AutoRaceV4")
MakeToggle(Misc, "ESP Enemies", "ESP")
MakeSlider(Misc, "ESP Distance", "ESPDist", 100, 1500, 50)

local Teleport = MakeTab("TELEPORT")
MakeLabel(Teleport, "Quick travel")
MakeButton(Teleport, "Spawn", function() FireComm("requestEntrance", Vector3.new(0, 0, 0)) end)
MakeButton(Teleport, "Bandit Quest", function()
	local c = workspace:FindFirstChild("Bandit Quest Giver")
	if c and c:FindFirstChild("HumanoidRootPart") then local _, hrp = GetChar() if hrp then hrp.CFrame = c.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0) end end
end)
MakeButton(Teleport, "Marine Quest", function()
	local c = workspace:FindFirstChild("Marine Leader")
	if c and c:FindFirstChild("HumanoidRootPart") then local _, hrp = GetChar() if hrp then hrp.CFrame = c.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0) end end
end)

local Config = MakeTab("CONFIG")
MakeLabel(Config, "Saved to " .. CFG_FILE)
MakeButton(Config, "Save Config", function() SaveCfg() print("[RK] saved") end)
MakeButton(Config, "Reload Config", function() LoadCfg() print("[RK] reloaded") end)
MakeButton(Config, "Unload Hub", function()
	pcall(function() gui:Destroy() end)
	env._RK_COMPLETED = nil
end)

SelectTab(S.SelectedTab or "FARM")

-- ESP (phần hoàn thiện của __RKCompactEsp)
local espFolder = New("Folder", { Name = "RKCompletedESP" }, gui)
local espCache = {}
local function UpdateESP()
	if not S.ESP then
		for obj, data in pairs(espCache) do pcall(function() obj:Destroy() end) espCache[obj] = nil end
		return
	end
	local char, hrp = GetChar()
	if not (char and hrp) then return end
	local enemies = workspace:FindFirstChild("Enemies")
	if not enemies then return end
	for _, e in ipairs(enemies:GetChildren()) do
		local hh = e:FindFirstChildOfClass("Humanoid")
		local root = e:FindFirstChild("HumanoidRootPart")
		if hh and root and hh.Health > 0 then
			local dist = (root.Position - hrp.Position).Magnitude
			if dist <= S.ESPDist then
				if not espCache[e] then
					local bill = New("BillboardGui", { Name = "ESP_" .. e.Name, Size = UDim2.fromOffset(120, 24), StudsOffset = Vector3.new(0, 3, 0), AlwaysOnTop = true, Adornee = root, Parent = espFolder })
					local lbl = New("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = e.Name, TextColor3 = C.Bad, TextSize = 12, Font = Enum.Font.GothamBold, Parent = bill })
					espCache[e] = { bill = bill, lbl = lbl }
				end
				local data = espCache[e]
				if data and data.lbl then data.lbl.Text = string.format("%s [%d]", e.Name, math.floor(dist)) end
			end
		end
	end
end

-- Loops

LP.Idled:Connect(function()
	if S.AntiAfk then
		pcall(function()
			VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			task.wait(0.5)
			VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		end)
	end
end)

RunService.Heartbeat:Connect(function()
	if not gui.Parent then return end
	statsLbl.Text = string.format("Lv %d", (function()
		local d = LP:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and l.Value or 0
	end)())

	if S.NoClip then
		local c = LP.Character
		if c then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
	end
	if S.NoSeat then
		local c = LP.Character
		local hh = c and c:FindFirstChildOfClass("Humanoid")
		if hh and hh.SeatPart then hh.Sit = false hh:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
	if S.AutoHaki then
		local char = LP.Character
		if char then
			local tool = char:FindFirstChildOfClass("Tool")
			if tool and tool:FindFirstChild("Buso") then pcall(function() tool.Buso:FireServer() end) end
		end
	end
	if S.AutoObs then
		local char = LP.Character
		if char then pcall(function() FireComm("Ken", true) end) end
	end
	if S.AutoRaceV3 then
		local char = LP.Character
		if char and char:FindFirstChild("Race") then
			pcall(function()
				VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			end)
		end
	end
	if S.AutoRaceV4 then
		local char = LP.Character
		if char and char:FindFirstChild("Race") then pcall(function() keypress(Enum.KeyCode.X) end) end
	end
	if S.AutoClick then
		local t = FindEnemy(S.Radius) if t then AttackOnce(t) end
	end
	if S.FarmLevel then
		local char, hrp = GetChar()
		if char and hrp then
			if S.AutoQuest then FireComm("GetCurrentQuest") end
			local e = FindEnemy(math.huge)
			if e then
				local root = e:FindFirstChild("HumanoidRootPart")
				if root then hrp.CFrame = root.CFrame + Vector3.new(0, 20, 0) end
			end
		end
	end
	if S.AutoBoss then
		local char, hrp = GetChar()
		if char and hrp then
			local e = FindEnemy(math.huge, S.BossName)
			if e then
				local root = e:FindFirstChild("HumanoidRootPart")
				if root then hrp.CFrame = root.CFrame + Vector3.new(0, 20, 0) end
			end
		end
	end
	if S.AutoChest then
		local char, hrp = GetChar()
		if char and hrp then
			for _, d in ipairs(workspace:GetDescendants()) do
				if d:IsA("BasePart") and d.Name:find("Chest") and d:FindFirstChild("TouchInterest") then hrp.CFrame = d.CFrame break end
			end
		end
	end
	if S.AutoEcto then
		local char, hrp = GetChar()
		if char and hrp then
			for _, d in ipairs(workspace:GetDescendants()) do
				if d:IsA("BasePart") and d.Name:find("Ectoplasm") then hrp.CFrame = d.CFrame break end
			end
		end
	end
	if S.AutoBerry then
		local char, hrp = GetChar()
		if char and hrp then
			for _, d in ipairs(workspace:GetDescendants()) do
				if d:IsA("BasePart") and d.Name:find("Berry") then hrp.CFrame = d.CFrame break end
			end
		end
	end
	if S.AutoBone then
		local char, hrp = GetChar()
		if char and hrp then
			local e = FindEnemy(math.huge, "Skeleton") or FindEnemy(math.huge, "Zombie") or FindEnemy(math.huge, "Mummy")
			if e then
				local root = e:FindFirstChild("HumanoidRootPart")
				if root then hrp.CFrame = root.CFrame + Vector3.new(0, 20, 0) end
			end
		end
	end
	if S.BringMob then
		local char, hrp = GetChar()
		if char and hrp then
			local e = FindEnemy(S.Radius)
			if e then
				local root = e:FindFirstChild("HumanoidRootPart")
				if root then pcall(function() root.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 10, 0)) end) end
			end
		end
	end
	if S.AutoSlapDodge then
		local pg = LP:FindFirstChild("PlayerGui")
		local fs = pg and pg:FindFirstChild("FishSlapMinigame")
		if fs and fs.Enabled then
			for _, child in ipairs(fs:GetChildren()) do
				if child:IsA("TextButton") and child.Visible and getconnections then
					for _, c in ipairs(getconnections(child.MouseButton1Click)) do pcall(function() c:Fire() end) end
				end
			end
			pcall(function() LP:WaitForChild("RemoteEvent"):FireServer("Jump", workspace:GetServerTimeNow()) end)
		end
	end
	if S.AutoDojo then _G.Dojoo = true end
	if S.AutoSecretQuest then _G.AutoHiddenQuest = true end
	if S.AutoTushita then _G.Auto_Tushita = true end
	if S.AutoDragoV3 then _G.DragoV3 = true end
	if S.AutoDragonHunter then _G.FarmBlazeEM = true end
	if S.AutoCraftEnchant then _G.AutoCraftEnchantScroll = true end
	UpdateESP()
end)

task.spawn(function()
	while gui.Parent do
		task.wait(S.AttackDelay)
		if S.AutoAttack then
			local t = FindEnemy(S.Radius)
			if t then AttackOnce(t) end
		end
	end
end)

task.spawn(function()
	while gui.Parent do
		task.wait(1)
		if S.AutoMastery then
			local t = FindEnemy(S.Radius)
			if t then
				if S.SkillZ then SendSkill("Z") end
				task.wait(0.15)
				if S.SkillX then SendSkill("X") end
				task.wait(0.15)
				if S.SkillC then SendSkill("C") end
				task.wait(0.15)
				if S.SkillV then SendSkill("V") end
			end
		end
		if S.AutoFish then
			pcall(function()
				VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			end)
		end
		if S.AutoSellFish then
			pcall(function()
				local rf = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("RFJobsRemoteFunction")
				if rf then rf:InvokeServer("FishingNPC", "SellFish") end
			end)
		end
		if S.AutoBuyBait then
			pcall(function()
				local rf = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("RFCraft")
				if rf then rf:InvokeServer("Craft", S.BaitName, {}) end
			end)
		end
		if S.AutoElite then
			local char, hrp = GetChar()
			if char and hrp then
				local e = FindEnemy(math.huge, "Diablo") or FindEnemy(math.huge, "Deandre") or FindEnemy(math.huge, "Urban")
				if e then
					local root = e:FindFirstChild("HumanoidRootPart")
					if root then hrp.CFrame = root.CFrame + Vector3.new(0, 20, 0) end
				end
			end
		end
		if S.AutoStoreFruit then pcall(function() FireComm("StoreFruit", S.FruitName) end) end
		if S.AutoRandomFruit then pcall(function() FireComm("Cousin", "Reroll") end) end
		if S.AutoBuyFruit then pcall(function() FireComm("BuyFruit", S.FruitName) end) end
		if S.AutoRaid then pcall(function() FireComm("Raids", "Request") end) end
		if S.AutoHop then
			task.wait(S.HopDelay)
			if S.AutoHop then pcall(function() TeleportService:Teleport(game.PlaceId, LP) end) end
		end
	end
end)
