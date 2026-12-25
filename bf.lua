-- realkid_bundle_local.lua
-- Bản gộp RealKid Hub: bỏ reporter HTTP, không gọi IP ngoài.
-- Chọn script, tải thẳng từ CDN hoặc file local.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local genv = (type(getgenv) == "function" and getgenv()) or _G
if genv.__RealKidBundleGui then
    pcall(function() genv.__RealKidBundleGui:Destroy() end)
    genv.__RealKidBundleGui = nil
end

-- Endpoint hiện tại của RealKid (CDN công khai)
local CDN = "https://cdnrealkidhub.pages.dev/"

local SCRIPTS = {
    { Id = "bloxfruits",  Name = "BloxFruits",           Desc = "Menu chính Blox Fruits",     File = "BloxFruits.lua" },
    { Id = "kaitun",      Name = "Kaitun",               Desc = "Kaitun cơ bản",              File = "kaitun.lua" },
    { Id = "kaitunv4",    Name = "Kaitun V4",            Desc = "Kaitun V4",                  File = "kaitunv4.lua" },
    { Id = "dungeon",     Name = "Kaitun Dungeon",       Desc = "Kaitun dungeon",             File = "kaitundungeon.lua" },
    { Id = "levi",        Name = "Kaitun Leviathan",     Desc = "Kaitun leviathan",           File = "kaitunlevi.lua" },
    { Id = "halloween",   Name = "Kaitun Halloween",     Desc = "Event Halloween",            File = "RealKidHalloween.lua" },
    { Id = "hop",         Name = "Hop",                  Desc = "Server hop",                 File = "RealKidHop.lua" },
    { Id = "egg",         Name = "RealKid Egg",          Desc = "Script cho game Egg",        File = "RealKidEgg.lua" },
}

local C = {
    Panel = Color3.fromRGB(19, 21, 27),
    Banner = Color3.fromRGB(8, 9, 12),
    Text = Color3.fromRGB(236, 239, 245),
    Sub = Color3.fromRGB(146, 152, 168),
    Dim = Color3.fromRGB(104, 110, 126),
    Mark = Color3.fromRGB(196, 206, 232),
    Ink = Color3.fromRGB(16, 18, 24),
    Good = Color3.fromRGB(52, 211, 153),
    Bad = Color3.fromRGB(248, 113, 113),
    White = Color3.new(1, 1, 1),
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
local function Stroke(color, transparency)
    return New("UIStroke", { Color = color or C.White, Transparency = transparency or 0.9, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function Text(props)
    props.BackgroundTransparency = 1
    props.TextColor3 = props.TextColor3 or C.Text
    props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
    props.Font = Enum.Font.GothamMedium
    return New("TextLabel", props)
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

local W, PAD = 380, 14
local BANNER_H = 74
local LIST_LABEL_Y = PAD + BANNER_H + 14
local LIST_Y = LIST_LABEL_Y + 20
local ROW_H, ROW_GAP = 44, 4
local LIST_H = #SCRIPTS * ROW_H + (#SCRIPTS - 1) * ROW_GAP
local STATUS_Y = LIST_Y + LIST_H + 12
local RUN_Y = STATUS_Y + 36
local H = RUN_Y + 42 + 34

local gui = New("ScreenGui", { Name = "RealKidBundle", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999 })
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
gui.Parent = GuiParent()
genv.__RealKidBundleGui = gui

local blur = New("BlurEffect", { Size = 0, Parent = Lighting })
local dim = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = gui })
local holder = New("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(W, H),
    BackgroundTransparency = 1,
    Parent = gui,
})
local fitScale = New("UIScale", { Parent = holder })
local function Refit()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    fitScale.Scale = math.min(1, (vp.X - 24) / W, (vp.Y - 24) / H)
end
Refit()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Refit)
end

local panel = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.Panel, BorderSizePixel = 0, Parent = holder }, { Corner(18), Stroke(C.White, 0.9) })
local banner = New("Frame", {
    Size = UDim2.new(1, -PAD * 2, 0, BANNER_H),
    Position = UDim2.fromOffset(PAD, PAD),
    BackgroundColor3 = C.Banner,
    BorderSizePixel = 0,
    Parent = panel,
}, { Corner(12), Stroke(C.White, 0.92) })
Text({ Size = UDim2.fromScale(1, 1), Text = "REALKID", TextSize = 32, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Center, Parent = banner }).Font = Enum.Font.GothamBlack

