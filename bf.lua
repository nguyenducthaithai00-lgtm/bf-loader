-- realkid_hub_local.lua
-- Bản gộp local của RealKid Hub. Không gửi HTTP ra server ngoài, không cần key.
-- Quét Elite / Rare Boss / Xmas / Castle / Mirage / Moon + ghi file local + panel.

local HttpService = game:GetService("HttpService")
local Players     = game:GetService("Players")
local Lighting    = game:GetService("Lighting")
local RS          = game:GetService("ReplicatedStorage")
local Workspace   = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local CONFIG = {
    SCAN_INTERVAL   = 5,
    REPOST_INTERVAL = 30,
    CASTLE_REPOST   = 10,
    CASTLE_RADIUS   = 1000,
    OUT_DIR         = "RealKidDumpLocal",
    OUT_JSON        = "RealKidDumpLocal/scan_dump.json",
    OUT_TXT         = "RealKidDumpLocal/scan_dump.txt",
    NOTE            = "local",
}

local genv = (type(getgenv) == "function" and getgenv()) or _G
if genv.BFReporter and genv.BFReporter.running then genv.BFReporter.stop = true end
genv.BFReporter = { running = true, stop = false }
local STATE = genv.BFReporter

local function ensureDir()
    if type(makefolder) == "function" and type(isfolder) == "function" then
        pcall(function()
            if not isfolder(CONFIG.OUT_DIR) then makefolder(CONFIG.OUT_DIR) end
        end)
    end
end

ensureDir()

local SEA = (function()
    local attr = Workspace:GetAttribute("MAP")
    if not attr then return nil end
    local digits = tostring(attr):match("%d+")
    return digits and tonumber(digits) or nil
end)()

local function isAlive(model)
    if not model then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0
end

local enemies = Workspace:FindFirstChild("Enemies")
local function enemiesFolder()
    if not enemies or not enemies.Parent then enemies = Workspace:FindFirstChild("Enemies") end
    return enemies
end

local function findAliveMob(name)
    local e = enemiesFolder()
    local hit = e and e:FindFirstChild(name)
    if hit and isAlive(hit) then return hit end
    hit = RS:FindFirstChild(name)
    if hit and isAlive(hit) then return hit end
    return nil
end

local RAID_CENTER = Vector3.new(-5545.9873046875, 314.0802307128906, -2964.34912109375)
local RAID_RADIUS_SQ = CONFIG.CASTLE_RADIUS * CONFIG.CASTLE_RADIUS

local function hasRaidMob(container)
    if not container then return false end
    for _, v in ipairs(container:GetChildren()) do
        if v:IsA("Model") then
            local hrp = v:FindFirstChild("HumanoidRootPart")
            if hrp then
                local d = hrp.Position - RAID_CENTER
                if (d.X * d.X + d.Y * d.Y + d.Z * d.Z) <= RAID_RADIUS_SQ
                   and not v:GetAttribute("IsBoss") and isAlive(v) then
                    return true
                end
            end
        end
    end
    return false
end

local function raidIsRunning()
    return hasRaidMob(enemiesFolder()) and hasRaidMob(RS)
end

local MOON_TEXTURES = {
    ["http://www.roblox.com/asset/?id=15493317929"] = "Blue Moon",
    ["http://www.roblox.com/asset/?id=9709149431"]  = "8/8",
    ["http://www.roblox.com/asset/?id=9709149052"]  = "7/8",
    ["http://www.roblox.com/asset/?id=9709143733"]  = "6/8",
    ["http://www.roblox.com/asset/?id=9709150401"]  = "5/8",
    ["http://www.roblox.com/asset/?id=9709135895"]  = "4/8",
    ["http://www.roblox.com/asset/?id=9709150086"]  = "2/8",
    ["http://www.roblox.com/asset/?id=9709139597"]  = "1/8",
    ["http://www.roblox.com/asset/?id=9709149680"]  = "0/8",
}

local function getMoon()
    if SEA ~= 3 then return "nil" end
    local sky = Lighting:FindFirstChild("Sky") or Lighting:FindFirstChild("Space_Skybox")
    if not sky then return "nil" end
    local tex = tostring(sky.MoonTextureId or ""):gsub("rbxassetid://", "http://www.roblox.com/asset/?id=")
    return MOON_TEXTURES[tex] or "nil"
end

local function getMoonPhase()
    local phase = Lighting:GetAttribute("MoonPhase")
    if not phase then return "Unknown" end
    if phase > 5 then return "Fake Moon" end
    if phase < 5 then return "Bad Moon" end
    if genv.isfmended then return "Ended" end
    return "Full Moon"
end

local NIGHT_START, NIGHT_END = 18, 6
local function isNight(clock) return (clock >= NIGHT_START) or (clock < NIGHT_END) end

local function getSecondsToNightStart()
    local now = Lighting.ClockTime
    if isNight(now) then return 0 end
    local delta = now < NIGHT_START and (NIGHT_START - now) or 0
    return math.floor((delta / 24) * 1200)
end

local function base()
    return {
        JobId     = tostring(game.JobId),
        PlaceId   = game.PlaceId,
        Sea       = SEA,
        Players   = #Players:GetPlayers() .. "/" .. Players.MaxPlayers,
        ClockTime = math.floor(Lighting.ClockTime),
        IsNight   = isNight(Lighting.ClockTime),
        Note      = CONFIG.NOTE,
    }
end

local ELITE = { "Diablo", "Urban", "Deandre" }
local RARE_BOSS = {
    "rip_indra True Form", "Dough King", "Cake Prince",
    "Soul Reaper", "Cursed Captain", "Darkbeard", "Cake Queen"
}
local XMAS = { "Raid Elf", "Greedy Elf", "Magic Elf", "Tree Elf", "Santa Claws", "Santa Claus", "Snowman", "Sweet Thief" }

