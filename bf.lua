-- bf.lua — v5, không key. Có fallback luarmor khi GitHub 404.
-- Sửa 1 chỗ duy nhất: SCRIPTS.Url
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local CONFIG_DIR = "RJR_HUB"
local LAST_FILE = CONFIG_DIR .. "/loader_last.txt"
local LANG_FILE = CONFIG_DIR .. "/language.txt"

-- CHÚ Ý: 2 link trên (github raw + luarmor) chạy song song.
-- Nếu github 404 -> tự động thử link luarmor gốc.
local SCRIPTS = {
	{ Id = "farm", Name = "Farm", Desc = "Leveling & all-in-one", Icon = "F",
		Color = Color3.fromRGB(90, 170, 255),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/farm.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/0c798bef01ff2bf1db2c33d1bfe675df.lua" },
	{ Id = "dungeon", Name = "Dungeon", Desc = "Auto dungeon", Icon = "D",
		Color = Color3.fromRGB(170, 125, 255),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/dungeon.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/00822ba253933e672aff8de95faca76e.lua" },
	{ Id = "kaitun", Name = "Kaitun 3000", Desc = "Kaitun to level 3000", Icon = "K",
		Color = Color3.fromRGB(255, 175, 95),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/kaitun.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/b4b08f554aa8f27eee7b28363698a439.lua" },
	{ Id = "kaitunv4", Name = "Kaitun V4", Desc = "Kaitun V4 team farm", Icon = "V",
		Color = Color3.fromRGB(80, 215, 200),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/kaitunv4.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/f2e422bd0a87d4b6dd20e4928ddfed4d.lua" },
	{ Id = "godmax", Name = "Kaitun GodMax", Desc = "Kaitun to Godhuman", Icon = "G",
		Color = Color3.fromRGB(255, 215, 110),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/godmax.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/580ebfe220a14288d26b374b1134ea80.lua" },
	{ Id = "hopboss", Name = "Hop Boss", Desc = "Server hop boss hunt", Icon = "H",
		Color = Color3.fromRGB(255, 105, 150),
		Url = "https://raw.githubusercontent.com/nguyenducthaithai00-lgtm/bf-loader/main/hopboss.lua",
		Fallback = "https://api.luarmor.net/files/v4/loaders/96ec0064df14108352b7e0928142b611.lua" },
}

local env = (type(getgenv) == "function" and getgenv()) or _G
for _, k in ipairs({ "RJR_LOADER_GUI", "RJR_LOADER_BLUR" }) do
	if env[k] then
		pcall(function() env[k]:Destroy() end)
		env[k] = nil
	end
end

local function Trim(s)
	if type(s) ~= "string" then return "" end
	return (s:match("^%s*(.-)%s*$"))
end

local function ReadFile(path)
	if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
	local ok, raw = pcall(function()
		return isfile(path) and readfile(path) or nil
	end)
	if not ok then return nil end
	raw = Trim(raw)
	return raw ~= "" and raw or nil
end

local function WriteFile(path, text)
	if type(writefile) ~= "function" then return end
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
			makefolder(CONFIG_DIR)
		end
		writefile(path, text)
	end)
end

local LANG_OPTIONS = {
	{ Code = "", Label = "Auto" },
	{ Code = "en", Label = "English" },
	{ Code = "zh", Label = "中文" },
	{ Code = "es", Label = "Español" },
	{ Code = "th", Label = "ไทย" },
	{ Code = "vi", Label = "Tiếng Việt" },
}

local language = type(env.RJR_Language) == "string" and env.RJR_Language or ReadFile(LANG_FILE) or ""
env.RJR_Language = language ~= "" and language or nil

local ZH = {
	["Auto"] = "默认",
	["Leveling & all-in-one"] = "练级与全功能",
	["Auto dungeon"] = "自动地牢",
	["Kaitun to level 3000"] = "开荒到 3000 级",
	["Kaitun V4 team farm"] = "V4 三人队伍挂机",
	["Kaitun to Godhuman"] = "开荒到神人拳",
	["Server hop boss hunt"] = "换服打 Boss",
	["Select script"] = "选择脚本",
	["Language"] = "语言",
	["Copied"] = "已复制",
	["Join our Discord"] = "加入 Discord",
	["Link copied"] = "链接已复制",
	["Launch"] = "启动",
	["Launching…"] = "启动中…",
	["Discord link copied, paste it in your browser"] = "Discord 链接已复制，请粘贴到浏览器",
	["Select a script first"] = "请先选择脚本",
	["Failed to load %s. Re-run the loader."] = "%s 加载失败，请重新执行加载器",
}

local XL = {
	["Auto"] = { "Auto", "อัตโนมัติ", "Mặc định" },
	["Leveling & all-in-one"] = { "Subir nivel y todo en uno", "ฟาร์มเลเวลและครบทุกฟังก์ชัน", "Cày cấp và đa năng" },
	["Auto dungeon"] = { "Mazmorra automática", "ดันเจี้ยนอัตโนมัติ", "Tự động phó bản" },
	["Kaitun to level 3000"] = { "Kaitun hasta nivel 3000", "ไคตุนถึงเลเวล 3000", "Kaitun đến cấp 3000" },
	["Kaitun V4 team farm"] = { "Farm V4 en equipo", "ฟาร์ม V4 แบบทีม", "Farm V4 theo đội" },
	["Kaitun to Godhuman"] = { "Kaitun hasta Godhuman", "ไคตุนจนได้ Godhuman", "Kaitun đến Godhuman" },
	["Server hop boss hunt"] = { "Cambiar de servidor para cazar jefes", "ย้ายเซิร์ฟล่าบอส", "Đổi máy chủ săn boss" },
	["Select script"] = { "Elige un script", "เลือกสคริปต์", "Chọn script" },
	["Language"] = { "Idioma", "ภาษา", "Ngôn ngữ" },
	["Copied"] = { "Copiado", "คัดลอกแล้ว", "Đã chép" },
	["Join our Discord"] = { "Únete a nuestro Discord", "เข้าร่วม Discord ของเรา", "Tham gia Discord" },
	["Link copied"] = { "Enlace copiado", "คัดลอกลิงก์แล้ว", "Đã sao chép liên kết" },
	["Launch"] = { "Iniciar", "เริ่ม", "Khởi chạy" },
	["Launching…"] = { "Iniciando…", "กำลังเริ่ม…", "Đang khởi chạy…" },
	["Discord link copied, paste it in your browser"] = { "Enlace de Discord copiado, pégalo en tu navegador", "คัดลอกลิงก์ Discord แล้ว วางในเบราว์เซอร์", "Đã chép liên kết Discord, dán vào trình duyệt" },
	["Select a script first"] = { "Primero elige un script", "กรุณาเลือกสคริปต์ก่อน", "Hãy chọn script trước" },
	["Failed to load %s. Re-run the loader."] = { "No se pudo cargar %s. Ejecuta el cargador otra vez.", "โหลด %s ไม่สำเร็จ รันตัวโหลดอีกครั้ง", "Không tải được %s. Hãy chạy lại loader." },
}

local XL_COLUMN = { es = 1, th = 2, vi = 3 }

local function Tr(text, ...)
	local out
	if language == "zh" then
		out = ZH[text]
	elseif XL_COLUMN[language] and XL[text] then
		out = XL[text][XL_COLUMN[language]]
	end
	out = out or text
	if select("#", ...) > 0 then out = out:format(...) end
	return out
end

local localized = {}
local function Render(obj, entry)
	local args = {}
	for i, v in ipairs(entry.Args) do
		args[i] = type(v) == "function" and v() or v
	end
	obj[entry.Prop] = Tr(entry.Text, table.unpack(args))
end
local function Say(obj, text, ...)
	local entry = { Prop = "Text", Text = text, Args = { ... } }
	localized[obj] = entry
	Render(obj, entry)
end

local function SetLanguage(code)
	language = code
	env.RJR_Language = code ~= "" and code or nil
	WriteFile(LANG_FILE, code)
	for obj, entry in pairs(localized) do Render(obj, entry) end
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
	Mark = Color3.fromRGB(196, 206, 232),
	Ink = Color3.fromRGB(16, 18, 24),
	Good = Color3.fromRGB(52, 211, 153),
	Bad = Color3.fromRGB(248, 113, 113),
}

local function Face(weight)
	local ok, f = pcall(function()
		return Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight[weight or "Medium"])
	end)
	return ok and f or nil
end
local FONT = { Medium = Face("Medium"), SemiBold = Face("SemiBold"), Bold = Face("Bold") }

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

local function Set(o, t, props, style)
	if t <= 0 then
		for k, v in pairs(props) do o[k] = v end
	else
		Tween(o, t, props, style)
	end
end

local function Corner(r) return New("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function Stroke(color, transparency)
	return New("UIStroke", {
		Color = color or WHITE,
		Transparency = transparency or 0.9,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function Text(props)
	props.BackgroundTransparency = 1
	props.TextColor3 = props.TextColor3 or C.Text
	props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
	props.Font = Enum.Font.GothamMedium
	local face = FONT[props.Weight or "Medium"]
	props.Weight = nil
	local label = New("TextLabel", props)
	if face then label.FontFace = face end
	return label
end

local alive = true

local DISCORD_URL = "https://discord.gg/rjrhub"
local DISCORD_ICON_B64 = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAElUlEQVR42u2aUWtdRRCAv7P3GGkIjREt1bYpEbQVWgxWbCV5EVoV8S3UHxDf+1IU3/si8Z8Eig8VkSJIQbERDRUFjT6I1mKqUi2Uprb3nvFlJky3e+6555zb9hYzsNx7d3dmZ3ZnZmdmbyYiPMgQeMBhS4D7DXlDvCxqAvRq0ug4XN/qMVLDiIO2JszWFarQNpQTMDXzRB8CdgPPAk8CfwMfJE7IQ7zDC8CjwEXge+A34FbJuo1PoON2e1YXnQX2A9PAmI79AzwOdGuo7p/AI/r7JvAr8ANwATitnzEPtQQIKv0c8C7wesLojeFLwBFl5AngKeAZYELHrwE/Ar/oTo8B54FdJZpQAB8B7wGfO17uBBFJtY5+npLb4ZaIdEWkJyJFNHZVRK5INVzRuR4KpdnVNTycini6rQ3CfFdbHTBGfGtCo1slRKxCpm+HgK9URToJg0wepjPgYczDebwceAH4OraJUEJ8qY83qbobhjUvnrsU8XiHEZtkLwIrajSjclMbL4eBL/0phEhagEWVsmB0oFCeFmP1sxOwK30C+AnYOaInsA48rW45AyQ49QE4qsz3RizQC8rTTuVxk+cQGcbxpkHVPQDj67jnOehRmKua19+jGGYbr/PKaw/IgjOI/Xq1Sw03dy/B7HSX8ooJYPr/qnNP2YCG1dVWNDTMOvimKR3lFaDjg6SjNW5I8wq5tlBTiKb4WcRrYW50AvgZeGwAFbLxVeATR/D5AdWvDb6N/wXMANcsKJrToKnXJ7gqXBR6IhEEnojmDBtfIh7nfDR60oXL/aLDODLMtaUi2GHjS8TjSS/AcoUAtiN/iMi4Lhjc7gXtG9c5Eu1iW/yUAMsisunvZyrKLGZg54HriVzVvl/XOWXjTfFTOfqM/ZjS/LafB7Kb+XKfcNj6LyfC3rb4KU80DUwFTdJ3VHgA69/TJ1K1iHFPYjPa4qcutB3AbNDsq6p8Ycd2RE/MB4D++5TOidWxLX6ZSh8KTn0GuQUntVJQuPjJ4pJCxyYTt3lb/DKYRkTODOC6Yh/8vohsd15ku/ZV3SVt8WOXfCYTkW+BAzUSGJt3CfhM++Y1yBqERlt8T+O7TER+10ShThTai3S4rO9u4Ruv63nD0LkT1UpDjcWHgb9pWzmw4QhlDZOMrEWC0iT7s+xsIwDnlFid2Fxcud2Y6DpvIiU45n26Tg182b5ODhGAc5mI7AaWgZcifaxKLS/q1T+pNpRarIjeFmJYB64C4+4C61dW8Wr2BfCm5QNjwGtaOFoA9kWIPncOwKfAG1qNHtf5zwGv6M2+F3g4YuJfrU5fAM4C3wBrugljwIfAy7pmx52Y38g1Lb2vAB8DNxGRLIrLt4nIWyKymogCN9RPL+rcvKQ4vFdEjonI29qOaV+qwmw0FpX2RiIqXlWetkW42eYXF5/7vgUROSsiNyKCBx1OpuFwXlYCTwiYK46ncTBa44auvRBtcu5wkg8cmSskGezT4z2sz0FLfTxI/ADIAA95RusdfbZaUTVdS7heqfvEdD/rpN72Wr1ShqiKd7dfKRn0pTLb+q/ElgD/cwH+A+5woRgOqVBwAAAAAElFTkSuQmCC"
local function DecodeBase64(data)
	local native = (crypt and (crypt.base64decode or crypt.base64_decode)) or base64_decode
	if type(native) == "function" then
		local ok, out = pcall(native, data)
		if ok and type(out) == "string" and #out > 0 then return out end
	end
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local values = {}
	for i = 1, #alphabet do values[alphabet:sub(i, i)] = i - 1 end
	local out = {}
	for i = 1, #data, 4 do
		local c3, c4 = data:sub(i + 2, i + 2), data:sub(i + 3, i + 3)
		local n = (values[data:sub(i, i)] or 0) * 262144 + (values[data:sub(i + 1, i + 1)] or 0) * 4096
			+ (values[c3] or 0) * 64 + (values[c4] or 0)
		out[#out + 1] = string.char(math.floor(n / 65536) % 256)
		if c3 ~= "=" and c3 ~= "" then out[#out + 1] = string.char(math.floor(n / 256) % 256) end
		if c4 ~= "=" and c4 ~= "" then out[#out + 1] = string.char(n % 256) end
	end
	return table.concat(out)
end
local function DiscordIconAsset()
	local loader = getcustomasset or getsynasset
	if type(loader) ~= "function" or type(writefile) ~= "function" then return nil end
	local ok, asset = pcall(function()
		local path = CONFIG_DIR .. "/discord_icon_v1.png"
		if not (type(isfile) == "function" and isfile(path)) then
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
				makefolder(CONFIG_DIR)
			end
			writefile(path, DecodeBase64(DISCORD_ICON_B64))
		end
		return loader(path)
	end)
	return ok and type(asset) == "string" and asset ~= "" and asset or nil
end
local DISCORD_ICON = DiscordIconAsset()

do
	if not RJRBanner then
		local ok, mod = pcall(function()
			return loadstring(game:HttpGet("https://rjr-loader.top/script/icon"))()
		end)
		if ok and type(mod) == "table" and type(mod.Mount) == "function" then
			RJRBanner = mod
		end
	end
	local assets = {}
	if RJRBanner then
		for _, fn in ipairs({ "Asset", "TextAsset" }) do
			local ok, a = pcall(RJRBanner[fn])
			if ok and type(a) == "string" and a ~= "" then table.insert(assets, a) end
		end
	end
	if DISCORD_ICON then table.insert(assets, DISCORD_ICON) end
	if #assets > 0 then
		local done = false
		task.spawn(function()
			pcall(function() game:GetService("ContentProvider"):PreloadAsync(assets) end)
			done = true
		end)
		local t0 = os.clock()
		while not done and os.clock() - t0 < 3 do task.wait() end
	end
end

local W, PAD = 372, 14
local BANNER_H = math.floor((W - PAD * 2) / 4 + 0.5)
local LIST_LABEL_Y = PAD + BANNER_H + 16
local LIST_Y = LIST_LABEL_Y + 22
local ROW_H, ROW_GAP = 46, 4
local LIST_H = #SCRIPTS * ROW_H + (#SCRIPTS - 1) * ROW_GAP
local LANG_Y = LIST_Y + LIST_H + 12
local LANG_H = 60
local DISCORD_Y = LANG_Y + 18 + LANG_H + 14
local STATUS_Y = DISCORD_Y + 38 + 8
local RUN_Y = STATUS_Y + 38
local H = RUN_Y + 42 + 34

local gui = New("ScreenGui", {
	Name = "RJR_Loader",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
if syn and syn.protect_gui then pcall(syn.protect_gui, gui) end
gui.Parent = GuiParent()
env.RJR_LOADER_GUI = gui

local blur = New("BlurEffect", { Size = 0, Name = "RJR_LoaderBlur", Parent = Lighting })
env.RJR_LOADER_BLUR = blur

local dim = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Parent = gui,
})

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

local win = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Parent = holder,
})
local winScale = New("UIScale", { Scale = 0.95, Parent = win })

New("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 8),
	Size = UDim2.new(1, 24, 1, 24),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.6,
	BorderSizePixel = 0,
	Parent = win,
}, { Corner(28) })

local panel = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = C.Panel,
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	Parent = win,
}, { Corner(20), Stroke(WHITE, 0.9) })

local banner = New("ImageLabel", {
	Size = UDim2.new(1, -PAD * 2, 0, BANNER_H),
	Position = UDim2.fromOffset(PAD, PAD),
	BackgroundColor3 = C.Banner,
	BackgroundTransparency = 0,
	Image = "",
	ScaleType = Enum.ScaleType.Crop,
	ZIndex = 2,
	Parent = panel,
}, { Corner(14), Stroke(WHITE, 0.92) })

local closeBtn = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Size = UDim2.fromOffset(26, 26),
	Position = UDim2.new(1, -8, 0, 8),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.55,
	Text = "",
	AutoButtonColor = false,
	ZIndex = 10,
	Parent = banner,
}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
local closeX = New("ImageLabel", {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(12, 12),
	Position = UDim2.fromScale(0.5, 0.5),
	BackgroundTransparency = 1,
	Image = "rbxassetid://110786993356448",
	ImageColor3 = C.Sub,
	ScaleType = Enum.ScaleType.Fit,
	ZIndex = 11,
	Parent = closeBtn,
})
closeBtn.MouseEnter:Connect(function()
	Tween(closeBtn, 0.2, { BackgroundTransparency = 0.3 })
	Tween(closeX, 0.2, { ImageColor3 = WHITE })
end)
closeBtn.MouseLeave:Connect(function()
	Tween(closeBtn, 0.2, { BackgroundTransparency = 0.55 })
	Tween(closeX, 0.2, { ImageColor3 = C.Sub })
end)

do
	local dragging, dragStart, startPos
	banner.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, holder.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = (input.Position - dragStart) / fitScale.Scale
			holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local function SectionLabel(text, y)
	local label = Text({
		Size = UDim2.fromOffset(200, 14),
		Position = UDim2.fromOffset(PAD + 4, y),
		Weight = "SemiBold",
		TextSize = 12,
		TextColor3 = C.Dim,
		Parent = panel,
	})
	Say(label, text)
	return label
end

SectionLabel("Select script", LIST_LABEL_Y)
Text({
	AnchorPoint = Vector2.new(1, 0),
	Size = UDim2.fromOffset(160, 14),
	Position = UDim2.new(1, -PAD - 4, 0, LIST_LABEL_Y),
	Text = "Blox Fruits",
	TextSize = 12,
	TextColor3 = C.Dim,
	TextXAlignment = Enum.TextXAlignment.Right,
	Parent = panel,
})

local rows = {}
local selected

local function Paint(row, on, hover, t)
	Set(row.Btn, t, { BackgroundTransparency = on and 0.92 or (hover and 0.96 or 1) })
	Set(row.Stroke, t, { Transparency = on and 0.86 or 1 })
	Set(row.Name, t, { TextColor3 = on and WHITE or C.Text })
	Set(row.Dot, t, { BackgroundTransparency = on and 0 or 1, Size = on and UDim2.fromOffset(7, 7) or UDim2.fromOffset(3, 3) })
end

local function Select(id, silent)
	selected = id
	for sid, row in pairs(rows) do
		Paint(row, sid == id, false, silent and 0 or 0.22)
	end
end

for i, s in ipairs(SCRIPTS) do
	local y = LIST_Y + (i - 1) * (ROW_H + ROW_GAP)
	local btn = New("TextButton", {
		Size = UDim2.new(1, -PAD * 2, 0, ROW_H),
		Position = UDim2.fromOffset(PAD, y),
		BackgroundColor3 = WHITE,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Parent = panel,
	}, { Corner(11) })
	local stroke = Stroke(WHITE, 1)
	stroke.Parent = btn

	local name = Text({
		Size = UDim2.new(1, -50, 0, 18),
		Position = UDim2.fromOffset(14, 6),
		Text = s.Name,
		Weight = "SemiBold",
		TextSize = 15,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = btn,
	})
	Say(Text({
		Size = UDim2.new(1, -50, 0, 14),
		Position = UDim2.fromOffset(14, 25),
		TextSize = 12,
		TextColor3 = C.Sub,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = btn,
	}), s.Desc)
	local dot = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(3, 3),
		Position = UDim2.new(1, -20, 0.5, 0),
		BackgroundColor3 = C.Mark,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = btn,
	}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	local row = { Btn = btn, Stroke = stroke, Dot = dot, Name = name }
	rows[s.Id] = row

	btn.MouseButton1Click:Connect(function() Select(s.Id) end)
	btn.MouseEnter:Connect(function()
		if selected ~= s.Id then Paint(row, false, true, 0.15) end
	end)
	btn.MouseLeave:Connect(function()
		if selected ~= s.Id then Paint(row, false, false, 0.2) end
	end)
end

do
	SectionLabel("Language", LANG_Y)

	local track = New("Frame", {
		Size = UDim2.new(1, -PAD * 2, 0, LANG_H),
		Position = UDim2.fromOffset(PAD, LANG_Y + 18),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.55,
		Parent = panel,
	}, { Corner(10) })

	local segments = {}
	local function PaintSegments(t)
		for code, seg in pairs(segments) do
			local on = code == language
			Set(seg.Btn, t, { BackgroundTransparency = on and 0.86 or 1 })
			Set(seg.Label, t, { TextColor3 = on and WHITE or C.Sub })
		end
	end

	for i, option in ipairs(LANG_OPTIONS) do
		local column, line = (i - 1) % 3, math.floor((i - 1) / 3)
		local btn = New("TextButton", {
			Size = UDim2.new(1 / 3, -4, 0.5, -4),
			Position = UDim2.new(column / 3, 3 - column, line * 0.5, 3 - line * 2),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = track,
		}, { Corner(8) })
		local text = Text({
			Size = UDim2.fromScale(1, 1),
			Weight = "SemiBold",
			TextSize = 13,
			TextColor3 = C.Sub,
			TextXAlignment = Enum.TextXAlignment.Center,
			Parent = btn,
		})
		if option.Code == "" then
			Say(text, option.Label)
		else
			text.Text = option.Label
		end
		segments[option.Code] = { Btn = btn, Label = text }
		btn.MouseButton1Click:Connect(function()
			SetLanguage(option.Code)
			PaintSegments(0.18)
		end)
	end
	PaintSegments(0)
end

local DISCORD_BLUE = Color3.fromRGB(88, 101, 242)
local DISCORD_HOVER = Color3.fromRGB(110, 122, 246)
local discordBtn = New("TextButton", {
	Size = UDim2.new(1, -PAD * 2, 0, 38),
	Position = UDim2.fromOffset(PAD, DISCORD_Y),
	BackgroundColor3 = DISCORD_BLUE,
	Text = "",
	AutoButtonColor = false,
	Parent = panel,
}, {
	Corner(11),
	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	}),
})
if DISCORD_ICON then
	New("ImageLabel", {
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Image = DISCORD_ICON,
		ScaleType = Enum.ScaleType.Fit,
		LayoutOrder = 1,
		Parent = discordBtn,
	})
