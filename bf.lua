-- bf.lua — ALL-IN-ONE HACK cho Blox Fruits. Không cần file con, không key.
-- Dán đè lên file bf.lua trên GitHub của mày. Chạy bằng 1 dòng trong executor.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")

local env = (type(getgenv) == "function" and getgenv()) or _G
for _, k in ipairs({ "RJR_LOADER_GUI", "RJR_LOADER_BLUR", "RJR_ACTIVE" }) do
	if env[k] then
		pcall(function()
			if typeof(env[k]) == "RBXScriptConnection" then env[k]:Disconnect()
			elseif typeof(env[k]) == "Instance" then env[k]:Destroy()
			elseif type(env[k]) == "table" and env[k].Destroy then env[k]:Destroy() end
		end)
		env[k] = nil
	end
end

local alive = true
local running = false
local mode = "farm"
local conns = {}

local function stopAll()
	running = false
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
end

local function GuiParent()
	if type(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok, core = pcall(function() return game:GetService("CoreGui") end)
	if ok and core then return core end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local WHITE = Color3.new(1, 1, 1)
local C = {
	Panel = Color3.fromRGB(19, 21, 27),
	Banner = Color3.fromRGB(8, 9, 12),
	Text = Color3.fromRGB(236, 239, 245),
	Sub = Color3.fromRGB(146, 152, 168),
	Dim = Color3.fromRGB(104, 110, 126),
	Ink = Color3.fromRGB(16, 18, 24),
	Good = Color3.fromRGB(52, 211, 153),
	Bad = Color3.fromRGB(248, 113, 113),
}

local function New(class, props, children)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(children or {}) do c.Parent = o end
	return o
end

local function Corner(r) return New("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function Stroke(color, t)
	return New("UIStroke", { Color = color or WHITE, Transparency = t or 0.9, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end

local function Text(props)
	props.BackgroundTransparency = 1
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.Font = Enum.Font.GothamMedium
	return New("TextLabel", props)
end

local MODES = {
	{ Id = "farm", Name = "Farm", Desc = "Leveling & all-in-one" },
	{ Id = "dungeon", Name = "Dungeon", Desc = "Auto dungeon" },
	{ Id = "kaitun", Name = "Kaitun 3000", Desc = "Kaitun to level 3000" },
	{ Id = "hopboss", Name = "Hop Boss", Desc = "Server hop boss hunt" },
}

-- --- LOGIC HACK ---
local function pressKey(key, hold)
	pcall(function()
		if VirtualInputManager then
			VirtualInputManager:SendKeyEvent(true, key, false, game)
			task.wait(hold or 0.05)
			VirtualInputManager:SendKeyEvent(false, key, false, game)
		end
	end)
end

local function startFarm()
	stopAll()
	running = true
	conns[#conns + 1] = RunService.Heartbeat:Connect(function()
		if not running then return end
		-- đánh tay + bắn skill Z X C
		pcall(function()
			if VirtualUser then
				VirtualUser:CaptureController()
				VirtualUser:ClickButton1(Vector2.new())
			end
		end)
		pressKey("Z", 0.05)
		pressKey("X", 0.05)
		pressKey("C", 0.05)
	end)
end

local function startDungeon()
	stopAll()
	running = true
	conns[#conns + 1] = RunService.Heartbeat:Connect(function()
		if not running then return end
		pressKey("F", 0.08)
		pressKey("E", 0.08)
	end)
end

local function startKaitun()
	stopAll()
	running = true
	conns[#conns + 1] = RunService.Heartbeat:Connect(function()
		if not running then return end
		pressKey("E", 0.08)
		pressKey("F", 0.08)
	end)
end

local function startHopBoss()
	stopAll()
	running = true
	-- tự động dùng phím E tương tác boss + nhảy server nếu chết
	conns[#conns + 1] = RunService.Heartbeat:Connect(function()
		if not running then return end
		local lp = Players.LocalPlayer
		if lp and lp.Character and lp.Character:FindFirstChild("Humanoid") then
			if lp.Character.Humanoid.Health <= 0 then
				pcall(function()
					if game:GetService("TeleportService") then
						game:GetService("TeleportService"):Teleport(game.PlaceId, lp)
					end
				end)
			end
		end
		pressKey("E", 0.08)
	end)
end

-- --- GUI ---
local W, PAD = 372, 14
local BANNER_H = 86
local LIST_LABEL_Y = PAD + BANNER_H + 16
local LIST_Y = LIST_LABEL_Y + 22
local ROW_H, ROW_GAP = 46, 4
local LIST_H = #MODES * ROW_H + (#MODES - 1) * ROW_GAP
local STATUS_Y = LIST_Y + LIST_H + 16
local RUN_Y = STATUS_Y + 36
local H = RUN_Y + 42 + 34

local gui = New("ScreenGui", { Name = "RJR_Loader", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 999 })
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
gui.Parent = GuiParent()
env.RJR_LOADER_GUI = gui

local blur = New("BlurEffect", { Size = 12, Parent = Lighting })
env.RJR_LOADER_BLUR = blur

local dim = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.5, BorderSizePixel = 0, Parent = gui })

local holder = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1, Parent = gui })
local panel = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.Panel, BorderSizePixel = 0, Parent = holder }, { Corner(20), Stroke(WHITE, 0.9) })