local closeBtn = New("TextButton", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -8, 0, 8), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.5,
    Text = "X", TextColor3 = C.Sub, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false,
    Parent = banner,
}, { Corner(999) })

local dragging, dragStart, startPos
banner.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, input.Position, holder.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = (input.Position - dragStart) / fitScale.Scale
        holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

Text({ Size = UDim2.fromOffset(200, 14), Position = UDim2.fromOffset(PAD + 4, LIST_LABEL_Y), Text = "Chọn script", TextSize = 12, TextColor3 = C.Dim, Parent = panel })
Text({ AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(160, 14), Position = UDim2.new(1, -PAD - 4, 0, LIST_LABEL_Y), Text = "Blox Fruits", TextSize = 12, TextColor3 = C.Dim, TextXAlignment = Enum.TextXAlignment.Right, Parent = panel })

local rows, selected = {}, nil
local function Paint(row, on, hover, t)
    Tween(row.Btn, t, { BackgroundTransparency = on and 0.92 or (hover and 0.96 or 1) })
    Tween(row.Stroke, t, { Transparency = on and 0.86 or 1 })
    Tween(row.Name, t, { TextColor3 = on and C.White or C.Text })
end
local function Select(id, silent)
    selected = id
    for sid, row in pairs(rows) do Paint(row, sid == id, false, silent and 0 or 0.2) end
end

for i, s in ipairs(SCRIPTS) do
    local y = LIST_Y + (i - 1) * (ROW_H + ROW_GAP)
    local btn = New("TextButton", {
        Size = UDim2.new(1, -PAD * 2, 0, ROW_H),
        Position = UDim2.fromOffset(PAD, y),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        Parent = panel,
    }, { Corner(10) })
    local stroke = Stroke(C.White, 1); stroke.Parent = btn
    local name = Text({ Size = UDim2.new(1, -30, 0, 18), Position = UDim2.fromOffset(14, 5), Text = s.Name, TextSize = 15, Parent = btn })
    Text({ Size = UDim2.new(1, -30, 0, 14), Position = UDim2.fromOffset(14, 24), Text = s.Desc, TextSize = 12, TextColor3 = C.Sub, Parent = btn })
    rows[s.Id] = { Btn = btn, Stroke = stroke, Name = name }
    btn.MouseButton1Click:Connect(function() Select(s.Id) end)
    btn.MouseEnter:Connect(function() if selected ~= s.Id then Paint(rows[s.Id], false, true, 0.12) end end)
    btn.MouseLeave:Connect(function() if selected ~= s.Id then Paint(rows[s.Id], false, false, 0.2) end end)
end

local status = Text({
    Size = UDim2.new(1, -PAD * 2, 0, 26),
    Position = UDim2.fromOffset(PAD, STATUS_Y),
    Text = "",
    TextSize = 12,
    TextColor3 = C.Sub,
    TextXAlignment = Enum.TextXAlignment.Center,
    TextWrapped = true,
    Parent = panel,
})

local runBtn = New("TextButton", {
    Size = UDim2.new(1, -PAD * 2, 0, 42),
    Position = UDim2.fromOffset(PAD, RUN_Y),
    BackgroundColor3 = C.Text,
    Text = "Khởi chạy",
    TextColor3 = C.Ink,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    AutoButtonColor = false,
    Parent = panel,
}, { Corner(10) })

local function Close()
    pcall(function() blur:Destroy() end)
    pcall(function() gui:Destroy() end)
    genv.__RealKidBundleGui = nil
end

closeBtn.MouseButton1Click:Connect(Close)

local function Launch()
    local target
    for _, s in ipairs(SCRIPTS) do if s.Id == selected then target = s end end
    if not target then
        status.Text = "Hãy chọn script trước"
        status.TextColor3 = C.Bad
        return
    end
    Close()
    task.spawn(function()
        local url = CDN .. target.File
        local ok, err = pcall(function()
            local body = game:HttpGet(url)
            loadstring(body)()
        end)
        if not ok then
            warn("[RealKidBundle] " .. tostring(err))
            pcall(function()
                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "RealKid",
                    Text = "Không tải được " .. target.Name,
                    Duration = 5,
                })
            end)
        end
    end)
end

runBtn.MouseButton1Click:Connect(Launch)
Select(SCRIPTS[1].Id, true)

Tween(blur, 0.35, { Size = 12 })
Tween(dim, 0.35, { BackgroundTransparency = 0.5 })