end
local discordText = Text({
	Size = UDim2.fromOffset(0, 20),
	AutomaticSize = Enum.AutomaticSize.X,
	Weight = "SemiBold",
	TextSize = 14,
	TextColor3 = WHITE,
	LayoutOrder = 2,
	Parent = discordBtn,
})
Say(discordText, "Join our Discord")
local discordScale = New("UIScale", { Parent = discordBtn })
discordBtn.MouseEnter:Connect(function() Tween(discordBtn, 0.15, { BackgroundColor3 = DISCORD_HOVER }) end)
discordBtn.MouseLeave:Connect(function()
	Tween(discordBtn, 0.2, { BackgroundColor3 = DISCORD_BLUE })
	Tween(discordScale, 0.2, { Scale = 1 })
end)
discordBtn.MouseButton1Down:Connect(function() Tween(discordScale, 0.1, { Scale = 0.97 }) end)
discordBtn.MouseButton1Up:Connect(function() Tween(discordScale, 0.2, { Scale = 1 }) end)

local status = Text({
	Size = UDim2.new(1, -PAD * 2, 0, 32),
	Position = UDim2.fromOffset(PAD, STATUS_Y),
	Text = "",
	TextSize = 13,
	TextColor3 = C.Sub,
	TextXAlignment = Enum.TextXAlignment.Center,
	TextYAlignment = Enum.TextYAlignment.Center,
	TextWrapped = true,
	Parent = panel,
})

