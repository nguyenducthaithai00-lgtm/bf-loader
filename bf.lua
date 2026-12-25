-- bf.lua
-- Bản gộp local, GUI riêng, không key, không gửi HTTP ra IP ngoài.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local env = (type(getgenv) == "function" and getgenv()) or _G
if env.__BF_LOCAL_GUI then
    pcall(function() env.__BF_LOCAL_GUI:Destroy() end)
    env.__BF_LOCAL_GUI = nil
end

local CDN = "https://cdnrealkidhub.pages.dev/"

local SCRIPTS = {
    { Id = "bloxfruits", Name = "BloxFruits",       Desc = "Menu chính Blox Fruits",     File = "BloxFruits.lua",       Tag = "BF", Color = Color3.fromRGB(90, 170, 255) },
    { Id = "kaitun",     Name = "Kaitun",           Desc = "Kaitun cơ bản",              File = "kaitun.lua",           Tag = "KT", Color = Color3.fromRGB(170, 125, 255) },
    { Id = "kaitunv4",   Name = "Kaitun V4",        Desc = "Kaitun V4 team farm",        File = "kaitunv4.lua",         Tag = "V4", Color = Color3.fromRGB(80, 215, 200) },
    { Id = "dungeon",    Name = "Kaitun Dungeon",   Desc = "Kaitun dungeon",             File = "kaitundungeon.lua",    Tag = "DG", Color = Color3.fromRGB(255, 175, 95) },
    { Id = "levi",       Name = "Kaitun Leviathan", Desc = "Kaitun leviathan",           File = "kaitunlevi.lua",       Tag = "LV", Color = Color3.fromRGB(255, 215, 110) },
    { Id = "halloween",  Name = "Kaitun Halloween", Desc = "Event Halloween",            File = "RealKidHalloween.lua", Tag = "HW", Color = Color3.fromRGB(255, 115, 75) },
    { Id = "hop",        Name = "Hop",              Desc = "Server hop",                 File = "RealKidHop.lua",       Tag = "HP", Color = Color3.fromRGB(100, 210, 120) },
    { Id = "egg",        Name = "RealKid Egg",      Desc = "Script cho game Egg",        File = "RealKidEgg.lua",       Tag = "EG", Color = Color3.fromRGB(255, 135, 180) },
}

local C = {
    bg      = Color3.fromRGB(12, 14, 18),
    side    = Color3.fromRGB(18, 21, 27),
    card    = Color3.fromRGB(24, 28, 36),
    cardOn  = Color3.fromRGB(34, 40, 52),
    line    = Color3.fromRGB(40, 46, 58),
    text    = Color3.fromRGB(237, 241, 247),
    sub     = Color3.fromRGB(140, 148, 164),
    dim     = Color3.fromRGB(94, 102, 118),
    accent  = Color3.fromRGB(88, 166, 255),
    good    = Color3.fromRGB(56, 211, 159),
    bad     = Color3.fromRGB(248, 113, 113),
    ink     = Color3.fromRGB(12, 14, 18),
    white   = Color3.new(1, 1, 1),
}

local function New(class, props, children)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = o end
    return o
end

local function Tween(o, t, props, style, dir)
    local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function Corner(r) return New("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function Stroke(color, trans)
    return New("UIStroke", { Color = color or C.white, Transparency = trans or 0.9, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function Label(props)
    local defaults = {
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextColor3 = C.text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Text = "",
    }
    for k, v in pairs(props or {}) do defaults[k] = v end
    return New("TextLabel", defaults)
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

local gui = New("ScreenGui", {
    Name = "BF_Local_UI",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 1000,
})
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
gui.Parent = GuiParent()
env.__BF_LOCAL_GUI = gui

local blur = New("BlurEffect", { Size = 0, Parent = Lighting })
local dim = New("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = gui,
})

local W, H = 420, 520
local root = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(W, H),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    Parent = gui,
}, { Corner(18), Stroke(C.white, 0.92) })

local fit = New("UIScale", { Parent = root })
local function refit()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    fit.Scale = math.min(1, (vp.X - 24) / W, (vp.Y - 24) / H)
end
refit()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end

-- Header
local header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = C.side,
    BorderSizePixel = 0,
    Parent = root,
}, { Corner(18) })
Label({
    Text = "BF LOCAL",
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    Size = UDim2.fromOffset(200, 24),
    Position = UDim2.fromOffset(16, 8),
    TextColor3 = C.text,
    Parent = header,
})
Label({
    Text = "Chọn script · không key · không server ngoài",
    TextSize = 11,
    Size = UDim2.fromOffset(300, 16),
    Position = UDim2.fromOffset(16, 30),
    TextColor3 = C.sub,
    Parent = header,
})

local closeBtn = New("TextButton", {
    AnchorPoint = Vector2.new(1, 0),
    Size = UDim2.fromOffset(28, 28),
    Position = UDim2.new(1, -12, 0, 12),
    BackgroundColor3 = C.card,
    Text = "X",
    TextColor3 = C.sub,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    AutoButtonColor = false,
    Parent = header,
}, { Corner(999) })
closeBtn.MouseEnter:Connect(function() Tween(closeBtn, 0.15, { BackgroundColor3 = C.cardOn, TextColor3 = C.white }) end)
closeBtn.MouseLeave:Connect(function() Tween(closeBtn, 0.15, { BackgroundColor3 = C.card, TextColor3 = C.sub }) end)