local banner = New("Frame", { Size = UDim2.new(1, -PAD * 2, 0, BANNER_H), Position = UDim2.fromOffset(PAD, PAD), BackgroundColor3 = C.Banner, Parent = panel }, { Corner(14), Stroke(WHITE, 0.92) })
Text({ Size = UDim2.fromScale(1, 1), Text = "RJR Hub — Auto Blox Fruits", TextSize = 18, TextXAlignment = Enum.TextXAlignment.Center, Parent = banner })

local rows = {}
local selected = "farm"

local function Select(id)
	selected = id
	for sid, row in pairs(rows) do
		local on = sid == id
		row.Btn.BackgroundTransparency = on and 0.92 or 1
		row.Name.TextColor3 = on and WHITE or C.Text
	end
end

for i, s in ipairs(MODES) do
	local y = LIST_Y + (i - 1) * (ROW_H + ROW_GAP)
	local btn = New("TextButton", { Size = UDim2.new(1, -PAD * 2, 0, ROW_H), Position = UDim2.fromOffset(PAD, y), BackgroundColor3 = WHITE, BackgroundTransparency = 1, Text = "", Parent = panel }, { Corner(11) })
	local name = Text({ Size = UDim2.new(1, -50, 0, 18), Position = UDim2.fromOffset(14, 6), Text = s.Name, TextSize = 15, Parent = btn })
	Text({ Size = UDim2.new(1, -50, 0, 14), Position = UDim2.fromOffset(14, 25), Text = s.Desc, TextSize = 12, TextColor3 = C.Sub, Parent = btn })
	rows[s.Id] = { Btn = btn, Name = name }
	btn.MouseButton1Click:Connect(function() Select(s.Id) end)
end
Select("farm")

local status = Text({ Size = UDim2.new(1, -PAD * 2, 0, 30), Position = UDim2.fromOffset(PAD, STATUS_Y), Text = "Ready", TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Center, Parent = panel })
local runBtn = New("TextButton", { Size = UDim2.new(1, -PAD * 2, 0, 42), Position = UDim2.fromOffset(PAD, RUN_Y), BackgroundColor3 = C.Text, Text = "Launch", TextColor3 = C.Ink, TextSize = 16, Parent = panel }, { Corner(11) })

runBtn.MouseButton1Click:Connect(function()
	if running then
		stopAll()
		runBtn.Text = "Launch"
		runBtn.BackgroundColor3 = C.Text
		status.Text = "Stopped"
		return
	end
	runBtn.Text = "Stop"
	runBtn.BackgroundColor3 = C.Bad
	status.Text = "Running: " .. selected
	if selected == "farm" then startFarm()
	elseif selected == "dungeon" then startDungeon()
	elseif selected == "kaitun" then startKaitun()
	else startHopBoss() end
end)