local runBtn = New("TextButton", {
	Size = UDim2.new(1, -PAD * 2, 0, 42),
	Position = UDim2.fromOffset(PAD, RUN_Y),
	BackgroundColor3 = C.Text,
	Text = "",
	AutoButtonColor = false,
	Parent = panel,
}, { Corner(11) })
local runText = Text({
	Size = UDim2.fromScale(1, 1),
	Weight = "Bold",
	TextSize = 16,
	TextColor3 = C.Ink,
	TextXAlignment = Enum.TextXAlignment.Center,
	Parent = runBtn,
})
Say(runText, "Launch")
local runScale = New("UIScale", { Parent = runBtn })
runBtn.MouseEnter:Connect(function() Tween(runBtn, 0.15, { BackgroundColor3 = WHITE }) end)
runBtn.MouseLeave:Connect(function()
	Tween(runBtn, 0.2, { BackgroundColor3 = C.Text })
	Tween(runScale, 0.2, { Scale = 1 })
end)
runBtn.MouseButton1Down:Connect(function() Tween(runScale, 0.1, { Scale = 0.97 }) end)
runBtn.MouseButton1Up:Connect(function() Tween(runScale, 0.2, { Scale = 1 }) end)

do
	local last = ReadFile(LAST_FILE)
	local found = false
	for _, s in ipairs(SCRIPTS) do
		if s.Id == last then found = true end
	end
	Select(found and last or SCRIPTS[1].Id, true)
