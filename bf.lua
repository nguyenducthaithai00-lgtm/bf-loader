-- rjr_loader_local.lua
-- Bản đầy đủ của RJR Hub loader, bỏ Luarmor check_key, lưu key local.
-- Không gửi HTTP ra server kiểm tra key.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local GET_KEY_URL = "https://ads.luarmor.net/get_key?for=RJRHub-zqOcrASVbolG"
local CONFIG_DIR = "RJR_HUB"
local KEY_FILE = CONFIG_DIR .. "/script_key.txt"
local LAST_FILE = CONFIG_DIR .. "/loader_last.txt"
local LANG_FILE = CONFIG_DIR .. "/language.txt"

local SCRIPTS = {
	{ Id = "farm", Name = "Farm", Desc = "Leveling & all-in-one", Icon = "F",
		Color = Color3.fromRGB(90, 170, 255),
		Url = "https://api.luarmor.net/files/v4/loaders/0c798bef01ff2bf1db2c33d1bfe675df.lua" },
	{ Id = "dungeon", Name = "Dungeon", Desc = "Auto dungeon", Icon = "D",
		Color = Color3.fromRGB(170, 125, 255),
		Url = "https://api.luarmor.net/files/v4/loaders/b6c880f63d7a25c9cad6d3e250f8a879.lua" },
	{ Id = "kaitun", Name = "Kaitun Secret Quest", Desc = "Kaitun to level 3000", Icon = "K",
		Color = Color3.fromRGB(255, 175, 95),
		Url = "https://api.luarmor.net/files/v4/loaders/b4b08f554aa8f27eee7b28363698a439.lua" },
	{ Id = "kaitunv4", Name = "Kaitun V4", Desc = "Kaitun V4 team farm", Icon = "V",
		Color = Color3.fromRGB(80, 215, 200),
		Url = "https://api.luarmor.net/files/v4/loaders/f2e422bd0a87d4b6dd20e4928ddfed4d.lua" },
	{ Id = "godmax", Name = "Kaitun GodMax", Desc = "Kaitun to Godhuman", Icon = "G",
		Color = Color3.fromRGB(255, 215, 110),
		Url = "https://api.luarmor.net/files/v4/loaders/580ebfe220a14288d26b374b1134ea80.lua" },
	{ Id = "hopboss", Name = "Hop Boss", Desc = "Server hop boss hunt", Icon = "H",
		Color = Color3.fromRGB(255, 105, 150),
		Url = "https://api.luarmor.net/files/v4/loaders/96ec0064df14108352b7e0928142b611.lua" },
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

local function LoadSavedKey()
	for _, name in ipairs({ "script_key", "Key" }) do
		local v = Trim(env[name])
		if v ~= "" then return v end
	end
	return ReadFile(KEY_FILE)
		or ReadFile("RJRHub_Config/script_key.txt")
		or ReadFile("YELU0_Kaitun/script_key.txt")
		or ReadFile("RJR_HopBoss_Config/script_key.txt")
		or ""
end

local function ApplyKey(key)
	env.script_key = key
	env.Key = key
	_G.script_key = key
	script_key = key
	WriteFile(KEY_FILE, key)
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
	["Key"] = "卡密",
	["Paste your key here"] = "在这里粘贴卡密",
	["Get key"] = "获取卡密",
	["Copied"] = "已复制",
	["Join our Discord"] = "加入 Discord",
	["Link copied"] = "链接已复制",
	["Launch"] = "启动",
	["Launching…"] = "启动中…",
	["Checking key…"] = "检查中…",
	["Checking your key…"] = "正在检查卡密…",
	["Your key is saved for server hops"] = "卡密会保存，换服后无需重填",
	["Key link copied, open it in your browser"] = "卡密链接已复制，请在浏览器打开",
	["Clipboard not supported, link pasted into the box"] = "不支持剪贴板，链接已填入输入框",
	["Discord link copied, paste it in your browser"] = "Discord 链接已复制，请粘贴到浏览器",
	["Enter your key first"] = "请先填写卡密",
	["Select a script first"] = "请先选择脚本",
	["Key valid, %s"] = "卡密有效，%s",
	["lifetime key"] = "永久卡密",
	["expires soon"] = "即将过期",
	["expires in %dd %dh"] = "剩余 %d 天 %d 小时",
	["expires in %dh %dm"] = "剩余 %d 小时 %d 分",
	["expires in %dm"] = "剩余 %d 分钟",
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
	["Key"] = { "Clave", "คีย์", "Key" },
	["Paste your key here"] = { "Pega tu clave aquí", "วางคีย์ของคุณที่นี่", "Dán key của bạn vào đây" },
	["Get key"] = { "Obtener", "รับคีย์", "Lấy key" },
	["Copied"] = { "Copiado", "คัดลอกแล้ว", "Đã ch