local lastSent = {}
local function due(key, interval)
    local t = os.time()
    if lastSent[key] and (t - lastSent[key]) < interval then return false end
    lastSent[key] = t
    return true
end

local function collect()
    local out = {}

    for i = 1, #ELITE do
        local name = ELITE[i]
        if findAliveMob(name) and due("elite:" .. name, CONFIG.REPOST_INTERVAL) then
            local p = base(); p.Type = "Elite"; p.Elite = name
            out[#out + 1] = p
        end
    end

    for i = 1, #RARE_BOSS do
        local name = RARE_BOSS[i]
        if findAliveMob(name) and due("boss:" .. name, CONFIG.REPOST_INTERVAL) then
            local p = base(); p.Type = "Rare Boss"; p["Rare Boss"] = name
            out[#out + 1] = p
        end
    end

    for i = 1, #XMAS do
        local name = XMAS[i]
        if findAliveMob(name) and due("xmas:" .. name, CONFIG.REPOST_INTERVAL) then
            local p = base(); p.Type = "Xmas"; p.Mob = name
            out[#out + 1] = p
        end
    end

    if SEA == 3 and raidIsRunning() and due("castle", CONFIG.CASTLE_REPOST) then
        local p = base(); p.Type = "Castle"
        out[#out + 1] = p
    end

    local map = Workspace:FindFirstChild("Map")
    if map and map:FindFirstChild("MysticIsland") and due("mirage", CONFIG.REPOST_INTERVAL) then
        local p = base(); p.Type = "Mirage"; p.timetonight = getSecondsToNightStart()
        out[#out + 1] = p
    end

    if getMoon() == "8/8" and getMoonPhase() == "Full Moon" and due("moon", CONFIG.REPOST_INTERVAL) then
        local p = base(); p.Type = "Moon"; p.MoonPhase = "Full Moon"
        p.timetonight = getSecondsToNightStart()
        out[#out + 1] = p
    end

    return out
end

local function saveLocal(found)
    local payload = {
        time = os.time(),
        count = #found,
        events = found,
        env = {
            Sea = SEA, PlaceId = game.PlaceId, JobId = tostring(game.JobId),
            ClockTime = Lighting.ClockTime, IsNight = isNight(Lighting.ClockTime),
            Moon = getMoon(), MoonPhase = getMoonPhase(),
        },
    }
    local ok, enc = pcall(function() return HttpService:JSONEncode(payload) end)
    if ok and type(enc) == "string" and type(writefile) == "function" then
        pcall(writefile, CONFIG.OUT_JSON, enc)
    end
    local lines = { ("RealKid Local Scan — %s"):format(os.date("%Y-%m-%d %H:%M:%S")) }
    table.insert(lines, ("Sea: %s | Place: %s | Moon: %s (%s)"):format(tostring(SEA), tostring(game.PlaceId), getMoon(), getMoonPhase()))
    for _, e in ipairs(found) do
        table.insert(lines, ("  - %s: %s"):format(e.Type, tostring(e.Elite or e["Rare Boss"] or e.Mob or "")))
    end
    if type(writefile) == "function" then pcall(writefile, CONFIG.OUT_TXT, table.concat(lines, "\n")) end
    return payload
end

local function New(class, props, children)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = o end
    return o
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

if genv.__RealKidLocalGui then pcall(function() genv.__RealKidLocalGui:Destroy() end) end
local gui = New("ScreenGui", { Name = "RealKidLocal", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000 })
gui.Parent = GuiParent()
genv.__RealKidLocalGui = gui

local panel = New("Frame", {
    Size = UDim2.fromOffset(420, 320),
    Position = UDim2.new(0, 20, 0, 100),
    BackgroundColor3 = Color3.fromRGB(19, 21, 27),
    BorderSizePixel = 0,
    Parent = gui,
}, { New("UICorner", { CornerRadius = UDim.new(0, 12) }) })

local title = New("TextLabel", {
    Size = UDim2.new(1, -16, 0, 30),
    Position = UDim2.fromOffset(8, 4),
    BackgroundTransparency = 1,
    Text = "RealKid Hub Local",
    TextColor3 = Color3.fromRGB(236, 239, 245),
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = panel,
})

local content = New("TextBox", {
    Size = UDim2.new(1, -16, 1, -46),
    Position = UDim2.fromOffset(8, 36),
    BackgroundColor3 = Color3.fromRGB(8, 9, 12),
    BorderSizePixel = 0,
    Text = "Đang quét...",
    TextColor3 = Color3.fromRGB(200, 210, 230),
    Font = Enum.Font.Code,
    TextSize = 11,
    TextWrapped = true,
    ClearTextOnFocus = false,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    Parent = panel,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; dragStart = input.Position; startPos = panel.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStart
        panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

local function refresh()
    local ok, found = pcall(collect)
    if not ok then content.Text = "Scan lỗi: " .. tostring(found); return end
    local payload = saveLocal(found)
    local okJ, enc = pcall(function() return HttpService:JSONEncode(payload) end)
    content.Text = okJ and enc or "[]"
end

refresh()
task.spawn(function()
    while STATE.running and gui.Parent do
        task.wait(CONFIG.SCAN_INTERVAL)
        if STATE.stop then STATE.running = false; break end
        refresh()
    end
end)

print("[RealKidLocal] running — ghi: " .. CONFIG.OUT_JSON .. " / " .. CONFIG.OUT_TXT)