end

local FADE_PROPS = {
	{ "GuiObject", "BackgroundTransparency" },
	{ "TextLabel", "TextTransparency" },
	{ "TextButton", "TextTransparency" },
	{ "TextBox", "TextTransparency" },
	{ "ImageLabel", "ImageTransparency" },
	{ "UIStroke", "Transparency" },
}
local function Collect()
	local list = {}
	for _, o in ipairs(win:GetDescendants()) do
		for _, fp in ipairs(FADE_PROPS) do
			if o:IsA(fp[1]) and o[fp[2]] < 1 then
				table.insert(list, { o, fp[2], o[fp[2]] })
			end
		end
	end
	return list
end
local fadeTargets = Collect()
local function FadeIn(t)
	for _, f in ipairs(fadeTargets) do Tween(f[1], t, { [f[2]] = f[3] }) end
end
local function FadeOut(t)
	for _, f in ipairs(Collect()) do Tween(f[1], t, { [f[2]] = 1 }) end
end

local statusToken = 0
local function SetStatus(text, color, ...)
	statusToken = statusToken + 1
	local my = statusToken
	local args = { ... }
	Tween(status, 0.12, { TextTransparency = 1 })
	task.delay(0.12, function()
		if my ~= statusToken then return end
		Say(status, text, table.unpack(args))
		status.TextColor3 = color or C.Sub
		Tween(status, 0.25, { TextTransparency = 0 })
	end)