-- Kéo thả
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, input.Position, root.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - dragStart
        root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- Danh sách
local listFrame = New("ScrollingFrame", {
    Size = UDim2.new(1, -24, 1, -156),
    Position = UDim2.fromOffset(12, 62),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = C.line,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    Parent = root,
})
local layout = New("UIListLayout", {
    FillDirection = Enum.FillDirection.Vertical,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 6),
    Parent = listFrame,
})

local selected = SCRIPTS[1].Id
local rows = {}

local function paint(id)
    for _, s in ipairs(SCRIPTS) do
        local r = rows[s.Id]
        local on = s.Id == id
        Tween(r.btn, 0.18, { BackgroundColor3 = on and C.cardOn or C.card })
        Tween(r.stroke, 0.18, { Color = on and s.Color or C.line, Transparency = on and 0.35 or 0.9 })
        Tween(r.name, 0.18, { TextColor3 = on and C.white or C.text })
        Tween(r.dot, 0.18, { BackgroundTransparency = on and 0 or 1 })
    end
end

for i, s in ipairs(SCRIPTS) do
    local btn = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = C.card,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = i,
        Parent = listFrame,
    }, { Corner(12) })
    local stroke = Stroke(C.line, 0.9); stroke.Parent = btn

    local badge = New("Frame", {
        Size = UDim2.fromOffset(34, 34),
        Position = UDim2.fromOffset(10, 9),
        BackgroundColor3 = s.Color,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Parent = btn,
    }, { Corner(10) })
    Label({
        Size = UDim2.fromScale(1, 1),
        Text = s.Tag,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = C.white,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = badge,
    })

    local name = Label({
        Size = UDim2.new(1, -100, 0, 18),
        Position = UDim2.fromOffset(54, 8),
        Text = s.Name,
        TextSize = 14,
        Font = Enum.Font.GothamSemiBold,
        Parent = btn,
    })
    Label({
        Size = UDim2.new(1, -100, 0, 14),
        Position = UDim2.fromOffset(54, 28),
        Text = s.Desc,
        TextSize = 11,
        TextColor3 = C.sub,
        Parent = btn,
    })

    local dot = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(8, 8),
        Position = UDim2.new(1, -20, 0.5, 0),
        BackgroundColor3 = s.Color,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = btn,
    }, { Corner(999) })

    rows[s.Id] = { btn = btn, stroke = stroke, name = name, dot = dot }
    btn.MouseButton1Click:Connect(function()
        selected = s.Id
        paint(selected)
    end)
    btn.MouseEnter:Connect(function()
        if selected ~= s.Id then Tween(btn, 0.12, { BackgroundColor3 = C.cardOn }) end
    end)
    btn.MouseLeave:Connect(function()
        if selected ~= s.Id then Tween(btn, 0.15, { BackgroundColor3 = C.card }) end
    end)
end
paint(selected)

-- Bottom bar
local bottom = New("Frame", {
    Size = UDim2.new(1, -24, 0, 76),
    Position = UDim2.new(0, 12, 1, -88),
    BackgroundTransparency = 1,
    Parent = root,
})
local status = Label({
    Size = UDim2.new(1, 0, 0, 22),
    Position = UDim2.fromOffset(0, 0),
    Text = "Sẵn sàng",
    TextSize = 12,
    TextColor3 = C.sub,
    TextXAlignment = Enum.TextXAlignment.Center,
    Parent = bottom,
})
local runBtn = New("TextButton", {
    Size = UDim2.new(1, 0, 0, 46),
    Position = UDim2.fromOffset(0, 26),
    BackgroundColor3 = C.accent,
    Text = "Khởi chạy",
    TextColor3 = C.ink,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    AutoButtonColor = false,
    Parent = bottom,
}, { Corner(12) })
runBtn.MouseEnter:Connect(function() Tween(runBtn, 0.15, { BackgroundColor3 = C.white }) end)
runBtn.MouseLeave:Connect(function() Tween(runBtn, 0.18, { BackgroundColor3 = C.accent }) end)

local function closeUI()
    Tween(dim, 0.25, { BackgroundTransparency = 1 })
    Tween(blur, 0.25, { Size = 0 })
    task.delay(0.3, function()
        pcall(function() blur:Destroy() end)
        pcall(function() gui:Destroy() end)
        env.__BF_LOCAL_GUI = nil
    end)
end
closeBtn.MouseButton1Click:Connect(closeUI)

local function launch()
    local target
    for _, s in ipairs(SCRIPTS) do
        if s.Id == selected then target = s end
    end
    if not target then return end
    status.Text = "Đang tải " .. target.Name .. "..."
    status.TextColor3 = C.accent
    closeUI()

    task.spawn(function()
        local url = CDN .. target.File
        local ok, err = pcall(function()
            local body = game:HttpGet(url)
            if type(body) ~= "string" or #body == 0 then error("file rỗng") end
            loadstring(body)()
        end)
        if not ok then
            warn("[BF Local] " .. tostring(err))
            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "BF Local",
                    Text = "Không tải được " .. target.Name,
                    Duration = 5,
                })
            end)
        end
    end)
end
runBtn.MouseButton1Click:Connect(launch)

Tween(blur, 0.35, { Size = 14 })
Tween(dim, 0.35, { BackgroundTransparency = 0.5 })