end

local function Shake()
	local base = holder.Position
	for _, dx in ipairs({ -8, 7, -5, 3, -1, 0 }) do
		Tween(holder, 0.05, { Position = base + UDim2.fromOffset(dx, 0) }, Enum.EasingStyle.Sine)
		task.wait(0.05)
	end
	holder.Position = base
end

local function Close()
	if not alive then return end
	alive = false
	FadeOut(0.25)
	Tween(winScale, 0.25, { Scale = 0.96 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	Tween(dim, 0.3, { BackgroundTransparency = 1 })
	Tween(blur, 0.3, { Size = 0 })
	task.delay(0.35, function()
		pcall(function() blur:Destroy() end)
		pcall(function() gui:Destroy() end)
		env.RJR_LOADER_GUI, env.RJR_LOADER_BLUR = nil, nil
	end)
end

discordBtn.MouseButton1Click:Connect(function()
	local copy = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)
	if copy and pcall(copy, DISCORD_URL) then
		Say(discordText, "Link copied")
		SetStatus("Discord link copied, paste it in your browser", C.Good)
		task.delay(1.8, function()
			if alive then Say(discordText, "Join our Discord") end
		end)
	else
		SetStatus(DISCORD_URL, C.Sub)
	end
end)

closeBtn.MouseButton1Click:Connect(function() Close() end)

local running = false

local function FetchSource(url)
	local ok, body = pcall(function() return game:HttpGet(url, true) end)
	if not ok then return nil, "HttpGet error: " .. tostring(body) end
	if type(body) ~= "string" or body == "" then return nil, "Empty body" end
	if body:find("404: Not Found", 1, true) then return nil, "404 Not Found" end
	if body:lower():find("<!doctype html", 1, true) or body:lower():find("<html", 1, true) then
		return nil, "HTML error page instead of Lua"
	end
	return body
end

local function LoadRemote(target)
	local tried = {}
	for _, url in ipairs({ target.Url, target.Fallback }) do
		if url and url ~= "" then
			local src, err = FetchSource(url)
			if src then
				local fn, cerr = loadstring(src)
				if fn then return fn end
				table.insert(tried, url:match("([^/]+)$") .. ": syntax " .. tostring(cerr))
			else
				table.insert(tried, url:match("([^/]+)$") .. ": " .. tostring(err))
			end
		end
	end
	return nil, table.concat(tried, " | ")
end

local function StartScript(target)
	WriteFile(LAST_FILE, target.Id)
	Say(runText, "Launching…")
	Close()

	task.spawn(function()
		local fn, err = LoadRemote(target)
		if not fn then
			warn("[RJR Loader] " .. tostring(err))
			pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = "RJR Hub",
					Text = Tr("Failed to load %s. Re-run the loader.", target.Name) .. " — " .. tostring(err):sub(1, 160),
					Duration = 8,
				})
			end)
			return
		end

		local ok, rerr = pcall(fn)
		if not ok then
			warn("[RJR Loader] runtime: " .. tostring(rerr))
			pcall(function()
				game:GetService("StarterGui"):SetCore("SendNotification", {
					Title = "RJR Hub",
					Text = Tr("Failed to load %s. Re-run the loader.", target.Name) .. " — " .. tostring(rerr):sub(1, 160),
					Duration = 8,
				})
			end)
		end
	end)
end

local function Launch()
	if running or not alive then return end
	local target
	for _, s in ipairs(SCRIPTS) do
		if s.Id == selected then target = s end
	end
	if not target then
		SetStatus("Select a script first", C.Bad)
		task.spawn(Shake)
		return
	end
	running = true
	task.spawn(function()
		task.wait(0.15)
		running = false
		if alive then StartScript(target) end
	end)
end

runBtn.MouseButton1Click:Connect(Launch)

for _, f in ipairs(fadeTargets) do f[1][f[2]] = 1 end
Tween(blur, 0.4, { Size = 14 })
Tween(dim, 0.4, { BackgroundTransparency = 0.55 })
FadeIn(0.35)
Tween(winScale, 0.45, { Scale = 1 })
