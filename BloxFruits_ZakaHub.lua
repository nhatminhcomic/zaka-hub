--[[
================================================================================
  ZakaHub  •  Blox Fruits  •  v4.2   (Delta / Arceus / mọi executor Android)
================================================================================
  BẢN 4.2 — NGƯỜI BÁN + MỞ SHOP + TRĂNG TRÒN
   • Tab "Người bán": dò người bán haki (Buso/Ken/Geppo/Soru), dò shop vật phẩm
     đặc biệt (peddler / trader / shop sự kiện), dò người bán kiếm hiếm (TP tới,
     mở shop rồi đọc xem đang bán kiếm gì), danh sách kèm số mét.
   • Mở shop 1 chạm: trái ác quỷ, kiếm, súng, melee/võ, haki, vật liệu + nút đọc
     xem shop đang bán gì.
   • Trăng tròn: nhận biết theo 3 dấu hiệu (thuộc tính FullMoon, vật thể Moon trong
     map, giờ đêm 22h–2h), báo + webhook, tự TP tới Kitsune Island.

  BẢN 4.1 — GIAO DIỆN CO GIÃN + QUEST LOOP + NHIỀU CƠ CHẾ MỚI
   • Thu phóng cửa sổ 60%–160% ngay trên thanh dưới (− % +), thu gọn thành ô
     emblem nhỏ (bấm vào mở lại đủ menu), có chấm xanh báo đang chạy module.
   • Sidebar chia nhóm rõ: Tổng quan / Farm / Chiến đấu / Hiển thị / Di chuyển /
     Hệ thống; thẻ và công tắc gọn hơn, ít phải cuộn.
   • Quest loop: xong nhiệm vụ tự trả → nhận nhiệm vụ khác → bay tới chỗ quái →
     farm tiếp, lặp mãi. Đọc tiến độ quest (x/y) từ bảng nhiệm vụ; không đọc được
     thì đếm số quái đã giết.
   • Farm nhanh: FastMode + FastKill (bám sát, M1 + spam skill liên tục), giới hạn
     thời gian 1 con để không kẹt.
   • Cơ chế mới: tự hồi máu bằng đồ trong túi, máu thấp tự chạy ra xa, whitelist
     người chơi (không đánh), tự về chỗ farm sau khi chết, báo boss xuất hiện,
     lọc trái theo phẩm chất, ưu tiên mục tiêu (gần / máu thấp / máu cao).
   • Cài đặt mở rộng: tỉ lệ cửa sổ, ẩn ghi chú, tắt thông báo nổi, xác nhận 2 lần
     khi dừng, chu kỳ tự lưu, xuất/nhập cấu hình JSON, webhook theo từng loại.

  BẢN 4.0 — MENU TÁCH RIÊNG + ESP NÂNG CAO + FARM TRÊN KHÔNG
   • ESP: đồng hồ đếm thời gian xuất hiện của boss / vật phẩm hiếm / vũ khí hiếm,
     trái ác quỷ hiện tên theo phẩm chất (thường = trắng, hiếm / legendary trở lên
     = 7 sắc cầu vồng), kèm số mét tới bản thân.
   • ESP người chơi: tên • level • bounty • icon melee / kiếm / trái / súng đang cầm.
   • Menu tách thành nhiều bảng riêng: ESP, Đánh quái, Người chơi, Boss & Biển,
     Raid, Bản đồ, Tiện ích — không nhồi hết vào một chỗ.
   • Farm trên không: TP sát từng con đánh 1 cái, bay lên trời rồi đánh từ trên
     xuống (melee / kiếm / trái), melee đánh thường liên tục không nghỉ.
   • Farm trái: spam skill 1 → cuối, tự ngắm vào quái, gom quái, hồi chiêu là dùng.
   • Ghim tâm mục tiêu, TP boss, TP người chơi, săn người chơi, săn bounty,
     đi theo người chơi, đếm số người trong server.
   • Raid pro: đánh xong từng đảo tự bay sang đảo kế, cuối raid đổi điểm F nâng trái.
   • Thêm: farm xương, quest hiếm / quest ẩn, auto code có kiểm tra hạn, nâng cấp
     vũ khí, chống lag / chống văng game mạnh hơn.

  BẢN 3.1 — SỬA LỖI CRASH GIAO DIỆN + NHIỀU LỖI LOGIC
   • Crash: Chips gán b.Value lên TextButton → script chết ngay ở tab Farm, chỉ có
     2/10 tab hiện ra, scheduler/ESP/anti-AFK không chạy. Đã sửa (đủ 10 tab).
   • Quét thế giới nhẹ (không GetDescendants toàn map) + hết nhận nhầm Door/Light
     là trái ác quỷ; hết TP tới vũ khí của người chơi khác.
   • Phím skill: không còn gọi keypress(mã Roblox) (Z=122 là F11); dùng VIM trước.
   • "Dừng tất cả" không còn tắt UseM1/UseSkills; công tắc cập nhật đúng hình.
   • Nâng tộc: bước lẻ không kích hoạt cả chuỗi; chuỗi không tự chạy lại vô hạn.
   • Fly đứng yên thì lơ lửng; lưu trái đúng remote; mua trái qua GetFruits /
     PurchaseRawFruit, auto mua tự dừng khi đã có; quest đọc từ game.
   • Cửa sổ tự kéo vào màn hình (nút thu nhỏ không còn bị mất).
================================================================================
  BẢN 3.0 — SỬA LỖI "CHỈ DỊCH CHUYỂN, KHÔNG ĐÁNH"
   • M1 cũ chỉ gọi Button1Down mà không nhả chuột → chuột bị giữ, mọi cú
     đánh sau bị nuốt, quái không mất máu, script chỉ TP qua lại.
     → Giờ mỗi cú đánh = Activate + click down/up + fallback VIM.
   • Farm level trước đây KHÔNG trang bị vũ khí và KHÔNG bấm skill, chỉ gọi
     Attack() khi tay không → không hạ được con nào, nên chỉ thấy TP.
     → Giờ tự lấy vũ khí trong túi (trái → kiếm → melee) + spam Z/X/C/V.
   • "Kéo mob" cũ set CFrame lên HumanoidRootPart của quái — quái thuộc
     server nên bị reset ngay, không gom được.
     → Giờ gom thật: TP sát từng con rồi quay về điểm neo để chúng chạy theo.
   • Farm chỉ tìm đúng tên mob trong quest; không khớp tên là đứng im.
     → Giờ không khớp thì đánh con gần nhất, không bao giờ đứng không.
   • Xoay mặt về mục tiêu trước khi đánh (hitbox M1 mới ăn).
   • Kill aura bắn 6 cú liền không nghỉ → nghẽn; đã giới hạn + thêm skill.

  TÍNH NĂNG CHÍNH
   • Giao diện mới: sidebar icon, thẻ bo góc, thanh tìm kiếm, toast, dashboard
   • Di chuyển: chạy nhanh (bypass), nhảy cao, nhảy vô hạn, fly, noclip, TP
   • Farm: level + quest, farm theo vũ khí (trái/kiếm/súng/melee), mastery,
     auto chia điểm, kéo mob, chống kẹt
   • Vật phẩm: auto nhặt đồ rơi, auto nhặt trái, auto lưu trái, auto chest
   • Trái ác quỷ: ESP trái/chest/boss/người, sniper trái, thông báo webhook,
     auto mở shop, auto MUA TRÁI THEO TÊN + giới hạn giá, auto random trái
   • Chiến đấu: kill aura, auto haki, né đòn (Ken), AIMBOT, auto boss,
     sea beast, raid
   • Nâng tộc V1→V4: trợ thủ tự động từng bước (TP NPC, bấm prompt, chạy
     checkpoint, đánh boss trial) + chạy liên hoàn, tự dò đúng cấp tộc
   • Chống ban: stealth, giãn cách ngẫu nhiên, nghỉ định kỳ, chống AFK,
     chống crash, tự vào lại, ẩn GUI khi chụp
   • Đồ họa: 3 preset (Siêu nhẹ / Cân bằng / Đẹp), tắt bóng, tắt hạt,
     giảm texture, xoá phụ kiện, giới hạn FPS, tự hạ đồ họa khi tụt FPS

  CÁCH DÙNG: mở executor -> dán toàn bộ file -> Execute.
  Phím tắt: RightShift = ẩn/hiện bảng.
================================================================================
]]

---------------------------------------------------------------------------
-- 0. GUARD + COMPAT
---------------------------------------------------------------------------
if _G.ZakaHub_Loaded and type(_G.ZakaHub) == "table" and _G.ZakaHub.Unload then
    pcall(function() _G.ZakaHub:Unload() end)
    local t0 = os.clock()
    while os.clock() - t0 < 0.35 do end
end

local task = task or {
    wait = wait,
    spawn = spawn,
    delay = delay,
}

if not task.defer then
    task.defer = function(f, ...)
        local a = { ... }
        return task.spawn(function() f(unpack(a)) end)
    end
end

repeat
    task.wait(0.15)
until game:IsLoaded()

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer
local unpack = table.unpack or unpack
local cloneref = cloneref or function(o) return o end

local function parentGui()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

---------------------------------------------------------------------------
-- 1. CORE
---------------------------------------------------------------------------
local Zaka = {}
Zaka.Version = "4.2"
Zaka.Cfg = {}
Zaka.Logs = {}
Zaka.Connections = {}
Zaka.Tabs = {}
Zaka.Groups = {}
Zaka.ESPDraw = {}
Zaka.Started = os.clock()
Zaka.ActiveTime = 0
Zaka.Modules = {}          -- các module đang chạy: key -> tên hiển thị
Zaka.MobCache = { t = 0, list = {} }
Zaka.World = { t = 0, fruits = {}, chests = {}, bosses = {}, drops = {}, mobs = {}, npcs = {} }
Zaka.RemoteStamp = {}

local G = (getgenv and getgenv()) or _G
G.ZakaHub = Zaka
_G.ZakaHub = Zaka
_G.ZakaHub_Loaded = true

math.randomseed(os.time() % 100000)

---------------------------------------------------------------------------
-- 2. CONFIG MẶC ĐỊNH
---------------------------------------------------------------------------
local DEFAULTS = {
    -- chung
    DelayMul = 1.0,
    Stealth = false,
    Jitter = true,
    SlowTP = false,
    -- di chuyển
    SpeedValue = 45,
    SpeedHack = false,
    SpeedBypass = true,
    JumpPower = 120,
    HighJump = false,
    InfJump = false,
    Fly = false,
    FlySpeed = 70,
    Noclip = false,
    Waypoint = "",
    -- farm
    FarmLevel = false,
    DragMob = true,
    HPStop = 35,
    QuestName = "",
    WeaponFarm = false,
    WeaponType = "Fruit",
    EquipName = "",
    ToolName = "",
    UseSkills = true,
    UseM1 = true,
    FarmRadius = 1200,
    QuestLoop = false,
    QuestAutoMove = true,
    FastKillTime = 3,
    FastMode = true,
    KeepRange = 12,
    GatherCount = 4,
    GatherRadius = 180,
    GatherEvery = 7,
    SkillKeys = "Z,X,C,V",
    SkillDelay = 0.35,
    SkillCooldown = 1.1,
    M1Delay = 0.18,
    AutoMastery = false,
    AutoMasteryType = false,
    AutoStats = false,
    StatsOrder = "Melee,Defense,Sword,Gun,Blox Fruit",
    -- vật phẩm
    AutoCollect = false,
    AutoFruit = false,
    FruitRadius = 900,
    AutoStoreFruit = true,
    AutoChest = false,
    ChestRadius = 900,
    AutoBoss = false,
    -- chiến đấu
    KillAura = false,
    AuraRadius = 32,
    AuraMax = 4,
    AuraPlayers = false,
    AuraTouch = true,
    AutoHaki = false,
    KenDodge = false,
    KenRadius = 40,
    Aimbot = false,
    AimbotFOV = 260,
    -- raid / biển
    RaidLoop = false,
    SeaFarm = false,
    -- trái
    ESPFruit = false,
    ESPChest = false,
    ESPBoss = false,
    ESPPlayer = false,
    FruitSniper = false,
    FruitWatch = "Kitsune,Dragon,Leopard,Dough,Venom,Shadow,Control,Spirit,Mammoth,T-Rex",
    SniperHopAfter = 0,
    NotifyFruit = true,
    -- shop
    AutoShop = false,
    AutoBuyFruit = false,
    BuyFruitName = "Dough",
    BuyFruitMaxPrice = 3000000,
    BuyRandomFruit = false,
    BuyHaki = false,
    BeliReserve = 0,
    -- nâng tộc
    AutoRace = false,
    RaceFrom = 0,
    RaceStage = 0,
    -- chống ban
    AntiAFK = true,
    AutoRespawn = true,
    AutoRejoin = false,
    BreakEvery = 0,
    BreakFor = 45,
    HopWhenStuck = 0,
    AutoResume = false,
    ScriptUrl = "",
    -- đồ họa
    GfxPreset = "Cân bằng",
    LowEnd = false,
    AutoLowEnd = true,
    AggressiveClean = false,
    NoShadows = false,
    NoParticles = false,
    NoTextures = false,
    NoAccessories = false,
    FogDistance = 3000,
    FpsCap = 0,
    -- ESP nâng cao (v4)
    ESPTimer = true,
    ESPDist = true,
    ESPRainbow = true,
    ESPPlayerInfo = true,
    ESPNPC = false,
    ESPDrop = false,
    ESPBone = false,
    ESPLimit = 70,

    -- farm trên không / combo (v4)
    AirFarm = false,
    AirHeight = 95,
    AirGatherHit = true,
    AirKeepHeight = true,
    FruitFarm = false,
    FruitSkillCount = 4,
    FruitAimMode = true,
    MeleeSpam = false,
    FarmSpeed = "mid",
    ComboMode = false,
    ComboOrder = "Melee,Fruit,Sword",
    TargetLock = false,
    LockName = "",
    LockTP = true,
    RealDamageCheck = true,
    BoneFarm = false,

    -- người chơi (v4)
    HuntPlayers = false,
    HuntSkipFriends = true,
    FollowPlayer = false,
    FollowName = "",
    FollowGap = 8,
    BountyHunt = false,
    BountyMin = 0,
    PvPRadius = 600,
    PlayerESPRange = 4000,

    -- boss / raid / biển (v4)
    BossTP = false,
    BossTimer = true,
    BossHopAfter = 0,
    RaidPro = false,
    RaidIslandHop = true,
    RaidFruitBoost = true,
    SeaHunt = false,
    SeaRadius = 5000,

    -- tiện ích (v4)
    AutoRareQuest = false,
    RareQuestList = "Rare,Hidden,Cursed,Legendary,Mythical,Elite",
    AutoWeaponUpgrade = false,
    UpgradeKeywords = "Blacksmith,Upgrade,Nâng cấp",
    AutoPointSpend = false,

    -- chống lag / văng (v4)
    CrashGuardPro = false,
    AutoRejoinOnError = false,
    ClearMemoryEvery = 0,

    -- giao diện / hành vi (v4.1)
    GuiScale = 1,
    ShowHints = true,
    ToastEnabled = true,
    ToastTime = 2.5,
    ConfirmStop = true,
    AutoSaveEvery = 25,
    LogLimit = 80,

    -- cơ chế chiến đấu (v4.1)
    AutoHeal = false,
    HealAt = 45,
    HealKeywords = "potion,soup,meat,health,heal,bandage,juice,drink,fish,apple",
    LowHPEscape = false,
    EscapeAt = 25,
    EscapeDist = 250,
    AutoReturnSpot = true,
    TargetPriority = "nearest",
    SniperMinRarity = "any",
    BossWatch = false,
    Whitelist = "",
    SkillOrder = "",

    -- người bán + trăng tròn (v4.2)
    VendorWatch = false,
    SwordWatch = false,
    SwordAutoOpen = true,
    RareSwordList = "",
    VendorAutoTP = false,
    VendorInterval = 8,
    MoonWatch = false,
    MoonAutoTP = false,
    MoonNotifyChat = true,

    -- webhook (v4.1)
    HookFruit = true,
    HookBoss = true,
    HookRaid = true,
    HookMoon = true,

    -- misc
    Codes = "",
    AutoCode = false,
    AwakenKey = "F",
    Webhook = "",
    Keybind = "RightShift",
}

for k, v in pairs(DEFAULTS) do
    Zaka.Cfg[k] = v
end

Zaka.Flags = setmetatable({}, {
    __index = function(_, k) return Zaka.Cfg[k] end,
    __newindex = function(_, k, v) Zaka.Cfg[k] = v end,
})

---------------------------------------------------------------------------
-- 3. LƯU / ĐỌC CONFIG
---------------------------------------------------------------------------
local CONFIG_FILE = "ZakaHub_BloxFruits_v3.json"

local function canWrite()
    return type(writefile) == "function" and type(readfile) == "function"
end

function Zaka:SaveConfig()
    if not canWrite() then return end
    pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode(self.Cfg))
    end)
end

function Zaka:LoadConfig()
    if not canWrite() then return end
    local ok, raw = pcall(function() return readfile(CONFIG_FILE) end)
    if not ok or not raw or raw == "" then return end
    local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not ok2 or type(data) ~= "table" then return end
    for k, v in pairs(data) do
        if DEFAULTS[k] ~= nil and type(v) == type(DEFAULTS[k]) then
            self.Cfg[k] = v
        end
    end
end

function Zaka:ResetConfig()
    for k, v in pairs(DEFAULTS) do
        self.Cfg[k] = v
    end
    pcall(function() self:RepaintAll() end)
    self:SaveConfig()
    self:Notify("Đã đưa cấu hình về mặc định (thanh trượt/ô nhập cập nhật khi mở lại script)")
end

---------------------------------------------------------------------------
-- 4. LOG / NOTIFY
---------------------------------------------------------------------------
local function fmtNum(n)
    n = tonumber(n) or 0
    local s = tostring(math.floor(n))
    local out = ""
    local count = 0
    for i = #s, 1, -1 do
        out = string.sub(s, i, i) .. out
        count = count + 1
        if count == 3 and i > 1 then
            out = "." .. out
            count = 0
        end
    end
    return out
end
Zaka.Fmt = fmtNum

function Zaka:LogLine(text)
    local line = string.format("[%s] %s", os.date("%H:%M:%S"), tostring(text))
    table.insert(self.Logs, line)
    if #self.Logs > 80 then table.remove(self.Logs, 1) end
    if self.Gui and self.Gui.LogBox then
        local shown = {}
        local startIdx = math.max(1, #self.Logs - 8)
        for i = startIdx, #self.Logs do
            table.insert(shown, self.Logs[i])
        end
        pcall(function()
            self.Gui.LogBox.Text = table.concat(shown, "\n")
        end)
    end
end

function Zaka:Notify(text, kind)
    self:LogLine(text)
    if not (self.Gui and self.Gui.ToastHolder) then
        return
    end
    local holder = self.Gui.ToastHolder
    local colors = {
        info = Color3.fromRGB(53, 208, 255),
        ok = Color3.fromRGB(61, 220, 151),
        warn = Color3.fromRGB(255, 179, 71),
        err = Color3.fromRGB(255, 92, 122),
    }
    local c = colors[kind or "info"] or colors.info

    local card = Instance.new("Frame")
    card.Size = UDim2.fromOffset(238, 42)
    card.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
    card.BorderSizePixel = 0
    card.BackgroundTransparency = 1
    card.Parent = holder
    local pop = Instance.new("UIScale")
    pop.Scale = 0.9
    pop.Parent = card
    local cr = Instance.new("UICorner")
    cr.CornerRadius = UDim.new(0, 10)
    cr.Parent = card
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(46, 54, 72)
    stroke.Thickness = 1
    stroke.Transparency = 0.3
    stroke.Parent = card

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(0, 3, 1, -12)
    bar.Position = UDim2.fromOffset(0, 6)
    bar.BackgroundColor3 = c
    bar.BorderSizePixel = 0
    bar.Parent = card
    local br = Instance.new("UICorner")
    br.CornerRadius = UDim.new(1, 0)
    br.Parent = bar

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -22, 1, 0)
    lbl.Position = UDim2.fromOffset(14, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(226, 234, 246)
    lbl.TextWrapped = true
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Text = tostring(text)
    lbl.TextTransparency = 1
    lbl.Parent = card

    TS:Create(pop, TweenInfo.new(0.26, Enum.EasingStyle.Back), { Scale = 1 }):Play()
    TS:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quint), {
        BackgroundTransparency = 0,
    }):Play()
    TS:Create(lbl, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()

    task.delay(4.2, function()
        pcall(function()
            TS:Create(card, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
            TS:Create(lbl, TweenInfo.new(0.2), { TextTransparency = 1 }):Play()
            TS:Create(pop, TweenInfo.new(0.2), { Scale = 0.92 }):Play()
            task.wait(0.35)
            card:Destroy()
        end)
    end)
end

---------------------------------------------------------------------------
-- 5. NHÂN VẬT
---------------------------------------------------------------------------
function Zaka:Char()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then
        return c
    end
    return nil
end

function Zaka:HRP()
    local c = self:Char()
    return c and c:FindFirstChild("HumanoidRootPart")
end

function Zaka:Hum()
    local c = self:Char()
    return c and c:FindFirstChildOfClass("Humanoid")
end

function Zaka:Alive()
    local h = self:Hum()
    return h ~= nil and h.Health > 0
end

function Zaka:HPPercent()
    local h = self:Hum()
    if not h or h.MaxHealth <= 0 then return 0 end
    return (h.Health / h.MaxHealth) * 100
end

local function readData(name)
    local ok, v = pcall(function() return LP.Data[name].Value end)
    if ok then return v end
    return nil
end

function Zaka:Level()
    local v = readData("Level")
    if type(v) == "number" then return v end
    local ls = LP:FindFirstChild("leaderstats")
    if ls then
        for _, n in ipairs({ "Level", "Lv", "level" }) do
            local x = ls:FindFirstChild(n)
            if x and type(x.Value) == "number" then return x.Value end
        end
    end
    return 0
end

function Zaka:Points()
    local v = readData("Points")
    if type(v) == "number" then return v end
    return 0
end

function Zaka:Beli()
    local v = readData("Beli")
    if type(v) == "number" then return v end
    local ls = LP:FindFirstChild("leaderstats")
    if ls then
        local b = ls:FindFirstChild("Beli") or ls:FindFirstChild("Money")
        if b and type(b.Value) == "number" then return b.Value end
    end
    return 0
end

function Zaka:MyFruit()
    local v = readData("Fruit")
    if type(v) == "string" and v ~= "" then return v end
    local char = self:Char()
    local tool = char and char:FindFirstChildOfClass("Tool")
    if tool and string.find(string.lower(tool.Name), "fruit", 1, true) then
        return tool.Name
    end
    return "?"
end

function Zaka:Race()
    local v = readData("Race")
    if type(v) == "string" and v ~= "" then return v end
    local ls = LP:FindFirstChild("leaderstats")
    if ls then
        local r = ls:FindFirstChild("Race")
        if r then return tostring(r.Value) end
    end
    return "?"
end

---------------------------------------------------------------------------
-- 6. REMOTE / DI CHUYỂN / TƯƠNG TÁC
---------------------------------------------------------------------------
function Zaka:Remotes()
    return RS:FindFirstChild("Remotes")
end

function Zaka:Invoke(key, ...)
    local remotes = self:Remotes()
    local cf = remotes and remotes:FindFirstChild("CommF_")
    if not cf then return nil end
    local now = os.clock()
    local gap = (0.28 + math.random() * 0.18) * (self.Cfg.DelayMul or 1)
    local last = self.RemoteStamp[key]
    if last and now - last < gap then
        task.wait(gap - (now - last))
    end
    self.RemoteStamp[key] = os.clock()
    local args = { ... }
    local ok, res = pcall(function()
        return cf:InvokeServer(unpack(args))
    end)
    if not ok then
        self:LogLine("remote lỗi (" .. tostring(key) .. "): " .. tostring(res))
        return nil
    end
    return res
end

function Zaka:Fire(key, ...)
    local remotes = self:Remotes()
    local ce = remotes and remotes:FindFirstChild("CommE_")
    if not ce then return end
    local args = { ... }
    pcall(function() ce:FireServer(unpack(args)) end)
end

function Zaka:Sleep(base, extra)
    local mul = self.Cfg.DelayMul or 1
    if self.Cfg.Stealth then mul = mul * 1.35 end
    task.wait((base + math.random() * (extra or 0)) * mul)
end

function Zaka:IdleGap()
    if self.Cfg.Stealth then return 0.28, 0.45 end
    if self.Cfg.LowEnd then return 0.1, 0.2 end
    return 0.05, 0.1
end

function Zaka:TP(pos, instant)
    local hrp = self:HRP()
    if not hrp then return false end
    if not pos then return false end

    local jitter = Vector3.zero
    if self.Cfg.Jitter then
        jitter = Vector3.new(math.random(-2, 2), 0, math.random(-2, 2))
    end
    local target = Vector3.new(pos.X, pos.Y + 3, pos.Z) + jitter

    local maxStep = 1200
    if self.Cfg.SlowTP then maxStep = 320 end
    if self.Cfg.Stealth then maxStep = math.min(maxStep, 260) end
    if instant then maxStep = 4000 end

    local guard = 0
    while guard < 60 do
        guard = guard + 1
        hrp = self:HRP()
        if not hrp then return false end
        local cur = hrp.Position
        local delta = target - cur
        if delta.Magnitude <= maxStep then
            pcall(function()
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.CFrame = CFrame.new(target)
            end)
            return true
        end
        pcall(function()
            hrp.CFrame = CFrame.new(cur + delta.Unit * maxStep)
        end)
        task.wait(0.04 + math.random() * 0.08)
    end
    return false
end

function Zaka:TPNear(part, offset)
    if not part then return false end
    local ok, pos = pcall(function() return part.Position end)
    if not ok or not pos then return false end
    return self:TP(pos + (offset or Vector3.new(0, 0, 0)))
end

function Zaka:TPToPart(part)
    if not part then return false end
    local ok, pos = pcall(function() return part.Position end)
    if not ok or not pos then return false end
    return self:TP(pos)
end

function Zaka:Touch(part)
    local hrp = self:HRP()
    if not (hrp and part) then return false end
    local touched = false
    if firetouchinterest then
        touched = pcall(function()
            firetouchinterest(hrp, part, 0)
            task.wait()
            firetouchinterest(hrp, part, 1)
        end)
    end
    if not touched then
        pcall(function()
            local old = hrp.CFrame
            hrp.CFrame = part.CFrame * CFrame.new(0, 1.5, 0)
            task.wait(0.06)
            hrp.CFrame = old
        end)
    end
    return true
end

---------------------------------------------------------------------------
-- 6.1 LÕI ĐÁNH — viết lại cho bản 3.0
---------------------------------------------------------------------------
-- Nguyên nhân gốc của "chỉ TP, không đánh":
--  1) Button1Down không bao giờ được nhả → chuột kẹt ở trạng thái nhấn,
--     engine bỏ qua các cú click sau. Quái không mất máu.
--  2) Farm không trang bị vũ khí, tay không thì Activate() không có gì để
--     kích hoạt. Phải cầm tool mới có M1.
--  3) Không xoay mặt về mục tiêu → hitbox M1 đánh ra hướng khác.

local function normName(n)
    return string.lower(tostring(n or ""))
end

local function nameHas(name, list)
    local ln = normName(name)
    for _, w in ipairs(list or {}) do
        if string.find(ln, normName(w), 1, true) then return true, w end
    end
    return false, nil
end

Zaka.UtilityKeywords = {
    "haki", "observation", "buso", "geppo", "soru", "flash step",
    "race", "spawn", "map", "revive", "dealer",
}

function Zaka:IsUtilityTool(tool)
    if not tool then return true end
    local n = normName(tool.Name)
    for _, kw in ipairs(self.UtilityKeywords) do
        if string.find(n, kw, 1, true) then return true end
    end
    return false
end

-- xoay nhân vật về phía mục tiêu (M1 chỉ ăn khi mặt hướng vào quái)
function Zaka:FaceAt(pos)
    local hrp = self:HRP()
    if not (hrp and pos) then return end
    local flat = Vector3.new(pos.X, hrp.Position.Y, pos.Z)
    if (flat - hrp.Position).Magnitude < 0.05 then return end
    pcall(function()
        hrp.CFrame = CFrame.lookAt(hrp.Position, flat)
    end)
end

function Zaka:Attack()
    local char = self:Char()
    if not char then return false end

    -- 1. kích hoạt tool đang cầm (cách chắc ăn nhất trên mobile)
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end

    -- 2. click chuột trái: down + up trong cùng một nhịp
    local cam = workspace.CurrentCamera
    local camCf = cam and cam.CFrame or CFrame.new()
    local ok = pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(0, 0), camCf)
    end)

    -- 3. fallback nếu executor không có ClickButton1
    if not ok then
        pcall(function()
            VIM:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait()
            VIM:SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end)
    end

    self.LastAttackAt = os.clock()
    return true
end

function Zaka:M1()
    return self:Attack()
end

function Zaka:PressKey(name, hold)
    local keyName = string.upper((string.gsub(tostring(name or ""), "^%s*(.-)%s*$", "%1")))
    local key = Enum.KeyCode[keyName]
    if not key then return false end
    local holdT = hold or 0.05

    -- VIM trước: đây là đường chuẩn của Roblox, chạy được cả trên Delta/Arceus Android.
    -- (Bản cũ gọi keypress(key.Value) trước: Value của Roblox KHÔNG phải mã phím hệ điều hành,
    --  ví dụ Z=122 lại là F11 → skill không bao giờ ra và còn bật toàn màn hình.)
    local ok = pcall(function()
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(holdT)
        VIM:SendKeyEvent(false, key, false, game)
    end)
    if ok then return true end

    -- dự phòng: keypress của executor, chỉ với 1 ký tự A-Z / 0-9 (mã VK = mã ASCII viết hoa)
    if type(keypress) == "function" and #keyName == 1 then
        local vk = string.byte(keyName)
        local ok2 = pcall(function()
            keypress(vk)
            task.wait(holdT)
            if type(keyrelease) == "function" then keyrelease(vk) end
        end)
        if ok2 then return true end
    end
    return false
end

-- danh sách quái đọc trực tiếp từ game (nhẹ hơn GetDescendants)
function Zaka:EnemyRoots()
    local roots = {}
    pcall(function()
        for _, n in ipairs({ "Enemies", "enemies", "Enemy" }) do
            local f = workspace:FindFirstChild(n)
            if f then table.insert(roots, f) end
        end
    end)
    return roots
end

function Zaka:LiveMobs()
    local hrp = self:HRP()
    if not hrp then return {} end
    local out, seen = {}, {}

    local function consider(m)
        if not m or not m.Parent or seen[m] then return end
        local hum = m:FindFirstChildOfClass("Humanoid")
        local part = m:FindFirstChild("HumanoidRootPart")
        if not (hum and part) then return end
        seen[m] = true
        if hum.Health <= 0 then return end
        if Players:GetPlayerFromCharacter(m) then return end
        local ok, pos = pcall(function() return part.Position end)
        if not ok or not pos then return end
        table.insert(out, {
            model = m, part = part, hum = hum, name = m.Name,
            dist = (pos - hrp.Position).Magnitude,
        })
    end

    local roots = self:EnemyRoots()
    if #roots > 0 then
        for _, r in ipairs(roots) do
            for _, m in ipairs(r:GetChildren()) do
                consider(m)
                for _, sub in ipairs(m:GetChildren()) do
                    if not sub:FindFirstChildOfClass("Humanoid") then consider(sub) end
                end
            end
        end
    end

    if #out == 0 then
        -- không có folder Enemies: quét 2-3 lớp con của workspace (folder map, model lồng)
        for _, c in ipairs(workspace:GetChildren()) do
            if c ~= workspace.CurrentCamera then
                consider(c)
                if c:IsA("Folder") or c:IsA("Model") then
                    for _, m in ipairs(c:GetChildren()) do
                        consider(m)
                        for _, sub in ipairs(m:GetChildren()) do
                            if not sub:FindFirstChildOfClass("Humanoid") then consider(sub) end
                        end
                    end
                end
            end
        end
    end

    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

-- ưu tiên mob đúng tên quest, không có thì lấy con gần nhất
function Zaka:TargetsFor(names, radius)
    local mobs = self:LiveMobs()
    if #mobs == 0 then return {} end
    local picked, any = {}, {}
    for _, m in ipairs(mobs) do
        if not radius or m.dist <= radius then
            table.insert(any, m)
            if names and #names > 0 and nameHas(m.name, names) then
                table.insert(picked, m)
            end
        end
    end
    if #picked > 0 then return picked end
    return any
end

-- gom quái thật: TP sát từng con rồi quay về điểm neo → chúng chạy dồn về một chỗ
function Zaka:GatherMobs(list, count, radius)
    local hrp = self:HRP()
    if not (hrp and list and #list > 0) then return 0 end
    local anchor = hrp.Position
    local dragged = 0
    count = count or 4
    radius = radius or 180

    for i = 1, math.min(count, #list) do
        local t = list[i]
        local part = t and t.model and t.model.Parent
            and t.model:FindFirstChild("HumanoidRootPart")
        if part and t.dist <= radius * 3 then
            self:TP(part.Position)
            task.wait(0.04)
            dragged = dragged + 1
        end
    end

    if dragged > 0 then
        self:TP(anchor)
        task.wait(0.06)
    end
    self.GatheredAt = os.clock()
    return dragged
end

function Zaka:UseSkillLoop()
    if not self.Cfg.UseSkills then return false end
    self.SkillCd = self.SkillCd or {}
    local now = os.clock()
    local cd = self.Cfg.SkillCooldown or 1.1
    for _, k in ipairs(self:SkillOrderKeys()) do
        if now - (self.SkillCd[k] or 0) >= cd then
            self.SkillCd[k] = now
            if self:PressKey(k) then
                task.wait(self.Cfg.SkillDelay or 0.2)
                return true
            end
        end
    end
    return false
end

function Zaka:BestTool(prefType, prefName)
    local tools = {}
    for _, t in ipairs(self:AllTools()) do
        if not self:IsUtilityTool(t) then table.insert(tools, t) end
    end
    if #tools == 0 then return nil end

    if prefName and prefName ~= "" then
        for _, t in ipairs(tools) do
            if string.find(normName(t.Name), normName(prefName), 1, true) then return t end
        end
    end

    local order = {}
    if prefType and prefType ~= "" then table.insert(order, prefType) end
    for _, wt in ipairs({ "Fruit", "Sword", "Melee", "Gun" }) do
        table.insert(order, wt)
    end
    for _, wt in ipairs(order) do
        for _, t in ipairs(tools) do
            if self:ClassifyTool(t) == wt then return t end
        end
    end
    return tools[1]
end

function Zaka:EnsureWeapon()
    local char = self:Char()
    if not char then return nil end
    local held = char:FindFirstChildOfClass("Tool")
    if held and not self:IsUtilityTool(held) then
        self.Equipped = held
        return held
    end
    local pick = self:BestTool(self.Cfg.WeaponType, self.Cfg.EquipName)
    if pick then
        self:Equip(pick)
        task.wait(0.08)
        self.Equipped = pick
        return pick
    end
    if os.clock() - (self.LastNoWeaponAt or 0) > 25 then
        self.LastNoWeaponAt = os.clock()
        self:Notify("Không có vũ khí trong túi — cần melee / kiếm / trái mới đánh được", "warn")
    end
    return nil
end

-- đánh 1 mục tiêu cho tới khi nó chết hoặc hết thời gian
function Zaka:KillTarget(target, maxTime)
    -- v4: mặc định đi qua lõi có kiểm tra máu giảm thật (tránh đánh suông)
    if self.Cfg.RealDamageCheck then
        return self:KillTargetPro(target, maxTime, false)
    end
    if not (target and target.model and target.model.Parent) then return "gone", 0 end
    local t0 = os.clock()
    local limit = maxTime or 4
    local swings = 0

    while os.clock() - t0 < limit do
        if not (target.model and target.model.Parent) then return "gone", swings end
        local hum = target.model:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return "dead", swings end
        local part = target.model:FindFirstChild("HumanoidRootPart")
        local hrp = self:HRP()
        if not (part and hrp) then return "gone", swings end

        if (part.Position - hrp.Position).Magnitude > (self.Cfg.KeepRange or 9) then
            self:TP(part.Position)
            task.wait(0.05)
            hrp = self:HRP()
            part = target.model:FindFirstChild("HumanoidRootPart")
            if not (hrp and part) then return "gone", swings end
        end

        self:FaceAt(part.Position)
        if self.Cfg.UseM1 then self:Attack() end
        self:UseSkillLoop()
        swings = swings + 1
        task.wait(self.Cfg.Stealth and 0.28 or 0.11)
    end
    return "timeout", swings
end

function Zaka:AllTools()
    local out = {}
    local char = self:Char()
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") then table.insert(out, t) end
        end
    end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") then table.insert(out, t) end
        end
    end
    return out
end

function Zaka:Equip(tool)
    local hum = self:Hum()
    if not (hum and tool) then return false end
    local char = self:Char()
    if tool.Parent == char then return true end
    local ok = pcall(function() hum:EquipTool(tool) end)
    return ok
end

function Zaka:FindPrompt(keyword)
    local best, bestDist
    local hrp = self:HRP()
    pcall(function()
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then
                local parentName = d.Parent and tostring(d.Parent.Name) or ""
                local objName = d.ObjectText or ""
                local hay = string.lower(parentName .. " " .. objName .. " " .. tostring(d.ActionText or ""))
                if string.find(hay, string.lower(keyword), 1, true) then
                    local base = d.Parent
                    local part = base
                    if base and base.IsA and base:IsA("Model") then
                        part = base.PrimaryPart or base:FindFirstChildWhichIsA("BasePart")
                    end
                    if part and part.Position and hrp then
                        local dist = (part.Position - hrp.Position).Magnitude
                        if not bestDist or dist < bestDist then
                            best, bestDist = d, dist
                        end
                    elseif not best then
                        best = d
                    end
                end
            end
        end
    end)
    return best
end

function Zaka:FirePrompt(prompt)
    if not prompt then return false end
    local done = false
    if fireproximityprompt then
        done = pcall(function() fireproximityprompt(prompt) end)
    end
    if not done then
        done = pcall(function()
            prompt:InputHoldBegin()
            task.wait(prompt.HoldDuration or 0.1)
            prompt:InputHoldEnd()
        end)
    end
    return done
end

function Zaka:ClickDetectorOf(model)
    if not model then return nil end
    local cd = model:FindFirstChildOfClass("ClickDetector")
    if cd then return cd end
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("ClickDetector") then return d end
    end
    return nil
end

function Zaka:ClickNPC(keyword)
    local found
    local hrp = self:HRP()
    local bestD
    pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ClickDetector") and v.Parent then
                local name = string.lower(v.Parent.Name)
                if string.find(name, string.lower(keyword), 1, true) then
                    local root = v.Parent
                    if root.IsA and root:IsA("Model") then
                        root = root.PrimaryPart or root:FindFirstChildWhichIsA("BasePart")
                    end
                    if root and root.Position and hrp then
                        local d = (root.Position - hrp.Position).Magnitude
                        if not bestD or d < bestD then
                            found, bestD = v, d
                        end
                    else
                        found = found or v
                    end
                end
            end
        end
    end)
    if not found then return false end
    if found.Parent then
        local root = found.Parent
        if root.IsA and root:IsA("Model") then
            root = root.PrimaryPart or root:FindFirstChildWhichIsA("BasePart")
        end
        if root and root.Position then
            self:TP(root.Position)
            task.wait(0.25)
        end
    end
    if fireclickdetector then
        pcall(function() fireclickdetector(found) end)
    else
        pcall(function() self:FirePrompt(self:FindPrompt(keyword)) end)
    end
    return true
end

function Zaka:WorldToScreen(pos)
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local sp, onScreen = cam:WorldToViewportPoint(pos)
    if onScreen and sp.Z > 0 then
        return Vector2.new(sp.X, sp.Y)
    end
    return nil
end

---------------------------------------------------------------------------
-- 7. DỮ LIỆU GAME
---------------------------------------------------------------------------
-- { Level yêu cầu, tên quest gửi remote, { tên mob trong workspace } }
Zaka.Quests = {
    { 1,     "Bandit",              { "Bandit" } },
    { 10,    "Monkey",              { "Monkey" } },
    { 20,    "Gorilla",             { "Gorilla" } },
    { 30,    "Pirate",              { "Pirate" } },
    { 40,    "Brute",               { "Brute" } },
    { 55,    "Swordsman",           { "Swordsman" } },
    { 70,    "Sky Bandit",          { "Sky Bandit" } },
    { 90,    "Dark Master",         { "Dark Master" } },
    { 110,   "Prisoner",            { "Prisoner" } },
    { 130,   "Dangerous Prisoner",  { "Dangerous Prisoner" } },
    { 150,   "Toga Warrior",        { "Toga Warrior" } },
    { 175,   "Gladiator",           { "Gladiator" } },
    { 200,   "Military Soldier",    { "Military Soldier" } },
    { 225,   "Military Spy",        { "Military Spy" } },
    { 275,   "Fishman Warrior",     { "Fishman Warrior" } },
    { 325,   "Fishman Commando",    { "Fishman Commando" } },
    { 400,   "Fishman Lord",        { "Fishman Lord" } },
    { 450,   "God's Guard",         { "God's Guard" } },
    { 500,   "Shanda",              { "Shanda" } },
    { 550,   "Royal Guard",         { "Royal Guard" } },
    { 625,   "Magma Ninja",         { "Magma Ninja" } },
    { 700,   "Pirate",              { "Pirate" } },
    { 775,   "Water Fighter",       { "Water Fighter" } },
    { 850,   "Sea Soldier",         { "Sea Soldier" } },
    { 900,   "Arctic Warrior",      { "Arctic Warrior" } },
    { 975,   "Snow Trooper",        { "Snow Trooper" } },
    { 1050,  "Winter Warrior",      { "Winter Warrior" } },
    { 1125,  "Reborn Skeleton",     { "Reborn Skeleton" } },
    { 1200,  "Living Zombie",       { "Living Zombie" } },
    { 1275,  "Demonic Soul",        { "Demonic Soul" } },
    { 1350,  "Posessed Mummy",      { "Posessed Mummy" } },
    { 1425,  "Pirate Millionaire",  { "Pirate Millionaire" } },
    { 1500,  "Pistol Billionaire",  { "Pistol Billionaire" } },
    { 1575,  "Dragon Crew Archer",  { "Dragon Crew Archer" } },
    { 1650,  "Dragon Crew Warrior", { "Dragon Crew Warrior" } },
    { 1725,  "Female Islander",     { "Female Islander" } },
    { 1800,  "Giant Islander",      { "Giant Islander" } },
    { 1900,  "Marine Captain",      { "Marine Captain" } },
    { 2000,  "Forest Pirate",       { "Forest Pirate" } },
    { 2100,  "Mythological Pirate", { "Mythological Pirate" } },
    { 2200,  "Jungle Pirate",       { "Jungle Pirate" } },
    { 2300,  "Musketeer Pirate",    { "Musketeer Pirate" } },
    { 2400,  "Reborn Skeleton",     { "Reborn Skeleton" } },
    { 2500,  "Elite Pirate",        { "Elite Pirate" } },
    { 2600,  "Pirate King",         { "Pirate King" } },
}

Zaka.Bosses = {
    "Saber Expert", "Gorilla King", "Bobby", "The Saw", "Yeti", "Fajita",
    "Cursed Captain", "Rip Indra", "Don Swan", "Order", "Darkbeard", "Longma",
    "Soul Reaper", "Ice Admiral", "Captain Caviar", "Cake Queen", "Cake Prince",
    "Dough King", "Katakuri", "Thunder God", "Stone", "Diamond", "Jeremy",
    "Smoke Admiral", "Wysper", "Trial God", "Cursed Skeleton",
}

Zaka.Fruits = {
    "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame",
    "Falcon", "Ice", "Sand", "Dark", "Diamond", "Light", "Rubber", "Barrier",
    "Ghost", "Magma", "Door", "Love", "Quake", "Buddha", "String", "Phoenix",
    "Rumble", "Paw", "Gravity", "Dough", "Shadow", "Venom", "Control", "Spirit",
    "Dragon", "Leopard", "Kitsune", "Mammoth", "T-Rex", "Yeti", "Gas", "Sound",
    "Creation", "Portal", "Pain", "Blizzard", "Warp", "Chop", "Eagle",
}

-- Phẩm chất trái: dùng để tô màu ESP.
-- common = tên màu thường; rare trở lên = 7 sắc cầu vồng.
Zaka.FruitRarity = {
    Rocket = "common", Spin = "common", Blade = "common", Spring = "common",
    Bomb = "common", Smoke = "common", Spike = "common", Flame = "common",
    Falcon = "common", Chop = "common", Eagle = "common",
    Ice = "uncommon", Sand = "uncommon", Dark = "uncommon", Diamond = "uncommon",
    Light = "uncommon", Rubber = "uncommon", Barrier = "uncommon", Ghost = "uncommon",
    Magma = "rare", Door = "rare", Love = "rare", String = "rare",
    Quake = "legendary", Buddha = "legendary", Phoenix = "legendary",
    Rumble = "legendary", Paw = "legendary", Gravity = "legendary",
    Yeti = "legendary", Gas = "legendary", Sound = "legendary",
    Creation = "legendary", Portal = "legendary", Pain = "legendary",
    Blizzard = "legendary", Warp = "legendary",
    Dough = "mythical", Shadow = "mythical", Venom = "mythical",
    Control = "mythical", Spirit = "mythical", Dragon = "mythical",
    Leopard = "mythical", Kitsune = "mythical", Mammoth = "mythical",
    ["T-Rex"] = "mythical",
}

Zaka.RarityRank = { common = 1, uncommon = 2, rare = 3, legendary = 4, mythical = 5 }

Zaka.RarityColor = {
    common    = Color3.fromRGB(226, 232, 240),
    uncommon  = Color3.fromRGB(120, 220, 255),
    rare      = Color3.fromRGB(140, 160, 255),
    legendary = Color3.fromRGB(255, 196, 92),
    mythical  = Color3.fromRGB(255, 120, 210),
}

function Zaka:FruitRarityOf(name)
    local n = tostring(name or "")
    local key = nil
    for _, f in ipairs(self.Fruits) do
        if string.find(string.lower(n), string.lower(f), 1, true) then
            if not key or #f > #key then key = f end
        end
    end
    return (key and self.FruitRarity[key]) or "uncommon", key
end

-- 7 sắc cầu vồng: đổi màu theo thời gian để nhìn là biết hàng hiếm
function Zaka:RainbowColor(seed)
    local t = os.clock() * 0.35 + (seed or 0)
    local h = (t % 1 + 1) % 1
    return Color3.fromHSV(h, 0.82, 1)
end

-- Danh sách đảo để TP (tìm theo tên trong workspace, không hard-code toạ độ)
Zaka.Islands = {
    { sea = 1, name = "Windmill",     kw = { "Windmill", "Village" } },
    { sea = 1, name = "Marine Fortress", kw = { "Marine Fortress", "Fortress" } },
    { sea = 1, name = "Middle Town",  kw = { "Middle Town", "MiddleTown" } },
    { sea = 1, name = "Jungle",       kw = { "Jungle" } },
    { sea = 1, name = "Pirate Village", kw = { "Pirate Village", "PirateVillage" } },
    { sea = 1, name = "Desert",       kw = { "Desert" } },
    { sea = 1, name = "Frozen Village", kw = { "Frozen Village", "FrozenVillage" } },
    { sea = 1, name = "Colosseum",    kw = { "Colosseum" } },
    { sea = 1, name = "Prison",       kw = { "Prison", "Impel" } },
    { sea = 1, name = "Magma Village", kw = { "Magma Village", "MagmaVillage" } },
    { sea = 1, name = "Underwater City", kw = { "Underwater City", "UnderwaterCity" } },
    { sea = 1, name = "Fountain City", kw = { "Fountain City", "FountainCity" } },
    { sea = 1, name = "Sky Island",   kw = { "Sky Island", "SkyIsland", "Sky" } },
    { sea = 2, name = "Kingdom of Rose", kw = { "Kingdom of Rose", "Kingdom", "Rose" } },
    { sea = 2, name = "Green Zone",   kw = { "Green Zone", "GreenZone" } },
    { sea = 2, name = "Graveyard",    kw = { "Graveyard", "Cursed Ship" } },
    { sea = 2, name = "Snow Mountain", kw = { "Snow Mountain", "SnowMountain" } },
    { sea = 2, name = "Hot and Cold", kw = { "Hot and Cold", "HotAndCold" } },
    { sea = 2, name = "Cursed Ship",  kw = { "Cursed Ship", "CursedShip" } },
    { sea = 2, name = "Ice Castle",   kw = { "Ice Castle", "IceCastle" } },
    { sea = 2, name = "Forgotten Island", kw = { "Forgotten Island", "Forgotten" } },
    { sea = 3, name = "Port Town",    kw = { "Port Town", "PortTown" } },
    { sea = 3, name = "Hydra Island", kw = { "Hydra Island", "Hydra" } },
    { sea = 3, name = "Great Tree",   kw = { "Great Tree", "GreatTree" } },
    { sea = 3, name = "Castle on the Sea", kw = { "Castle on the Sea", "Castle" } },
    { sea = 3, name = "Floating Turtle", kw = { "Floating Turtle", "FloatingTurtle" } },
    { sea = 3, name = "Haunted Castle", kw = { "Haunted Castle", "Haunted" } },
    { sea = 3, name = "Sea of Treats", kw = { "Sea of Treats", "Treats" } },
    { sea = 3, name = "Tiki Outpost", kw = { "Tiki", "Outpost" } },
}

-- Code + hạn sử dụng. Script tự bỏ qua code đã hết hạn.
-- Định dạng: { code = "TEN_CODE", exp = "YYYY-MM-DD" }  (exp = nil → thử luôn)
Zaka.CodeList = {
    { code = "SUB2GAMERROBOT_EXP1", exp = "2025-01-31" },
    { code = "SUB2GAMERROBOT_RESET1", exp = "2025-01-31" },
    { code = "Sub2Fer999", exp = "2024-12-31" },
    { code = "Enyu_is_Pro", exp = "2024-12-31" },
    { code = "Magicbus", exp = "2024-12-31" },
    { code = "JCWK", exp = "2024-12-31" },
    { code = "Starcodeheo", exp = "2024-12-31" },
    { code = "Bluxxy", exp = "2024-12-31" },
    { code = "Fudd10", exp = nil },
    { code = "Fudd10_V2", exp = nil },
    { code = "Bignews", exp = nil },
    { code = "Axiore", exp = nil },
    { code = "Sub2Daigrock", exp = nil },
    { code = "Tantoru", exp = nil },
    { code = "Seca", exp = nil },
    { code = "Kittgaming", exp = nil },
    { code = "Sub2CaptainMaui", exp = nil },
    { code = "THEGREATACE", exp = nil },
}

function Zaka:CodeExpired(exp)
    if not exp or exp == "" then return false end
    local y, m, d = string.match(exp, "(%d%d%d%d)%-(%d%d)%-(%d%d)")
    if not y then return false end
    local now = os.date("*t")
    local a = tonumber(y) * 372 + tonumber(m) * 31 + tonumber(d)
    local b = now.year * 372 + now.month * 31 + now.day
    return b > a
end

-- Boss → mốc thời gian hồi sinh tham khảo (giây). Chỉ để ước lượng trên ESP.
Zaka.BossRespawn = {
    ["Saber Expert"] = 900,
    ["Gorilla King"] = 900,
    ["Bobby"] = 900,
    ["The Saw"] = 900,
    ["Yeti"] = 900,
    ["Fajita"] = 1200,
    ["Cursed Captain"] = 1800,
    ["Rip Indra"] = 1800,
    ["Don Swan"] = 1800,
    ["Order"] = 1800,
    ["Darkbeard"] = 3600,
    ["Longma"] = 1800,
    ["Soul Reaper"] = 3600,
    ["Ice Admiral"] = 1200,
    ["Captain Caviar"] = 1800,
    ["Cake Queen"] = 1800,
    ["Cake Prince"] = 2400,
    ["Dough King"] = 3600,
    ["Katakuri"] = 2400,
    ["Thunder God"] = 1800,
}

Zaka.RaceStages = {
    {
        v = 2,
        title = "Tộc V2 — Đấu trường Colosseum",
        where = "Biển 2 • Colosseum",
        npc = { "Trial Master", "Colosseum", "Trial" },
        checkpoints = { "Gate", "Checkpoint", "Ring", "Trial" },
        boss = { "Trial" },
        note = "Bấm prompt của Trial Master rồi chạy qua các cổng. Auto sẽ TP lần lượt qua từng cổng.",
    },
    {
        v = 3,
        title = "Tộc V3 — Trial of God",
        where = "Biển 3 • Castle on the Sea",
        npc = { "Trial of God", "Trial God", "God" },
        checkpoints = { "Gate", "Checkpoint", "Trial", "Altar" },
        boss = { "Trial God", "God" },
        note = "Cần đánh bại Trial God sau khi qua cổng. Bật kill aura trước khi chạy bước này sẽ nhanh hơn.",
    },
    {
        v = 4,
        title = "Tộc V4 — Temple of Time",
        where = "Biển 3 • Temple of Time",
        npc = { "Temple", "Time", "Temple of Time" },
        checkpoints = { "Gear", "Gate", "Checkpoint", "Trial" },
        boss = { "Trial", "Dough King" },
        note = "V4 cần vào cổng Temple, làm trial thu thập bánh răng rồi đánh boss. Auto TP + đánh, phần chọn đáp án phải bấm tay.",
    },
}

-- Giá tham khảo để auto mua (chỉ dùng để chặn mua khi thiếu beli)
Zaka.ShopItems = {
    { key = "Buso",   name = "Haki vũ trang (Buso)",  price = 3000000 },
    { key = "Geppo",  name = "Geppo",                  price = 10000 },
    { key = "Soru",   name = "Soru",                   price = 10000 },
    { key = "Random", name = "Random trái (shop)",     price = 100000 },
}

---------------------------------------------------------------------------
-- 8. QUÉT THẾ GIỚI
---------------------------------------------------------------------------
function Zaka:ScanGap()
    if self.Cfg.LowEnd then return 2.6 end
    return 1.2
end

local function hasWord(name, list)
    local ln = string.lower(tostring(name))
    for _, w in ipairs(list) do
        if string.find(ln, string.lower(w), 1, true) then
            return true, w
        end
    end
    return false, nil
end

function Zaka:ObjPos(obj)
    if not obj then return nil end
    local ok, pos = pcall(function()
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Model") then
            return (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) and
                (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")).Position
        end
        if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
            return obj.Handle.Position
        end
        return nil
    end)
    if ok then return pos end
    return nil
end

-- tên trái: có chữ "fruit" hoặc dạng nội bộ "Dragon-Dragon" / "T-Rex-T-Rex"
local function looksLikeFruit(name)
    local ln = string.lower(tostring(name))
    if string.find(ln, "fruit", 1, true) then return true end
    return string.match(tostring(name), "^(.+)%-%1$") ~= nil
end

-- Quét NHẸ: chỉ đọc con trực tiếp của workspace + vài folder đã biết.
-- Bản cũ GetDescendants toàn map mỗi 1.2s (hàng chục nghìn part, so 47 tên trái cho từng part):
--   • nặng/lag/đầy RAM trên điện thoại
--   • nhận nhầm Door, Light, Dark, Ice, Spin... thành "trái" → ESP/nhặt trái/sniper chạy lung tung
function Zaka:ScanWorld()
    local w = {
        t = os.clock(), fruits = {}, chests = {}, bosses = {},
        drops = {}, mobs = {}, npcs = {},
    }
    local ok = pcall(function()
        for _, v in ipairs(workspace:GetChildren()) do
            local isTool = v:IsA("Tool")
            if (isTool or v:IsA("Model") or v:IsA("BasePart"))
                and not Players:GetPlayerFromCharacter(v)
                and not (v:IsA("Model") and v:FindFirstChildOfClass("Humanoid")) then
                local pos = Zaka:ObjPos(v)
                if pos then
                    local ln = string.lower(tostring(v.Name))
                    if looksLikeFruit(v.Name) and (isTool or v:FindFirstChild("Handle")) then
                        local _, fname = hasWord(v.Name, Zaka.Fruits)
                        table.insert(w.fruits, { obj = v, pos = pos, name = fname or v.Name })
                    elseif isTool then
                        table.insert(w.drops, { obj = v, pos = pos, name = v.Name })
                    elseif v:IsA("BasePart")
                        and (string.find(ln, "bone", 1, true) or string.find(ln, "drop", 1, true)
                            or string.find(ln, "item", 1, true)) then
                        -- xương / đồ rơi dạng part (không phải Tool)
                        table.insert(w.drops, { obj = v, pos = pos, name = v.Name })
                    end
                    if string.find(ln, "chest", 1, true) then
                        table.insert(w.chests, { obj = v, pos = pos, name = v.Name })
                    end
                end
            end
        end

        local cm = workspace:FindFirstChild("ChestModels")
        if cm then
            for _, c in ipairs(cm:GetChildren()) do
                local pos = Zaka:ObjPos(c)
                if pos then table.insert(w.chests, { obj = c, pos = pos, name = c.Name }) end
            end
        end

        local npcs = workspace:FindFirstChild("NPCs")
        if npcs then
            for _, n in ipairs(npcs:GetChildren()) do
                local pos = Zaka:ObjPos(n)
                if pos then table.insert(w.npcs, { obj = n, pos = pos, name = n.Name }) end
            end
        end

        for _, m in ipairs(Zaka:LiveMobs()) do
            local isBoss, bname = hasWord(m.name, Zaka.Bosses)
            table.insert(w.mobs, {
                obj = m.model, pos = m.part.Position, name = m.name, boss = isBoss, bossName = bname,
            })
            if isBoss then
                table.insert(w.bosses, { obj = m.model, pos = m.part.Position, name = m.name })
            end
        end
    end)
    if not ok then return self.World end
    self.World = w
    return w
end

function Zaka:WorldData()
    local gap = self:ScanGap()
    if os.clock() - self.World.t > gap then
        return self:ScanWorld()
    end
    return self.World
end

function Zaka:ScanMobs()
    local list = {}
    for _, m in ipairs(self:LiveMobs()) do table.insert(list, m.model) end
    self.MobCache = { t = os.clock(), list = list }
    return list
end

function Zaka:Mobs()
    if os.clock() - self.MobCache.t > self:ScanGap() then
        return self:ScanMobs()
    end
    return self.MobCache.list
end

function Zaka:FindMobs(names, maxDist)
    local w = self:WorldData()
    local hrp = self:HRP()
    local out = {}
    for _, entry in ipairs(w.mobs) do
        local m = entry.obj
        local matched, exact = false, false
        for _, n in ipairs(names) do
            if m.Name == n then
                matched, exact = true, true
                break
            elseif string.find(string.lower(m.Name), string.lower(n), 1, true) then
                matched = true
            end
        end
        if matched then
            local p = m:FindFirstChild("HumanoidRootPart")
            local hum = m:FindFirstChildOfClass("Humanoid")
            if p and hum and hum.Health > 0 then
                local d = 0
                if hrp then d = (p.Position - hrp.Position).Magnitude end
                if not maxDist or d <= maxDist then
                    table.insert(out, { model = m, part = p, dist = d, exact = exact })
                end
            end
        end
    end
    table.sort(out, function(a, b)
        if a.exact ~= b.exact then return a.exact end
        return a.dist < b.dist
    end)
    return out
end

function Zaka:FindAnyMob(maxDist)
    local w = self:WorldData()
    local best, bestD
    local hrp = self:HRP()
    for _, entry in ipairs(w.mobs) do
        local m = entry.obj
        local p = m:FindFirstChild("HumanoidRootPart")
        local hum = m:FindFirstChildOfClass("Humanoid")
        if p and hum and hum.Health > 0 then
            local d = hrp and (p.Position - hrp.Position).Magnitude or 0
            if not maxDist or d <= maxDist then
                if not bestD or d < bestD then
                    best, bestD = { model = m, part = p, dist = d }, d
                end
            end
        end
    end
    return best
end

function Zaka:FindWorkspace(keyword, class)
    local out = {}
    pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if (not class or v:IsA(class))
                and string.find(string.lower(tostring(v.Name)), string.lower(keyword), 1, true) then
                local pos = self:ObjPos(v)
                if pos then
                    table.insert(out, { obj = v, pos = pos, name = v.Name })
                end
            end
        end
    end)
    table.sort(out, function(a, b)
        local hrp = self:HRP()
        if not hrp then return a.name < b.name end
        return (a.pos - hrp.Position).Magnitude < (b.pos - hrp.Position).Magnitude
    end)
    return out
end

function Zaka:InventoryFruits()
    local out = {}
    local bags = { LP:FindFirstChild("Backpack") }
    local char = self:Char()
    if char then table.insert(bags, char) end
    for _, bag in ipairs(bags) do
        if bag then
            for _, t in ipairs(bag:GetChildren()) do
                if t:IsA("Tool") then
                    local isFruit = hasWord(t.Name, Zaka.Fruits)
                    if isFruit then
                        table.insert(out, t.Name)
                    end
                end
            end
        end
    end
    return out
end

---------------------------------------------------------------------------
-- 9. ESP
---------------------------------------------------------------------------
local function newDrawingText(size, color)
    if not Drawing then return nil end
    local ok, d = pcall(function()
        local t = Drawing.new("Text")
        t.Size = size or 13
        t.Center = true
        t.Outline = true
        t.OutlineColor = Color3.new(0, 0, 0)
        t.Color = color or Color3.fromRGB(255, 255, 255)
        t.Transparency = 1
        t.Visible = false
        return t
    end)
    if ok then return d end
    return nil
end

local function newBillboard(part, text, color)
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.fromOffset(220, 34)
    bb.AlwaysOnTop = true
    bb.Adornee = part
    bb.Parent = part
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromScale(1, 1)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextColor3 = color
    lbl.TextStrokeTransparency = 0
    lbl.Text = text
    lbl.Parent = bb
    return bb
end

function Zaka:ESPRefresh()
    local useDrawing = Drawing ~= nil
    local seen = {}
    local w = self:WorldData()
    local hrp = self:HRP()
    local myPos = hrp and hrp.Position or Vector3.zero
    local cap = self.Cfg.LowEnd and 26 or 70
    local count = 0

    local function draw(key, label, color, pos, part)
        if count >= cap then return end
        count = count + 1
        seen[key] = true
        local slot = self.ESPDraw[key]
        if not slot then
            slot = {}
            if useDrawing then
                slot.drawing = newDrawingText(13, color)
            end
            if not slot.drawing and part then
                slot.bb = newBillboard(part, label, color)
            end
            self.ESPDraw[key] = slot
        end
        if slot.drawing then
            local sp = self:WorldToScreen(pos)
            if sp then
                slot.drawing.Position = sp
                slot.drawing.Text = label
                slot.drawing.Color = color
                slot.drawing.Visible = true
            else
                slot.drawing.Visible = false
            end
        elseif slot.bb then
            if slot.bb.Adornee ~= part then
                pcall(function() slot.bb.Adornee = part end)
            end
        end
    end

    if self.Cfg.ESPFruit then
        for _, f in ipairs(w.fruits) do
            local part = self:PartOf(f.obj)
            local d = math.floor((f.pos - myPos).Magnitude)
            draw("fruit_" .. tostring(f.obj), "[TRÁI] " .. f.name .. " • " .. d .. "m",
                Color3.fromRGB(255, 214, 64), f.pos, part)
        end
    end
    if self.Cfg.ESPChest then
        for _, c in ipairs(w.chests) do
            local part = self:PartOf(c.obj)
            local d = math.floor((c.pos - myPos).Magnitude)
            draw("chest_" .. tostring(c.obj), "[RƯƠNG] " .. d .. "m",
                Color3.fromRGB(110, 255, 170), c.pos, part)
        end
    end
    if self.Cfg.ESPBoss then
        for _, b in ipairs(w.bosses) do
            local part = self:PartOf(b.obj)
            local d = math.floor((b.pos - myPos).Magnitude)
            draw("boss_" .. tostring(b.obj), "[BOSS] " .. b.name .. " • " .. d .. "m",
                Color3.fromRGB(255, 92, 122), b.pos, part)
        end
    end
    if self.Cfg.ESPPlayer then
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then
                local phrp = pl.Character:FindFirstChild("HumanoidRootPart")
                if phrp then
                    draw("pl_" .. pl.Name,
                        pl.Name .. " • " .. math.floor((phrp.Position - myPos).Magnitude) .. "m",
                        Color3.fromRGB(120, 200, 255), phrp.Position, phrp)
                end
            end
        end
    end

    for key, slot in pairs(self.ESPDraw) do
        if not seen[key] then
            if slot.drawing then pcall(function() slot.drawing:Remove() end) end
            if slot.bb then pcall(function() slot.bb:Destroy() end) end
            self.ESPDraw[key] = nil
        end
    end
end

---------------------------------------------------------------------------
-- 9.1 ESP v4 — đồng hồ xuất hiện + màu phẩm chất + hồ sơ người chơi
---------------------------------------------------------------------------
-- Mốc "lần đầu nhìn thấy" của từng vật thể → hiện được thời gian nó xuất hiện.
Zaka.SeenAt = {}
Zaka.PlayerCache = { t = 0, list = {} }

-- Lấy BasePart để gắn nhãn BillboardGui (Tool không có PrimaryPart → dùng Handle)
function Zaka:PartOf(obj)
    if not obj then return nil end
    local ok, part = pcall(function()
        if obj:IsA("BasePart") then return obj end
        if obj:IsA("Model") then
            return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        end
        if obj:IsA("Tool") then
            return obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart")
        end
        return obj:FindFirstChildWhichIsA("BasePart")
    end)
    if ok then return part end
    return nil
end

function Zaka:FmtClock(sec)
    sec = math.floor(tonumber(sec) or 0)
    if sec < 0 then sec = 0 end
    if sec >= 3600 then
        return string.format("%dh%02dm", math.floor(sec / 3600), math.floor((sec % 3600) / 60))
    elseif sec >= 60 then
        return string.format("%dm%02ds", math.floor(sec / 60), sec % 60)
    end
    return tostring(sec) .. "s"
end

function Zaka:SeenAge(key)
    local now = os.clock()
    if not self.SeenAt[key] then self.SeenAt[key] = now end
    return now - self.SeenAt[key]
end

-- Hồ sơ người chơi: level, bounty, và vũ khí đang cầm (melee / kiếm / trái / súng)
function Zaka:PlayerSnapshot(pl)
    local snap = {
        name = pl.DisplayName or pl.Name,
        raw = pl.Name,
        level = 0,
        bounty = 0,
        melee = nil, sword = nil, fruit = nil, gun = nil,
        pos = nil,
    }
    pcall(function()
        local ls = pl:FindFirstChild("leaderstats")
        if ls then
            local lv = ls:FindFirstChild("Level")
            if lv then snap.level = tonumber(lv.Value) or 0 end
            local bt = ls:FindFirstChild("Bounty") or ls:FindFirstChild("Beli")
            if bt then snap.bounty = tonumber(bt.Value) or 0 end
        end
        local char = pl.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                snap.pos = hrp.Position
                snap.part = hrp
            end
            for _, t in ipairs(char:GetChildren()) do
                if t:IsA("Tool") then
                    local kind = self:ClassifyTool(t)
                    if kind == "Sword" then snap.sword = t.Name
                    elseif kind == "Gun" then snap.gun = t.Name
                    elseif kind == "Fruit" then snap.fruit = t.Name
                    elseif kind == "Melee" then snap.melee = t.Name end
                end
            end
        end
    end)
    return snap
end

function Zaka:PlayerCacheRefresh()
    local now = os.clock()
    if now - (self.PlayerCache.t or 0) < 0.4 then return self.PlayerCache.list end
    local list = {}
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LP then
            local snap = self:PlayerSnapshot(pl)
            if snap.pos then
                snap.pl = pl
                snap.bountyText = (snap.bounty >= 1000000)
                    and string.format("%.1fM", snap.bounty / 1000000)
                    or tostring(math.floor(snap.bounty))
                table.insert(list, snap)
            end
        end
    end
    self.PlayerCache = { t = now, list = list }
    return list
end

function Zaka:PlayerLabel(snap, dist, maxRange)
    if self.Cfg.ESPPlayerInfo == false then
        local short = tostring(snap.name)
        if self.Cfg.ESPDist and dist then short = short .. " • " .. math.floor(dist) .. "m" end
        return short
    end
    local bits = {}
    table.insert(bits, tostring(snap.name))
    if snap.level and snap.level > 0 then
        table.insert(bits, "Lv " .. tostring(snap.level))
    end
    -- icon vũ khí: chỉ hiện cái nào người đó đang thực sự cầm
    if snap.melee then table.insert(bits, "✊" .. tostring(snap.melee)) end
    if snap.sword then table.insert(bits, "⚔" .. tostring(snap.sword)) end
    if snap.gun then table.insert(bits, "⌖" .. tostring(snap.gun)) end
    if snap.fruit then table.insert(bits, "✦" .. tostring(snap.fruit)) end
    if snap.bounty and snap.bounty > 0 then
        table.insert(bits, "☠" .. tostring(snap.bountyText))
    end
    if self.Cfg.ESPDist and dist then
        table.insert(bits, math.floor(dist) .. "m")
    end
    return table.concat(bits, " • ")
end

-- Vẽ ESP v4: ghi đè bản cũ (bản cũ chỉ có tên + khoảng cách)
function Zaka:ESPRefresh()
    local useDrawing = Drawing ~= nil
    local seen = {}
    local w = self:WorldData()
    local hrp = self:HRP()
    local myPos = hrp and hrp.Position or Vector3.zero
    local cap = self.Cfg.LowEnd and math.min(30, self.Cfg.ESPLimit or 70) or (self.Cfg.ESPLimit or 70)
    local count = 0
    local rainbow = self.Cfg.ESPRainbow ~= false

    local function draw(key, label, color, pos, part)
        seen[key] = true
        if count >= cap then return end
        count = count + 1
        local slot = self.ESPDraw[key]
        if not slot then
            slot = {}
            if useDrawing then
                slot.drawing = newDrawingText(13, color)
            end
            if not slot.drawing and part then
                slot.bb = newBillboard(part, label, color)
            end
            self.ESPDraw[key] = slot
        end
        if slot.drawing then
            local sp = self:WorldToScreen(pos)
            if sp then
                slot.drawing.Position = sp
                slot.drawing.Text = label
                slot.drawing.Color = color
                slot.drawing.Visible = true
            else
                slot.drawing.Visible = false
            end
        elseif slot.bb then
            if slot.bb.Adornee ~= part then
                pcall(function() slot.bb.Adornee = part end)
            end
            local lbl = slot.bb:FindFirstChildOfClass("TextLabel")
            if lbl then
                lbl.Text = label
                lbl.TextColor3 = color
            end
        end
    end

    -- TRÁI ÁC QUỶ: tên theo phẩm chất (hiếm trở lên = cầu vồng) + mét + giờ xuất hiện
    if self.Cfg.ESPFruit then
        for i, f in ipairs(w.fruits) do
            local part = f.obj:IsA("BasePart") and f.obj or f.obj.PrimaryPart
            local d = math.floor((f.pos - myPos).Magnitude)
            local rarity = self:FruitRarityOf(f.name)
            local rank = self.RarityRank[rarity] or 1
            local key = "fruit_" .. tostring(f.obj)
            local age = self:SeenAge(key)
            local color = self.RarityColor[rarity] or Color3.fromRGB(226, 232, 240)
            if rarity ~= "common" and rainbow then
                color = self:RainbowColor(i * 0.13)
            end
            local label = string.format("[%s] %s • %dm", string.upper(rarity), f.name, d)
            if self.Cfg.ESPTimer then
                label = label .. " • ⏱" .. self:FmtClock(age)
            end
            draw(key, label, color, f.pos, part)
        end
    end

    -- RƯƠNG
    if self.Cfg.ESPChest then
        for _, c in ipairs(w.chests) do
            local part = c.obj:IsA("BasePart") and c.obj or c.obj.PrimaryPart
            local d = math.floor((c.pos - myPos).Magnitude)
            local key = "chest_" .. tostring(c.obj)
            local age = self:SeenAge(key)
            local label = "[RƯƠNG] " .. d .. "m"
            if self.Cfg.ESPTimer then label = label .. " • ⏱" .. self:FmtClock(age) end
            draw(key, label, Color3.fromRGB(110, 255, 170), c.pos, part)
        end
    end

    -- BOSS: đếm thời gian đã xuất hiện + ước lượng hồi sinh
    if self.Cfg.ESPBoss then
        for _, b in ipairs(w.bosses) do
            local part = b.obj:IsA("BasePart") and b.obj or b.obj.PrimaryPart
            local d = math.floor((b.pos - myPos).Magnitude)
            local key = "boss_" .. tostring(b.obj)
            local age = self:SeenAge(key)
            local label = "[BOSS] " .. b.name .. " • " .. d .. "m"
            if self.Cfg.ESPTimer then
                label = label .. " • ⏱" .. self:FmtClock(age)
                local respawn = self.BossRespawn[b.name]
                if respawn and self.Cfg.BossTimer then
                    local left = respawn - age
                    if left > 0 then
                        label = label .. " • hồi ~" .. self:FmtClock(left)
                    end
                end
            end
            draw(key, label, Color3.fromRGB(255, 92, 122), b.pos, part)
        end
    end

    -- VẬT PHẨM RƠI / VŨ KHÍ HIẾM: có đồng hồ thời gian xuất hiện
    if self.Cfg.ESPDrop or self.Cfg.ESPBone then
        for _, dr in ipairs(w.drops) do
            local name = tostring(dr.name or "")
            local isBone = string.find(string.lower(name), "bone", 1, true) ~= nil
            local want = (isBone and self.Cfg.ESPBone) or (not isBone and self.Cfg.ESPDrop)
            if want then
                local part = self:PartOf(dr.obj)
                local d = math.floor((dr.pos - myPos).Magnitude)
                local key = "drop_" .. tostring(dr.obj)
                local age = self:SeenAge(key)
                local label = (isBone and "[XƯƠNG] " or "[ĐỒ] ") .. name .. " • " .. d .. "m"
                if self.Cfg.ESPTimer then label = label .. " • ⏱" .. self:FmtClock(age) end
                local color = isBone and Color3.fromRGB(235, 235, 210) or Color3.fromRGB(200, 220, 255)
                draw(key, label, color, dr.pos, part)
            end
        end
    end

    -- NPC (tuỳ chọn)
    if self.Cfg.ESPNPC then
        for _, n in ipairs(w.npcs) do
            local part = self:PartOf(n.obj)
            local d = math.floor((n.pos - myPos).Magnitude)
            draw("npc_" .. tostring(n.obj), "[NPC] " .. n.name .. " • " .. d .. "m",
                Color3.fromRGB(180, 190, 210), n.pos, part)
        end
    end

    -- NGƯỜI CHƠI: tên • level • vũ khí đang cầm • bounty • khoảng cách
    if self.Cfg.ESPPlayer then
        local maxRange = self.Cfg.PlayerESPRange or 4000
        for _, snap in ipairs(self:PlayerCacheRefresh()) do
            local d = (snap.pos - myPos).Magnitude
            if d <= maxRange then
                local key = "pl_" .. snap.raw
                local color = Color3.fromRGB(120, 200, 255)
                if snap.bounty and snap.bounty >= 1000000 then
                    color = Color3.fromRGB(255, 170, 90)
                end
                draw(key, self:PlayerLabel(snap, d, maxRange), color, snap.pos, snap.part)
            end
        end
    end

    -- dọn slot + mốc thời gian của vật đã biến mất
    for key, slot in pairs(self.ESPDraw) do
        if not seen[key] then
            if slot.drawing then pcall(function() slot.drawing:Remove() end) end
            if slot.bb then pcall(function() slot.bb:Destroy() end) end
            self.ESPDraw[key] = nil
        end
    end
    for key in pairs(self.SeenAt) do
        if not seen[key] then self.SeenAt[key] = nil end
    end
end

function Zaka:StartESP()
    if self.ESPThread then return end
    self.ESPThread = true
    task.spawn(function()
        while self.ESPThread do
            local any = self.Cfg.ESPFruit or self.Cfg.ESPChest or self.Cfg.ESPBoss
                or self.Cfg.ESPPlayer or self.Cfg.ESPNPC or self.Cfg.ESPDrop or self.Cfg.ESPBone
            if any then
                local ok, err = pcall(function() self:ESPRefresh() end)
                if not ok then self:LogLine("ESP lỗi: " .. tostring(err)) end
                task.wait(self.Cfg.LowEnd and 0.55 or 0.25)
            else
                if next(self.ESPDraw) ~= nil then self:ClearESP() end
                task.wait(0.8)
            end
        end
    end)
end

function Zaka:ClearESP()
    for _, slot in pairs(self.ESPDraw) do
        if slot.drawing then pcall(function() slot.drawing:Remove() end) end
        if slot.bb then pcall(function() slot.bb:Destroy() end) end
    end
    self.ESPDraw = {}
end

---------------------------------------------------------------------------
-- 10. GIAO DIỆN — THEME + HELPER
---------------------------------------------------------------------------
local Theme = {
    bg      = Color3.fromRGB(8, 10, 15),
    bg2     = Color3.fromRGB(12, 15, 22),
    panel   = Color3.fromRGB(14, 18, 26),
    card    = Color3.fromRGB(19, 24, 34),
    card2   = Color3.fromRGB(24, 30, 42),
    line    = Color3.fromRGB(34, 41, 55),
    text    = Color3.fromRGB(233, 239, 250),
    muted   = Color3.fromRGB(146, 158, 180),
    dim     = Color3.fromRGB(99, 110, 132),
    accent  = Color3.fromRGB(64, 214, 255),
    accent2 = Color3.fromRGB(130, 100, 255),
    ok      = Color3.fromRGB(62, 222, 153),
    warn    = Color3.fromRGB(255, 184, 76),
    danger  = Color3.fromRGB(255, 96, 126),
}

local FONT = Enum.Font.Gotham
local FONTB = Enum.Font.GothamBold
local FONTM = Enum.Font.GothamMedium

local function mk(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        o[k] = v
    end
    if parent then o.Parent = parent end
    return o
end

local function corner(o, r)
    local c = mk("UICorner", { CornerRadius = UDim.new(0, r or 10) }, o)
    return c
end

local function stroke(o, color, thickness, transparency)
    local s = mk("UIStroke", {
        Color = color or Theme.line,
        Thickness = thickness or 1,
        Transparency = transparency or 0.35,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, o)
    return s
end

local function pad(o, l, t, r, b)
    mk("UIPadding", {
        PaddingLeft = UDim.new(0, l or 0),
        PaddingTop = UDim.new(0, t or 0),
        PaddingRight = UDim.new(0, r or 0),
        PaddingBottom = UDim.new(0, b or 0),
    }, o)
end

local function gradient(o, c1, c2, rot)
    local g = mk("UIGradient", {
        Color = ColorSequence.new(c1, c2),
        Rotation = rot or 0,
    }, o)
    return g
end

---------------------------------------------------------------------------
-- 11. GROUP + SEARCH
---------------------------------------------------------------------------
function Zaka:Group(tab, title, desc)
    local holder = mk("Frame", {
        Size = UDim2.new(1, 0, 0, desc and 32 or 20),
        BackgroundTransparency = 1,
        Parent = tab,
    }, tab)

    local bar = mk("Frame", {
        Size = UDim2.fromOffset(2, desc and 26 or 11),
        Position = UDim2.fromOffset(0, desc and 2 or 4),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Parent = holder,
    })
    corner(bar, 2)
    gradient(bar, Theme.accent, Theme.accent2, 90)

    mk("TextLabel", {
        Size = UDim2.new(1, -12, 0, 14),
        Position = UDim2.fromOffset(9, desc and 1 or 3),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = string.upper(title),
        Parent = holder,
    })

    if desc then
        mk("TextLabel", {
            Size = UDim2.new(1, -12, 0, 14),
            Position = UDim2.fromOffset(9, 15),
            BackgroundTransparency = 1,
            Font = FONT,
            TextSize = 9,
            TextColor3 = Theme.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = desc,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = holder,
        })
    end

    local group = { header = holder, items = {}, title = string.lower(title) }
    self.Groups[tab] = self.Groups[tab] or {}
    table.insert(self.Groups[tab], group)
    return group
end

function Zaka:Reg(tab, frame, text)
    local groups = self.Groups[tab]
    if not groups or #groups == 0 then
        self:Group(tab, "Khác")
        groups = self.Groups[tab]
    end
    local g = groups[#groups]
    table.insert(g.items, { frame = frame, text = string.lower(text or "") })
    if self.Gui and self.Gui.SearchBox and self.Gui.SearchBox.Text ~= "" then
        self:FilterTab(tab, self.Gui.SearchBox.Text)
    end
end

function Zaka:FilterTab(tab, text)
    local groups = self.Groups[tab]
    if not groups then return end
    local q = string.lower(text or "")
    for _, g in ipairs(groups) do
        local titleHit = q ~= "" and string.find(g.title, q, 1, true) ~= nil
        local any = false
        for _, it in ipairs(g.items) do
            local hit = q == "" or titleHit or string.find(it.text, q, 1, true) ~= nil
            it.frame.Visible = hit
            if hit then any = true end
        end
        g.header.Visible = any
    end
end

---------------------------------------------------------------------------
-- 12. COMPONENT
---------------------------------------------------------------------------
function Zaka:Hint(tab, text)
    if self.Cfg.ShowHints == false then return nil end
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(18, 22, 31),
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(f, 8)
    stroke(f, Color3.fromRGB(30, 37, 51), 1, 0.4)
    pad(f, 9, 6, 9, 6)

    local l = mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = text,
    }, f)
    self:Reg(tab, f, text)
    return f
end

function Zaka:Toggle(tab, key, title, desc, callback)
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, desc and 42 or 34),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(f, 9)
    stroke(f, Theme.line, 1, 0.45)

    mk("TextLabel", {
        Size = UDim2.new(1, -58, 0, 14),
        Position = UDim2.fromOffset(10, desc and 6 or 9),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 11,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = title,
        Parent = f,
    })

    if desc then
        mk("TextLabel", {
            Size = UDim2.new(1, -58, 0, 12),
            Position = UDim2.fromOffset(10, 21),
            BackgroundTransparency = 1,
            Font = FONT,
            TextSize = 9,
            TextColor3 = Theme.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = desc,
            Parent = f,
        })
    end

    local track = mk("Frame", {
        Size = UDim2.fromOffset(30, 16),
        Position = UDim2.new(1, -39, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(45, 51, 66),
        BorderSizePixel = 0,
        Parent = f,
    })
    corner(track, 9)

    local knob = mk("Frame", {
        Size = UDim2.fromOffset(11, 11),
        Position = UDim2.fromOffset(2, 2),
        BackgroundColor3 = Color3.fromRGB(140, 148, 166),
        BorderSizePixel = 0,
        Parent = track,
    })
    corner(knob, 6)

    local hit = mk("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
        Parent = f,
    })

    local function paint(v, instant)
        if v then
            track.BackgroundColor3 = Theme.accent
            knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            local goal = UDim2.fromOffset(16, 2)
            if instant then knob.Position = goal
            else TS:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quint), { Position = goal }):Play() end
        else
            track.BackgroundColor3 = Color3.fromRGB(45, 51, 66)
            knob.BackgroundColor3 = Color3.fromRGB(140, 148, 166)
            local goal = UDim2.fromOffset(2, 2)
            if instant then knob.Position = goal
            else TS:Create(knob, TweenInfo.new(0.16, Enum.EasingStyle.Quint), { Position = goal }):Play() end
        end
    end

    paint(self.Cfg[key] == true, true)
    self.Painters = self.Painters or {}
    self.Painters[key] = self.Painters[key] or {}
    table.insert(self.Painters[key], paint)

    hit.MouseButton1Click:Connect(function()
        local v = not (self.Cfg[key] == true)
        self.Cfg[key] = v
        self:RepaintKey(key) -- cùng một key có thể có 2 công tắc (vd AutoFruit) → vẽ lại tất cả
        if callback then
            task.spawn(function()
                local ok, err = pcall(callback, v)
                if not ok then self:Notify(title .. ": " .. tostring(err), "err") end
            end)
        end
    end)

    self:Reg(tab, f, title .. " " .. (desc or ""))
    return f
end

function Zaka:Slider(tab, key, title, desc, min, max, step, suffix, callback)
    step = step or 1
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(f, 9)
    stroke(f, Theme.line, 1, 0.45)

    mk("TextLabel", {
        Size = UDim2.new(1, -80, 0, 14),
        Position = UDim2.fromOffset(10, 7),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 11,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = title,
        Parent = f,
    })

    if desc then
        mk("TextLabel", {
            Size = UDim2.new(1, -80, 0, 12),
            Position = UDim2.fromOffset(10, 20),
            BackgroundTransparency = 1,
            Font = FONT,
            TextSize = 9,
            TextColor3 = Theme.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = desc,
            Parent = f,
        })
    end

    local pill = mk("Frame", {
        Size = UDim2.fromOffset(58, 18),
        Position = UDim2.new(1, -68, 0, 6),
        BackgroundColor3 = Color3.fromRGB(30, 37, 51),
        BorderSizePixel = 0,
        Parent = f,
    })
    corner(pill, 6)

    local valLbl = mk("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 9.5,
        TextColor3 = Theme.accent,
        Text = tostring(self.Cfg[key]) .. (suffix or ""),
        Parent = pill,
    })

    local track = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 4),
        Position = UDim2.new(0, 10, 1, -14),
        BackgroundColor3 = Color3.fromRGB(43, 50, 65),
        BorderSizePixel = 0,
        Parent = f,
    })
    corner(track, 3)

    local function relOf(v)
        if max <= min then return 0 end
        return math.clamp((v - min) / (max - min), 0, 1)
    end

    local fill = mk("Frame", {
        Size = UDim2.new(relOf(self.Cfg[key]), 0, 1, 0),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Parent = track,
    })
    corner(fill, 3)
    gradient(fill, Theme.accent, Theme.accent2, 0)

    local knob = mk("Frame", {
        Size = UDim2.fromOffset(12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(relOf(self.Cfg[key]), 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Parent = track,
        ZIndex = 3,
    })
    corner(knob, 6)

    local hit = mk("TextButton", {
        Size = UDim2.new(1, 0, 3, 16),
        Position = UDim2.new(0, 0, 0, -6),
        BackgroundTransparency = 1,
        Text = "",
        Parent = track,
        ZIndex = 4,
    })

    local function apply(v)
        v = math.clamp(v, min, max)
        local snapped = min + math.floor((v - min) / step + 0.5) * step
        snapped = math.clamp(snapped, min, max)
        if step < 1 then
            snapped = math.floor(snapped * 100 + 0.5) / 100
        else
            snapped = math.floor(snapped + 0.5)
        end
        self.Cfg[key] = snapped
        local rel = relOf(snapped)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        valLbl.Text = (step < 1 and tostring(snapped) or tostring(math.floor(snapped))) .. (suffix or "")
        if callback then
            task.spawn(function() pcall(callback, snapped) end)
        end
    end

    local dragging = false
    local function fromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        apply(min + (max - min) * rel)
    end

    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            fromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then
            fromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    self:Reg(tab, f, title .. " " .. (desc or ""))
    return f
end

function Zaka:Text(tab, key, title, placeholder, callback)
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(f, 9)
    stroke(f, Theme.line, 1, 0.45)

    mk("TextLabel", {
        Size = UDim2.new(1, -22, 0, 13),
        Position = UDim2.fromOffset(10, 6),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 10.5,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = title,
        Parent = f,
    })

    local box = mk("TextBox", {
        Size = UDim2.new(1, -20, 0, 23),
        Position = UDim2.fromOffset(10, 23),
        BackgroundColor3 = Color3.fromRGB(15, 19, 27),
        BorderSizePixel = 0,
        Font = FONT,
        TextSize = 10.5,
        TextColor3 = Theme.text,
        PlaceholderText = placeholder or "",
        PlaceholderColor3 = Theme.dim,
        Text = tostring(self.Cfg[key] or ""),
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = f,
    })
    corner(box, 6)
    pad(box, 8, 0, 8, 0)

    box.FocusLost:Connect(function()
        self.Cfg[key] = box.Text
        if callback then
            task.spawn(function() pcall(callback, box.Text) end)
        end
    end)

    self:Reg(tab, f, title .. " " .. (placeholder or ""))
    return f
end

function Zaka:Button(tab, title, desc, callback, style)
    local colors = {
        primary = { Theme.accent, Theme.accent2 },
        ghost = { Theme.card2, Theme.card2 },
        danger = { Color3.fromRGB(96, 38, 48), Color3.fromRGB(120, 44, 58) },
        ok = { Color3.fromRGB(26, 78, 60), Color3.fromRGB(30, 96, 72) },
    }
    local pal = colors[style or "ghost"] or colors.ghost

    local f = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, desc and 36 or 29),
        BackgroundColor3 = Theme.card2,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Parent = tab,
    })
    corner(f, 8)
    local st = stroke(f, Theme.line, 1, 0.5)
    gradient(f, pal[1], pal[2], 0)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 10.5,
        TextColor3 = (style == "primary") and Color3.fromRGB(8, 16, 22) or Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = title,
        Parent = f,
    })

    if desc then
        lbl.Size = UDim2.new(1, -20, 0, 15)
        lbl.Position = UDim2.fromOffset(10, 4)
        mk("TextLabel", {
            Size = UDim2.new(1, -20, 0, 12),
            Position = UDim2.fromOffset(10, 20),
            BackgroundTransparency = 1,
            Font = FONT,
            TextSize = 9,
            TextColor3 = (style == "primary") and Color3.fromRGB(20, 45, 60) or Theme.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = desc,
            Parent = f,
        })
    end

    f.MouseEnter:Connect(function()
        st.Transparency = 0.1
    end)
    f.MouseLeave:Connect(function()
        st.Transparency = 0.5
    end)
    f.MouseButton1Click:Connect(function()
        task.spawn(function()
            local ok, err = pcall(callback)
            if not ok then self:Notify(title .. ": " .. tostring(err), "err") end
        end)
    end)

    self:Reg(tab, f, title .. " " .. (desc or ""))
    return f
end

function Zaka:Chips(tab, key, title, options, callback)
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(f, 9)
    stroke(f, Theme.line, 1, 0.45)

    mk("TextLabel", {
        Size = UDim2.new(1, -22, 0, 13),
        Position = UDim2.fromOffset(10, 6),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 10.5,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = title,
        Parent = f,
    })

    local holder = mk("Frame", {
        Size = UDim2.new(1, -18, 0, 22),
        Position = UDim2.fromOffset(9, 24),
        BackgroundTransparency = 1,
        Parent = f,
    })
    mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, holder)

    -- giá trị lưu ở bảng riêng: Instance không cho gán thuộc tính tự đặt (b.Value gây crash cả script)
    local btns = {}
    local function paint()
        for _, it in ipairs(btns) do
            local b = it.btn
            local active = (self.Cfg[key] == it.value)
            b.BackgroundColor3 = active and Theme.accent or Theme.card2
            b.TextColor3 = active and Color3.fromRGB(8, 16, 22) or Theme.muted
            b.Font = active and FONTB or FONTM
        end
    end

    for i, opt in ipairs(options) do
        local label = type(opt) == "table" and opt.label or tostring(opt)
        local value = type(opt) == "table" and opt.value or opt
        local b = mk("TextButton", {
            Size = UDim2.fromOffset(math.max(46, #label * 6.1 + 16), 21),
            BackgroundColor3 = Theme.card2,
            BorderSizePixel = 0,
            Font = FONTM,
            TextSize = 9.5,
            TextColor3 = Theme.muted,
            Text = label,
            LayoutOrder = i,
            AutoButtonColor = false,
            Parent = holder,
        })
        corner(b, 6)
        b.MouseButton1Click:Connect(function()
            self.Cfg[key] = value
            paint()
            if callback then
                task.spawn(function()
                    local ok, err = pcall(callback, value)
                    if not ok then self:Notify(title .. ": " .. tostring(err), "err") end
                end)
            end
        end)
        table.insert(btns, { btn = b, value = value })
    end

    paint()
    self.ChipPainters = self.ChipPainters or {}
    table.insert(self.ChipPainters, paint)
    self:Reg(tab, f, title)
    return f
end

function Zaka:StatCard(holder, title, getter, color)
    local card = mk("Frame", {
        Size = UDim2.new(0.5, -4, 0, 48),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = holder,
    })
    corner(card, 9)
    stroke(card, Theme.line, 1, 0.5)

    local bar = mk("Frame", {
        Size = UDim2.fromOffset(3, 26),
        Position = UDim2.fromOffset(0, 11),
        BackgroundColor3 = color or Theme.accent,
        BorderSizePixel = 0,
        Parent = card,
    })
    corner(bar, 2)

    mk("TextLabel", {
        Size = UDim2.new(1, -18, 0, 12),
        Position = UDim2.fromOffset(11, 7),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = string.upper(title),
        Parent = card,
    })

    local val = mk("TextLabel", {
        Size = UDim2.new(1, -18, 0, 18),
        Position = UDim2.fromOffset(11, 21),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 13,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = "—",
        Parent = card,
    })

    if getter then
        table.insert(self.StatGetters, { label = val, get = getter })
    end
    return card
end

---------------------------------------------------------------------------
-- 13. WINDOW
---------------------------------------------------------------------------
-- Emblem "mặt nạ sừng" vẽ bằng Frame (không cần upload ảnh, không phụ thuộc asset)
function Zaka:LogoEmblem(parent, sizePx, tint)
    local size = sizePx or 34
    local root = mk("Frame", {
        Size = UDim2.fromOffset(size, size),
        BackgroundTransparency = 1,
        Parent = parent,
    })
    local white = tint or Color3.fromRGB(250, 252, 255)
    local dark = Color3.fromRGB(9, 12, 18)

    local function piece(w, h, cx, cy, rot, color)
        local f = mk("Frame", {
            Size = UDim2.fromScale(w, h),
            Position = UDim2.fromScale(cx, cy),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = color or white,
            BorderSizePixel = 0,
            Rotation = rot or 0,
            Parent = root,
        })
        corner(f, 2)
        return f
    end

    -- hai sừng cong lên
    piece(0.11, 0.36, 0.28, 0.24, -24)
    piece(0.11, 0.36, 0.72, 0.24, 24)
    -- vành mặt nạ (đỉnh phẳng)
    piece(0.54, 0.20, 0.50, 0.44, 0)
    -- gò má hai bên
    piece(0.13, 0.34, 0.27, 0.66, 12)
    piece(0.13, 0.34, 0.73, 0.66, -12)
    -- khe dọc giữa mặt nạ
    piece(0.07, 0.18, 0.50, 0.46, 0, dark)
    -- cằm
    piece(0.22, 0.10, 0.50, 0.85, 0)
    return root
end

function Zaka:BuildGui()
    self.StatGetters = {}

    local gui = mk("ScreenGui", {
        Name = "ZakaHub",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 999,
    })
    local ok = pcall(function() gui.Parent = parentGui() end)
    if not ok or not gui.Parent then
        gui.Parent = LP:WaitForChild("PlayerGui")
    end

    local win = mk("Frame", {
        Size = UDim2.fromOffset(636, 444),
        Position = UDim2.new(0.5, -318, 0.5, -222),
        BackgroundColor3 = Theme.bg,
        BorderSizePixel = 0,
        Active = true,
        ClipsDescendants = true,
    }, gui)
    corner(win, 16)
    gradient(win, Color3.fromRGB(12, 15, 23), Color3.fromRGB(9, 11, 16), 90)
    local winStroke = stroke(win, Color3.fromRGB(48, 60, 82), 1, 0.25)

    local glow = mk("Frame", {
        Size = UDim2.fromOffset(320, 180),
        Position = UDim2.fromOffset(-90, -70),
        BackgroundColor3 = Theme.accent2,
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        ZIndex = 0,
    }, win)
    corner(glow, 160)

    local scale = mk("UIScale", {}, win)
    scale.Scale = 1
    local baseScale = 1
    local function fit()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local s = math.min(1, (vp.X - 16) / 636, (vp.Y - 16) / 444)
        baseScale = math.max(0.55, s)
        scale.Scale = baseScale
    end
    fit()

    local function applyScale(v)
        v = math.clamp(tonumber(v) or 1, 0.6, 1.6)
        self.Cfg.GuiScale = math.floor(v * 10 + 0.5) / 10
        scale.Scale = baseScale * self.Cfg.GuiScale
        if self.Gui and self.Gui.ZoomLbl then
            self.Gui.ZoomLbl.Text = tostring(math.floor(self.Cfg.GuiScale * 100 + 0.5)) .. "%"
        end
        pcall(function() self:SaveConfig() end)
    end
    self._ApplyScale = applyScale

    if workspace.CurrentCamera then
        table.insert(self.Connections,
            workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
    end

    -- giữ cả cửa sổ trong màn hình: nếu header (có nút thu nhỏ) tụt lên trên thì kéo xuống,
    -- tự dò lại vài lần để đúng dù UIScale/inset của máy thế nào
    local function clampWindow()
        for _ = 1, 6 do
            task.wait()
            if not (win and win.Parent) then return end
            local ap = win.AbsolutePosition
            local dx = ap.X < 4 and (4 - ap.X) or 0
            local dy = ap.Y < 4 and (4 - ap.Y) or 0
            if dx == 0 and dy == 0 then return end
            win.Position = win.Position + UDim2.fromOffset(dx, dy)
        end
    end
    task.spawn(clampWindow)

    -- HEADER
    local header = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.bg2,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Parent = win,
    })
    mk("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = Theme.line,
        BorderSizePixel = 0,
        Parent = header,
    })

    local logo = mk("Frame", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.fromOffset(13, 11),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Parent = header,
    })
    corner(logo, 9)
    gradient(logo, Theme.accent, Theme.accent2, 35)
    local headEmblem = self:LogoEmblem(logo, 22, Color3.fromRGB(8, 12, 18))
    headEmblem.Position = UDim2.fromOffset(4, 4)

    mk("TextLabel", {
        Size = UDim2.new(0, 190, 0, 16),
        Position = UDim2.fromOffset(51, 10),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 13.5,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "ZakaHub",
        Parent = header,
    })
    mk("TextLabel", {
        Size = UDim2.new(0, 210, 0, 13),
        Position = UDim2.fromOffset(51, 26),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "Blox Fruits • v" .. self.Version .. " • Delta / Arceus",
        Parent = header,
    })

    local function chip(text, xOffset, color)
        local c = mk("Frame", {
            Size = UDim2.fromOffset(66, 24),
            Position = UDim2.new(1, xOffset, 0, 14),
            BackgroundColor3 = Color3.fromRGB(23, 28, 39),
            BorderSizePixel = 0,
            Parent = header,
        })
        corner(c, 7)
        stroke(c, Theme.line, 1, 0.5)
        local l = mk("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = FONTB,
            TextSize = 10,
            TextColor3 = color or Theme.muted,
            Text = text,
            Parent = c,
        })
        return l
    end

    local fpsLbl = chip("FPS --", -240, Theme.ok)
    local lvlLbl = chip("Lv --", -172, Theme.accent)
    local pingLbl = chip("-- ms", -104, Theme.warn)

    local minimize = mk("TextButton", {
        Size = UDim2.fromOffset(26, 26),
        Position = UDim2.new(1, -36, 0, 13),
        BackgroundColor3 = Color3.fromRGB(26, 31, 42),
        BorderSizePixel = 0,
        Font = FONTB,
        TextSize = 15,
        TextColor3 = Theme.muted,
        Text = "–",
        AutoButtonColor = false,
        Parent = header,
    })
    corner(minimize, 8)

    -- SIDEBAR
    local side = mk("Frame", {
        Size = UDim2.fromOffset(146, 1),
        Position = UDim2.fromOffset(8, 58),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        Parent = win,
    })
    corner(side, 11)
    side.Size = UDim2.new(0, 146, 1, -94)
    stroke(side, Theme.line, 1, 0.55)

    -- profile
    local prof = mk("Frame", {
        Size = UDim2.new(1, -12, 0, 44),
        Position = UDim2.fromOffset(6, 6),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = side,
    })
    corner(prof, 9)

    local avatar = mk("Frame", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.fromOffset(8, 8),
        BackgroundColor3 = Theme.accent2,
        BorderSizePixel = 0,
        Parent = prof,
    })
    corner(avatar, 14)
    gradient(avatar, Theme.accent, Theme.accent2, 45)
    local initial = string.sub(LP.Name, 1, 1)
    mk("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(9, 12, 18),
        Text = string.upper(initial),
        Parent = avatar,
    })

    local nameLbl = mk("TextLabel", {
        Size = UDim2.new(1, -48, 0, 13),
        Position = UDim2.fromOffset(42, 9),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 10,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = LP.DisplayName or LP.Name,
        Parent = prof,
    })
    local infoLbl = mk("TextLabel", {
        Size = UDim2.new(1, -48, 0, 12),
        Position = UDim2.fromOffset(42, 23),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 8.5,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = "Lv -- • --",
        Parent = prof,
    })

    local navScroll = mk("ScrollingFrame", {
        Size = UDim2.new(1, -8, 1, -60),
        Position = UDim2.fromOffset(4, 54),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Color3.fromRGB(60, 70, 92),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = side,
    })
    mk("UIListLayout", {
        Padding = UDim.new(0, 3),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, navScroll)
    pad(navScroll, 2, 2, 4, 6)

    -- CONTENT
    local content = mk("Frame", {
        Size = UDim2.fromOffset(466, 1),
        Position = UDim2.fromOffset(162, 58),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        Parent = win,
    })
    content.Size = UDim2.new(0, 466, 1, -94)
    corner(content, 11)
    stroke(content, Theme.line, 1, 0.55)

    local tabTitle = mk("TextLabel", {
        Size = UDim2.new(1, -170, 0, 17),
        Position = UDim2.fromOffset(13, 9),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 13,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "Trang chủ",
        Parent = content,
    })
    local tabDesc = mk("TextLabel", {
        Size = UDim2.new(1, -170, 0, 12),
        Position = UDim2.fromOffset(13, 26),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = "",
        Parent = content,
    })

    local searchWrap = mk("Frame", {
        Size = UDim2.fromOffset(150, 26),
        Position = UDim2.new(1, -160, 0, 12),
        BackgroundColor3 = Color3.fromRGB(14, 18, 26),
        BorderSizePixel = 0,
        Parent = content,
    })
    corner(searchWrap, 7)
    stroke(searchWrap, Theme.line, 1, 0.5)
    local searchBox = mk("TextBox", {
        Size = UDim2.new(1, -16, 1, 0),
        Position = UDim2.fromOffset(9, 0),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.text,
        PlaceholderText = "Tìm chức năng...",
        PlaceholderColor3 = Theme.dim,
        Text = "",
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = searchWrap,
    })

    local host = mk("Frame", {
        Size = UDim2.new(1, -16, 1, -62),
        Position = UDim2.fromOffset(8, 54),
        BackgroundTransparency = 1,
        Parent = content,
    })

    -- FOOTER
    local footer = mk("Frame", {
        Size = UDim2.new(1, -16, 0, 26),
        Position = UDim2.new(0, 8, 1, -32),
        BackgroundColor3 = Theme.bg2,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Parent = win,
    })
    corner(footer, 8)

    local statusLbl = mk("TextLabel", {
        Size = UDim2.new(1, -190, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = "Sẵn sàng.",
        Parent = footer,
    })
    local rightBar = mk("Frame", {
        Size = UDim2.fromOffset(200, 26),
        Position = UDim2.new(1, -206, 0, 0),
        BackgroundTransparency = 1,
        Parent = footer,
    })

    local function miniBtn(text, x, w, cb, color)
        local b = mk("TextButton", {
            Size = UDim2.fromOffset(w or 20, 18),
            Position = UDim2.fromOffset(x, 4),
            BackgroundColor3 = Theme.card2,
            BorderSizePixel = 0,
            Font = FONTB,
            TextSize = 10,
            TextColor3 = color or Theme.muted,
            Text = text,
            AutoButtonColor = false,
            Parent = rightBar,
        })
        corner(b, 5)
        b.MouseButton1Click:Connect(cb)
        b.MouseEnter:Connect(function() b.BackgroundTransparency = 0.2 end)
        b.MouseLeave:Connect(function() b.BackgroundTransparency = 0 end)
        return b
    end

    miniBtn("−", 0, 18, function() applyScale((self.Cfg.GuiScale or 1) - 0.1) end)
    local zoomLbl = mk("TextLabel", {
        Size = UDim2.fromOffset(34, 18),
        Position = UDim2.fromOffset(20, 4),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 9,
        TextColor3 = Theme.muted,
        Text = tostring(math.floor((self.Cfg.GuiScale or 1) * 100 + 0.5)) .. "%",
        Parent = rightBar,
    })
    miniBtn("+", 56, 18, function() applyScale((self.Cfg.GuiScale or 1) + 0.1) end)
    miniBtn("▢", 78, 20, function() setOpen(false) end, Theme.accent)
    mk("TextLabel", {
        Size = UDim2.fromOffset(96, 18),
        Position = UDim2.fromOffset(102, 4),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 8.5,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "RightShift",
        Parent = rightBar,
    })

    -- TOAST
    local toasts = mk("Frame", {
        Size = UDim2.fromOffset(250, 190),
        Position = UDim2.new(1, -262, 0, 60),
        BackgroundTransparency = 1,
        Parent = gui,
    })
    mk("UIListLayout", {
        Padding = UDim.new(0, 6),
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, toasts)

    -- BUBBLE
    local bubble = mk("TextButton", {
        Size = UDim2.fromOffset(50, 50),
        Position = UDim2.new(0, 14, 0.5, -25),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Font = FONTB,
        TextSize = 18,
        TextColor3 = Color3.fromRGB(7, 11, 16),
        Text = "",
        AutoButtonColor = false,
        Visible = false,
        Parent = gui,
    })
    corner(bubble, 15)
    local bubbleEmblem = self:LogoEmblem(bubble, 34, Color3.fromRGB(8, 12, 18))
    bubbleEmblem.Position = UDim2.fromOffset(8, 8)
    gradient(bubble, Theme.accent, Theme.accent2, 40)
    local bubbleStroke = stroke(bubble, Theme.accent, 2, 0.45)

    -- chấm trạng thái: xanh = đang có module chạy
    local dot = mk("Frame", {
        Size = UDim2.fromOffset(9, 9),
        Position = UDim2.new(1, -12, 0, 4),
        BackgroundColor3 = Theme.dim,
        BorderSizePixel = 0,
        Parent = bubble,
    })
    corner(dot, 5)
    stroke(dot, Color3.fromRGB(10, 14, 20), 1, 0.2)

    -- kéo bubble
    local bDrag, bStart
    bubble.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            bDrag = input.Position
            bStart = bubble.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if bDrag and (input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - bDrag
            if math.abs(d.X) + math.abs(d.Y) > 5 then
                bubble.Position = UDim2.new(
                    bStart.X.Scale, bStart.X.Offset + d.X,
                    bStart.Y.Scale, bStart.Y.Offset + d.Y
                )
            end
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            bDrag = nil
        end
    end)

    -- ẩn/hiện
    local function setOpen(open)
        win.Visible = open
        bubble.Visible = not open
        if open then
            scale.Scale = baseScale * 0.97
            TS:Create(scale, TweenInfo.new(0.16, Enum.EasingStyle.Quint), {
                Scale = baseScale,
            }):Play()
        end
    end

    minimize.MouseButton1Click:Connect(function() setOpen(false) end)
    bubble.MouseButton1Click:Connect(function() setOpen(true) end)

    -- kéo cửa sổ
    local dragStart, startPos
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragStart = input.Position
            startPos = win.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragStart and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            win.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            if dragStart then
                dragStart = nil
                task.spawn(clampWindow)
                local cam = workspace.CurrentCamera
                if cam then
                    local vp = cam.ViewportSize
                    local ap = win.AbsolutePosition
                    local as = win.AbsoluteSize
                    if ap.X + as.X < 80 or ap.Y < 20 or ap.X > vp.X - 80 or ap.Y > vp.Y - 60 then
                        win.Position = UDim2.new(0.5, -318, 0.5, -222)
                    end
                end
            end
        end
    end)

    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        local tab = self.CurrentTab
        if tab then self:FilterTab(tab, searchBox.Text) end
    end)

    self.Gui = {
        Root = gui,
        Window = win,
        Content = content,
        Host = host,
        Side = side,
        NavScroll = navScroll,
        SearchBox = searchBox,
        TabTitle = tabTitle,
        TabDesc = tabDesc,
        ToastHolder = toasts,
        LogBox = nil,
        FPS = fpsLbl,
        Level = lvlLbl,
        Ping = pingLbl,
        Status = statusLbl,
        ProfileName = nameLbl,
        ProfileInfo = infoLbl,
        Bubble = bubble,
        Scale = scale,
        ZoomLbl = zoomLbl,
        BubbleDot = dot,
        BaseScale = baseScale,
        SetOpen = setOpen,
        ApplyScale = applyScale,
    }
    return self.Gui
end

---------------------------------------------------------------------------
-- 14. TAB
---------------------------------------------------------------------------
function Zaka:Tab(name, desc, icon)
    local g = self.Gui
    local frame = mk("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Color3.fromRGB(56, 66, 88),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Visible = false,
        Parent = g.Host,
    })
    mk("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, frame)
    pad(frame, 2, 2, 6, 12)

    local btn = mk("TextButton", {
        Size = UDim2.new(1, -2, 0, 27),
        BackgroundColor3 = Theme.card,
        BackgroundTransparency = 0.65,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Parent = g.NavScroll,
    })
    corner(btn, 7)

    local bar = mk("Frame", {
        Size = UDim2.fromOffset(2, 13),
        Position = UDim2.fromOffset(0, 7),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Visible = false,
        Parent = btn,
    })
    corner(bar, 2)
    gradient(bar, Theme.accent, Theme.accent2, 90)

    local iconLbl = mk("TextLabel", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromOffset(9, 5),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 11,
        TextColor3 = Theme.dim,
        Text = icon or "•",
        Parent = btn,
    })

    local txt = mk("TextLabel", {
        Size = UDim2.new(1, -32, 1, 0),
        Position = UDim2.fromOffset(28, 0),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = name,
        Parent = btn,
    })

    local tab = {
        frame = frame,
        button = btn,
        icon = iconLbl,
        label = txt,
        bar = bar,
        name = name,
        desc = desc,
    }
    table.insert(self.Tabs, tab)

    btn.MouseButton1Click:Connect(function()
        self:SelectTab(tab)
    end)
    btn.MouseEnter:Connect(function()
        if self.CurrentTab ~= tab then
            btn.BackgroundTransparency = 0.25
            txt.TextColor3 = Theme.text
        end
    end)
    btn.MouseLeave:Connect(function()
        if self.CurrentTab ~= tab then
            btn.BackgroundTransparency = 0.65
            txt.TextColor3 = Theme.muted
        end
    end)

    if #self.Tabs == 1 then
        self:SelectTab(tab)
    end
    return frame
end

function Zaka:SelectTab(tab)
    for _, t in ipairs(self.Tabs) do
        local active = (t == tab)
        t.frame.Visible = active
        t.bar.Visible = active
        t.label.TextColor3 = active and Theme.text or Theme.muted
        t.icon.TextColor3 = active and Theme.accent or Theme.dim
        t.label.Font = active and FONTB or FONTM
        t.button.BackgroundColor3 = active and Color3.fromRGB(26, 33, 47) or Theme.card
        t.button.BackgroundTransparency = active and 0.05 or 0.65
    end
    self.CurrentTab = tab
    if self.Gui then
        self.Gui.TabTitle.Text = tab.name
        self.Gui.TabDesc.Text = tab.desc or ""
        if self.Gui.SearchBox.Text ~= "" then
            self:FilterTab(tab.frame, self.Gui.SearchBox.Text)
        end
        -- trượt nhẹ khi đổi tab: mắt không bị giật
        if tab.frame and tab.frame.Parent then
            tab.frame.CanvasPosition = Vector2.new(0, 0)
            pcall(function()
                tab.frame.Position = UDim2.new(0, 8, 0, 0)
                TS:Create(tab.frame, TweenInfo.new(0.16, Enum.EasingStyle.Quint), {
                    Position = UDim2.new(0, 0, 0, 0),
                }):Play()
            end)
        end
    end
end


-- Bố cục sidebar: chia nhóm để 17 tab không thành một mớ
Zaka.NavGroups = {
    { title = "TỔNG QUAN", tabs = { "Trang chủ" } },
    { title = "FARM",      tabs = { "Farm", "Đánh quái", "Trái ác quỷ", "Vật phẩm" } },
    { title = "CHIẾN ĐẤU", tabs = { "Chiến đấu", "Người chơi", "Boss & Biển", "Raid" } },
    { title = "HIỂN THỊ",  tabs = { "ESP" } },
    { title = "DI CHUYỂN", tabs = { "Di chuyển", "Bản đồ", "Nâng tộc" } },
    { title = "HỆ THỐNG",  tabs = { "Đồ họa", "Chống ban", "Tiện ích", "Người bán", "Cài đặt" } },
}

function Zaka:ApplyNavLayout()
    if not (self.Gui and self.Gui.NavScroll) then return end
    local byName = {}
    for _, t in ipairs(self.Tabs) do byName[t.name] = t end
    local order, placed = 0, {}
    for _, grp in ipairs(self.NavGroups) do
        order = order + 1
        local lbl = mk("TextLabel", {
            Size = UDim2.new(1, -6, 0, 16),
            BackgroundTransparency = 1,
            Font = FONTB,
            TextSize = 7.5,
            TextColor3 = Theme.dim,
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = grp.title,
            LayoutOrder = order,
            Parent = self.Gui.NavScroll,
        })
        pad(lbl, 5, 5, 0, 0)
        for _, tabName in ipairs(grp.tabs) do
            local t = byName[tabName]
            if t then
                order = order + 1
                t.button.LayoutOrder = order
                placed[tabName] = true
            end
        end
    end
    for _, t in ipairs(self.Tabs) do
        if not placed[t.name] then
            order = order + 1
            t.button.LayoutOrder = order
        end
    end
end

function Zaka:GoTab(name)
    for _, t in ipairs(self.Tabs) do
        if string.lower(t.name) == string.lower(name) then
            self:SelectTab(t)
            return true
        end
    end
    return false
end

---------------------------------------------------------------------------
-- 15. MODULE REGISTRY
---------------------------------------------------------------------------
function Zaka:Mark(key, name, running)
    if running then
        self.Modules[key] = name
    else
        self.Modules[key] = nil
    end
end

function Zaka:RepaintKey(key, instant)
    local list = self.Painters and self.Painters[key]
    if not list then return end
    for _, fn in ipairs(list) do pcall(fn, self.Cfg[key] == true, instant) end
end

function Zaka:RepaintAll()
    for key in pairs(self.Painters or {}) do self:RepaintKey(key, true) end
    for _, fn in ipairs(self.ChipPainters or {}) do pcall(fn) end
end

-- chỉ các công tắc "chạy module": KHÔNG đụng UseM1 / UseSkills / DragMob / AntiAFK...
-- (bản cũ tắt hết mọi boolean → sau khi bấm "Dừng tất cả" thì M1 + skill bị tắt, farm lại không đánh)
Zaka.ModuleKeys = {
    "FarmLevel", "QuestLoop", "WeaponFarm", "AutoMastery", "AutoMasteryType", "AutoStats",
    "AutoCollect", "AutoFruit", "AutoChest", "AutoBoss", "KillAura", "KenDodge",
    "AutoHaki", "Aimbot", "RaidLoop", "SeaFarm", "FruitSniper", "AutoShop",
    "AutoBuyFruit", "BuyRandomFruit", "BuyHaki", "AutoRace", "Fly", "SpeedHack",
    "HighJump", "InfJump", "Noclip", "ESPFruit", "ESPChest", "ESPBoss", "ESPPlayer",
    -- v4
    "TargetLock", "AirFarm", "FruitFarm", "MeleeSpam", "ComboMode", "HuntPlayers",
    "FollowPlayer", "BossTP", "SeaHunt", "RaidPro", "AutoRareQuest", "BoneFarm",
    "AutoWeaponUpgrade", "AutoCode", "ESPNPC", "ESPDrop", "ESPBone", "VendorWatch", "MoonWatch", "SwordWatch",
}

function Zaka:StopAll()
    for _, k in ipairs(self.ModuleKeys) do
        self.Cfg[k] = false
    end
    self.Modules = {}
    self:ClearESP()
    pcall(function() self:StopSpeed() end)
    pcall(function() self:SetNoclip(false) end)
    pcall(function() self:RepaintAll() end)
    pcall(function() self:SaveConfig() end)
    self:Notify("Đã dừng toàn bộ module", "warn")
end

---------------------------------------------------------------------------
-- 16. FARM LEVEL + QUEST
---------------------------------------------------------------------------
-- Đọc danh sách quest THẬT từ game (ReplicatedStorage.Quests) nên không lệ thuộc bảng cứng.
-- Mỗi mục: { LevelReq, "QuestId #idx", { tên mob }, id = "BanditQuest1", idx = 1 }
-- Remote StartQuest cần đúng (QuestId, idx) — bản cũ gửi (tên mob, level) nên quest không bao giờ nhận.
function Zaka:GameQuests()
    if self._GameQuests then return self._GameQuests end
    local list = {}
    pcall(function()
        local mod = RS:FindFirstChild("Quests")
        if not (mod and mod:IsA("ModuleScript")) then return end
        local data = require(mod)
        for id, tiers in pairs(data) do
            if type(id) == "string" and type(tiers) == "table" then
                for idx, t in pairs(tiers) do
                    if type(idx) == "number" and type(t) == "table" and type(t.LevelReq) == "number" then
                        local mobs, total = {}, 0
                        if type(t.Task) == "table" then
                            for mob, cnt in pairs(t.Task) do
                                if type(mob) == "string" then
                                    table.insert(mobs, mob)
                                    total = total + (tonumber(cnt) or 0)
                                end
                            end
                        end
                        if #mobs == 0 and type(t.Name) == "string" then table.insert(mobs, t.Name) end
                        -- bỏ quest 1 con (boss) vì không farm được theo kiểu lặp
                        if #mobs > 0 and total ~= 1 then
                            table.insert(list, { t.LevelReq, id .. " #" .. idx, mobs, id = id, idx = idx })
                        end
                    end
                end
            end
        end
    end)
    table.sort(list, function(a, b)
        if a[1] ~= b[1] then return a[1] < b[1] end
        return a[2] < b[2]
    end)
    if #list > 0 then self._GameQuests = list end
    return list
end

function Zaka:PickQuest()
    local pool = self:GameQuests()
    if #pool == 0 then pool = self.Quests end -- không đọc được module: dùng bảng dự phòng

    local manual = self.Cfg.QuestName
    if manual and manual ~= "" then
        local m = string.lower(manual)
        for _, q in ipairs(pool) do
            if string.find(string.lower(q[2]), m, 1, true) then return q end
            for _, mob in ipairs(q[3]) do
                if string.find(string.lower(mob), m, 1, true) then return q end
            end
        end
    end
    local lvl = self:Level()
    local best = pool[1]
    for _, q in ipairs(pool) do
        if q[1] <= lvl then best = q end
    end
    return best
end

-- Không thấy quái (chưa stream tới đảo): bay tới điểm spawn đúng tên mob
function Zaka:GoToMobArea(names)
    local hrp = self:HRP()
    if not hrp then return false end
    local origin = workspace:FindFirstChild("_WorldOrigin")
    local spawns = origin and origin:FindFirstChild("EnemySpawns")
    if not spawns then return false end
    local best, bestD
    for _, p in ipairs(spawns:GetChildren()) do
        if p:IsA("BasePart") and nameHas(p.Name, names) then
            local d = (p.Position - hrp.Position).Magnitude
            if not bestD or d < bestD then best, bestD = p, d end
        end
    end
    if best then
        self:TP(best.Position)
        return true
    end
    return false
end

function Zaka:StartQuest(q, force)
    local key = q[2] .. "|" .. tostring(q[1])
    local now = os.clock()
    if not force and self.CurrentQuestKey == key and now - (self.LastQuestAt or 0) < 90 then
        return
    end
    self.LastQuestAt = now
    if self.CurrentQuestKey ~= key then
        self:Invoke("quest_abandon", "AbandonQuest")
        self:Sleep(0.4, 0.3)
        self:Invoke("quest_start", "StartQuest", q.id or q[2], q.idx or q[1])
        self.CurrentQuestKey = key
        self.KillsThisQuest = 0
        self:LogLine("Nhận quest: " .. q[2] .. " (Lv " .. tostring(q[1]) .. ")")
    else
        if now - (self.LastQuestPing or 0) > 20 then
            self.LastQuestPing = now
            self:Invoke("quest_keep", "StartQuest", q.id or q[2], q.idx or q[1])
        end
    end
end

function Zaka:TryTurnIn(q)
    if not q then return end
    local qid = q.id or q[2]
    local res = self:Invoke("complete_quest", "CompleteQuest", qid)
    if res == nil then
        -- một số bản game yêu cầu gọi không tham số
        self:Invoke("complete_quest_noarg", "CompleteQuest")
    end
    self:Sleep(0.25, 0.2)

    local best, bestD, bestRoot
    local hrp = self:HRP()
    pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ClickDetector") and v.Parent then
                local model = v.Parent
                if string.find(string.lower(model.Name), string.lower(q[2]), 1, true) and hrp then
                    local root = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart")
                    if root then
                        local d = (root.Position - hrp.Position).Magnitude
                        if not bestD or d < bestD then
                            best, bestD, bestRoot = v, d, root
                        end
                    end
                end
            end
        end
    end)

    if best and bestRoot then
        self:TP(bestRoot.Position)
        self:Sleep(0.5, 0.4)
        if fireclickdetector then
            pcall(function() fireclickdetector(best) end)
        end
        self:LogLine("Trả quest tại: " .. tostring(best.Parent.Name))
    end
    self.LastTurnIn = os.clock()
end

function Zaka:FarmStep()
    -- quest loop đang chạy thì nó lo quest, farm cũ nghỉ để không tranh nhau
    if self.Cfg.QuestLoop then task.wait(0.5) return end
    if not self:Alive() then
        task.wait(1.2)
        return
    end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then
        if os.clock() - (self.LastHpWarn or 0) > 8 then
            self.LastHpWarn = os.clock()
            self:Notify("Máu thấp (" .. math.floor(self:HPPercent()) .. "%) — nghỉ hồi", "warn")
        end
        task.wait(2.5)
        return
    end

    -- 1. quest
    local q = self:PickQuest()
    self:StartQuest(q)

    -- 2. bắt buộc phải có vũ khí trên tay, không thì đánh cũng vô nghĩa
    self:EnsureWeapon()

    -- 3. danh sách quái sống quanh đây
    local radius = self.Cfg.FarmRadius or 1200
    local targets = self:TargetsFor(q[3], radius)

    if #targets == 0 then
        if os.clock() - (self.LastAreaTP or 0) > 6 then
            self.LastAreaTP = os.clock()
            if self:GoToMobArea(q[3]) then
                task.wait(0.8)
                return
            end
        end
        local now = os.clock()
        self.LastMobSeen = self.LastMobSeen or now
        if now - self.LastMobSeen > 20 then
            self.LastMobSeen = now
            pcall(function() self:TryTurnIn(q) end)
            self.CurrentQuestKey = nil
            self.LastQuestAt = 0
            if now - (self.LastNoMobNote or 0) > 15 then
                self.LastNoMobNote = now
                self:Notify("Không thấy mob " .. tostring(q[3][1]) .. " — nhận quest khác", "warn")
            end
        end
        task.wait(0.5)
        return
    end

    self.LastMobSeen = os.clock()
    self.IdleSince = nil

    -- 4. gom quái (TP sát từng con rồi quay về → chúng dồn lại một cụm)
    if self.Cfg.DragMob
        and os.clock() - (self.GatheredAt or 0) > (self.Cfg.GatherEvery or 7) then
        self:GatherMobs(targets, self.Cfg.GatherCount or 4, self.Cfg.GatherRadius or 180)
        targets = self:TargetsFor(q[3], radius)
        if #targets == 0 then return end
    end

    -- 5. đánh tới khi chết
    local result, swings = self:KillTarget(targets[1], self.Cfg.Stealth and 8 or 5)

    if result == "dead" then
        self.Kills = (self.Kills or 0) + 1
        self.KillsThisQuest = (self.KillsThisQuest or 0) + 1
    elseif result == "timeout" and swings <= 2 then
        -- đứng quá xa / không với tới: bỏ mục tiêu, vòng sau chọn con khác
        task.wait(0.25)
    end

    if (self.KillsThisQuest or 0) >= 10
        or (os.clock() - (self.LastTurnIn or 0) > 180) then
        self:TryTurnIn(q)
        self.KillsThisQuest = 0
    end
end

function Zaka:StartFarm()
    if self.FarmRunning then return end
    self.FarmRunning = true
    self:Mark("farm", "Farm level", true)
    task.spawn(function()
        self:Notify("Bắt đầu auto farm level", "ok")
        while self.Cfg.FarmLevel do
            local ok, err = pcall(function() self:FarmStep() end)
            if not ok then
                self:LogLine("Farm lỗi: " .. tostring(err))
                task.wait(1)
            end
            task.wait()
        end
        self.FarmRunning = false
        self:Mark("farm", nil, false)
        self:Notify("Đã dừng farm level", "warn")
    end)
end

---------------------------------------------------------------------------
-- 16.1 QUEST LOOP v4 — xong nhiệm vụ tự sang nhiệm vụ mới rồi farm tiếp
---------------------------------------------------------------------------

-- Đọc tiến độ nhiệm vụ từ bảng Quest trên màn hình (dạng "3 / 10")
function Zaka:QuestUI()
    local now = os.clock()
    if self._QuestUI and now - (self._QuestUIAt or 0) < 0.5 then return self._QuestUI end
    self._QuestUIAt = now
    local info = { active = false, cur = nil, total = nil, text = "" }
    pcall(function()
        local pg = LP:FindFirstChild("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        local quest = main and main:FindFirstChild("Quest")
        if not quest then return end
        info.active = quest.Visible
        for _, d in ipairs(quest:GetDescendants()) do
            if d:IsA("TextLabel") and d.Visible and d.Text and d.Text ~= "" then
                local a, b = string.match(d.Text, "(%d+)%s*/%s*(%d+)")
                if a and b and tonumber(b) and tonumber(b) > 0 then
                    info.cur, info.total = tonumber(a), tonumber(b)
                    info.text = d.Text
                end
            end
        end
    end)
    self._QuestUI = info
    return info
end

function Zaka:QuestDone()
    local ui = self:QuestUI()
    if ui.cur and ui.total then return ui.cur >= ui.total end
    -- không đọc được UI: dựa vào số quái đã giết trong quest này
    return (self.KillsThisQuest or 0) >= (self.QuestKillNeed or 12)
end

-- Bấm toàn bộ skill đang hồi xong (không nghỉ giữa các phím) → dồn dame nhanh
function Zaka:UseSkillSpam()
    if not self.Cfg.UseSkills then return end
    self.SkillCd = self.SkillCd or {}
    local now = os.clock()
    local mul = self.Cfg.FastMode and 0.75 or 1
    local cd = (self.Cfg.SkillCooldown or 1.1) * mul
    for _, k in ipairs(self:SkillKeys()) do
        if now - (self.SkillCd[k] or 0) >= cd then
            self.SkillCd[k] = now
            self:PressKey(k, 0.02)
        end
    end
end

-- Đánh 1 con thật nhanh: bám sát, xoay mặt, M1 + skill liên tục
function Zaka:FastKill(target, maxTime)
    if not (target and target.model and target.model.Parent) then return "gone" end
    local t0 = os.clock()
    local limit = maxTime or 3
    local swing = self.Cfg.FastMode and 0.07 or (self.Cfg.M1Delay or 0.15)
    while os.clock() - t0 < limit do
        if not (target.model and target.model.Parent) then return "gone" end
        local hum = target.model:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return "dead" end
        local part = target.model:FindFirstChild("HumanoidRootPart")
        local hrp = self:HRP()
        if not (part and hrp) then return "gone" end
        if (part.Position - hrp.Position).Magnitude > 8 then
            self:TP(part.Position, true)
        end
        self:AimAt(part.Position)
        self:FaceAt(part.Position)
        if self.Cfg.UseM1 then self:Attack() end
        self:UseSkillSpam()
        task.wait(swing)
    end
    return "timeout"
end

function Zaka:QuestLoopStep()
    if not self:Alive() then task.wait(0.8) return end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then task.wait(1.5) return end

    -- nhận quest trước (không cần vũ khí), vũ khí chỉ cần lúc đánh
    local q = self.ActiveQuest
    if not q then
        q = self:PickQuest()
        if not q then task.wait(1.5) return end
        self.ActiveQuest = q
        self.QuestKillNeed = 12
        self.KillsThisQuest = 0
        self.CurrentQuestKey = nil
        self:StartQuest(q, true)
        if self.Cfg.QuestAutoMove then
            pcall(function() self:GoToMobArea(q[3]) end)
            task.wait(0.5)
        end
        self:Notify("Nhận quest: " .. tostring(q[2]), "info")
        return
    end

    -- xong nhiệm vụ → trả quest rồi vòng sau nhận quest khác
    if self:QuestDone() then
        self:TryTurnIn(q)
        self:Notify("Xong quest " .. tostring(q[2]) .. " → sang quest mới", "ok")
        self.ActiveQuest = nil
        self.CurrentQuestKey = nil
        self.KillsThisQuest = 0
        task.wait(0.35)
        return
    end

    if not self:EnsureWeapon() then task.wait(0.6) return end

    local radius = self.Cfg.FarmRadius or 1500
    local targets = self:TargetsFor(q[3], radius)
    if #targets == 0 then
        if os.clock() - (self.LastAreaTP or 0) > 4 then
            self.LastAreaTP = os.clock()
            if self:GoToMobArea(q[3]) then
                task.wait(0.6)
                return
            end
        end
        task.wait(0.4)
        return
    end

    local res = self:FastKill(targets[1], self.Cfg.FastKillTime or 3)
    if res == "dead" then
        self.KillsThisQuest = (self.KillsThisQuest or 0) + 1
        self.Kills = (self.Kills or 0) + 1
    end
    task.wait(0.03)
end

function Zaka:StartQuestLoop()
    if self.QuestLoopRunning then return end
    self.QuestLoopRunning = true
    self:Mark("questloop", "Quest loop", true)
    task.spawn(function()
        self:Notify("Bắt đầu quest loop (tự nhận quest mới khi xong)", "ok")
        while self.Cfg.QuestLoop do
            local ok, err = pcall(function() self:QuestLoopStep() end)
            if not ok then
                self:LogLine("Quest loop lỗi: " .. tostring(err))
                task.wait(0.6)
            end
            task.wait(0.03)
        end
        self.QuestLoopRunning = false
        self.ActiveQuest = nil
        self:Mark("questloop", nil, false)
        self:Notify("Đã dừng quest loop", "warn")
    end)
end

---------------------------------------------------------------------------
-- 17. HỆ VŨ KHÍ
---------------------------------------------------------------------------
Zaka.WeaponKeywords = {
    Fruit = { "fruit" },
    Sword = {
        "sword", "blade", "katana", "cutlass", "saber", "scythe", "trident",
        "bisento", "rengoku", "dagger", "scimitar", "rapier", "falchion",
        "wando", "kabutomaru", "saishi", "cane", "mace", "anchor", "glaive",
        "spear", "polearm", "axe", "hammer", "longsword", "greatsword",
        "saddi", "shisui", "yama", "tushita", "canvander", "hook", "blade",
    },
    Gun = {
        "gun", "rifle", "bow", "pistol", "cannon", "launcher", "sling",
        "bazooka", "shotgun", "musket", "flintlock", "sniper",
    },
    Melee = {
        "melee", "combat", "fighting", "karate", "boxing", "black leg",
        "fishman karate", "dragon claw", "superhuman", "electric claw",
        "death step", "godhuman", "sanguine", "sharkman", "talon",
    },
}

function Zaka:ClassifyTool(tool)
    if not tool then return nil end
    local n = string.lower(tool.Name)
    if string.find(n, "fruit", 1, true) then return "Fruit" end
    for wt, list in pairs(self.WeaponKeywords) do
        for _, kw in ipairs(list) do
            if string.find(n, kw, 1, true) then return wt end
        end
    end
    if tool:FindFirstChild("Grip") or tool:FindFirstChild("Handle") then
        return "Melee"
    end
    return nil
end

function Zaka:WeaponsOf(wt)
    local out = {}
    for _, t in ipairs(self:AllTools()) do
        if self:ClassifyTool(t) == wt then
            table.insert(out, t)
        end
    end
    return out
end

function Zaka:EquipWeapon(wt, preferred)
    local list = self:WeaponsOf(wt or self.Cfg.WeaponType)
    if #list == 0 then return nil end
    local pick = list[1]
    if preferred and preferred ~= "" then
        for _, t in ipairs(list) do
            if string.find(string.lower(t.Name), string.lower(preferred), 1, true) then
                pick = t
                break
            end
        end
    end
    self:Equip(pick)
    self.CurrentTool = pick
    return pick
end

-- thứ tự skill: ưu tiên danh sách riêng nếu có, không thì dùng SkillKeys
function Zaka:SkillOrderKeys()
    local raw = self.Cfg.SkillOrder or ""
    if raw == "" then return self:SkillKeys() end
    local out = {}
    for w in string.gmatch(raw, "([^,]+)") do
        local k = string.upper(string.gsub(w, "^%s*(.-)%s*$", "%1"))
        if k ~= "" then table.insert(out, k) end
    end
    if #out == 0 then return self:SkillKeys() end
    return out
end

function Zaka:SkillKeys()
    local out = {}
    for k in string.gmatch(self.Cfg.SkillKeys or "Z,X,C,V", "([^,]+)") do
        local key = string.upper(string.gsub(k, "^%s*(.-)%s*$", "%1"))
        table.insert(out, key)
    end
    if #out == 0 then out = { "Z", "X", "C", "V" } end
    return out
end

function Zaka:UseWeaponOn(target)
    local model = target.model
    local part = target.part
    if not (model and model.Parent and part) then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end

    local hrp = self:HRP()
    if hrp then
        local dist = (part.Position - hrp.Position).Magnitude
        if dist > 12 then
            self:TP(part.Position)
            task.wait(0.08)
            hrp = self:HRP()
        end
        if hrp and self.Cfg.DragMob then
            pcall(function() part.CFrame = hrp.CFrame * CFrame.new(0, 0, -2.2) end)
        end
    end

    local keys = self:SkillKeys()
    local now = os.clock()
    self.SkillCd = self.SkillCd or {}
    self:FaceAt(part.Position)
    if self.Cfg.UseSkills then
        for _, k in ipairs(keys) do
            if now - (self.SkillCd[k] or 0) >= (self.Cfg.SkillCooldown or 1.1) then
                self.SkillCd[k] = now
                if self:PressKey(k) then
                    task.wait(self.Cfg.SkillDelay or 0.2)
                end
                break
            end
        end
    end

    if self.Cfg.UseM1 then
        self:Attack()
    else
        self:Touch(part)
    end
    return true
end

function Zaka:WeaponFarmStep()
    if not self:Alive() then task.wait(1.2) return end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then task.wait(2.5) return end

    -- tự lấy vũ khí, không có thì báo rồi thôi (bản cũ spam cảnh báo mỗi 3s)
    if not self:EnsureWeapon() then task.wait(1.5) return end

    local q = self:PickQuest()
    local radius = self.Cfg.FarmRadius or 1200
    local targets = self:TargetsFor(q[3], radius)
    if #targets == 0 then
        targets = self:TargetsFor(nil, radius)
    end
    if #targets == 0 then
        task.wait(0.8)
        return
    end

    if self.Cfg.DragMob
        and os.clock() - (self.GatheredAt or 0) > (self.Cfg.GatherEvery or 7) then
        self:GatherMobs(targets, self.Cfg.GatherCount or 3, self.Cfg.GatherRadius or 150)
        targets = self:TargetsFor(q[3], radius)
        if #targets == 0 then return end
    end

    self:KillTarget(targets[1], self.Cfg.Stealth and 6 or 3.5)
end

function Zaka:StartWeaponFarm()
    if self.WeaponRunning then return end
    self.WeaponRunning = true
    self:Mark("weapon", "Farm vũ khí", true)
    task.spawn(function()
        self:Notify("Farm bằng " .. tostring(self.Cfg.WeaponType), "ok")
        while self.Cfg.WeaponFarm do
            local ok, err = pcall(function() self:WeaponFarmStep() end)
            if not ok then
                self:LogLine("Weapon farm lỗi: " .. tostring(err))
                task.wait(1)
            end
            task.wait()
        end
        self.WeaponRunning = false
        self:Mark("weapon", nil, false)
        self:Notify("Đã dừng farm vũ khí", "warn")
    end)
end

---------------------------------------------------------------------------
-- 18. MASTERY / STATS
---------------------------------------------------------------------------
function Zaka:MasteryStep(toolName)
    local tools = self:AllTools()
    if #tools == 0 then return end
    local pick = tools[1]
    if toolName and toolName ~= "" then
        for _, t in ipairs(tools) do
            if string.find(string.lower(t.Name), string.lower(toolName), 1, true) then
                pick = t
                break
            end
        end
    end
    self:Equip(pick)

    local any = self:FindAnyMob(4000)
    if not any then
        task.wait(1)
        return
    end
    self:UseWeaponOn(any)
end

function Zaka:StartMastery()
    if self.MasteryRunning then return end
    self.MasteryRunning = true
    self:Mark("mastery", "Luyện mastery", true)
    task.spawn(function()
        while self.Cfg.AutoMastery do
            local ok = pcall(function() self:MasteryStep(self.Cfg.ToolName) end)
            if not ok then task.wait(1) end
            task.wait(0.1)
        end
        self.MasteryRunning = false
        self:Mark("mastery", nil, false)
    end)
end

function Zaka:MasteryTypeStep()
    local wt = self.Cfg.WeaponType
    local list = self:WeaponsOf(wt)
    if #list == 0 then
        self:Notify("Không có vũ khí loại " .. tostring(wt), "warn")
        task.wait(3)
        return
    end
    self.MasteryIdx = (self.MasteryIdx or 0) % #list + 1
    local tool = list[self.MasteryIdx]
    if self.CurrentMasteryTool ~= tool then
        self.CurrentMasteryTool = tool
        self.MasterySwitchAt = os.clock()
        self:Equip(tool)
        self:LogLine("Luyện: " .. tool.Name)
    end
    if os.clock() - (self.MasterySwitchAt or 0) > 45 then
        self.CurrentMasteryTool = nil
    end
    local any = self:FindAnyMob(4000)
    if any then self:UseWeaponOn(any) else task.wait(1) end
end

function Zaka:StartMasteryType()
    if self.MasteryTypeRunning then return end
    self.MasteryTypeRunning = true
    self:Mark("masterytype", "Mastery theo loại", true)
    task.spawn(function()
        while self.Cfg.AutoMasteryType do
            local ok, err = pcall(function() self:MasteryTypeStep() end)
            if not ok then
                self:LogLine("Mastery lỗi: " .. tostring(err))
                task.wait(1)
            end
            task.wait(0.1)
        end
        self.MasteryTypeRunning = false
        self:Mark("masterytype", nil, false)
    end)
end

function Zaka:StartStats()
    if self.StatsRunning then return end
    self.StatsRunning = true
    self:Mark("stats", "Chia điểm", true)
    task.spawn(function()
        local order = {}
        for w in string.gmatch(self.Cfg.StatsOrder or "Melee", "([^,]+)") do
            table.insert(order, (string.gsub(w, "^%s*(.-)%s*$", "%1")))
        end
        if #order == 0 then order = { "Melee" } end
        local i = 1
        while self.Cfg.AutoStats do
            local pts = self:Points()
            if pts > 0 then
                local stat = order[i] or "Melee"
                self:Invoke("addpoint_" .. stat, "AddPoint", stat, 1)
                i = i % #order + 1
                task.wait(0.3)
            else
                task.wait(2)
            end
        end
        self.StatsRunning = false
        self:Mark("stats", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 19. KILL AURA
---------------------------------------------------------------------------
function Zaka:AuraStep()
    local hrp = self:HRP()
    if not hrp then return end
    local radius = self.Cfg.AuraRadius or 30
    local hit = 0
    local cap = self.Cfg.AuraMax or 4

    -- đọc quái trực tiếp, sắp theo khoảng cách, chỉ đánh trong bán kính
    for _, t in ipairs(self:LiveMobs()) do
        if hit >= cap then break end
        if t.dist <= radius then
            if self.Cfg.AuraTouch then self:Touch(t.part) end
            self:FaceAt(t.part.Position)
            self:Attack()
            hit = hit + 1
            task.wait(0.05)
        end
    end

    if hit > 0 then
        self:EnsureWeapon()
        self:UseSkillLoop()
    end

    if self.Cfg.AuraPlayers then
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then
                local part = pl.Character:FindFirstChild("HumanoidRootPart")
                local hum = pl.Character:FindFirstChildOfClass("Humanoid")
                if part and hum and hum.Health > 0
                    and (part.Position - hrp.Position).Magnitude <= radius then
                    self:FaceAt(part.Position)
                    self:Attack()
                    task.wait(0.05)
                end
            end
        end
    end
    task.wait(self.Cfg.Stealth and 0.25 or 0.1)
end

function Zaka:StartAura()
    if self.AuraRunning then return end
    self.AuraRunning = true
    self:Mark("aura", "Kill aura", true)
    task.spawn(function()
        while self.Cfg.KillAura do
            local ok = pcall(function() self:AuraStep() end)
            if not ok then task.wait(0.5) end
            task.wait()
        end
        self.AuraRunning = false
        self:Mark("aura", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 20. CHEST / BOSS
---------------------------------------------------------------------------
function Zaka:ChestStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp then return end
    if #w.chests == 0 then task.wait(0.8) return end

    local best, bestD
    for _, c in ipairs(w.chests) do
        local d = (c.pos - hrp.Position).Magnitude
        if d <= (self.Cfg.ChestRadius or 900) and (not bestD or d < bestD) then
            best, bestD = c, d
        end
    end
    if not best then task.wait(0.8) return end

    self:TP(best.pos)
    task.wait(0.1)
    local obj = best.obj
    if obj:IsA("BasePart") then
        self:Touch(obj)
    else
        for _, p in ipairs(obj:GetDescendants()) do
            if p:IsA("BasePart") then self:Touch(p) end
        end
    end
    task.wait(0.25)
end

function Zaka:StartChest()
    if self.ChestRunning then return end
    self.ChestRunning = true
    self:Mark("chest", "Auto chest", true)
    task.spawn(function()
        self:Notify("Bắt đầu auto chest", "ok")
        while self.Cfg.AutoChest do
            local ok = pcall(function() self:ChestStep() end)
            if not ok then task.wait(1) end
            task.wait()
        end
        self.ChestRunning = false
        self:Mark("chest", nil, false)
    end)
end

function Zaka:BossStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp or #w.bosses == 0 then task.wait(1) return end

    local best, bestD
    for _, b in ipairs(w.bosses) do
        local d = (b.pos - hrp.Position).Magnitude
        if not bestD or d < bestD then best, bestD = b, d end
    end
    if not best then return end

    local model = best.obj
    local part = model:FindFirstChild("HumanoidRootPart")
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not (part and hum) then return end

    self:EnsureWeapon()
    self:KillTarget({ model = model, part = part, hum = hum }, self.Cfg.Stealth and 6 or 4)
end

function Zaka:StartBoss()
    if self.BossRunning then return end
    self.BossRunning = true
    self:Mark("boss", "Auto boss", true)
    task.spawn(function()
        self:Notify("Bắt đầu auto boss", "ok")
        while self.Cfg.AutoBoss do
            local ok = pcall(function() self:BossStep() end)
            if not ok then task.wait(1) end
            task.wait()
        end
        self.BossRunning = false
        self:Mark("boss", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 21. NHẶT ĐỒ / TRÁI
---------------------------------------------------------------------------
-- Remote của game: CommF_:InvokeServer("StoreFruit", "Dragon-Dragon", <tool trái trong túi>)
-- Bản cũ chỉ gửi tên chung chung → server từ chối, trái không được cất.
function Zaka:StoreFruit(fruitName)
    if not self.Cfg.AutoStoreFruit then return end
    local want = string.lower(tostring(fruitName or ""))
    local stored = 0
    task.wait(0.4) -- chờ trái vào túi sau khi nhặt
    for _, tool in ipairs(self:AllTools()) do
        local n = tool.Name
        if looksLikeFruit(n) and (want == "" or string.find(string.lower(n), want, 1, true)
                or string.find(want, string.lower((string.gsub(n, " Fruit$", ""))), 1, true)) then
            local internal = tool:GetAttribute("OriginalName")
            if type(internal) ~= "string" or internal == "" then
                local base = string.gsub(n, "%s*[Ff]ruit$", "")
                internal = string.match(base, "^(.+)%-%1$") and base or (base .. "-" .. base)
            end
            local res = self:Invoke("storefruit_" .. internal, "StoreFruit", internal, tool)
            self:LogLine("Lưu trái " .. internal .. " → " .. tostring(res))
            stored = stored + 1
        end
    end
    if stored == 0 then self:LogLine("Không thấy trái trong túi để lưu: " .. tostring(fruitName)) end
end

function Zaka:PickFruitObject(f)
    if not f then return false end
    self:TP(f.pos)
    task.wait(0.1)
    local obj = f.obj
    local done = false
    local prompt = nil
    pcall(function()
        if obj:IsA("Model") or obj:IsA("BasePart") then
            prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
        end
    end)
    if prompt then
        done = self:FirePrompt(prompt)
    end
    if not done then
        if obj:IsA("BasePart") then
            self:Touch(obj)
        elseif obj:FindFirstChild("Handle") then
            self:Touch(obj.Handle)
        else
            local p = obj:FindFirstChildWhichIsA("BasePart", true)
            if p then self:Touch(p) end
        end
    end
    task.wait(0.35)
    return true
end

function Zaka:FruitPickStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp then return end
    if #w.fruits == 0 then
        task.wait(0.7)
        return
    end
    local best, bestD
    for _, f in ipairs(w.fruits) do
        local d = (f.pos - hrp.Position).Magnitude
        if d <= (self.Cfg.FruitRadius or 900) and (not bestD or d < bestD) then
            best, bestD = f, d
        end
    end
    if not best then task.wait(0.6) return end

    self:LogLine("Nhặt trái: " .. tostring(best.obj.Name or best.name))
    self:PickFruitObject(best)
    self:StoreFruit(best.obj.Name or best.name)
end

function Zaka:StartFruitPick()
    if self.FruitRunning then return end
    self.FruitRunning = true
    self:Mark("fruitpick", "Nhặt trái", true)
    task.spawn(function()
        self:Notify("Bắt đầu auto nhặt trái", "ok")
        while self.Cfg.AutoFruit do
            local ok = pcall(function() self:FruitPickStep() end)
            if not ok then task.wait(1) end
            task.wait()
        end
        self.FruitRunning = false
        self:Mark("fruitpick", nil, false)
    end)
end

function Zaka:CollectStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp then return end

    local best, bestD, kind
    for _, d in ipairs(w.drops) do
        local dist = (d.pos - hrp.Position).Magnitude
        if dist < 700 and (not bestD or dist < bestD) then
            best, bestD, kind = d, dist, "drop"
        end
    end
    for _, f in ipairs(w.fruits) do
        local dist = (f.pos - hrp.Position).Magnitude
        if dist < (self.Cfg.FruitRadius or 900) and (not bestD or dist < bestD) then
            best, bestD, kind = f, dist, "fruit"
        end
    end

    if not best then task.wait(0.5) return end

    if kind == "fruit" then
        self:PickFruitObject(best)
        self:StoreFruit(best.obj.Name or best.name)
    else
        self:TP(best.pos)
        task.wait(0.08)
        if best.obj:IsA("Tool") and best.obj:FindFirstChild("Handle") then
            self:Touch(best.obj.Handle)
        elseif best.obj:IsA("BasePart") then
            self:Touch(best.obj)
        end
    end
    task.wait(0.2)
end

function Zaka:StartCollect()
    if self.CollectRunning then return end
    self.CollectRunning = true
    self:Mark("collect", "Nhặt vật phẩm", true)
    task.spawn(function()
        self:Notify("Bắt đầu nhặt vật phẩm", "ok")
        while self.Cfg.AutoCollect do
            local ok = pcall(function() self:CollectStep() end)
            if not ok then task.wait(1) end
            task.wait()
        end
        self.CollectRunning = false
        self:Mark("collect", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 22. FRUIT SNIPER
---------------------------------------------------------------------------
function Zaka:FruitWatchList()
    local out = {}
    for w in string.gmatch(self.Cfg.FruitWatch or "", "([^,]+)") do
        table.insert(out, string.lower((string.gsub(w, "^%s*(.-)%s*$", "%1"))))
    end
    return out
end

function Zaka:FruitSniperStep()
    local watch = self:FruitWatchList()
    local w = self:WorldData()
    local hit
    for _, f in ipairs(w.fruits) do
        for _, name in ipairs(watch) do
            if string.find(string.lower(f.name), name, 1, true) then
                hit = f
                break
            end
        end
        if hit then break end
    end

    if hit then
        local key = tostring(hit.name) .. "|" .. tostring(math.floor(hit.pos.X)) .. "|" .. tostring(math.floor(hit.pos.Z))
        if self.LastFruitKey ~= key then
            self.LastFruitKey = key
            self:Notify("PHÁT HIỆN TRÁI: " .. tostring(hit.name), "ok")
            if self.Cfg.NotifyFruit then
                self:SendWebhook("Phát hiện trái **" .. tostring(hit.name) .. "** • server " .. tostring(game.JobId))
            end
        end
        if self.Cfg.AutoFruit then
            self:PickFruitObject(hit)
            self:StoreFruit(hit.obj.Name or hit.name)
        else
            self:TP(hit.pos)
            task.wait(0.3)
        end
        self.SniperSeen = os.clock()
        return true
    end

    if (self.Cfg.SniperHopAfter or 0) > 0 then
        if not self.SniperSeen then self.SniperSeen = os.clock() end
        if os.clock() - self.SniperSeen > self.Cfg.SniperHopAfter then
            self.SniperSeen = os.clock()
            self:Notify("Không thấy trái mục tiêu — đổi server", "warn")
            self:Hop("sniper")
            task.wait(5)
        end
    end
    task.wait(0.6)
    return false
end

function Zaka:StartFruitSniper()
    if self.SniperRunning then return end
    self.SniperRunning = true
    self:Mark("sniper", "Sniper trái", true)
    task.spawn(function()
        self:Notify("Bắt đầu sniper trái", "ok")
        while self.Cfg.FruitSniper do
            local ok, err = pcall(function() self:FruitSniperStep() end)
            if not ok then
                self:LogLine("Sniper lỗi: " .. tostring(err))
                task.wait(1)
            end
            task.wait()
        end
        self.SniperRunning = false
        self:Mark("sniper", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 23. DI CHUYỂN
---------------------------------------------------------------------------
function Zaka:ApplySpeed(v)
    v = v or self.Cfg.SpeedValue or 45
    local hum = self:Hum()
    if hum then pcall(function() hum.WalkSpeed = v end) end

    if self.SpeedConn then return end
    self.SpeedConn = RunService.Heartbeat:Connect(function()
        if not self.Cfg.SpeedHack then return end
        local h = self:Hum()
        if h and math.abs(h.WalkSpeed - (self.Cfg.SpeedValue or 45)) > 0.5 then
            h.WalkSpeed = self.Cfg.SpeedValue or 45
        end
    end)
end

function Zaka:StopSpeed()
    if self.SpeedConn then
        pcall(function() self.SpeedConn:Disconnect() end)
        self.SpeedConn = nil
    end
    local hum = self:Hum()
    if hum then hum.WalkSpeed = 16 end
end

function Zaka:ApplyJump(v)
    local hum = self:Hum()
    if not hum then return end
    pcall(function()
        hum.UseJumpPower = true
        hum.JumpPower = v or self.Cfg.JumpPower or 120
    end)
end

function Zaka:StartJumpLoop()
    if self.JumpConn then return end
    self.JumpConn = RunService.Heartbeat:Connect(function()
        if not (self.Cfg.HighJump or self.Cfg.InfJump) then return end
        local hum = self:Hum()
        if hum then
            pcall(function()
                hum.UseJumpPower = true
                hum.JumpPower = self.Cfg.JumpPower or 120
            end)
        end
    end)

    self.InfJumpConn = UIS.JumpRequest:Connect(function()
        if not self.Cfg.InfJump then return end
        local hum = self:Hum()
        if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end) end
    end)
end

function Zaka:StartFly()
    if self.FlyThread then return end
    self.FlyThread = true
    self:Mark("fly", "Fly", true)
    task.spawn(function()
        while self.Cfg.Fly do
            local hrp = self:HRP()
            local hum = self:Hum()
            local cam = workspace.CurrentCamera
            if hrp and hum and cam then
                hum.PlatformStand = true
                local md = hum.MoveDirection
                local speed = self.Cfg.FlySpeed or 70
                if md.Magnitude > 0.05 then
                    -- hướng stick/WASD tính theo camera: đẩy lên = bay theo hướng nhìn (kể cả lên/xuống)
                    local look = cam.CFrame.LookVector
                    local flat = Vector3.new(look.X, 0, look.Z)
                    local fwd = flat.Magnitude > 0.01 and md:Dot(flat.Unit) or 0
                    local rightV = cam.CFrame.RightVector
                    local side = md:Dot(Vector3.new(rightV.X, 0, rightV.Z))
                    local dir = look * fwd + rightV * side
                    hrp.AssemblyLinearVelocity = dir * speed
                else
                    hrp.AssemblyLinearVelocity = Vector3.zero -- lơ lửng, không trôi
                end
            end
            task.wait(0.06)
        end
        local hum = self:Hum()
        if hum then pcall(function() hum.PlatformStand = false end) end
        self.FlyThread = false
        self:Mark("fly", nil, false)
    end)
end

function Zaka:SetNoclip(on)
    self.Cfg.Noclip = on
    local char = self:Char()
    if char and not on then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

function Zaka:NoclipLoop()
    if self.NoclipConn then return end
    self.NoclipConn = RunService.Stepped:Connect(function()
        if not self.Cfg.Noclip then return end
        local char = self:Char()
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then
                    p.CanCollide = false
                end
            end
        end
    end)
end

function Zaka:TravelTo(place)
    local res = self:Invoke("travel_" .. place, place)
    self:Notify("Di chuyển: " .. place .. " → " .. tostring(res), "info")
end

function Zaka:TPToPlayer(name)
    for _, pl in ipairs(Players:GetPlayers()) do
        if string.find(string.lower(pl.Name), string.lower(name), 1, true) and pl.Character then
            local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                self:TP(hrp.Position)
                self:Notify("TP tới " .. pl.Name, "ok")
                return
            end
        end
    end
    self:Notify("Không thấy người chơi: " .. tostring(name), "warn")
end

function Zaka:SaveWaypoint()
    local hrp = self:HRP()
    if not hrp then return end
    local p = hrp.Position
    self.Cfg.Waypoint = string.format("%.1f,%.1f,%.1f", p.X, p.Y, p.Z)
    self:SaveConfig()
    self:Notify("Đã lưu waypoint " .. self.Cfg.Waypoint, "ok")
end

function Zaka:GoWaypoint()
    local raw = self.Cfg.Waypoint
    if not raw or raw == "" then
        self:Notify("Chưa lưu waypoint", "warn")
        return
    end
    local x, y, z = string.match(raw, "([^,]+),([^,]+),([^,]+)")
    if x then
        self:TP(Vector3.new(tonumber(x), tonumber(y), tonumber(z)))
        self:Notify("TP tới waypoint", "ok")
    end
end

function Zaka:TPToPlace(keyword)
    local list = self:FindWorkspace(keyword)
    if #list == 0 then
        self:Notify("Không thấy địa điểm: " .. keyword, "warn")
        return
    end
    self:TP(list[1].pos)
    self:Notify("TP tới " .. list[1].name, "ok")
end

---------------------------------------------------------------------------
-- 24. SERVER HOP
---------------------------------------------------------------------------
function Zaka:GetServers()
    local url = string.format(
        "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
        game.PlaceId
    )
    local body
    if game.HttpGet then
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok then body = res end
    end
    if not body and request then
        local ok, res = pcall(function() return request({ Url = url, Method = "GET" }) end)
        if ok and res and res.Body then body = res.Body end
    end
    if not body and syn and syn.request then
        local ok, res = pcall(function() return syn.request({ Url = url, Method = "GET" }) end)
        if ok and res and res.Body then body = res.Body end
    end
    if not body then return {} end
    local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
    if not ok or not data or not data.data then return {} end
    return data.data
end

function Zaka:Hop(reason)
    self:Notify("Đang đổi server" .. (reason and (" • " .. reason) or ""), "info")
    if self.Cfg.Webhook ~= "" then
        self:SendWebhook("Đổi server: " .. tostring(reason or ""))
    end

    local servers = self:GetServers()
    local candidates = {}
    for _, s in ipairs(servers) do
        local playing = tonumber(s.playing) or 0
        local maxp = tonumber(s.maxPlayers) or 0
        if s.id and maxp > 0 and playing < maxp - 1 then
            table.insert(candidates, s)
        end
    end

    if #candidates == 0 then
        self:Notify("Không lấy được server — vào lại bằng nút Rejoin", "warn")
        pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
        return
    end

    table.sort(candidates, function(a, b)
        return (tonumber(a.playing) or 0) < (tonumber(b.playing) or 0)
    end)
    local pick = candidates[math.random(1, math.min(8, #candidates))]
    local ok = pcall(function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, LP)
    end)
    if not ok then
        pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
    end
end

---------------------------------------------------------------------------
-- 25. SHOP / RANDOM TRÁI
---------------------------------------------------------------------------
function Zaka:OpenShop()
    local ok = false
    for _, kw in ipairs({ "Blox Fruit Dealer", "Blox Fruit", "Dealer", "Fruit Dealer" }) do
        local model = nil
        pcall(function()
            for _, v in ipairs(workspace:GetDescendants()) do
                if (v:IsA("Model") or v:IsA("BasePart"))
                    and string.find(string.lower(v.Name), string.lower(kw), 1, true) then
                    local cd = self:ClickDetectorOf(v)
                    local pr = v:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if cd or pr then
                        model = v
                        break
                    end
                end
            end
        end)
        if model then
            local pos = self:ObjPos(model)
            if pos then self:TP(pos) task.wait(0.4) end
            local pr = model:FindFirstChildWhichIsA("ProximityPrompt", true)
            if pr then self:FirePrompt(pr) end
            local cd = self:ClickDetectorOf(model)
            if cd and fireclickdetector then pcall(function() fireclickdetector(cd) end) end
            ok = true
            break
        end
    end

    if ok then
        self:Notify("Đã mở shop Blox Fruit Dealer", "ok")
    else
        self:Notify("Không thấy Blox Fruit Dealer trong map này", "warn")
    end
    return ok
end

function Zaka:TryRemotes(list, label, ...)
    local args = { ... }
    local last
    for _, name in ipairs(list) do
        local res = self:Invoke(name, name, unpack(args))
        last = res
        if res ~= nil and res ~= false then
            self:LogLine(label .. " qua '" .. name .. "' → " .. tostring(res))
            return res, name
        end
    end
    self:LogLine(label .. ": không remote nào trả kết quả")
    return last, nil
end

function Zaka:BuyRandomFruit(force)
    if not force and os.clock() - (self.LastRandomAt or 0) < 12 then return end
    self.LastRandomAt = os.clock()
    -- remote random (gacha) của game: CommF_:InvokeServer("Cousin", "Buy")
    local cres = self:Invoke("cousin_buy", "Cousin", "Buy")
    if cres ~= nil and cres ~= false then
        self:Notify("Random trái: " .. tostring(cres), "ok")
        return
    end
    local res, used = self:TryRemotes(
        { "BuyRandomFruit", "RandomFruit", "FruitRandom", "BuyFruitGacha" },
        "Random trái"
    )
    if used then
        self:Notify("Random trái: " .. tostring(res), "ok")
    else
        self:Notify("Không tự random được — mở shop bấm 'Random Fruit'", "warn")
    end
end

function Zaka:GuiRoots()
    local roots = {}
    pcall(function()
        for _, g in ipairs(LP.PlayerGui:GetChildren()) do table.insert(roots, g) end
    end)
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then
        pcall(function()
            for _, g in ipairs(cg:GetChildren()) do table.insert(roots, g) end
        end)
    end
    return roots
end

function Zaka:ClickGuiButton(btn)
    if not (btn and btn.Parent) then return false end
    local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2
    local clicked = false
    pcall(function()
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
        task.wait(0.05)
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
        clicked = true
    end)
    if not clicked then
        pcall(function()
            btn.MouseButton1Click:Fire()
            clicked = true
        end)
    end
    return clicked
end

local BUY_WORDS = { "buy", "mua", "purchase", "购买" }

local function isBuyText(txt)
    local low = string.lower(tostring(txt or ""))
    if low == "" then return false end
    for _, w in ipairs(BUY_WORDS) do
        if string.find(low, w, 1, true) then return true end
    end
    return false
end

function Zaka:FindShopOffer(fruitName)
    local want = string.lower(fruitName)
    for _, root in ipairs(self:GuiRoots()) do
        local okCall, res = pcall(function()
            for _, d in ipairs(root:GetDescendants()) do
                if (d:IsA("TextLabel") or d:IsA("TextButton"))
                    and d.Visible and string.find(string.lower(d.Text or ""), want, 1, true) then
                    -- leo lên tìm khung chứa + nút Buy
                    local node = d
                    for _ = 1, 4 do
                        if not node.Parent then break end
                        node = node.Parent
                        local btn
                        for _, s in ipairs(node:GetDescendants()) do
                            if s:IsA("TextButton") and s.Visible and s ~= d and isBuyText(s.Text) then
                                btn = s
                                break
                            end
                        end
                        if btn then
                            return { node = node, button = btn, label = d }
                        end
                    end
                end
            end
            return nil
        end)
        if okCall and res then return res end
    end
    return nil
end

-- Mua bằng remote của shop (đáng tin hơn bấm GUI):
--   GetFruits → danh sách { Name = "Dough-Dough", Price = ..., OnSale = true/false }
--   PurchaseRawFruit, <Name> → mua
-- Trả về nil nếu remote không dùng được (để rơi xuống cách bấm GUI), còn lại: ok(boolean), lý do.
function Zaka:BuyFruitRemote(name, maxPrice)
    local list = self:Invoke("getfruits", "GetFruits")
    if type(list) ~= "table" then
        self.RemoteShopOK = false
        return nil
    end
    self.RemoteShopOK = true
    local want = string.lower(name)
    local found
    for _, f in pairs(list) do
        if type(f) == "table" and type(f.Name) == "string"
            and string.find(string.lower(f.Name), want, 1, true) then
            found = f
            break
        end
    end
    if not found then return false, "shop không có trái này" end
    if found.OnSale == false then return false, "đang hết hàng (chờ shop làm mới)" end
    local price = tonumber(found.Price) or 0
    if maxPrice and maxPrice > 0 and price > maxPrice then
        return false, string.format("giá %s vượt mức %s", fmtNum(price), fmtNum(maxPrice))
    end
    if price > 0 and self:Beli() < price + (self.Cfg.BeliReserve or 0) then
        return false, string.format("không đủ beli (cần %s)", fmtNum(price))
    end
    local res = self:Invoke("buyfruit_" .. found.Name, "PurchaseRawFruit", found.Name)
    if res == nil or res == false then return false, "server từ chối: " .. tostring(res) end
    return true, found.Name
end

-- trả về: ok(boolean), trạng thái ("owned" | "bought" | lý do thất bại)
function Zaka:BuyFruitByName(name, maxPrice, silent)
    name = (name or ""):gsub("^%s*(.-)%s*$", "%1")
    if name == "" then return false, "trống" end

    -- đã có trong túi thì thôi
    for _, f in ipairs(self:InventoryFruits()) do
        if string.find(string.lower(f), string.lower(name), 1, true) then
            if not silent then self:Notify("Đã có " .. name .. " trong túi", "info") end
            return true, "owned"
        end
    end

    local rok, rwhy = self:BuyFruitRemote(name, maxPrice)
    if rok ~= nil then
        if rok then
            if not silent then self:Notify("Đã mua " .. tostring(rwhy), "ok") end
            if self.Cfg.Webhook ~= "" then self:SendWebhook("Đã mua trái **" .. name .. "**") end
            return true, "bought"
        end
        if not silent then self:Notify("Chưa mua " .. name .. ": " .. tostring(rwhy), "warn") end
        return false, rwhy
    end

    local offer = self:FindShopOffer(name)
    if not offer then
        if not silent then
            self:Notify("Shop chưa hiện " .. name .. " — mở shop trước", "warn")
        end
        return false
    end

    -- kiểm tra giá nếu đọc được
    if maxPrice and maxPrice > 0 then
        local txt = ""
        pcall(function()
            for _, s in ipairs(offer.node:GetDescendants()) do
                if s:IsA("TextLabel") or s:IsA("TextButton") then
                    txt = txt .. " " .. tostring(s.Text or "")
                end
            end
        end)
        local nums = {}
        for n in string.gmatch(txt, "([%d][%d,%.]*)") do
            local clean = tonumber((n:gsub("[,%.]", "")))
            if clean then table.insert(nums, clean) end
        end
        local price
        for _, n in ipairs(nums) do
            if n >= 1000 then
                if not price or n > price then price = n end
            end
        end
        if price and price > maxPrice then
            if not silent then
                self:Notify(string.format("%s giá %s — vượt mức %s, không mua",
                    name, fmtNum(price), fmtNum(maxPrice)), "warn")
            end
            return false
        end
    end

    self:ClickGuiButton(offer.button)
    task.wait(0.8)
    if not silent then
        self:Notify("Đã bấm mua " .. name, "ok")
    end
    if self.Cfg.Webhook ~= "" then
        self:SendWebhook("Đã mua trái **" .. name .. "**")
    end
    return true
end

function Zaka:StartBuyFruit()
    if self.BuyFruitRunning then return end
    self.BuyFruitRunning = true
    self:Mark("buyfruit", "Mua trái theo tên", true)
    task.spawn(function()
        local lastOpen = 0
        while self.Cfg.AutoBuyFruit do
            local ok, err = pcall(function()
                local name = self.Cfg.BuyFruitName or ""
                if name == "" then return end
                if self.RemoteShopOK ~= true and os.clock() - lastOpen > 90 then
                    lastOpen = os.clock()
                    self:OpenShop() -- chỉ cần khi phải bấm GUI
                    task.wait(1.2)
                end
                local okBuy, status = self:BuyFruitByName(name, self.Cfg.BuyFruitMaxPrice, true)
                if okBuy then
                    self:Notify((status == "owned" and "Đã có " or "Mua thành công ") .. name .. " — dừng auto mua", "ok")
                    self.Cfg.AutoBuyFruit = false
                    self:RepaintKey("AutoBuyFruit")
                    return
                end
                task.wait(8) -- hết hàng/thiếu tiền: kiểm tra lại sau vài giây
            end)
            if not ok then
                self:LogLine("BuyFruit lỗi: " .. tostring(err))
                task.wait(3)
            end
            task.wait(0.5)
        end
        self.BuyFruitRunning = false
        self:Mark("buyfruit", nil, false)
    end)
end

function Zaka:BuyHaki(which)
    local res = self:Invoke("haki_" .. which, "BuyHaki", which)
    self:Notify("Mua " .. which .. " → " .. tostring(res), res and "ok" or "warn")
end

function Zaka:RedeemCodes()
    local raw = self.Cfg.Codes or ""
    local n = 0
    for code in string.gmatch(raw, "([^,%s]+)") do
        n = n + 1
        local res = self:Invoke("redeem_" .. code, "Redeem", code)
        self:LogLine("Code " .. code .. " → " .. tostring(res))
        task.wait(1.2)
    end
    self:Notify("Đã thử " .. n .. " code (code hết hạn sẽ không nhận được)", "info")
end

function Zaka:AutoAwaken()
    local tool = self:Char() and self:Char():FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    self:PressKey(self.Cfg.AwakenKey or "F")
    self:Notify("Đã bấm thức tỉnh (" .. tostring(self.Cfg.AwakenKey or "F") .. ")", "info")
end

function Zaka:ShopStep()
    local beli = self:Beli()
    local reserve = self.Cfg.BeliReserve or 0

    if self.Cfg.BuyHaki and beli > 3000000 + reserve then
        self:BuyHaki("Buso")
        task.wait(2)
        self.Cfg.BuyHaki = false
    end

    if self.Cfg.BuyRandomFruit and beli > 100000 + reserve then
        self:BuyRandomFruit()
        task.wait(2)
    end
end

function Zaka:StartShop()
    if self.ShopRunning then return end
    self.ShopRunning = true
    self:Mark("shop", "Auto shop", true)
    task.spawn(function()
        self:OpenShop()
        while self.Cfg.AutoShop do
            local ok = pcall(function() self:ShopStep() end)
            if not ok then task.wait(2) end
            task.wait(1.5)
        end
        self.ShopRunning = false
        self:Mark("shop", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 26. RAID / SEA BEAST
---------------------------------------------------------------------------
function Zaka:FindRaidPrompt()
    local now = os.clock()
    if self.RaidPrompt and self.RaidPromptAt and now - self.RaidPromptAt < 6 then
        if self.RaidPrompt.Parent then return self.RaidPrompt, self.RaidPromptKey end
    end
    local keys = { "Raid", "Chip", "Microchip", "Raid Machine", "Portal" }
    for _, kw in ipairs(keys) do
        local pr = self:FindPrompt(kw)
        if pr then
            self.RaidPrompt = pr
            self.RaidPromptKey = kw
            self.RaidPromptAt = now
            return pr, kw
        end
    end
    return nil
end

function Zaka:RaidStep(single)
    local pr, kw = self:FindRaidPrompt()
    if pr then
        local parent = pr.Parent
        local pos = self:ObjPos(parent)
        if pos then
            self:TP(pos)
            task.wait(0.3)
        end
        self:FirePrompt(pr)
        self:LogLine("Bấm raid prompt (" .. tostring(kw) .. ")")
        task.wait(2.5)
    else
        self:Notify("Không thấy máy raid — cần đứng ở đảo raid", "warn")
        task.wait(3)
        return
    end

    local t0 = os.clock()
    while (single or self.Cfg.RaidLoop) and os.clock() - t0 < 120 do
        local mobs = self:FindMobs({ "Raid", "Enemy", "Pirate", "Boss" }, 3000)
        if #mobs == 0 then
            local any = self:FindAnyMob(3000)
            if any then mobs = { any } end
        end
        if #mobs > 0 then
            self:UseWeaponOn(mobs[1])
        elseif single then
            break
        else
            task.wait(0.5)
        end
        task.wait(0.1)
    end
end

function Zaka:StartRaidLoop()
    if self.RaidRunning then return end
    self.RaidRunning = true
    self:Mark("raid", "Auto raid", true)
    task.spawn(function()
        self:Notify("Bắt đầu auto raid", "ok")
        while self.Cfg.RaidLoop do
            local ok, err = pcall(function() self:RaidStep() end)
            if not ok then
                self:LogLine("Raid lỗi: " .. tostring(err))
                task.wait(2)
            end
            task.wait(1)
        end
        self.RaidRunning = false
        self:Mark("raid", nil, false)
    end)
end

function Zaka:SeaFarmStep()
    local names = { "Sea Beast", "Terror Shark", "Island Boy", "Fishman", "Sea King", "Kraken" }
    local found = self:FindMobs(names, 4000)
    if #found == 0 then
        local any = self:FindAnyMob(1500)
        if any then found = { any } end
    end
    if #found == 0 then
        task.wait(1.5)
        return
    end
    self:EnsureWeapon()
    self:KillTarget(found[1], self.Cfg.Stealth and 6 or 4)
end

function Zaka:StartSeaFarm()
    if self.SeaRunning then return end
    self.SeaRunning = true
    self:Mark("sea", "Farm sea beast", true)
    task.spawn(function()
        while self.Cfg.SeaFarm do
            local ok = pcall(function() self:SeaFarmStep() end)
            if not ok then task.wait(1) end
            task.wait()
        end
        self.SeaRunning = false
        self:Mark("sea", nil, false)
    end)
end

---------------------------------------------------------------------------
-- 27. HAKI / KEN
---------------------------------------------------------------------------
function Zaka:FindHakiTool()
    for _, t in ipairs(self:AllTools()) do
        local n = string.lower(t.Name)
        if string.find(n, "haki", 1, true) or string.find(n, "buso", 1, true)
            or string.find(n, "observation", 1, true) or string.find(n, "ken", 1, true) then
            return t
        end
    end
    return nil
end

function Zaka:HakiStep()
    local tool = self:FindHakiTool()
    if tool then
        if tool.Parent ~= self:Char() then self:Equip(tool) end
        pcall(function() tool:Activate() end)
    else
        self:PressKey("Y")
    end
end

function Zaka:StartAutoHaki()
    if self.HakiRunning then return end
    self.HakiRunning = true
    self:Mark("haki", "Auto haki", true)
    task.spawn(function()
        while self.Cfg.AutoHaki do
            local ok = pcall(function() self:HakiStep() end)
            if not ok then task.wait(1) end
            task.wait(self.Cfg.Stealth and 3 or 1.6)
        end
        self.HakiRunning = false
        self:Mark("haki", nil, false)
    end)
end

function Zaka:StartKenDodge()
    if self.KenRunning then return end
    self.KenRunning = true
    self:Mark("ken", "Né đòn (Ken)", true)
    task.spawn(function()
        while self.Cfg.KenDodge do
            local hrp = self:HRP()
            if hrp then
                local danger = false
                for _, pl in ipairs(Players:GetPlayers()) do
                    if pl ~= LP and pl.Character then
                        local p = pl.Character:FindFirstChild("HumanoidRootPart")
                        if p and (p.Position - hrp.Position).Magnitude < (self.Cfg.KenRadius or 40) then
                            danger = true
                            break
                        end
                    end
                end
                if danger then
                    local tool = self:FindHakiTool()
                    if tool then pcall(function() tool:Activate() end) end
                    local cam = workspace.CurrentCamera
                    if cam then
                        local side = (math.random() < 0.5) and -1 or 1
                        hrp.AssemblyLinearVelocity = cam.CFrame.RightVector * (45 * side) + Vector3.new(0, 18, 0)
                    end
                end
            end
            task.wait(0.25)
        end
        self.KenRunning = false
        self:Mark("ken", nil, false)
    end)
end

----------------------------------------------------------------------------
-- 27b. AIMBOT (khóa camera vào mục tiêu gần tâm ngắm)
----------------------------------------------------------------------------
local function screenDist(cam, pos)
    local ok, sp = pcall(function() return cam:WorldToViewportPoint(pos) end)
    if not ok or not sp then return math.huge, false end
    local center = cam.ViewportSize / 2
    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
    return d, sp.Z > 0
end

function Zaka:FindAimTarget()
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local fov = self.Cfg.AimbotFOV or 260
    local hrp = self:HRP()
    local best, bestScore

    local function consider(model, part)
        if not part or not part.Parent then return end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then return end
        local d, front = screenDist(cam, part.Position)
        if not front or d > fov then return end
        local worldD = hrp and (part.Position - hrp.Position).Magnitude or 0
        if worldD > 900 then return end
        local score = d + worldD * 0.05
        if not bestScore or score < bestScore then
            bestScore, best = score, { model = model, part = part, dist = worldD }
        end
    end

    for _, m in ipairs(self:Mobs()) do
        if m.Name ~= LP.Name and m ~= LP.Character then
            consider(m, m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart"))
        end
    end
    if self.Cfg.AuraPlayers then
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then
                consider(pl.Character, pl.Character:FindFirstChild("Head"))
            end
        end
    end
    return best
end

function Zaka:AimStep()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local target = self:FindAimTarget()
    if not target then return end
    local pos = target.part.Position
    local hrp = self:HRP()
    if hrp then
        -- bù đạn rơi nhẹ theo khoảng cách
        local drop = math.clamp(target.dist * 0.012, 0, 6)
        pos = pos + Vector3.new(0, drop, 0)
    end
    pcall(function()
        cam.CFrame = CFrame.new(cam.CFrame.Position, pos)
    end)
end

function Zaka:StartAimbot()
    if self.AimbotRunning then return end
    self.AimbotRunning = true
    self:Mark("aimbot", "Aimbot", true)
    task.spawn(function()
        while self.Cfg.Aimbot do
            local ok, err = pcall(function() self:AimStep() end)
            if not ok then self:LogLine("Aimbot lỗi: " .. tostring(err)) end
            task.wait(0.03)
        end
        self.AimbotRunning = false
        self:Mark("aimbot", nil, false)
    end)
end

----------------------------------------------------------------------------
-- 28. NÂNG TỘC V1 → V4
----------------------------------------------------------------------------
function Zaka:RaceStageNow()
    -- 1. tên tộc có sẵn "V2"/"V3" (một số bản game ghi thẳng vào tên)
    local raw = tostring(self:Race())
    local found = string.match(raw, "[Vv]%s*(%d)")
    if found then
        local n = tonumber(found)
        if n and n >= 1 and n <= 4 then return n end
    end

    -- 2. quét Data của người chơi: RaceProgress / RaceLevel / RaceStage / RaceTier
    local function fromNumber(v)
        if type(v) ~= "number" then return nil end
        -- có bản lưu 1..4, có bản lưu 0..3
        if v >= 0 and v <= 3 then return math.floor(v) + 1 end
        if v >= 1 and v <= 4 then return math.floor(v) end
        return nil
    end

    local keys = { "RaceProgress", "RaceLevel", "RaceStage", "RaceTier", "RaceLvl", "Race_V" }
    for _, k in ipairs(keys) do
        local ok, v = pcall(function()
            local o = LP.Data and LP.Data:FindFirstChild(k)
            return o and o.Value
        end)
        local n = fromNumber(ok and v or nil)
        if n then return n end
    end

    -- 3. quét mọi object trong Data có chữ "race" + value là số/chữ V
    local okScan, scanned = pcall(function()
        if not LP.Data then return nil end
        for _, o in ipairs(LP.Data:GetDescendants()) do
            if string.find(string.lower(o.Name), "race", 1, true) then
                local okV, v = pcall(function() return o.Value end)
                if okV and v ~= nil then
                    if type(v) == "number" then
                        local n = fromNumber(v)
                        if n then return n end
                    elseif type(v) == "string" then
                        local m = string.match(v, "[Vv]%s*(%d)")
                        if m and tonumber(m) and tonumber(m) >= 1 and tonumber(m) <= 4 then
                            return tonumber(m)
                        end
                    end
                end
            end
        end
        return nil
    end)
    if okScan and scanned then return scanned end

    -- 4. đọc attribute (một số game mới lưu bằng attribute)
    local okAttr, attr = pcall(function()
        for k, v in pairs(LP:GetAttributes()) do
            if string.find(string.lower(k), "race", 1, true) then
                return v
            end
        end
        return nil
    end)
    if okAttr then
        if type(attr) == "number" then
            local n = fromNumber(attr)
            if n then return n end
        elseif type(attr) == "string" then
            local m = string.match(attr, "[Vv]%s*(%d)")
            if m then return tonumber(m) end
        end
    end

    return 1
end

function Zaka:RaceStageInfo(idx)
    return self.RaceStages[idx]
end

function Zaka:RunCheckpoints(stage)
    local parts = {}
    local seenNames = {}
    for _, kw in ipairs(stage.checkpoints) do
        for _, item in ipairs(self:FindWorkspace(kw)) do
            local key = tostring(item.obj)
            local isNpc = false
            pcall(function()
                isNpc = item.obj:FindFirstChildOfClass("Humanoid") ~= nil
            end)
            if not seenNames[key] and not isNpc then
                seenNames[key] = true
                table.insert(parts, item)
            end
        end
    end
    if #parts == 0 then
        self:LogLine("Không thấy cổng/checkpoint — chạy tay đoạn này")
        return false
    end

    local ordered = {}
    local cur = self:HRP() and self:HRP().Position or Vector3.zero
    local pool = parts
    while #pool > 0 and #ordered < 30 do
        local bestIdx, bestD = 1, math.huge
        for i, p in ipairs(pool) do
            local d = (p.pos - cur).Magnitude
            if d < bestD then bestIdx, bestD = i, d end
        end
        local pick = table.remove(pool, bestIdx)
        table.insert(ordered, pick)
        cur = pick.pos
    end

    self:Notify("Chạy " .. #ordered .. " checkpoint", "info")
    for i, cp in ipairs(ordered) do
        if not self:RaceOn() then break end
        if self:Alive() then
            self:TP(cp.pos)
            task.wait(0.25)
            local pr = cp.obj:FindFirstChildWhichIsA("ProximityPrompt", true)
            if pr then self:FirePrompt(pr) end
            self:LogLine("Checkpoint " .. i .. "/" .. #ordered)
        end
        task.wait(0.15)
    end
    return true
end

function Zaka:FightTrial(stage, seconds)
    local t0 = os.clock()
    while self:RaceOn() and os.clock() - t0 < (seconds or 40) do
        local names = stage.boss or { "Trial" }
        local mobs = self:FindMobs(names, 3000)
        if #mobs == 0 then
            local any = self:FindAnyMob(1200)
            if any then mobs = { any } end
        end
        if #mobs > 0 then
            self:UseWeaponOn(mobs[1])
        else
            task.wait(0.4)
        end
        task.wait(0.05)
    end
end

function Zaka:RunRaceStage(idx, standalone)
    local stage = self.RaceStages[idx]
    if not stage then return false end

    local before = self:RaceStageNow()
    self:Notify("Bắt đầu: " .. stage.title, "info")

    -- 1. tới NPC
    local npcModel
    for _, kw in ipairs(stage.npc) do
        local pr = self:FindPrompt(kw)
        if pr then
            local pos = self:ObjPos(pr.Parent)
            if pos then
                self:TP(pos)
                task.wait(0.35)
                self:FirePrompt(pr)
                npcModel = pr.Parent
            end
            break
        end
        local found = self:FindWorkspace(kw)
        if #found > 0 then
            self:TP(found[1].pos)
            task.wait(0.3)
            local pr2 = found[1].obj:FindFirstChildWhichIsA("ProximityPrompt", true)
            if pr2 then self:FirePrompt(pr2) end
            local cd = self:ClickDetectorOf(found[1].obj)
            if cd and fireclickdetector then pcall(function() fireclickdetector(cd) end) end
            npcModel = found[1].obj
            break
        end
    end

    if not npcModel then
        self:Notify("Không thấy NPC/ cổng của " .. stage.title .. " — tới đúng biển rồi thử lại", "warn")
        if not standalone then return false end
    end

    task.wait(1.5)

    -- 2. chạy checkpoint
    pcall(function() self:RunCheckpoints(stage) end)

    -- 3. đánh boss trial
    self:Notify("Đánh boss trial (nếu có)", "info")
    pcall(function() self:FightTrial(stage, 45) end)

    -- 4. kiểm tra kết quả
    task.wait(2)
    local after = self:RaceStageNow()
    if after > before then
        self:Notify("LÊN TỘC THÀNH CÔNG → V" .. tostring(after), "ok")
        if self.Cfg.Webhook ~= "" then
            self:SendWebhook("Lên tộc thành công: V" .. tostring(after))
        end
        return true
    end
    self:Notify("Chưa lên tộc — có thể cần bấm tay phần chọn đáp án", "warn")
    return false
end

function Zaka:RaceOn()
    return self.Cfg.AutoRace or self.RaceSingle == true
end

function Zaka:RunRaceAll()
    if self.RaceRunning then return end
    self.RaceRunning = true
    self:Mark("race", "Nâng tộc V1→V4", true)
    task.spawn(function()
        local start = self:RaceStageNow()
        if (self.Cfg.RaceFrom or 0) > start then
            start = self.Cfg.RaceFrom
        end
        self:Notify("Bắt đầu từ V" .. tostring(start), "info")
        for i = math.max(1, start), #self.RaceStages do
            if not self:RaceOn() then break end
            local stage = self.RaceStages[i]
            if stage.v > start then
                local ok = self:RunRaceStage(i)
                if not ok then
                    self:Notify("Dừng chuỗi ở " .. stage.title, "warn")
                    break
                end
                task.wait(3)
            end
        end
        self.RaceRunning = false
        -- tắt công tắc, nếu không EnsureModules (2s/lần) sẽ tự chạy lại chuỗi mãi
        self.Cfg.AutoRace = false
        self:RepaintKey("AutoRace")
        self:Mark("race", nil, false)
        self:Notify("Chuỗi nâng tộc kết thúc", "info")
    end)
end

---------------------------------------------------------------------------
-- 29. WEBHOOK
---------------------------------------------------------------------------
function Zaka:SendWebhook(text)
    local url = self.Cfg.Webhook
    if not url or url == "" then return end
    local payload = HttpService:JSONEncode({ content = "**ZakaHub** • " .. tostring(text) })
    local opts = {
        Url = url,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = payload,
    }
    if request then
        pcall(function() request(opts) end)
    elseif syn and syn.request then
        pcall(function() syn.request(opts) end)
    end
end

---------------------------------------------------------------------------
-- 30. ĐỒ HỌA
---------------------------------------------------------------------------
Zaka.GfxTouched = { particles = {}, textures = {}, accessories = {} }

function Zaka:SetQuality(level)
    pcall(function()
        if settings and settings().Rendering then
            local enum
            if level <= 1 then enum = Enum.QualityLevel.Level01
            elseif level <= 2 then enum = Enum.QualityLevel.Level02
            elseif level <= 3 then enum = Enum.QualityLevel.Level03
            elseif level <= 4 then enum = Enum.QualityLevel.Level04
            elseif level <= 5 then enum = Enum.QualityLevel.Level05
            elseif level <= 6 then enum = Enum.QualityLevel.Level06
            elseif level <= 7 then enum = Enum.QualityLevel.Level07
            elseif level <= 8 then enum = Enum.QualityLevel.Level08
            elseif level <= 9 then enum = Enum.QualityLevel.Level09
            else enum = Enum.QualityLevel.Level10 end
            settings().Rendering.QualityLevel = enum
        end
    end)
end

function Zaka:ApplyShadows(off)
    pcall(function() Lighting.GlobalShadows = not off end)
    pcall(function() Lighting.Outlines = off end)
    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("PostEffect") then
            pcall(function()
                if off then
                    if v.Enabled then
                        v:SetAttribute("ZakaWasOn", true)
                        v.Enabled = false
                    end
                elseif v:GetAttribute("ZakaWasOn") then
                    v.Enabled = true
                end
            end)
        end
    end
end

function Zaka:ApplyFog(dist)
    pcall(function()
        Lighting.FogStart = 0
        Lighting.FogEnd = dist or 3000
    end)
end

function Zaka:ApplyParticles(off)
    if off then
        task.spawn(function()
            local n = 0
            pcall(function()
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke")
                        or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Beam") then
                        if v.Enabled then
                            table.insert(self.GfxTouched.particles, v)
                            v.Enabled = false
                            n = n + 1
                        end
                    end
                end
            end)
            self:LogLine("Đã tắt " .. n .. " hiệu ứng")
        end)
    else
        for _, v in ipairs(self.GfxTouched.particles) do
            pcall(function()
                if v and v.Parent then v.Enabled = true end
            end)
        end
        self.GfxTouched.particles = {}
    end
end

function Zaka:ApplyTextures(off)
    if off then
        task.spawn(function()
            pcall(function()
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("Decal") or v:IsA("Texture") then
                        if v.Transparency < 1 then
                            table.insert(self.GfxTouched.textures, { obj = v, t = v.Transparency })
                            v.Transparency = 1
                        end
                    end
                end
            end)
        end)
    else
        for _, item in ipairs(self.GfxTouched.textures) do
            pcall(function()
                if item.obj and item.obj.Parent then item.obj.Transparency = item.t end
            end)
        end
        self.GfxTouched.textures = {}
    end
end

function Zaka:ApplyAccessories(off)
    if off then
        task.spawn(function()
            pcall(function()
                for _, pl in ipairs(Players:GetPlayers()) do
                    if pl.Character then
                        for _, v in ipairs(pl.Character:GetChildren()) do
                            if v:IsA("Accessory") then
                                local handle = v:FindFirstChildWhichIsA("BasePart")
                                if handle then
                                    table.insert(self.GfxTouched.accessories, { obj = handle, t = handle.Transparency })
                                    handle.Transparency = 1
                                    handle.CanCollide = false
                                end
                            end
                        end
                    end
                end
            end)
        end)
    else
        for _, item in ipairs(self.GfxTouched.accessories) do
            pcall(function()
                if item.obj and item.obj.Parent then item.obj.Transparency = item.t end
            end)
        end
        self.GfxTouched.accessories = {}
    end
end

function Zaka:SetFpsCap(n)
    n = tonumber(n) or 0
    if setfpscap then
        pcall(function() setfpscap(n) end)
    elseif setmaxfps then
        pcall(function() setmaxfps(n) end)
    end
end

function Zaka:ApplyGfxPreset(name)
    self.Cfg.GfxPreset = name
    if name == "Siêu nhẹ" then
        self.Cfg.LowEnd = true
        self.Cfg.NoShadows = true
        self.Cfg.NoParticles = true
        self.Cfg.NoTextures = true
        self.Cfg.NoAccessories = true
        self.Cfg.FogDistance = 800
        self.Cfg.FpsCap = 30
        self:SetQuality(1)
        self:ApplyShadows(true)
        self:ApplyFog(800)
        self:ApplyParticles(true)
        self:ApplyTextures(true)
        self:ApplyAccessories(true)
        self:SetFpsCap(30)
        self:Notify("Preset Siêu nhẹ: tắt bóng, hạt, texture, giới hạn 30 FPS", "ok")
    elseif name == "Cân bằng" then
        self.Cfg.LowEnd = false
        self.Cfg.NoShadows = false
        self.Cfg.NoParticles = false
        self.Cfg.NoTextures = false
        self.Cfg.NoAccessories = false
        self.Cfg.FogDistance = 3000
        self.Cfg.FpsCap = 60
        self:SetQuality(6)
        self:ApplyShadows(false)
        self:ApplyFog(3000)
        self:ApplyParticles(false)
        self:ApplyTextures(false)
        self:ApplyAccessories(false)
        self:SetFpsCap(60)
        self:Notify("Preset Cân bằng: đồ họa vừa, 60 FPS", "ok")
    else
        self.Cfg.LowEnd = false
        self.Cfg.NoShadows = false
        self.Cfg.NoParticles = false
        self.Cfg.NoTextures = false
        self.Cfg.NoAccessories = false
        self.Cfg.FogDistance = 100000
        self.Cfg.FpsCap = 120
        self:SetQuality(10)
        self:ApplyShadows(false)
        self:ApplyFog(100000)
        self:ApplyParticles(false)
        self:ApplyTextures(false)
        self:ApplyAccessories(false)
        self:SetFpsCap(120)
        self:Notify("Preset Đẹp: full đồ họa, 120 FPS", "ok")
    end
    self:SaveConfig()
end

function Zaka:CleanEffects()
    task.spawn(function()
        local n = 0
        pcall(function()
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke")
                    or v:IsA("Fire") or v:IsA("Sparkles") then
                    pcall(function()
                        v.Enabled = false
                        n = n + 1
                    end)
                end
            end
        end)
        pcall(function() collectgarbage("collect") end)
        self:Notify("Dọn " .. n .. " hiệu ứng + GC", "ok")
    end)
end

---------------------------------------------------------------------------
-- 31. CHỐNG BAN / ỔN ĐỊNH
---------------------------------------------------------------------------
function Zaka:StartAntiAFK()
    if self.AFKConn then return end
    self.AFKConn = LP.Idled:Connect(function()
        if not self.Cfg.AntiAFK then return end
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
end

function Zaka:StartRespawnWatcher()
    if self.RespawnThread then return end
    self.RespawnThread = true
    task.spawn(function()
        while self.RespawnThread do
            task.wait(2)
            if self.Cfg.AutoRespawn and not self:Alive() then
                task.wait(2)
                local hrp = self:HRP()
                if hrp then
                    pcall(function() hrp.CFrame = CFrame.new(0, 50, 0) end)
                end
                local pr = self:FindPrompt("Respawn")
                if pr then self:FirePrompt(pr) end
                self:LogLine("Thử hồi sinh")
            end
        end
    end)
end

function Zaka:StartCrashGuard()
    if self.CrashConn then return end
    local lowSince
    self.CrashConn = RunService.Heartbeat:Connect(function()
        if not self.Cfg.AutoLowEnd then
            lowSince = nil
            return
        end
        local fps = self.FPS or 0
        if fps > 0 and fps < 18 then
            lowSince = lowSince or os.clock()
            if os.clock() - lowSince > 8 then
                lowSince = nil
                if not self.Cfg.LowEnd then
                    self:SetQuality(1)
                    self:ApplyShadows(true)
                    self.Cfg.LowEnd = true
                    self:Notify("FPS thấp — đã tự hạ đồ họa", "warn")
                    self:CleanEffects()
                end
            end
        else
            lowSince = nil
        end
    end)
end

function Zaka:EnsureModules()
    if self.Cfg.FarmLevel and not self.FarmRunning then self:StartFarm() end
    if self.Cfg.QuestLoop and not self.QuestLoopRunning then self:StartQuestLoop() end
    if self.Cfg.WeaponFarm and not self.WeaponRunning then self:StartWeaponFarm() end
    if self.Cfg.AutoChest and not self.ChestRunning then self:StartChest() end
    if self.Cfg.AutoBoss and not self.BossRunning then self:StartBoss() end
    if self.Cfg.AutoCollect and not self.CollectRunning then self:StartCollect() end
    if self.Cfg.AutoFruit and not self.FruitRunning then self:StartFruitPick() end
    if self.Cfg.KillAura and not self.AuraRunning then self:StartAura() end
    if self.Cfg.AutoMastery and not self.MasteryRunning then self:StartMastery() end
    if self.Cfg.AutoMasteryType and not self.MasteryTypeRunning then self:StartMasteryType() end
    if self.Cfg.AutoStats and not self.StatsRunning then self:StartStats() end
    if self.Cfg.FruitSniper and not self.SniperRunning then self:StartFruitSniper() end
    if self.Cfg.RaidLoop and not self.RaidRunning then self:StartRaidLoop() end
    if self.Cfg.SeaFarm and not self.SeaRunning then self:StartSeaFarm() end
    if self.Cfg.AutoHaki and not self.HakiRunning then self:StartAutoHaki() end
    if self.Cfg.KenDodge and not self.KenRunning then self:StartKenDodge() end
    if self.Cfg.Fly and not self.FlyThread then self:StartFly() end
    if self.Cfg.AutoRace and not self.RaceRunning then self:RunRaceAll() end
    if self.Cfg.AutoShop and not self.ShopRunning then self:StartShop() end
    if self.Cfg.AutoBuyFruit and not self.BuyFruitRunning then self:StartBuyFruit() end
    if self.Cfg.Aimbot and not self.AimbotRunning then self:StartAimbot() end
    -- v4
    if self.Cfg.TargetLock and not self.LockRunning then self:StartTargetLock() end
    if self.Cfg.AirFarm and not self.AirRunning then self:StartAirFarm() end
    if self.Cfg.FruitFarm and not self.FruitFarmRunning then self:StartFruitFarm() end
    if self.Cfg.MeleeSpam and not self.MeleeRunning then self:StartMeleeSpam() end
    if self.Cfg.ComboMode and not self.ComboRunning then self:StartCombo() end
    if (self.Cfg.HuntPlayers or self.Cfg.BountyHunt) and not self.HuntRunning then self:StartHunt() end
    if self.Cfg.FollowPlayer and not self.FollowRunning then self:StartFollow() end
    if self.Cfg.BossTP and not self.BossTPRunning then self:StartBossTP() end
    if self.Cfg.VendorWatch and not self.VendorThread then self:StartVendorWatch() end
    if self.Cfg.MoonWatch and not self.MoonThread then self:StartMoonWatch() end
    if self.Cfg.SwordWatch and not self.SwordThread then self:StartSwordWatch() end
    if self.Cfg.SeaHunt and not self.SeaHuntRunning then self:StartSeaHunt() end
    if self.Cfg.RaidPro and not self.RaidProRunning then self:StartRaidPro() end
    if self.Cfg.AutoRareQuest and not self.RareQuestRunning then self:StartRareQuest() end
    if self.Cfg.BoneFarm and not self.BonesRunning then self:StartBones() end
    if self.Cfg.AutoWeaponUpgrade and not self.UpgradeRunning then self:StartUpgrade() end
    if self.Cfg.AutoCode and not self.CodeRunning then self:AutoCodeStep() end
end

---------------------------------------------------------------------------
-- 32. SCHEDULER
---------------------------------------------------------------------------
function Zaka:StartScheduler()
    if self.Scheduler then return end
    self.Scheduler = true
    self.FPS = 0

    local frames, acc = 0, 0
    RunService.Heartbeat:Connect(function(dt)
        frames = frames + 1
        acc = acc + dt
        if acc >= 0.5 then
            self.FPS = math.floor(frames / acc + 0.5)
            frames, acc = 0, 0
        end
    end)

    task.spawn(function()
        local lastTick = os.clock()
        local lastEnsure = 0
        while self.Scheduler do
            task.wait(0.5)
            local now = os.clock()
            local dt = now - lastTick
            lastTick = now

            local busy = next(self.Modules) ~= nil
            if busy then
                self.ActiveTime = self.ActiveTime + dt
            end

            if self.Gui then
                pcall(function()
                    self.Gui.FPS.Text = "FPS " .. tostring(self.FPS or 0)
                    self.Gui.Level.Text = "Lv " .. tostring(self:Level())
                    local ping = 0
                    local ok, p = pcall(function() return LP:GetNetworkPing() end)
                    if ok and p then ping = math.floor(p * 1000) end
                    self.Gui.Ping.Text = tostring(ping) .. " ms"
                    self.Gui.ProfileInfo.Text = string.format(
                        "Lv %d • %s • %s", self:Level(), tostring(self:Race()), tostring(self:MyFruit())
                    )
                    local names = {}
                    for _, n in pairs(self.Modules) do table.insert(names, n) end
                    table.sort(names)
                    local txt = (#names > 0) and table.concat(names, " • ") or "Chưa bật module nào"
                    if self.Gui.ModuleLbl then
                        self.Gui.ModuleLbl.Text = txt
                        self.Gui.ModuleLbl.TextColor3 = (#names > 0) and Theme.ok or Theme.dim
                    end
                    if self.Gui.BubbleDot then
                        local running = next(self.Modules) ~= nil
                        self.Gui.BubbleDot.BackgroundColor3 = running and Theme.ok or Theme.dim
                    end
                    if self.Gui.QuestLbl then
                        local ui = self:QuestUI()
                        local q = self.ActiveQuest
                        if q then
                            local prog = (ui.cur and ui.total) and (tostring(ui.cur) .. "/" .. tostring(ui.total))
                                or (tostring(self.KillsThisQuest or 0) .. " kill")
                            self.Gui.QuestLbl.Text = (self.QuestLoopRunning and "▶ " or "⏸ ")
                                .. tostring(q[2]) .. " • " .. prog
                            self.Gui.QuestLbl.TextColor3 = Theme.accent
                        else
                            self.Gui.QuestLbl.Text = self.QuestLoopRunning and "Đang tìm quest..." or "Chưa chạy quest loop"
                            self.Gui.QuestLbl.TextColor3 = Theme.dim
                        end
                    end
                    for _, g in ipairs(self.StatGetters or {}) do
                        pcall(function()
                            g.label.Text = tostring(g.get())
                        end)
                    end
                end)
            end

            if now - lastEnsure > 2 then
                lastEnsure = now
                pcall(function() self:EnsureModules() end)
            end

            if busy and now - (self.LastSaveAt or 0) > 25 then
                self.LastSaveAt = now
                pcall(function() self:SaveConfig() end)
            end

            -- chống kẹt
            if busy and (self.Cfg.HopWhenStuck or 0) > 0 and self.IdleSince
                and now - self.IdleSince > self.Cfg.HopWhenStuck then
                self.IdleSince = nil
                self:Notify("Kẹt " .. tostring(self.Cfg.HopWhenStuck) .. "s — đổi server", "warn")
                self:Hop("kẹt")
                task.wait(6)
            end

            -- nghỉ định kỳ
            if busy and (self.Cfg.BreakEvery or 0) > 0
                and self.ActiveTime > self.Cfg.BreakEvery * 60 then
                local saved = {}
                for k, v in pairs(self.Cfg) do
                    if type(v) == "boolean" and v and DEFAULTS[k] == false then
                        saved[k] = true
                    end
                end
                for k in pairs(saved) do self.Cfg[k] = false end
                self.Modules = {}
                self.ActiveTime = 0
                self:Notify("Nghỉ an toàn " .. tostring(self.Cfg.BreakFor) .. "s", "warn")
                task.wait(self.Cfg.BreakFor or 45)
                for k in pairs(saved) do self.Cfg[k] = true end
                self:Notify("Chạy tiếp", "ok")
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 33. INIT / UNLOAD
---------------------------------------------------------------------------
function Zaka:Init()
    self:BuildGui()
    self:BuildPanels()
    self:BuildPanels2()
    self:BuildPanels3()
    self:BuildPanels4()
    pcall(function() self:ApplyNavLayout() end)
    self:StartESP()
    self:StartScheduler()
    self:StartAntiAFK()
    self:StartRespawnWatcher()
    self:StartCrashGuard()
    self:StartCrashGuardPro()
    self:StartJumpLoop()
    self:NoclipLoop()

    if self.Cfg.LowEnd then
        self:ApplyGfxPreset("Siêu nhẹ")
    end

    local conn = UIS.InputBegan:Connect(function(input, busy)
        if busy then return end
        if input.KeyCode == Enum.KeyCode.RightShift then
            if self.Gui and self.Gui.Window then
                self.Gui.SetOpen(not self.Gui.Window.Visible)
            end
        end
    end)
    table.insert(self.Connections, conn)

    self:Notify("ZakaHub v" .. self.Version .. " đã load • " .. tostring(self:Race()), "ok")
    self:LogLine("Người chơi: " .. LP.Name .. " • PlaceId " .. tostring(game.PlaceId))

    if self.Cfg.AutoResume then
        pcall(function() self:EnsureModules() end)
    end

    if self.Cfg.AutoRejoin and self.Cfg.ScriptUrl ~= "" and queue_on_teleport then
        pcall(function()
            queue_on_teleport('loadstring(game:HttpGet("' .. self.Cfg.ScriptUrl .. '"))()')
        end)
    end
end

function Zaka:Unload()
    self.Scheduler = false
    self.ESPThread = false
    pcall(function() self:StopAll() end)
    pcall(function() self:ClearESP() end)
    pcall(function() self:StopSpeed() end)

    for _, c in ipairs(self.Connections) do
        pcall(function() c:Disconnect() end)
    end
    self.Connections = {}

    local keys = { "QualityConn", "NoclipConn", "AFKConn", "InfJumpConn", "SpeedConn",
        "JumpConn", "CrashConn" }
    for _, k in ipairs(keys) do
        local c = self[k]
        if c then pcall(function() c:Disconnect() end) end
        self[k] = nil
    end

    if self.Gui and self.Gui.Root then
        pcall(function() self.Gui.Root:Destroy() end)
    end
    self.Gui = {}
    _G.ZakaHub_Loaded = false
end

---------------------------------------------------------------------------
-- 33.5 MODULE v4 — farm trên không, farm trái, khóa tâm, săn người, raid pro
---------------------------------------------------------------------------

-- ===== tiện ích chung =====

function Zaka:AimAt(pos)
    local cam = workspace.CurrentCamera
    if not (cam and pos) then return end
    pcall(function()
        cam.CFrame = CFrame.lookAt(cam.CFrame.Position, pos)
    end)
end

function Zaka:IsFriend(pl)
    self.FriendCache = self.FriendCache or { t = 0, map = {} }
    local now = os.clock()
    -- tải danh sách bạn bè ở luồng riêng: GetFriendsAsync là hàm yield,
    -- gọi thẳng trong vòng lặp chiến đấu sẽ làm đứng cả module.
    if now - self.FriendCache.t > 300 and not self.FriendFetching then
        self.FriendFetching = true
        task.spawn(function()
            local map = {}
            pcall(function()
                local page = Players:GetFriendsAsync(LP.UserId)
                for _, item in ipairs(page:GetCurrentPage()) do
                    map[item.Id] = true
                end
            end)
            self.FriendCache = { t = os.clock(), map = map }
            self.FriendFetching = false
        end)
    end
    return self.FriendCache.map[pl.UserId] == true
end

function Zaka:NearestMob(radius)
    local list = self:TargetsFor(nil, radius or self.Cfg.FarmRadius or 1200)
    return list[1]
end

function Zaka:NearestPlayer(maxDist, minBounty)
    local hrp = self:HRP()
    if not hrp then return nil end
    local best, bestD
    for _, snap in ipairs(self:PlayerCacheRefresh()) do
        local okFriend, friendly = pcall(function() return self:IsFriend(snap.pl) end)
        local skip = self.Cfg.HuntSkipFriends and okFriend and friendly
        if not skip then
            local d = (snap.pos - hrp.Position).Magnitude
            local okB = (not minBounty) or ((snap.bounty or 0) >= minBounty)
            if okB and (not maxDist or d <= maxDist) and (not bestD or d < bestD) then
                best, bestD = snap, d
            end
        end
    end
    return best, bestD
end

-- Ghim tâm: khóa một mục tiêu theo tên (người chơi hoặc quái) và bám nó
function Zaka:ResolveLock()
    local name = self.Cfg.LockName
    if not name or name == "" then return nil end
    local lower = string.lower(name)
    for _, snap in ipairs(self:PlayerCacheRefresh()) do
        if string.find(string.lower(snap.raw), lower, 1, true) then
            return { kind = "player", name = snap.raw, pos = snap.pos, snap = snap }
        end
    end
    for _, m in ipairs(self:LiveMobs()) do
        if string.find(string.lower(m.name), lower, 1, true) then
            return { kind = "mob", name = m.name, pos = m.part.Position, model = m.model, part = m.part, hum = m.hum }
        end
    end
    return nil
end

function Zaka:TargetLockStep()
    local t = self:ResolveLock()
    if not t then
        if not self.LockWarned or os.clock() - self.LockWarned > 10 then
            self.LockWarned = os.clock()
            self:Notify("Không thấy mục tiêu khóa: " .. tostring(self.Cfg.LockName), "warn")
        end
        return
    end
    local hrp = self:HRP()
    if not hrp then return end
    self:AimAt(t.pos)
    if self.Cfg.LockTP then
        local d = (t.pos - hrp.Position).Magnitude
        if d > 9 then
            self:TP(t.pos, d > 500)
            task.wait(0.04)
        end
    end
end

function Zaka:StartTargetLock()
    if self.LockRunning then return end
    self.LockRunning = true
    self:Mark("lock", "Ghim tâm " .. tostring(self.Cfg.LockName), true)
    task.spawn(function()
        while self.Cfg.TargetLock do
            local ok, err = pcall(function() self:TargetLockStep() end)
            if not ok then self:LogLine("Ghim tâm lỗi: " .. tostring(err)) end
            task.wait(self.Cfg.Stealth and 0.25 or 0.1)
        end
        self.LockRunning = false
        self:Mark("lock", nil, false)
    end)
end

-- ===== lõi đánh có kiểm tra dame thật =====

-- Đánh tới chết, có kiểm tra máu có giảm thật không (tránh "dame ảo")
function Zaka:KillTargetPro(target, maxTime, fromAir)
    if not (target and target.model and target.model.Parent) then return "gone", 0 end
    local t0 = os.clock()
    local limit = maxTime or 5
    local swings, noDamage = 0, 0
    local hum = target.model:FindFirstChildOfClass("Humanoid")
    local lastHP = hum and hum.Health or 0
    local lastDamageAt = os.clock()

    while os.clock() - t0 < limit do
        if not (target.model and target.model.Parent) then return "gone", swings end
        hum = target.model:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return "dead", swings end

        local part = target.model:FindFirstChild("HumanoidRootPart")
        local hrp = self:HRP()
        if not (part and hrp) then return "gone", swings end

        if fromAir then
            local up = part.Position + Vector3.new(0, self.Cfg.AirHeight or 95, 0)
            if (up - hrp.Position).Magnitude > 12 then
                self:TP(up, true)
                task.wait(0.04)
            end
        elseif (part.Position - hrp.Position).Magnitude > (self.Cfg.KeepRange or 9) then
            self:TP(part.Position, true)
            task.wait(0.05)
        end

        self:AimAt(part.Position)
        self:FaceAt(part.Position)
        if self.Cfg.UseM1 then self:Attack() end
        self:UseSkillLoop()
        swings = swings + 1

        if self.Cfg.RealDamageCheck then
            if hum.Health < lastHP - 0.4 then
                lastHP = hum.Health
                lastDamageAt = os.clock()
                noDamage = 0
            else
                noDamage = noDamage + 1
                -- tính theo THỜI GIAN, không theo số cú: farm chậm (delay lớn,
                -- skill hồi lâu) cũng không bị báo "dame ảo" oan
                if noDamage == 6 then
                    local alt = self:BestTool("Melee", "")
                    if alt then self:Equip(alt) end
                    self:UseSkillLoop()
                elseif os.clock() - lastDamageAt > 3.5 then
                    return "no-damage", swings
                end
            end
        end
        task.wait(self.Cfg.Stealth and 0.26 or 0.1)
    end
    return "timeout", swings
end

-- ===== melee đánh thường liên tục =====

function Zaka:MeleeSpamStep()
    if not self:Alive() then task.wait(0.8) return end
    local lock = self:ResolveLock()
    local target = nil
    if lock and lock.kind == "mob" then
        target = { model = lock.model, part = lock.part, hum = lock.hum, name = lock.name }
    else
        target = self:NearestMob(self.Cfg.FarmRadius or 1200)
    end
    if not target then task.wait(0.3) return end
    local hum = self:Hum()
    if hum then
        local cur = self:Char() and self:Char():FindFirstChildOfClass("Tool")
        if not cur or self:ClassifyTool(cur) ~= "Melee" then
            local melee = self:BestTool("Melee", "")
            if melee then self:Equip(melee) end
        end
    end
    local hrp = self:HRP()
    if not hrp then task.wait(0.3) return end
    local d = (target.part.Position - hrp.Position).Magnitude
    if d > (self.Cfg.KeepRange or 9) then self:TP(target.part.Position, true) end
    self:AimAt(target.part.Position)
    self:FaceAt(target.part.Position)
    self:Attack()
    task.wait(self.Cfg.M1Delay or 0.15)
end

function Zaka:StartMeleeSpam()
    if self.MeleeRunning then return end
    self.MeleeRunning = true
    self:Mark("melee", "Melee liên tục", true)
    task.spawn(function()
        while self.Cfg.MeleeSpam do
            local ok, err = pcall(function() self:MeleeSpamStep() end)
            if not ok then self:LogLine("Melee lỗi: " .. tostring(err)) end
            task.wait(0.05)
        end
        self.MeleeRunning = false
        self:Mark("melee", nil, false)
    end)
end

-- ===== farm trên không: gom quái → bay lên → đánh từ trên xuống =====

function Zaka:AirFarmStep()
    if not self:Alive() then task.wait(1) return end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then task.wait(2) return end

    local hrp = self:HRP()
    if not hrp then task.wait(0.5) return end

    local radius = self.Cfg.FarmRadius or 1200
    local mobs = self:TargetsFor(nil, radius)
    if #mobs == 0 then
        task.wait(0.5)
        return
    end

    -- điểm neo: chỗ đứng lúc bắt đầu, quái sẽ dồn về đây
    if not self.AirAnchor or (hrp.Position - self.AirAnchor).Magnitude > 1200 then
        self.AirAnchor = hrp.Position
    end
    local anchor = self.AirAnchor
    local height = self.Cfg.AirHeight or 95

    -- 1) gom: TP sát từng con, đánh 1 cái cho nó aggro rồi bay đi
    if self.Cfg.AirGatherHit then
        local n = math.min(self.Cfg.GatherCount or 4, #mobs)
        for i = 1, n do
            local m = mobs[i]
            if m and m.model and m.model.Parent then
                self:TP(m.part.Position, true)
                task.wait(0.03)
                self:AimAt(m.part.Position)
                self:FaceAt(m.part.Position)
                self:EnsureWeapon()
                self:Attack()
                task.wait(0.03)
            end
        end
    end

    -- 2) bay lên trời ngay trên điểm neo
    local up = anchor + Vector3.new(0, height, 0)
    self:TP(up, true)
    task.wait(0.05)

    -- 3) đánh từ trên xuống, giữ độ cao bằng cách TP lại khi tụt
    local t0 = os.clock()
    local target = nil
    while os.clock() - t0 < 6 do
        if not self.Cfg.AirFarm then break end
        target = self:ResolveLock() or (self:NearestMob(radius * 1.5))
        local myHrp = self:HRP()
        if not myHrp then break end
        if target and not target.pos and target.part then
            target.pos = target.part.Position
        end

        if target and target.pos then
            -- giữ độ cao
            if self.Cfg.AirKeepHeight and myHrp.Position.Y < up.Y - 12 then
                self:TP(up, true)
            end
            self:AimAt(target.pos)
            self:FaceAt(target.pos)
            local tool = self:EnsureWeapon()
            if tool then
                if self.Cfg.UseM1 then self:Attack() end
                self:UseSkillLoop()
            end
        else
            break
        end
        task.wait(self.Cfg.M1Delay or 0.12)
    end

    -- hạ xuống lại điểm neo để quái chạy theo
    if self.Cfg.AirGatherHit then
        self:TP(anchor, true)
        task.wait(0.05)
    end
end

function Zaka:StartAirFarm()
    if self.AirRunning then return end
    self.AirRunning = true
    self:Mark("airfarm", "Farm trên không", true)
    task.spawn(function()
        while self.Cfg.AirFarm do
            local ok, err = pcall(function() self:AirFarmStep() end)
            if not ok then self:LogLine("Farm trên không lỗi: " .. tostring(err)) end
            task.wait(0.25)
        end
        self.AirRunning = false
        self.AirAnchor = nil
        self:Mark("airfarm", nil, false)
    end)
end

-- ===== farm bằng trái: spam skill 1 → cuối, tự ngắm, hồi chiêu là dùng =====

function Zaka:FruitFarmStep()
    if not self:Alive() then task.wait(1) return end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then task.wait(2) return end

    local tool = self:EquipWeapon("Fruit", self.Cfg.EquipName)
    if not tool then
        if not self.NoFruitWarned or os.clock() - self.NoFruitWarned > 20 then
            self.NoFruitWarned = os.clock()
            self:Notify("Không có trái ác quỷ trong túi để farm", "warn")
        end
        task.wait(1.5)
        return
    end

    local target = self:ResolveLock()
    if not (target and target.kind == "mob") then
        local m = self:NearestMob(self.Cfg.FarmRadius or 1200)
        if m then
            target = { kind = "mob", name = m.name, pos = m.part.Position, model = m.model, part = m.part, hum = m.hum }
        end
    end
    if not target then task.wait(0.5) return end

    -- TP vào tầm đánh nếu xa
    local hrp = self:HRP()
    if hrp and (target.pos - hrp.Position).Magnitude > (self.Cfg.KeepRange or 9) then
        self:TP(target.pos, true)
        task.wait(0.04)
    end

    -- tự ngắm vào quái
    if self.Cfg.FruitAimMode then
        self:AimAt(target.pos)
        self:FaceAt(target.pos)
    end

    -- spam từ chiêu 1 đến cuối, mỗi phím có hồi riêng
    self.SkillCd = self.SkillCd or {}
    local now = os.clock()
    local cd = self.Cfg.SkillCooldown or 1.1
    local keys = self:SkillKeys()
    local maxIdx = math.min(self.Cfg.FruitSkillCount or 4, #keys)
    local used = false
    for i = 1, maxIdx do
        local k = keys[i]
        if now - (self.SkillCd[k] or 0) >= cd then
            self.SkillCd[k] = now
            self:PressKey(k)
            task.wait(self.Cfg.SkillDelay or 0.18)
            used = true
        end
    end
    if self.Cfg.UseM1 then self:Attack() end
    if not used then task.wait(0.06) end
end

function Zaka:StartFruitFarm()
    if self.FruitFarmRunning then return end
    self.FruitFarmRunning = true
    self:Mark("fruitfarm", "Farm bằng trái", true)
    task.spawn(function()
        while self.Cfg.FruitFarm do
            local ok, err = pcall(function() self:FruitFarmStep() end)
            if not ok then self:LogLine("Farm trái lỗi: " .. tostring(err)) end
            task.wait(0.03)
        end
        self.FruitFarmRunning = false
        self:Mark("fruitfarm", nil, false)
    end)
end

-- ===== combo melee + trái + kiếm =====

function Zaka:ComboStep()
    if not self:Alive() then task.wait(1) return end
    local target = self:ResolveLock()
    if not (target and target.kind == "mob") then
        local m = self:NearestMob(self.Cfg.FarmRadius or 1200)
        if m then
            target = { kind = "mob", name = m.name, pos = m.part.Position, model = m.model, part = m.part, hum = m.hum }
        end
    end
    if not target then task.wait(0.4) return end

    local hrp = self:HRP()
    if hrp and (target.pos - hrp.Position).Magnitude > (self.Cfg.KeepRange or 9) then
        self:TP(target.pos, true)
    end
    self:AimAt(target.pos)
    self:FaceAt(target.pos)

    local order = {}
    for w in string.gmatch(self.Cfg.ComboOrder or "Melee,Fruit,Sword", "([^,]+)") do
        local t = string.lower(string.gsub(w, "^%s*(.-)%s*$", "%1"))
        if t == "melee" then table.insert(order, "Melee")
        elseif t == "fruit" or t == "trái" then table.insert(order, "Fruit")
        elseif t == "sword" or t == "kiếm" then table.insert(order, "Sword")
        elseif t == "gun" or t == "súng" then table.insert(order, "Gun") end
    end
    if #order == 0 then order = { "Melee", "Fruit", "Sword" } end

    for _, wt in ipairs(order) do
        local tool = self:EquipWeapon(wt, "")
        if tool then
            task.wait(0.05)
            self:Attack()
            self:UseSkillLoop()
            task.wait(0.05)
        end
    end
end

function Zaka:StartCombo()
    if self.ComboRunning then return end
    self.ComboRunning = true
    self:Mark("combo", "Combo melee + trái + kiếm", true)
    task.spawn(function()
        while self.Cfg.ComboMode do
            local ok, err = pcall(function() self:ComboStep() end)
            if not ok then self:LogLine("Combo lỗi: " .. tostring(err)) end
            task.wait(0.05)
        end
        self.ComboRunning = false
        self:Mark("combo", nil, false)
    end)
end

-- ===== săn người chơi / bounty =====

function Zaka:PlayerFightStep(snap)
    if not (snap and snap.pos) then return end
    local hrp = self:HRP()
    if not hrp then return end
    if (snap.pos - hrp.Position).Magnitude > 9 then
        self:TP(snap.pos, true)
        task.wait(0.04)
    end
    self:AimAt(snap.pos)
    self:FaceAt(snap.pos)
    self:EnsureWeapon()
    self:Attack()
    self:UseSkillLoop()
end

function Zaka:HuntStep()
    if not self:Alive() then task.wait(1) return end
    local minBounty = nil
    if self.Cfg.BountyHunt then minBounty = self.Cfg.BountyMin or 0 end
    local snap, d = self:NearestPlayer(self.Cfg.PvPRadius or 600, minBounty)
    if not snap then
        if not self.HuntWarned or os.clock() - self.HuntWarned > 20 then
            self.HuntWarned = os.clock()
            self:Notify("Không tìm thấy người chơi trong " .. tostring(self.Cfg.PvPRadius) .. "m", "warn")
        end
        task.wait(0.6)
        return
    end
    self.PlayerFightStep(snap)
    task.wait(0.08)
end

function Zaka:StartHunt()
    if self.HuntRunning then return end
    self.HuntRunning = true
    self:Mark("hunt", "Săn người chơi", true)
    task.spawn(function()
        while self.Cfg.HuntPlayers or self.Cfg.BountyHunt do
            local ok, err = pcall(function() self:HuntStep() end)
            if not ok then self:LogLine("Săn người chơi lỗi: " .. tostring(err)) end
            task.wait(0.05)
        end
        self.HuntRunning = false
        self:Mark("hunt", nil, false)
    end)
end

function Zaka:FollowStep()
    local want = self.Cfg.FollowName or ""
    local target = nil
    for _, snap in ipairs(self:PlayerCacheRefresh()) do
        if want == "" or string.find(string.lower(snap.raw), string.lower(want), 1, true) then
            target = snap
            break
        end
    end
    if not target then
        if not self.FollowWarned or os.clock() - self.FollowWarned > 20 then
            self.FollowWarned = os.clock()
            self:Notify("Không thấy người chơi để đi theo: " .. tostring(want), "warn")
        end
        task.wait(0.6)
        return
    end
    local hrp = self:HRP()
    if not hrp then return end
    local d = (target.pos - hrp.Position).Magnitude
    if d > (self.Cfg.FollowGap or 8) then
        self:TP(target.pos, d > 400)
    end
    task.wait(0.15)
end

function Zaka:StartFollow()
    if self.FollowRunning then return end
    self.FollowRunning = true
    self:Mark("follow", "Đi theo người chơi", true)
    task.spawn(function()
        while self.Cfg.FollowPlayer do
            local ok, err = pcall(function() self:FollowStep() end)
            if not ok then self:LogLine("Đi theo lỗi: " .. tostring(err)) end
            task.wait(0.1)
        end
        self.FollowRunning = false
        self:Mark("follow", nil, false)
    end)
end

-- ===== TP boss / săn boss =====

function Zaka:BossTPStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not (hrp and #w.bosses > 0) then task.wait(1) return end
    local best, bestD
    for _, b in ipairs(w.bosses) do
        local d = (b.pos - hrp.Position).Magnitude
        if not bestD or d < bestD then best, bestD = b, d end
    end
    if best then
        self:TP(best.pos, bestD > 800)
        task.wait(0.06)
        self:AimAt(best.pos)
        self:FaceAt(best.pos)
        self:EnsureWeapon()
        self:Attack()
        self:UseSkillLoop()
    end
    task.wait(0.1)
end

function Zaka:StartBossTP()
    if self.BossTPRunning then return end
    self.BossTPRunning = true
    self:Mark("bosstp", "TP săn boss", true)
    task.spawn(function()
        while self.Cfg.BossTP do
            local ok, err = pcall(function() self:BossTPStep() end)
            if not ok then self:LogLine("TP boss lỗi: " .. tostring(err)) end
            task.wait(0.15)
        end
        self.BossTPRunning = false
        self:Mark("bosstp", nil, false)
    end)
end

-- ===== săn sea beast / tàu =====

function Zaka:SeaHuntStep()
    local names = { "Sea Beast", "Terror Shark", "Island Boy", "Fishman", "Sea King", "Kraken", "Ship" }
    local found = self:FindMobs(names, self.Cfg.SeaRadius or 5000)
    if #found == 0 then
        task.wait(1.2)
        return
    end
    local t = found[1]
    self:TP(t.part.Position, true)
    task.wait(0.05)
    self:AimAt(t.part.Position)
    self:FaceAt(t.part.Position)
    self:EnsureWeapon()
    self:Attack()
    self:UseSkillLoop()
    task.wait(0.1)
end

function Zaka:StartSeaHunt()
    if self.SeaHuntRunning then return end
    self.SeaHuntRunning = true
    self:Mark("seahunt", "Săn sea beast", true)
    task.spawn(function()
        while self.Cfg.SeaHunt do
            local ok, err = pcall(function() self:SeaHuntStep() end)
            if not ok then self:LogLine("Săn sea lỗi: " .. tostring(err)) end
            task.wait(0.2)
        end
        self.SeaHuntRunning = false
        self:Mark("seahunt", nil, false)
    end)
end

-- ===== raid pro: đảo này xong → bay sang đảo kế → cuối raid nâng trái =====

function Zaka:RaidIslandNext()
    for _, kw in ipairs({ "Next", "Island", "Continue", "Proceed", "Raid", "Portal" }) do
        local pr = self:FindPrompt(kw)
        if pr then
            local parent = pr.Parent
            local part = parent
            if parent and parent.IsA and parent:IsA("Model") then
                part = parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart")
            end
            if part and part.Position then self:TP(part.Position, true) end
            task.wait(0.2)
            self:FirePrompt(pr)
            self:Notify("Raid: chuyển sang đảo tiếp theo", "info")
            return true
        end
    end
    return false
end

function Zaka:RaidFruitBoost()
    -- cuối raid: đổi điểm F nâng trái lên cấp 2 rồi dừng
    self:AutoAwaken()
    task.wait(0.6)
    local ok = self:Invoke("awaken_fruit", "AwakenFruit")
    if ok then
        self:Notify("Raid xong: đã nâng cấp trái", "ok")
    else
        self:Notify("Raid xong: bấm F để nâng trái (script không tự mua được)", "warn")
    end
end

function Zaka:RaidProStep()
    if not self:Alive() then task.wait(1) return end

    -- chưa ở trong raid → bấm máy raid
    local pr = self:FindRaidPrompt()
    if pr then
        local parent = pr.Parent
        local part = parent
        if parent and parent.IsA and parent:IsA("Model") then
            part = parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart")
        end
        if part and part.Position then self:TP(part.Position, true) end
        task.wait(0.25)
        self:FirePrompt(pr)
        task.wait(3)
        return
    end

    local mobs = self:TargetsFor(nil, 900)
    if #mobs > 0 then
        local t = mobs[1]
        self:TP(t.part.Position, true)
        task.wait(0.04)
        self:AimAt(t.part.Position)
        self:FaceAt(t.part.Position)
        self:EnsureWeapon()
        self:Attack()
        self:UseSkillLoop()
        task.wait(0.08)
        return
    end

    -- hết quái trên đảo hiện tại: chỉ quét prompt mỗi 3s (quét cả map rất nặng)
    if self.Cfg.RaidIslandHop and os.clock() - (self.LastIslandScan or 0) > 3 then
        self.LastIslandScan = os.clock()
        if self:RaidIslandNext() then
            task.wait(1)
            return
        end
    end

    if self.Cfg.RaidFruitBoost and not self.RaidBoosted then
        self.RaidBoosted = true
        self:RaidFruitBoost()
    end
    task.wait(1.5)
end

function Zaka:StartRaidPro()
    if self.RaidProRunning then return end
    self.RaidProRunning = true
    self.RaidBoosted = false
    self:Mark("raidpro", "Raid pro", true)
    task.spawn(function()
        while self.Cfg.RaidPro do
            local ok, err = pcall(function() self:RaidProStep() end)
            if not ok then self:LogLine("Raid pro lỗi: " .. tostring(err)) end
            task.wait(0.1)
        end
        self.RaidProRunning = false
        self:Mark("raidpro", nil, false)
    end)
end

-- ===== quest hiếm / quest ẩn =====

function Zaka:RareQuestStep()
    -- quét prompt tốn kém: chỉ quét lại mỗi 5 giây
    if self.RareQuestFound and self.RareQuestFound.Parent and os.clock() - (self.RareQuestAt or 0) < 5 then
        return
    end
    self.RareQuestAt = os.clock()
    local list = {}
    for w in string.gmatch(self.Cfg.RareQuestList or "", "([^,]+)") do
        table.insert(list, string.lower(string.gsub(w, "^%s*(.-)%s*$", "%1")))
    end
    if #list == 0 then list = { "rare", "hidden", "cursed" } end

    for _, kw in ipairs(list) do
        local pr = self:FindPrompt(kw)
        if pr then
            self.RareQuestFound = pr
            local parent = pr.Parent
            local part = parent
            if parent and parent.IsA and parent:IsA("Model") then
                part = parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart")
            end
            if part and part.Position then
                self:TP(part.Position, true)
                task.wait(0.3)
            end
            self:FirePrompt(pr)
            self:Notify("Đã nhận quest hiếm: " .. kw, "ok")
            task.wait(2)
            return
        end
    end
    task.wait(3)
end

function Zaka:StartRareQuest()
    if self.RareQuestRunning then return end
    self.RareQuestRunning = true
    self:Mark("rarequest", "Quest hiếm", true)
    task.spawn(function()
        while self.Cfg.AutoRareQuest do
            local ok, err = pcall(function() self:RareQuestStep() end)
            if not ok then self:LogLine("Quest hiếm lỗi: " .. tostring(err)) end
            task.wait(2)
        end
        self.RareQuestRunning = false
        self:Mark("rarequest", nil, false)
    end)
end

-- ===== farm xương =====

Zaka.BoneMobs = {
    "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy",
    "Cursed Skeleton", "Skeleton", "Zombie", "Ghost", "Haunted",
}

function Zaka:BonesStep()
    if not self:Alive() then task.wait(1) return end
    if self:HPPercent() < (self.Cfg.HPStop or 0) then task.wait(2) return end

    -- nhặt xương rơi trước
    local w = self:WorldData()
    local hrp = self:HRP()
    if hrp then
        for _, d in ipairs(w.drops) do
            if string.find(string.lower(tostring(d.name)), "bone", 1, true) then
                if (d.pos - hrp.Position).Magnitude < 400 then
                    self:TP(d.pos, true)
                    task.wait(0.05)
                end
            end
        end
    end

    local found = self:FindMobs(self.BoneMobs, self.Cfg.FarmRadius or 1200)
    if #found == 0 then
        task.wait(0.8)
        return
    end
    local t = found[1]
    self:TP(t.part.Position, true)
    task.wait(0.04)
    self:AimAt(t.part.Position)
    self:FaceAt(t.part.Position)
    self:EnsureWeapon()
    self:Attack()
    self:UseSkillLoop()
    task.wait(0.1)
end

function Zaka:StartBones()
    if self.BonesRunning then return end
    self.BonesRunning = true
    self:Mark("bones", "Farm xương", true)
    task.spawn(function()
        while self.Cfg.BoneFarm do
            local ok, err = pcall(function() self:BonesStep() end)
            if not ok then self:LogLine("Farm xương lỗi: " .. tostring(err)) end
            task.wait(0.1)
        end
        self.BonesRunning = false
        self:Mark("bones", nil, false)
    end)
end

-- ===== nâng cấp vũ khí / sự kiện đặc biệt =====

function Zaka:UpgradeStep()
    local kws = {}
    for w in string.gmatch(self.Cfg.UpgradeKeywords or "", "([^,]+)") do
        table.insert(kws, (string.gsub(w, "^%s*(.-)%s*$", "%1")))
    end
    if #kws == 0 then kws = { "Blacksmith", "Upgrade" } end
    for _, kw in ipairs(kws) do
        local pr = self:FindPrompt(kw)
        if pr then
            local parent = pr.Parent
            local part = parent
            if parent and parent.IsA and parent:IsA("Model") then
                part = parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart")
            end
            if part and part.Position then
                self:TP(part.Position, true)
                task.wait(0.35)
            end
            self:FirePrompt(pr)
            self:Notify("Đã bấm nâng cấp: " .. kw, "info")
            task.wait(3)
            return true
        end
    end
    task.wait(4)
    return false
end

function Zaka:StartUpgrade()
    if self.UpgradeRunning then return end
    self.UpgradeRunning = true
    self:Mark("upgrade", "Nâng cấp vũ khí", true)
    task.spawn(function()
        while self.Cfg.AutoWeaponUpgrade do
            local ok, err = pcall(function() self:UpgradeStep() end)
            if not ok then self:LogLine("Nâng cấp lỗi: " .. tostring(err)) end
            task.wait(2)
        end
        self.UpgradeRunning = false
        self:Mark("upgrade", nil, false)
    end)
end

-- ===== auto code có kiểm tra hạn =====

function Zaka:LoadUsedCodes()
    if self.UsedCodes then return self.UsedCodes end
    local used = {}
    if type(readfile) == "function" then
        local ok, raw = pcall(function() return readfile("ZakaHub_codes.txt") end)
        if ok and raw then
            for c in string.gmatch(raw, "[^\r\n]+") do used[c] = true end
        end
    end
    self.UsedCodes = used
    return used
end

function Zaka:MarkCodeUsed(code)
    local used = self:LoadUsedCodes()
    used[code] = true
    if type(writefile) == "function" then
        local list = {}
        for c in pairs(used) do table.insert(list, c) end
        pcall(function() writefile("ZakaHub_codes.txt", table.concat(list, "\n")) end)
    end
end

function Zaka:RedeemCodeSmart(code)
    local res = self:Invoke("redeem_" .. code, "Redeem", code)
    local text = tostring(res)
    self:LogLine("Code " .. code .. " → " .. text)
    local lower = string.lower(text)
    if string.find(lower, "invalid", 1, true) or string.find(lower, "expired", 1, true)
        or string.find(lower, "already", 1, true) or string.find(lower, "used", 1, true) then
        self:MarkCodeUsed(code)
        return false
    end
    self:MarkCodeUsed(code)
    return true
end

function Zaka:AutoCodeStep()
    if self.CodeRunning then return end
    self.CodeRunning = true
    self:Mark("code", "Nhập code", true)
    task.spawn(function()
        local used = self:LoadUsedCodes()
        local okCount, skipCount = 0, 0
        for _, item in ipairs(self.CodeList or {}) do
            if not self.Cfg.AutoCode then break end
            local code = item.code
            if not used[code] then
                if self:CodeExpired(item.exp) then
                    skipCount = skipCount + 1
                    self:LogLine("Bỏ code hết hạn: " .. code .. " (" .. tostring(item.exp) .. ")")
                else
                    if self:RedeemCodeSmart(code) then okCount = okCount + 1 end
                    task.wait(1.2)
                end
            end
        end
        for code in string.gmatch(self.Cfg.Codes or "", "([^,%s]+)") do
            if not self.Cfg.AutoCode then break end
            if not used[code] then
                local name, exp = string.match(code, "(.+)|(%d%d%d%d%-%d%d%-%d%d)")
                local real = name or code
                if exp and self:CodeExpired(exp) then
                    skipCount = skipCount + 1
                else
                    if self:RedeemCodeSmart(real) then okCount = okCount + 1 end
                    task.wait(1.2)
                end
            end
        end
        self:Notify(string.format("Code: nhận %d • bỏ qua %d (hết hạn/đã dùng)", okCount, skipCount), "info")
        self.Cfg.AutoCode = false
        self:RepaintKey("AutoCode")
        self.CodeRunning = false
        self:Mark("code", nil, false)
    end)
end

-- ===== bản đồ: TP đảo (bay trên trời tới) =====

function Zaka:TPIsland(idx)
    local isl = self.Islands[idx]
    if not isl then return end
    for _, kw in ipairs(isl.kw) do
        local list = self:FindWorkspace(kw)
        if #list > 0 then
            local target = list[1].pos + Vector3.new(0, self.Cfg.AirHeight or 95, 0)
            self:TP(target, true)
            self:Notify("TP đảo " .. isl.name .. " (bay trên trời)", "ok")
            return
        end
    end
    self:Notify("Không thấy đảo " .. isl.name .. " trong map này", "warn")
end

function Zaka:TPIslandByName(name)
    name = tostring(name or "")
    if name == "" then return end
    local lower = string.lower(name)
    for i, isl in ipairs(self.Islands) do
        if string.find(string.lower(isl.name), lower, 1, true) then
            self:TPIsland(i)
            return
        end
    end
    local list = self:FindWorkspace(name)
    if #list > 0 then
        self:TP(list[1].pos + Vector3.new(0, self.Cfg.AirHeight or 95, 0), true)
        self:Notify("TP tới " .. list[1].name, "ok")
    else
        self:Notify("Không thấy đảo: " .. name, "warn")
    end
end

function Zaka:TPSea()
    local hrp = self:HRP()
    if not hrp then return end
    local p = hrp.Position
    self:TP(Vector3.new(p.X, p.Y + (self.Cfg.AirHeight or 60), p.Z), true)
    self:Notify("Bay lên mặt biển (bật Fly để lượn)", "info")
end

-- ===== thông tin server =====

function Zaka:ServerInfo()
    local list = self:PlayerCacheRefresh()
    local lines = {}
    table.insert(lines, "Server: " .. tostring(#Players:GetPlayers()) .. " người chơi")
    for _, snap in ipairs(list) do
        table.insert(lines, string.format("%s • Lv %d • ☠%s",
            tostring(snap.name), snap.level or 0, tostring(snap.bountyText)))
    end
    for _, line in ipairs(lines) do self:LogLine(line) end
    self:Notify("Server có " .. tostring(#Players:GetPlayers()) .. " người chơi (xem Nhật ký)", "ok")
    return lines
end

-- ===== chống lag / chống văng nâng cao =====

function Zaka:StartCrashGuardPro()
    if self.CrashProThread then return end
    self.CrashProThread = true
    task.spawn(function()
        local lowSince, lastClear = nil, os.clock()
        while self.CrashProThread do
            task.wait(2)
            if self.Cfg.CrashGuardPro then
                local ok = pcall(function()
                    if (self.FPS or 0) > 0 and self.FPS < 14 then
                        lowSince = lowSince or os.clock()
                        if os.clock() - lowSince > 6 then
                            lowSince = nil
                            self:SetQuality(1)
                            self:ApplyShadows(true)
                            self:CleanEffects()
                            self:LogLine("FPS thấp — tự hạ đồ họa + dọn hiệu ứng (chống văng)")
                        end
                    else
                        lowSince = nil
                    end
                    local every = self.Cfg.ClearMemoryEvery or 0
                    if every > 0 and os.clock() - lastClear > every * 60 then
                        lastClear = os.clock()
                        self:CleanEffects()
                        collectgarbage("collect")
                        self:LogLine("Dọn bộ nhớ định kỳ")
                    end
                end)
                if not ok then self:LogLine("CrashGuard lỗi") end
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 33.7 CƠ CHẾ v4.1 — hồi máu, thoát hiểm, whitelist, boss watch, về chỗ farm
---------------------------------------------------------------------------

function Zaka:WhiteList()
    self._WhiteCache = self._WhiteCache or { raw = nil, map = {} }
    local raw = self.Cfg.Whitelist or ""
    if self._WhiteCache.raw ~= raw then
        local map = {}
        for w in string.gmatch(raw, "([^,]+)") do
            local name = string.lower(string.gsub(w, "^%s*(.-)%s*$", "%1"))
            if name ~= "" then map[name] = true end
        end
        self._WhiteCache = { raw = raw, map = map }
    end
    return self._WhiteCache.map
end

function Zaka:IsWhitelisted(name)
    local map = self:WhiteList()
    if next(map) == nil then return false end
    local n = string.lower(tostring(name or ""))
    for w in pairs(map) do
        if string.find(n, w, 1, true) then return true end
    end
    return false
end

function Zaka:HealKeywordsList()
    local out = {}
    for w in string.gmatch(self.Cfg.HealKeywords or "", "([^,]+)") do
        local k = string.lower(string.gsub(w, "^%s*(.-)%s*$", "%1"))
        if k ~= "" then table.insert(out, k) end
    end
    if #out == 0 then out = { "potion", "meat", "soup" } end
    return out
end

function Zaka:HealStep()
    if self:HPPercent() > (self.Cfg.HealAt or 45) then return false end
    if os.clock() - (self.LastHealAt or 0) < 2.5 then return false end
    local kws = self:HealKeywordsList()
    for _, t in ipairs(self:AllTools()) do
        local n = string.lower(t.Name)
        for _, kw in ipairs(kws) do
            if string.find(n, kw, 1, true) then
                self.LastHealAt = os.clock()
                self:Equip(t)
                task.wait(0.12)
                pcall(function() t:Activate() end)
                self:Notify("Hồi máu bằng " .. t.Name, "info")
                task.wait(0.3)
                return true
            end
        end
    end
    return false
end

function Zaka:StartAutoHeal()
    if self.HealRunning then return end
    self.HealRunning = true
    self:Mark("heal", "Tự hồi máu", true)
    task.spawn(function()
        while self.Cfg.AutoHeal do
            local ok, err = pcall(function() self:HealStep() end)
            if not ok then self:LogLine("Hồi máu lỗi: " .. tostring(err)) end
            task.wait(0.5)
        end
        self.HealRunning = false
        self:Mark("heal", nil, false)
    end)
end

function Zaka:EscapeStep()
    if self:HPPercent() > (self.Cfg.EscapeAt or 25) then return false end
    if os.clock() - (self.LastEscape or 0) < 3 then return false end
    local hrp = self:HRP()
    if not hrp then return false end
    self.LastEscape = os.clock()
    local threat = self:NearestPlayer(500)
    local dir = Vector3.new(0, 0, 1)
    if threat and threat.pos then
        local d = hrp.Position - threat.pos
        if d.Magnitude > 0.1 then dir = d.Unit end
    end
    local target = hrp.Position + dir * (self.Cfg.EscapeDist or 250) + Vector3.new(0, 120, 0)
    self:TP(target, true)
    self:Notify("Máu " .. math.floor(self:HPPercent()) .. "% — chạy ra chỗ an toàn", "warn")
    return true
end

function Zaka:StartEscape()
    if self.EscapeRunning then return end
    self.EscapeRunning = true
    self:Mark("escape", "Thoát hiểm", true)
    task.spawn(function()
        while self.Cfg.LowHPEscape do
            local ok = pcall(function() self:EscapeStep() end)
            if not ok then self:LogLine("Thoát hiểm lỗi") end
            task.wait(0.6)
        end
        self.EscapeRunning = false
        self:Mark("escape", nil, false)
    end)
end

function Zaka:SaveSpot()
    local hrp = self:HRP()
    if not hrp then return end
    self.FarmSpot = hrp.CFrame.Position
    self:Notify("Đã lưu chỗ farm hiện tại", "ok")
end

function Zaka:StartSpotKeeper()
    if self.SpotThread then return end
    self.SpotThread = true
    task.spawn(function()
        local wasAlive = true
        while self.SpotThread do
            task.wait(1)
            local alive = self:Alive()
            if wasAlive and not alive then
                self.DiedAt = os.clock()
            elseif not wasAlive and alive then
                if self.Cfg.AutoReturnSpot and self.FarmSpot and self.DiedAt
                    and os.clock() - self.DiedAt < 25 then
                    task.wait(1.5)
                    self:TP(self.FarmSpot, true)
                    self:Notify("Đã hồi sinh — quay lại chỗ farm", "info")
                end
                self.DiedAt = nil
            end
            wasAlive = alive
        end
    end)
end

function Zaka:StartBossWatch()
    if self.BossWatchThread then return end
    self.BossWatchThread = true
    self.BossSeen = {}
    task.spawn(function()
        while self.BossWatchThread do
            task.wait(2)
            if self.Cfg.BossWatch then
                local ok = pcall(function()
                    local w = self:WorldData()
                    local live = {}
                    for _, b in ipairs(w.bosses) do
                        local key = tostring(b.name)
                        live[key] = true
                        if not self.BossSeen[key] then
                            self.BossSeen[key] = os.clock()
                            self:Notify("BOSS xuất hiện: " .. key, "warn")
                            if self.Cfg.HookBoss then
                                self:SendWebhook("Boss **" .. key .. "** đã xuất hiện • server " .. tostring(game.JobId))
                            end
                        end
                    end
                    for name in pairs(self.BossSeen) do
                        if not live[name] then self.BossSeen[name] = nil end
                    end
                end)
                if not ok then self:LogLine("Boss watch lỗi") end
            end
        end
    end)
end

function Zaka:RarityAtLeast(name, minRarity)
    if not minRarity or minRarity == "any" then return true end
    local rarity = self:FruitRarityOf(name)
    local rank = self.RarityRank[rarity] or 1
    local want = self.RarityRank[minRarity] or 1
    return rank >= want
end

function Zaka:BestMobBy(mode, names, radius)
    local list = self:TargetsFor(names, radius)
    if #list == 0 then return nil end
    mode = mode or self.Cfg.TargetPriority or "nearest"
    if mode == "weak" then
        table.sort(list, function(a, b)
            return (a.hum and a.hum.Health or 1e9) < (b.hum and b.hum.Health or 1e9)
        end)
    elseif mode == "strong" then
        table.sort(list, function(a, b)
            return (a.hum and a.hum.Health or 0) > (b.hum and b.hum.Health or 0)
        end)
    end
    return list[1]
end

function Zaka:ApplyGuiScale(scale)
    self.Cfg.GuiScale = tonumber(scale) or 1
    if self.Gui and self.Gui.Scale then
        local base = self.Gui.BaseScale or 1
        self.Gui.Scale.Scale = base * self.Cfg.GuiScale
    end
end

function Zaka:ExportConfig()
    local ok, json = pcall(function() return HttpService:JSONEncode(self.Cfg) end)
    if not ok then return "" end
    if setclipboard then pcall(function() setclipboard(json) end) end
    return json
end

function Zaka:ImportConfig(text)
    local ok, data = pcall(function() return HttpService:JSONDecode(tostring(text or "")) end)
    if not ok or type(data) ~= "table" then return false, 0 end
    local n = 0
    for k, v in pairs(data) do
        if DEFAULTS[k] ~= nil and type(v) == type(DEFAULTS[k]) then
            self.Cfg[k] = v
            n = n + 1
        end
    end
    pcall(function() self:RepaintAll() end)
    pcall(function() self:SaveConfig() end)
    return n > 0, n
end

---------------------------------------------------------------------------
-- 33.8 NGƯỜI BÁN + TRĂNG TRÒN (v4.2)
---------------------------------------------------------------------------

Zaka.VendorKeywords = {
    haki = { "haki", "buso", "ken", "observation", "geppo", "soru", "ability dealer", "haki dealer" },
    special = {
        "peddler", "mysterious", "secret", "special", "trader", "merchant", "seller",
        "vendor", "shop", "dealer", "potion", "event", "rare", "traveling",
    },
    sword = {
        "sword dealer", "sword dealer", "weapon dealer", "blade dealer", "swordsmith",
        "blacksmith", "sword merchant", "weapon merchant", "sword seller", "blade seller",
        "sword shop", "weapon shop", "katana dealer",
    },
    all = {},
}
Zaka.VendorKeywords.all = (function()
    local t = {}
    for _, list in pairs({ Zaka.VendorKeywords.haki, Zaka.VendorKeywords.special, Zaka.VendorKeywords.sword }) do
        for _, kw in ipairs(list) do t[#t + 1] = kw end
    end
    return t
end)()

-- Quét NPC người bán trong map (nặng: chỉ chạy khi bấm nút hoặc mỗi vài giây)
function Zaka:ScanVendors(kind)
    local kws
    if type(kind) == "table" then
        kws = kind
    else
        kws = self.VendorKeywords[kind or "all"] or self.VendorKeywords.all
    end
    local out, seen = {}, {}
    local hrp = self:HRP()
    local myPos = hrp and hrp.Position or Vector3.zero
    pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if (v:IsA("Model") or v:IsA("BasePart") or v:IsA("Folder")) then
                local ln = string.lower(tostring(v.Name))
                local matched = false
                for _, kw in ipairs(kws) do
                    if string.find(ln, kw, 1, true) then matched = true break end
                end
                if matched and not seen[tostring(v)] then
                    local pos = self:ObjPos(v)
                    if pos then
                        seen[tostring(v)] = true
                        table.insert(out, {
                            obj = v, name = tostring(v.Name), pos = pos,
                            dist = (pos - myPos).Magnitude,
                        })
                    end
                end
            end
        end
    end)
    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

-- Tìm prompt / clickdetector của NPC để mở shop
function Zaka:VendorTrigger(vendor)
    if not (vendor and vendor.obj) then return nil, nil end
    local ok, pr = pcall(function()
        return vendor.obj:FindFirstChildWhichIsA("ProximityPrompt", true)
    end)
    if ok and pr then return pr, "prompt" end
    local ok2, cd = pcall(function()
        return vendor.obj:FindFirstChildWhichIsA("ClickDetector", true)
    end)
    if ok2 and cd then return cd, "click" end
    local p = self:FindPrompt(vendor.name)
    if p then return p, "prompt" end
    return nil, nil
end

function Zaka:OpenVendor(vendor)
    if not vendor then return false end
    self:TP(vendor.pos, true)
    task.wait(0.35)
    local trig, kind = self:VendorTrigger(vendor)
    if trig then
        if kind == "prompt" then
            self:FirePrompt(trig)
        elseif fireclickdetector then
            pcall(function() fireclickdetector(trig) end)
        end
        self:Notify("Mở shop: " .. tostring(vendor.name), "ok")
        task.wait(0.6)
        return true
    end
    self:Notify("Tới " .. tostring(vendor.name) .. " nhưng không thấy nút mở shop — bấm tay", "warn")
    return false
end

function Zaka:TPVendor(kind)
    local list = self:ScanVendors(kind or "all")
    if #list == 0 then
        self:Notify("Không thấy người bán trong map này", "warn")
        return nil
    end
    self:OpenVendor(list[1])
    return list[1]
end

function Zaka:StartVendorWatch()
    if self.VendorThread then return end
    self.VendorThread = true
    task.spawn(function()
        while self.VendorThread do
            task.wait(self.Cfg.VendorInterval or 8)
            if self.Cfg.VendorWatch then
                local ok = pcall(function()
                    local list = self:ScanVendors("haki")
                    if #list > 0 and self.Cfg.VendorAutoTP then
                        local v = list[1]
                        if (v.pos - (self:HRP() and self:HRP().Position or Vector3.zero)).Magnitude > 40 then
                            self:OpenVendor(v)
                        end
                    end
                end)
                if not ok then self:LogLine("Dò người bán lỗi") end
            end
        end
    end)
end



-- ===== mở từng loại shop (trái / kiếm / súng / melee / haki) =====
Zaka.ShopKinds = {
    fruit = { "blox fruit dealer", "fruit dealer", "blox fruit", "cousin" },
    sword = { "sword dealer", "blade dealer", "swordsmith", "weapon dealer", "sword merchant" },
    gun   = { "gun dealer", "gun merchant", "gun shop", "weapon dealer", "weapons dealer" },
    melee = { "melee dealer", "martial arts", "fighting style", "combat trainer",
              "black leg", "death step", "karate", "boxing" },
    haki  = { "haki dealer", "ability dealer", "buso", "observation", "ken dealer" },
    misc  = { "material", "blacksmith", "craft", "potions", "item dealer" },
}

Zaka.ShopKindLabel = {
    fruit = "shop trái ác quỷ",
    sword = "shop kiếm",
    gun   = "shop súng",
    melee = "shop melee / võ",
    haki  = "shop haki",
    misc  = "shop vật liệu",
}

function Zaka:OpenShopKind(kind, silent)
    local kws = self.ShopKinds[kind]
    if not kws then
        self:Notify("Loại shop không hợp lệ", "err")
        return nil
    end
    local label = self.ShopKindLabel[kind] or kind
    local list = self:ScanVendors(kws)
    if #list == 0 then
        if not silent then
            self:Notify("Không thấy " .. label .. " ở map này", "warn")
        end
        return nil
    end
    local v = list[1]
    self:OpenVendor(v)
    task.wait(0.7)
    local items = self:ShopTexts()
    if not silent then
        local shown = {}
        for i, t in ipairs(items) do
            if i > 6 then break end
            table.insert(shown, t)
        end
        if #shown > 0 then
            self:LogLine(label .. ": " .. table.concat(shown, " | "))
        end
        self:Notify("Đã mở " .. label .. " (" .. tostring(v.name) .. ")", "ok")
    end
    return v, items
end

-- Đọc shop đang mở: trả về danh sách chữ đang hiện
function Zaka:ShopNow()
    local items = self:ShopTexts()
    return items
end

-- ===== kiếm hiếm =====
Zaka.RareSwords = {
    "Dark Blade", "Cursed Dual Katana", "True Triple Katana", "Triple Katana",
    "Saddi", "Shisui", "Yama", "Tushita", "Wando", "Bisento", "Rengoku",
    "Saber", "Longsword", "Dragonheart", "Buddy Sword", "Canvander",
    "Saishi", "Koko", "Dark Dagger", "Serpent Bow", "Trident", "Pole",
    "Shark Saw", "Spikey Trident", "Hallow Scimitar", "Iron Mace", "Cutlass",
}

function Zaka:RareSwordNames()
    local out = {}
    for _, n in ipairs(self.RareSwords) do table.insert(out, n) end
    for w in string.gmatch(self.Cfg.RareSwordList or "", "([^,]+)") do
        local n = string.gsub(w, "^%s*(.-)%s*$", "%1")
        if n ~= "" then table.insert(out, n) end
    end
    return out
end

-- Gom toàn bộ chữ đang hiện trên màn hình (để đọc shop đang bán gì)
function Zaka:ShopTexts()
    local out = {}
    pcall(function()
        local pg = LP:FindFirstChild("PlayerGui")
        if not pg then return end
        for _, d in ipairs(pg:GetDescendants()) do
            if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible then
                local t = tostring(d.Text or "")
                if #t > 1 and #t < 70 then table.insert(out, t) end
            end
        end
    end)
    return out
end

function Zaka:RareSwordsInShop()
    local texts = self:ShopTexts()
    local found, seen = {}, {}
    for _, t in ipairs(texts) do
        local lt = string.lower(t)
        for _, sword in ipairs(self:RareSwordNames()) do
            local ls = string.lower(sword)
            if string.find(lt, ls, 1, true) and not seen[sword] then
                seen[sword] = true
                table.insert(found, sword)
            end
        end
    end
    return found, texts
end

-- Dò người bán kiếm: TP + mở shop + đọc xem có kiếm hiếm không
function Zaka:ScanSwordVendors(maxOpen)
    local vendors = self:ScanVendors("sword")
    local report = { vendors = vendors, hits = {} }
    if #vendors == 0 then return report end
    maxOpen = maxOpen or 4
    for i = 1, math.min(maxOpen, #vendors) do
        local v = vendors[i]
        self:OpenVendor(v)
        task.wait(0.8)
        local swords = self:RareSwordsInShop()
        if #swords > 0 then
            table.insert(report.hits, { vendor = v, swords = swords })
            self:Notify("Kiếm hiếm tại " .. tostring(v.name) .. ": " .. table.concat(swords, ", "), "ok")
            if self.Cfg.HookBoss then
                self:SendWebhook("Người bán **" .. tostring(v.name) .. "** có: " .. table.concat(swords, ", "))
            end
        end
        task.wait(0.3)
    end
    return report
end

function Zaka:StartSwordWatch()
    if self.SwordThread then return end
    self.SwordThread = true
    task.spawn(function()
        while self.SwordThread do
            task.wait(15)
            if self.Cfg.SwordWatch then
                local ok = pcall(function()
                    local r = self:ScanSwordVendors(self.Cfg.SwordAutoOpen and 3 or 0)
                    self.LastSwordScan = r
                end)
                if not ok then self:LogLine("Dò kiếm hiếm lỗi") end
            end
        end
    end)
end

-- ===== trăng tròn =====
function Zaka:MoonState()
    local info = { clock = 0, night = false, full = false, kitsune = false, why = "" }
    pcall(function()
        info.clock = tonumber(Lighting.ClockTime) or 0
        info.night = (info.clock >= 18) or (info.clock <= 6)
        local attr = Lighting:GetAttribute("FullMoon")
        if attr ~= nil then
            info.full = (attr == true)
            info.why = "thuộc tính FullMoon"
        end
    end)
    pcall(function()
        for _, name in ipairs({ "Full Moon", "FullMoon", "Moon", "Kitsune Island", "Kitsune Shrine" }) do
            local obj = workspace:FindFirstChild(name)
            if obj then
                local ln = string.lower(name)
                if string.find(ln, "full", 1, true) then
                    info.full = true
                    info.why = "vật thể " .. name
                elseif string.find(ln, "kitsune", 1, true) then
                    info.kitsune = true
                end
            end
        end
    end)
    -- dự phòng: ban đêm + giờ cao điểm (22h–2h) coi như trăng tròn
    if not info.full and info.night and (info.clock >= 22 or info.clock <= 2) then
        info.full = true
        info.why = string.format("giờ đêm %.1fh", info.clock)
    end
    return info
end

function Zaka:StartMoonWatch()
    if self.MoonThread then return end
    self.MoonThread = true
    task.spawn(function()
        local wasFull = false
        while self.MoonThread do
            task.wait(3)
            if self.Cfg.MoonWatch then
                local ok = pcall(function()
                    local m = self:MoonState()
                    self.MoonNow = m
                    if m.full and not wasFull then
                        wasFull = true
                        self:Notify("TRĂNG TRÒN xuất hiện (" .. tostring(m.why) .. ")", "warn")
                        if self.Cfg.HookMoon then
                            self:SendWebhook("**Trăng tròn** xuất hiện • server " .. tostring(game.JobId))
                        end
                        if self.Cfg.MoonAutoTP then
                            local list = self:ScanVendors("special")
                            local k = self:FindWorkspace("Kitsune")
                            if #k > 0 then
                                self:TP(k[1].pos + Vector3.new(0, self.Cfg.AirHeight or 95, 0), true)
                                self:Notify("TP tới Kitsune Island", "ok")
                            elseif #list > 0 then
                                self:OpenVendor(list[1])
                            end
                        end
                    elseif not m.full and wasFull then
                        wasFull = false
                        self:Notify("Trăng tròn kết thúc", "info")
                    end
                end)
                if not ok then self:LogLine("Theo dõi trăng lỗi") end
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 34. PANELS (1/2)
---------------------------------------------------------------------------
function Zaka:BuildPanels()
    local T = {}

    -------------------------------------------------------------------------
    -- TRANG CHỦ
    -------------------------------------------------------------------------
    T.home = self:Tab("Trang chủ", "Tổng quan tài khoản & module đang chạy", "◆")

    self:Group(T.home, "Tài khoản", "Cập nhật trực tiếp")
    local grid = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 104),
        BackgroundTransparency = 1,
        Parent = T.home,
    })
    mk("UIGridLayout", {
        CellSize = UDim2.new(0.5, -4, 0, 48),
        CellPadding = UDim2.new(0, 8, 0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, grid)
    self:StatCard(grid, "Level", function() return tostring(self:Level()) end, Theme.accent)
    self:StatCard(grid, "Beli", function() return fmtNum(self:Beli()) end, Theme.ok)
    self:StatCard(grid, "Trái đang ăn", function() return tostring(self:MyFruit()) end, Theme.warn)
    self:StatCard(grid, "Tộc", function() return "V" .. tostring(self:RaceStageNow()) end, Theme.accent2)

    self:Group(T.home, "Module đang chạy")
    local modCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.home,
    })
    corner(modCard, 9)
    stroke(modCard, Theme.line, 1, 0.5)
    local modLbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = FONTM,
        TextSize = 10,
        TextColor3 = Theme.dim,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "Chưa bật module nào",
        Parent = modCard,
    })
    self.Gui.ModuleLbl = modLbl

    self:Group(T.home, "Chạy nhanh")
    self:Button(T.home, "Bật farm level + quest", "Tự nhận quest theo level và đánh mob", function()
        self.Cfg.FarmLevel = true
        self:RepaintKey("FarmLevel")
        self:StartFarm()
        self:GoTab("Farm")
    end, "primary")
    self:Button(T.home, "Bật quest loop (farm tự động)", "Xong nhiệm vụ tự nhận nhiệm vụ mới rồi farm tiếp", function()
        self.Cfg.QuestLoop = true
        self.Cfg.FarmLevel = true
        self:RepaintKey("QuestLoop")
        self:RepaintKey("FarmLevel")
        self:StartQuestLoop()
        self:GoTab("Farm")
    end, "ok")
    self:Button(T.home, "Bật nhặt trái + vật phẩm", "Nhặt mọi thứ rơi gần bạn", function()
        self.Cfg.AutoCollect = true
        self.Cfg.AutoFruit = true
        self:RepaintKey("AutoCollect")
        self:RepaintKey("AutoFruit")
        self:StartCollect()
        self:StartFruitPick()
    end)
    self:Button(T.home, "Dừng tất cả", "Tắt toàn bộ module đang chạy", function()
        self:StopAll()
    end, "danger")

    self:Group(T.home, "Server")
    local srvCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.home,
    })
    corner(srvCard, 9)
    stroke(srvCard, Theme.line, 1, 0.5)
    local srvLbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 1, -10),
        Position = UDim2.fromOffset(10, 5),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Text = string.format("PlaceId: %s\nJobId: %s\nNgười chơi: %d",
            tostring(game.PlaceId), string.sub(tostring(game.JobId), 1, 18) .. "…",
            #Players:GetPlayers()),
        Parent = srvCard,
    })
    self:Button(T.home, "Đổi server (ưu tiên server ít người)", nil, function()
        self:Hop("thủ công")
    end)
    self:Button(T.home, "Vào lại server hiện tại", nil, function()
        pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
    end)

    self:Group(T.home, "Nhật ký hoạt động")
    local logCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 96),
        BackgroundColor3 = Color3.fromRGB(10, 13, 19),
        BorderSizePixel = 0,
        Parent = T.home,
    })
    corner(logCard, 9)
    stroke(logCard, Theme.line, 1, 0.6)
    local logBox = mk("TextLabel", {
        Size = UDim2.new(1, -16, 1, -12),
        Position = UDim2.fromOffset(8, 6),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Color3.fromRGB(120, 220, 190),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "ZakaHub sẵn sàng.",
        Parent = logCard,
    })
    self.Gui.LogBox = logBox
    self:Hint(T.home, "Phím RightShift để ẩn/hiện bảng. Mọi thay đổi được tự lưu sau ~25 giây hoặc khi bấm LƯU CẤU HÌNH.")

    -------------------------------------------------------------------------
    -- FARM
    -------------------------------------------------------------------------
    T.farm = self:Tab("Farm", "Level, quest, vũ khí, mastery, chia điểm", "✚")

    self:Group(T.farm, "Farm level + quest", "Tự nhận quest theo level, tìm mob, kéo về và đánh")
    self:Toggle(T.farm, "FarmLevel", "Auto farm level", "Nhận quest → đánh mob → trả quest", function(v)
        if v then self:StartFarm() end
    end)
    self:Toggle(T.farm, "DragMob", "Gom quái quanh mình", "TP sát từng con rồi quay về → chúng dồn thành cụm để đánh", nil)
    self:Slider(T.farm, "GatherCount", "Số quái gom mỗi lần", "Gom nhiều = quái dồn đông, máy yếu để 2-3", 1, 8, 1, " con", nil)
    self:Slider(T.farm, "GatherEvery", "Giãn cách gom quái", nil, 3, 20, 1, "s", nil)
    self:Slider(T.farm, "FarmRadius", "Bán kính tìm quái", "Quá nhỏ sẽ đứng chờ mob", 100, 4000, 50, " m", nil)
    self:Slider(T.farm, "HPStop", "Dừng khi máu dưới", "Hồi máu rồi đánh tiếp", 0, 90, 5, "%", nil)
    self:Text(T.farm, "QuestName", "Ép tên quest (rỗng = tự chọn theo level)", "VD: Bandit", nil)
    self:Button(T.farm, "Trả + nhận lại quest ngay", nil, function()
        local q = self:PickQuest()
        self:TryTurnIn(q)
        self.CurrentQuestKey = nil
        self:StartQuest(q, true)
        self:Notify("Đã trả + nhận quest: " .. q[2], "ok")
    end)
    self:Button(T.farm, "Test đánh con gần nhất", "Kiểm tra vũ khí + M1 + skill có ăn máu không", function()
        local tool = self:EnsureWeapon()
        if not tool then
            self:Notify("Không có vũ khí — kiểm tra melee / kiếm / trái trong túi", "warn")
            return
        end
        local targets = self:TargetsFor(nil, 4000)
        if #targets == 0 then
            self:Notify("Không thấy quái quanh đây", "warn")
            return
        end
        local t = targets[1]
        local before = (t.hum and t.hum.Health) or 0
        self:Notify("Test: " .. tostring(t.name) .. " • vũ khí: " .. tostring(tool.Name), "info")
        task.spawn(function()
            local res, swings = self:KillTarget(t, 4)
            local after = (t.hum and t.hum.Health) or before
            self:Notify(string.format("Kết quả: %s • %d cú • máu %d → %d",
                tostring(res), swings, math.floor(before), math.floor(after)),
                res == "dead" and "ok" or "warn")
        end)
    end, "primary")

    self:Group(T.farm, "Quest loop tự động", "Xong nhiệm vụ → tự nhận nhiệm vụ khác → farm tiếp")
    local qCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.farm,
    })
    corner(qCard, 9)
    stroke(qCard, Theme.line, 1, 0.5)
    local qLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -10),
        Position = UDim2.fromOffset(9, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9.5,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "Chưa chạy quest loop",
        Parent = qCard,
    })
    self.Gui.QuestLbl = qLbl

    self:Toggle(T.farm, "QuestLoop", "Auto quest loop", "Đủ nhiệm vụ là tự trả + nhận quest mới, lặp mãi", function(v)
        if v then self:StartQuestLoop() end
    end)
    self:Toggle(T.farm, "QuestAutoMove", "Tự bay tới chỗ quái của quest", "Không thấy quái là TP tới điểm spawn", nil)
    self:Toggle(T.farm, "FastMode", "Chế độ farm nhanh", "Giảm delay + spam skill dồn dame", nil)
    self:Slider(T.farm, "FastKillTime", "Thời gian tối đa 1 con", "Quá giờ thì bỏ, tìm con khác cho khỏi kẹt", 1, 8, 0.5, "s", nil)

    self:Group(T.farm, "Farm theo vũ khí", "Tự lấy vũ khí đúng loại trong túi và spam skill")
    self:Chips(T.farm, "WeaponType", "Loại vũ khí", {
        { label = "Trái", value = "Fruit" },
        { label = "Kiếm", value = "Sword" },
        { label = "Súng", value = "Gun" },
        { label = "Melee", value = "Melee" },
    }, function(v)
        self.Cfg.WeaponType = v
    end)
    self:Text(T.farm, "EquipName", "Ép tên vũ khí (rỗng = cây đầu tiên cùng loại)", "VD: Dark Blade", nil)
    self:Toggle(T.farm, "WeaponFarm", "Auto farm bằng vũ khí", "Đánh mob gần nhất bằng loại đã chọn", function(v)
        if v then self:StartWeaponFarm() end
    end)
    self:Toggle(T.farm, "UseSkills", "Dùng skill (Z X C V)", nil, nil)
    self:Toggle(T.farm, "UseM1", "Đánh thường liên tục", nil, nil)
    self:Text(T.farm, "SkillKeys", "Phím skill, cách nhau dấu phẩy", "Z,X,C,V", nil)
    self:Slider(T.farm, "SkillDelay", "Nghỉ giữa 2 skill", nil, 0.1, 1.5, 0.05, "s", nil)
    self:Slider(T.farm, "SkillCooldown", "Hồi mỗi phím skill", nil, 0.3, 5, 0.1, "s", nil)
    self:Slider(T.farm, "M1Delay", "Nghỉ giữa 2 đòn thường", nil, 0.05, 1, 0.05, "s", nil)

    self:Button(T.farm, "Thức tỉnh trái (bấm " .. "F" .. ")", "Bấm phím thức tỉnh của trái đang cầm", function()
        self:AutoAwaken()
    end)
    self:Group(T.farm, "Mastery")
    self:Toggle(T.farm, "AutoMastery", "Luyện mastery vũ khí đang cầm", nil, function(v)
        if v then self:StartMastery() end
    end)
    self:Toggle(T.farm, "AutoMasteryType", "Luyện mọi cây cùng loại", "Tự đổi cây mỗi 45s", function(v)
        if v then self:StartMasteryType() end
    end)
    self:Text(T.farm, "ToolName", "Tên vũ khí cần luyện (rỗng = tool đang cầm)", "VD: Saber", nil)

    self:Group(T.farm, "Chia điểm")
    self:Toggle(T.farm, "AutoStats", "Auto chia điểm", nil, function(v)
        if v then self:StartStats() end
    end)
    self:Text(T.farm, "StatsOrder", "Thứ tự chia điểm", "Melee,Defense,Sword,Gun,Blox Fruit", nil)
    self:Hint(T.farm, "Nếu farm đứng yên: kiểm tra đã tới đúng biển chưa, hoặc bật Kéo mob. Script không hard-code toạ độ nên map update vẫn chạy.")

    -------------------------------------------------------------------------
    -- VẬT PHẨM
    -------------------------------------------------------------------------
    T.item = self:Tab("Vật phẩm", "Nhặt đồ rơi, trái ác quỷ, rương", "✦")

    self:Group(T.item, "Nhặt trái ác quỷ", "Phát hiện trái trong map rồi bay tới nhặt")
    self:Toggle(T.item, "AutoFruit", "Auto nhặt trái", nil, function(v)
        if v then self:StartFruitPick() end
    end)
    self:Slider(T.item, "FruitRadius", "Bán kính tìm trái", "TP tới trái trong phạm vi này", 100, 3000, 50, "m", nil)
    self:Toggle(T.item, "AutoStoreFruit", "Tự lưu trái vào kho", "Gọi StoreFruit sau khi nhặt", nil)
    self:Button(T.item, "Nhặt trái gần nhất ngay", nil, function()
        self:FruitPickStep()
    end)

    self:Group(T.item, "Nhặt vật phẩm rơi")
    self:Toggle(T.item, "AutoCollect", "Auto nhặt item / beli rơi", nil, function(v)
        if v then self:StartCollect() end
    end)

    self:Group(T.item, "Rương")
    self:Toggle(T.item, "AutoChest", "Auto mở rương", nil, function(v)
        if v then self:StartChest() end
    end)
    self:Slider(T.item, "ChestRadius", "Bán kính tìm rương", nil, 100, 3000, 50, "m", nil)

    self:Group(T.item, "Túi đồ")
    self:Button(T.item, "Xem trái đang có trong túi", nil, function()
        local list = self:InventoryFruits()
        if #list == 0 then
            self:Notify("Túi không có trái nào", "warn")
        else
            self:Notify("Trái trong túi: " .. table.concat(list, ", "), "ok")
            self:LogLine("Túi: " .. table.concat(list, ", "))
        end
    end)
    self:Hint(T.item, "Trái rơi sẽ hiện trong ESP (tab Trái ác quỷ). Bật ESP + Auto nhặt trái là farm trái tự động cả map.")

    -------------------------------------------------------------------------
    -- CHIẾN ĐẤU
    -------------------------------------------------------------------------
    T.combat = self:Tab("Chiến đấu", "Kill aura, haki, boss, raid", "◈")

    self:Group(T.combat, "Kill aura")
    self:Toggle(T.combat, "KillAura", "Kill aura (mob quanh mình)", nil, function(v)
        if v then self:StartAura() end
    end)
    self:Slider(T.combat, "AuraRadius", "Bán kính aura", nil, 5, 120, 1, "m", nil)
    self:Slider(T.combat, "AuraMax", "Số quái đánh mỗi nhịp", "Để thấp nếu máy yếu", 1, 8, 1, " con", nil)
    self:Toggle(T.combat, "AuraTouch", "Dùng touch (nhanh hơn)", nil, nil)
    self:Toggle(T.combat, "AuraPlayers", "Đánh cả người chơi", "Rất dễ bị report — cân nhắc", nil)

    self:Group(T.combat, "Haki / né đòn")
    self:Toggle(T.combat, "AutoHaki", "Tự bật haki", "Bật Buso/Observation đang có", function(v)
        if v then self:StartAutoHaki() end
    end)
    self:Toggle(T.combat, "KenDodge", "Né khi có người tới gần", "Nhảy né + bật haki", function(v)
        if v then self:StartKenDodge() end
    end)
    self:Slider(T.combat, "KenRadius", "Bán kính bật né", nil, 10, 120, 5, "m", nil)

    self:Group(T.combat, "Hồi máu & thoát hiểm", "Tự uống đồ hồi máu, máu quá thấp thì chạy")
    self:Toggle(T.combat, "AutoHeal", "Tự hồi máu", "Dùng đồ hồi trong túi khi máu thấp", function(v)
        if v then self:StartAutoHeal() end
    end)
    self:Slider(T.combat, "HealAt", "Hồi máu khi dưới", nil, 5, 90, 5, "%", nil)
    self:Text(T.combat, "HealKeywords", "Từ khóa đồ hồi máu", "potion,meat,soup,health", nil)
    self:Toggle(T.combat, "LowHPEscape", "Máu thấp thì chạy ra xa", nil, function(v)
        if v then self:StartEscape() end
    end)
    self:Slider(T.combat, "EscapeAt", "Chạy khi máu dưới", nil, 5, 60, 5, "%", nil)
    self:Slider(T.combat, "EscapeDist", "Khoảng cách chạy", nil, 60, 900, 20, " m", nil)

    self:Group(T.combat, "Ưu tiên mục tiêu", "Chọn con nào để đánh trước")
    self:Chips(T.combat, "TargetPriority", "Kiểu chọn", {
        { label = "Gần nhất", value = "nearest" },
        { label = "Máu thấp", value = "weak" },
        { label = "Máu cao", value = "strong" },
    }, nil)

    self:Group(T.combat, "Ngắm bắn", "Khóa tâm vào mục tiêu gần tâm ngắm nhất")
    self:Toggle(T.combat, "Aimbot", "Aimbot (mob / boss)", "Camera tự bám mục tiêu", function(v)
        if v then self:StartAimbot() end
    end)
    self:Slider(T.combat, "AimbotFOV", "Vùng ngắm (pixel)", "Càng nhỏ càng chính xác", 60, 800, 20, " px", nil)
    self:Hint(T.combat, "Aimbot chỉ xoay camera — bấm đánh như bình thường. Bật 'Đánh cả người chơi' ở trên thì nó bám cả người chơi.")

    self:Group(T.combat, "Boss & biển")
    self:Toggle(T.combat, "AutoBoss", "Auto boss", "Tìm boss gần nhất và đánh", function(v)
        if v then self:StartBoss() end
    end)
    self:Toggle(T.combat, "SeaFarm", "Farm sea beast / tàu", nil, function(v)
        if v then self:StartSeaFarm() end
    end)

    self:Group(T.combat, "Raid")
    self:Toggle(T.combat, "RaidLoop", "Auto raid lặp", "Bấm máy raid rồi đánh mob trong raid", function(v)
        if v then self:StartRaidLoop() end
    end)
    self:Button(T.combat, "Vào raid ngay (1 lần)", nil, function()
        self:RaidStep(true)
    end)
    self:Hint(T.combat, "Raid cần đúng đảo và có chip. Auto chỉ bấm prompt + đánh; nếu game đổi UI raid thì bấm tay 1 lần rồi bật lại.")

    -------------------------------------------------------------------------
    -- DI CHUYỂN
    -------------------------------------------------------------------------
    T.move = self:Tab("Di chuyển", "Chạy nhanh, nhảy cao, fly, noclip, TP", "➤")

    self:Group(T.move, "Tốc độ chạy", "Ghi đè WalkSpeed liên tục nên không bị game reset")
    self:Toggle(T.move, "SpeedHack", "Chạy nhanh", nil, function(v)
        if v then
            self:ApplySpeed(self.Cfg.SpeedValue)
        else
            self:StopSpeed()
        end
    end)
    self:Slider(T.move, "SpeedValue", "Tốc độ", nil, 16, 400, 1, "", function(v)
        local hum = self:Hum()
        if hum and self.Cfg.SpeedHack then hum.WalkSpeed = v end
    end)

    self:Group(T.move, "Nhảy")
    self:Toggle(T.move, "HighJump", "Nhảy cao", "Tự set JumpPower mỗi frame", function(v)
        if v then self:ApplyJump(self.Cfg.JumpPower) end
    end)
    self:Slider(T.move, "JumpPower", "Lực nhảy", nil, 50, 500, 5, "", function(v)
        if self.Cfg.HighJump then self:ApplyJump(v) end
    end)
    self:Toggle(T.move, "InfJump", "Nhảy vô hạn", "Nhấn Jump liên tục trên không", nil)

    self:Group(T.move, "Bay / xuyên")
    self:Toggle(T.move, "Fly", "Fly theo hướng camera", nil, function(v)
        if v then self:StartFly() end
    end)
    self:Slider(T.move, "FlySpeed", "Tốc độ bay", nil, 20, 300, 5, "", nil)
    self:Toggle(T.move, "Noclip", "Noclip (xuyên tường)", nil, function(v)
        self:SetNoclip(v)
    end)

    self:Group(T.move, "Dịch chuyển nhanh")
    self:Button(T.move, "→ Biển 1 (First Sea)", nil, function() self:TravelTo("TravelMain") end)
    self:Button(T.move, "→ Biển 2 (Second Sea)", nil, function() self:TravelTo("TravelDressrosa") end)
    self:Button(T.move, "→ Biển 3 (Third Sea)", nil, function() self:TravelTo("TravelZou") end)
    self:Button(T.move, "→ Blox Fruit Dealer", nil, function() self:TPToPlace("Blox Fruit Dealer") end)
    self:Button(T.move, "→ Trial Master (Colosseum)", nil, function() self:TPToPlace("Trial Master") end)
    self:Button(T.move, "→ Temple of Time", nil, function() self:TPToPlace("Temple") end)
    self:Button(T.move, "→ Đảo raid / Raid Machine", nil, function() self:TPToPlace("Raid") end)
    self:Button(T.move, "Lưu waypoint hiện tại", nil, function() self:SaveWaypoint() end)
    self:Button(T.move, "TP về waypoint đã lưu", nil, function() self:GoWaypoint() end)
    self:Button(T.move, "Reset nhân vật (thoát kẹt)", "Chết rồi hồi sinh tại điểm spawn", function()
        local hum = self:Hum()
        if hum then
            hum.Health = 0
            self:Notify("Đã reset nhân vật", "warn")
        end
    end)
    self:Text(T.move, "TPPlayer", "Tên người chơi để TP tới", "VD: Zaka", function(v)
        if v and v ~= "" then self:TPToPlayer(v) end
    end)

    self.Panels = T
    return T
end

---------------------------------------------------------------------------
-- 35. PANELS (2/2)
---------------------------------------------------------------------------
function Zaka:BuildPanels2()
    local T = self.Panels

    -------------------------------------------------------------------------
    -- TRÁI ÁC QUỶ
    -------------------------------------------------------------------------
    T.fruit = self:Tab("Trái ác quỷ", "ESP, sniper trái, shop & random trái", "✧")

    self:Group(T.fruit, "ESP", "Hiện nhãn tên + khoảng cách")
    self:Toggle(T.fruit, "ESPFruit", "ESP trái ác quỷ", "Vàng = trái đang rơi trong map", nil)
    self:Toggle(T.fruit, "ESPChest", "ESP rương", nil, nil)
    self:Toggle(T.fruit, "ESPBoss", "ESP boss", nil, nil)
    self:Toggle(T.fruit, "ESPPlayer", "ESP người chơi", nil, nil)

    self:Group(T.fruit, "Sniper trái", "Theo dõi danh sách trái bạn cần")
    self:Toggle(T.fruit, "FruitSniper", "Bật sniper trái", "Thấy trái trong list là bay tới", function(v)
        if v then self:StartFruitSniper() end
    end)
    self:Text(T.fruit, "FruitWatch", "Danh sách trái cần tìm", "Kitsune,Dragon,Leopard", nil)
    self:Chips(T.fruit, "SniperMinRarity", "Chỉ nhặt trái từ phẩm chất", {
        { label = "Mọi loại", value = "any" },
        { label = "Hiếm", value = "rare" },
        { label = "Legendary", value = "legendary" },
        { label = "Mythical", value = "mythical" },
    }, nil)
    self:Slider(T.fruit, "SniperHopAfter", "Không thấy thì đổi server sau", "0 = tắt", 0, 300, 10, "s", nil)
    self:Toggle(T.fruit, "NotifyFruit", "Gửi webhook khi thấy trái", nil, nil)
    self:Toggle(T.fruit, "AutoFruit", "Nhặt luôn khi thấy", nil, function(v)
        if v then self:StartFruitPick() end
    end)

    self:Group(T.fruit, "Shop trái / random")
    self:Button(T.fruit, "Mở shop Blox Fruit Dealer", "TP tới dealer và bấm mở shop", function()
        self:OpenShop()
    end, "primary")
    self:Text(T.fruit, "BuyFruitName", "Tên trái muốn mua", "VD: Dough, Kitsune, Leopard", function(v)
        self.Cfg.BuyFruitName = v
    end)
    self:Slider(T.fruit, "BuyFruitMaxPrice", "Giá tối đa được mua", "0 = mua mọi giá", 0, 20000000, 100000, "", nil)
    self:Toggle(T.fruit, "AutoBuyFruit", "Auto mua trái theo tên", "Mở shop → chờ trái xuất hiện → bấm mua", function(v)
        if v then self:StartBuyFruit() end
    end)
    self:Button(T.fruit, "Mua trái này ngay", "Thử mua 1 lần theo tên ở trên", function()
        self:BuyFruitByName(self.Cfg.BuyFruitName, self.Cfg.BuyFruitMaxPrice)
    end)
    self:Toggle(T.fruit, "BuyRandomFruit", "Auto random trái khi đủ beli", nil, nil)
    self:Button(T.fruit, "Random trái ngay", "Thử remote random của game", function()
        self:BuyRandomFruit(true)
    end)
    self:Button(T.fruit, "Mua Geppo (10.000 beli)", nil, function() self:BuyHaki("Geppo") end)
    self:Button(T.fruit, "Mua Soru (10.000 beli)", nil, function() self:BuyHaki("Soru") end)
    self:Button(T.fruit, "Mua Buso (3.000.000 beli)", nil, function() self:BuyHaki("Buso") end)
    self:Toggle(T.fruit, "AutoShop", "Bật chế độ auto shop", "Tự mua theo cấu hình bên dưới", function(v)
        if v then self:StartShop() end
    end)
    self:Toggle(T.fruit, "BuyHaki", "Mua Buso khi đủ 3 triệu beli", nil, nil)
    self:Slider(T.fruit, "BeliReserve", "Giữ lại bao nhiêu beli", "Không tiêu xuống dưới mức này", 0, 50000000, 100000, "", nil)
    self:Hint(T.fruit, "Nếu auto random không chạy: bấm 'Mở shop' rồi chọn Random Fruit bằng tay — mỗi bản game đổi tên remote nên script thử nhiều tên rồi mới báo.")

    -------------------------------------------------------------------------
    -- NÂNG TỘC
    -------------------------------------------------------------------------
    T.race = self:Tab("Nâng tộc", "Trợ thủ V1 → V2 → V3 → V4", "▲")

    self:Group(T.race, "Tộc hiện tại")
    local raceCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.race,
    })
    corner(raceCard, 9)
    stroke(raceCard, Theme.line, 1, 0.5)
    mk("TextLabel", {
        Size = UDim2.new(1, -20, 0, 16),
        Position = UDim2.fromOffset(11, 8),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.dim,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "TỘC / PHIÊN BẢN",
        Parent = raceCard,
    })
    local raceLbl = mk("TextLabel", {
        Size = UDim2.new(1, -100, 0, 20),
        Position = UDim2.fromOffset(11, 24),
        BackgroundTransparency = 1,
        Font = FONTB,
        TextSize = 13,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = tostring(self:Race()) .. " • V" .. tostring(self:RaceStageNow()),
        Parent = raceCard,
    })
    local refresh = mk("TextButton", {
        Size = UDim2.fromOffset(74, 24),
        Position = UDim2.new(1, -84, 0, 14),
        BackgroundColor3 = Theme.card2,
        BorderSizePixel = 0,
        Font = FONTM,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        Text = "Cập nhật",
        Parent = raceCard,
    })
    corner(refresh, 7)
    refresh.MouseButton1Click:Connect(function()
        raceLbl.Text = tostring(self:Race()) .. " • V" .. tostring(self:RaceStageNow())
    end)

    self:Chips(T.race, "RaceFrom", "Bắt đầu từ", {
        { label = "Tự nhận", value = 0 },
        { label = "V1", value = 1 },
        { label = "V2", value = 2 },
        { label = "V3", value = 3 },
        { label = "V4", value = 4 },
    }, nil)
    self:Toggle(T.race, "AutoRace", "Bật chế độ tự chạy", "Cần bật để các nút bên dưới chạy liên tục", nil)

    self:Group(T.race, "Các bước", "Mỗi bước: TP tới NPC → bấm prompt → chạy checkpoint → đánh boss")
    for i, stage in ipairs(self.RaceStages) do
        self:Button(T.race, stage.title, stage.where, function()
            if self.RaceSingle or self.RaceRunning then
                self:Notify("Đang chạy một bước nâng tộc rồi", "warn")
                return
            end
            self.RaceSingle = true -- cờ riêng: không kích hoạt chuỗi V1→V4 của EnsureModules
            task.spawn(function()
                local ok = self:RunRaceStage(i, true)
                if not ok then
                    self:Notify("Bước này cần làm tay phần còn lại", "warn")
                end
                self.RaceSingle = false
            end)
        end, i == 1 and "primary" or "ghost")
        self:Hint(T.race, stage.note)
    end

    self:Button(T.race, "CHẠY TOÀN BỘ V1 → V4", "Tự đi lần lượt các bước còn thiếu", function()
        self.Cfg.AutoRace = true
        self:RepaintKey("AutoRace")
        self:RunRaceAll()
    end, "ok")

    self:Group(T.race, "Hỗ trợ")
    self:Button(T.race, "TP tới Trial Master", nil, function() self:TPToPlace("Trial Master") end)
    self:Button(T.race, "TP tới Temple of Time", nil, function() self:TPToPlace("Temple") end)
    self:Hint(T.race, "Trial có đoạn parkour và câu đố: auto TP qua checkpoint + đánh boss, còn phần chọn đáp án bạn phải bấm tay. Script không đoán bừa toạ độ, chỉ tìm vật thể thật trong map.")

    -------------------------------------------------------------------------
    -- CHỐNG BAN
    -------------------------------------------------------------------------
    T.anti = self:Tab("Chống ban", "Giảm dấu vết hành vi + ổn định phiên", "◎")

    self:Group(T.anti, "Hành vi", "Càng bật nhiều càng chậm nhưng an toàn hơn")
    self:Toggle(T.anti, "Stealth", "Chế độ nín", "TP ngắn, delay dài, aura chậm", nil)
    self:Slider(T.anti, "DelayMul", "Hệ số giãn cách", "1 = bình thường, 2 = chậm gấp đôi", 1, 4, 0.1, "x", nil)
    self:Toggle(T.anti, "Jitter", "Lệch toạ độ ngẫu nhiên", "Mỗi lần TP lệch vài stud", nil)
    self:Toggle(T.anti, "SlowTP", "TP từng chặng", "Không nhảy một phát qua map", nil)

    self:Group(T.anti, "Nghỉ & chống kẹt")
    self:Slider(T.anti, "BreakEvery", "Tự nghỉ sau mỗi", "0 = tắt", 0, 180, 5, " phút", nil)
    self:Slider(T.anti, "BreakFor", "Thời gian nghỉ", nil, 10, 300, 5, "s", nil)
    self:Slider(T.anti, "HopWhenStuck", "Đổi server nếu kẹt", "0 = tắt", 0, 300, 10, "s", nil)

    self:Group(T.anti, "Phiên chơi")
    self:Toggle(T.anti, "AntiAFK", "Chống AFK", "Treo máy không bị đá", nil)
    self:Toggle(T.anti, "AutoRespawn", "Tự hồi sinh khi chết", nil, nil)
    self:Toggle(T.anti, "AutoRejoin", "Tự vào lại sau khi teleport", "Cần nhập link raw bên dưới", nil)
    self:Text(T.anti, "ScriptUrl", "Link raw GitHub của script (để auto chạy lại)", "https://raw.githubusercontent.com/...", nil)

    self:Hint(T.anti, "Không có cách chống ban tuyệt đối. Cách an toàn nhất: chế độ nín + giãn cách 1.5x + nghỉ 60 phút/lần, tránh kill aura lên người chơi và tránh farm 10 tiếng liên tục.")

    -------------------------------------------------------------------------
    -- ĐỒ HỌA
    -------------------------------------------------------------------------
    T.gfx = self:Tab("Đồ họa", "Giảm lag, tăng FPS, preset 1 chạm", "▣")

    self:Group(T.gfx, "Preset nhanh")
    self:Chips(T.gfx, "GfxPreset", "Chọn preset", { "Siêu nhẹ", "Cân bằng", "Đẹp" }, function(v)
        self:ApplyGfxPreset(v)
    end)

    self:Group(T.gfx, "Tùy chỉnh")
    self:Toggle(T.gfx, "NoShadows", "Tắt bóng + hiệu ứng sáng", "Nặng nhất trên máy yếu", function(v)
        self:ApplyShadows(v)
    end)
    self:Toggle(T.gfx, "NoParticles", "Tắt hạt / khói / tia", "Tắt toàn bộ ParticleEmitter", function(v)
        self:ApplyParticles(v)
    end)
    self:Toggle(T.gfx, "NoTextures", "Tắt texture / decal", nil, function(v)
        self:ApplyTextures(v)
    end)
    self:Toggle(T.gfx, "NoAccessories", "Ẩn phụ kiện người chơi", "Giảm draw call", function(v)
        self:ApplyAccessories(v)
    end)
    self:Slider(T.gfx, "FogDistance", "Tầm nhìn xa", "Thấp = ít phải vẽ", 300, 100000, 100, "m", function(v)
        self:ApplyFog(v)
    end)
    self:Slider(T.gfx, "FpsCap", "Giới hạn FPS", "0 = không giới hạn", 0, 240, 5, " FPS", function(v)
        self:SetFpsCap(v)
    end)

    self:Group(T.gfx, "Tự động")
    self:Toggle(T.gfx, "LowEnd", "Chế độ máy yếu", "Giảm tần suất quét + ESP", nil)
    self:Toggle(T.gfx, "AutoLowEnd", "Tự hạ đồ họa khi FPS < 18", nil, nil)
    self:Toggle(T.gfx, "AggressiveClean", "Dọn hiệu ứng mạnh tay", nil, function(v)
        if v then self:CleanEffects() end
    end)
    self:Button(T.gfx, "Dọn rác + hiệu ứng ngay", nil, function()
        self:CleanEffects()
    end)
    self:Button(T.gfx, "Khôi phục đồ họa mặc định", nil, function()
        self.Cfg.NoParticles = false
        self.Cfg.NoTextures = false
        self.Cfg.NoAccessories = false
        self.Cfg.NoShadows = false
        self:ApplyParticles(false)
        self:ApplyTextures(false)
        self:ApplyAccessories(false)
        self:ApplyShadows(false)
        self:SetQuality(10)
        self:SetFpsCap(0)
        self:Notify("Đã khôi phục đồ họa", "ok")
    end)

    -------------------------------------------------------------------------
    -- CÀI ĐẶT
    -------------------------------------------------------------------------
    T.set = self:Tab("Cài đặt", "Webhook, lưu cấu hình, gỡ script", "≡")

    self:Group(T.set, "Thông báo")
    self:Text(T.set, "Webhook", "Webhook Discord (rỗng = tắt)", "https://discord.com/api/webhooks/...", nil)
    self:Toggle(T.set, "HookFruit", "Webhook khi thấy trái", nil, nil)
    self:Toggle(T.set, "HookBoss", "Webhook khi boss xuất hiện", nil, nil)
    self:Toggle(T.set, "HookRaid", "Webhook khi raid xong", nil, nil)
    self:Button(T.set, "Gửi thử webhook", nil, function()
        if self.Cfg.Webhook == "" then
            self:Notify("Chưa nhập webhook", "warn")
        else
            self:SendWebhook("Test từ ZakaHub v" .. self.Version .. " • " .. LP.Name)
            self:Notify("Đã gửi thử", "ok")
        end
    end)

    self:Group(T.set, "Giao diện", "Thu phóng, thu gọn, thông báo")
    self:Slider(T.set, "GuiScale", "Tỉ lệ cửa sổ", "0.6 = nhỏ gọn, 1.6 = to rõ", 0.6, 1.6, 0.1, "x", function(v)
        if self.Gui and self.Gui.ApplyScale then self.Gui.ApplyScale(v) end
    end)
    self:Toggle(T.set, "ShowHints", "Hiện ghi chú hướng dẫn", "Tắt cho gọn", nil)
    self:Toggle(T.set, "ToastEnabled", "Hiện thông báo nổi", nil, nil)
    self:Toggle(T.set, "ConfirmStop", "Xác nhận 2 lần khi dừng tất cả", "Tránh bấm nhầm", nil)
    self:Slider(T.set, "AutoSaveEvery", "Tự lưu cấu hình mỗi", nil, 10, 180, 5, "s", nil)
    self:Button(T.set, "Thu gọn thành ô nhỏ", "Bấm vào ô Z để mở lại", function()
        if self.Gui and self.Gui.SetOpen then self.Gui.SetOpen(false) end
    end)
    self:Button(T.set, "Đưa giao diện về 100%", nil, function()
        if self.Gui and self.Gui.ApplyScale then self.Gui.ApplyScale(1) end
        self:Notify("Đã đưa tỉ lệ về 100%", "ok")
    end)

    self:Group(T.set, "An toàn", "Không đánh người trong danh sách + quay lại chỗ farm")
    self:Text(T.set, "Whitelist", "Danh sách KHÔNG đánh (cách nhau dấu phẩy)", "Tên bạn bè, VD: Minh, Nam", nil)
    self:Toggle(T.set, "AutoReturnSpot", "Tự quay lại chỗ farm sau khi chết", nil, nil)
    self:Button(T.set, "Lưu chỗ farm hiện tại", nil, function()
        self:SaveSpot()
    end)

    self:Group(T.set, "Sao lưu cấu hình", "Copy sang máy khác: Xuất → dán → Nhập")
    local cfgBox = mk("TextBox", {
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundColor3 = Color3.fromRGB(15, 19, 27),
        BorderSizePixel = 0,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Theme.muted,
        PlaceholderText = "Dán JSON cấu hình vào đây...",
        PlaceholderColor3 = Theme.dim,
        Text = "",
        TextWrapped = true,
        ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = T.set,
    })
    corner(cfgBox, 8)
    pad(cfgBox, 8, 6, 8, 6)
    self:Reg(T.set, cfgBox, "json cấu hình sao lưu")
    self:Button(T.set, "Xuất cấu hình (copy)", "Đưa JSON vào ô trên + clipboard", function()
        cfgBox.Text = self:ExportConfig()
        self:Notify("Đã xuất cấu hình", "ok")
    end)
    self:Button(T.set, "Nhập cấu hình từ ô trên", "Ghi đè cấu hình hiện tại", function()
        local ok, n = self:ImportConfig(cfgBox.Text)
        if ok then
            self:Notify("Đã nhập " .. tostring(n) .. " mục cấu hình", "ok")
        else
            self:Notify("JSON không hợp lệ", "err")
        end
    end, "primary")

    self:Group(T.set, "Code")
    self:Text(T.set, "Codes", "Danh sách code, cách nhau dấu phẩy", "VD: SUB2GAMERROBOT, KITT_RESET", nil)
    self:Button(T.set, "Nhập toàn bộ code", nil, function()
        self:RedeemCodes()
    end)
    self:Text(T.set, "AwakenKey", "Phím thức tỉnh trái", "F", nil)

    self:Group(T.set, "Cấu hình")
    self:Toggle(T.set, "AutoResume", "Tự chạy lại module sau khi load", nil, nil)
    self:Button(T.set, "LƯU CẤU HÌNH", "Ghi ra file trong thư mục executor", function()
        self:SaveConfig()
        self:Notify("Đã lưu cấu hình", "ok")
    end, "ok")
    self:Button(T.set, "Đưa về mặc định", nil, function()
        self:ResetConfig()
    end, "danger")

    self:Group(T.set, "Thông tin")
    local info = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 76),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.set,
    })
    corner(info, 9)
    stroke(info, Theme.line, 1, 0.5)
    local execName = "Unknown"
    pcall(function()
        if identifyexecutor then execName = identifyexecutor() end
    end)
    mk("TextLabel", {
        Size = UDim2.new(1, -20, 1, -12),
        Position = UDim2.fromOffset(11, 6),
        BackgroundTransparency = 1,
        Font = FONT,
        TextSize = 9.5,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Text = string.format(
            "ZakaHub v%s\nNgười chơi: %s\nExecutor: %s\nPlaceId: %s",
            self.Version, LP.Name, tostring(execName), tostring(game.PlaceId)
        ),
        Parent = info,
    })

    self:Group(T.set, "Nguy hiểm")
    self:Button(T.set, "DỪNG TẤT CẢ MODULE", nil, function()
        self:StopAll()
    end, "danger")
    self:Button(T.set, "GỠ SCRIPT (đóng bảng)", "Module cũng dừng theo", function()
        self:Notify("Đang gỡ ZakaHub...", "warn")
        task.wait(0.5)
        self:Unload()
    end, "danger")
    self:Hint(T.set, "Cấu hình lưu ở file ZakaHub_BloxFruits_v3.json trong thư mục executor. Xoá file đó = reset sạch.")

    self.Panels = T
    return T
end

---------------------------------------------------------------------------
-- 35.5 PANELS v4 — menu tách riêng, không nhồi hết vào một bảng
---------------------------------------------------------------------------
function Zaka:BuildPanels3()
    local T = self.Panels

    -------------------------------------------------------------------------
    -- ESP
    -------------------------------------------------------------------------
    T.esp = self:Tab("ESP", "Đồng hồ xuất hiện • màu phẩm chất • hồ sơ người chơi", "◉")

    self:Group(T.esp, "Vật thể trong map", "Bật cái nào hiện nhãn cái đó")
    self:Toggle(T.esp, "ESPFruit", "ESP trái ác quỷ", "Trái hiếm trở lên: tên 7 sắc cầu vồng, kèm số mét", nil)
    self:Toggle(T.esp, "ESPChest", "ESP rương", nil, nil)
    self:Toggle(T.esp, "ESPBoss", "ESP boss", "Kèm đồng hồ thời gian boss đã xuất hiện", nil)
    self:Toggle(T.esp, "ESPDrop", "ESP vật phẩm / vũ khí rơi", "Hiện tên + thời gian xuất hiện", nil)
    self:Toggle(T.esp, "ESPBone", "ESP xương", "Xương rơi khi farm skeleton", nil)
    self:Toggle(T.esp, "ESPNPC", "ESP NPC", nil, nil)

    self:Group(T.esp, "Người chơi", "Tên • level • icon vũ khí đang cầm • bounty")
    self:Toggle(T.esp, "ESPPlayer", "ESP người chơi", "Hiện cả melee / kiếm / trái / súng đang dùng", nil)
    self:Toggle(T.esp, "ESPPlayerInfo", "Hiện chi tiết người chơi", "Tắt = chỉ hiện tên + số mét cho nhẹ máy", nil)
    self:Slider(T.esp, "PlayerESPRange", "Tầm ESP người chơi", "Xa hơn = nặng hơn", 200, 10000, 200, " m", nil)

    self:Group(T.esp, "Đồng hồ & màu", "Thời gian xuất hiện + 7 sắc cầu vồng")
    self:Toggle(T.esp, "ESPTimer", "Hiện thời gian xuất hiện", "Boss / trái / vật phẩm hiếm: ⏱ 1m20s", nil)
    self:Toggle(T.esp, "ESPRainbow", "Trái hiếm trở lên: tên cầu vồng", "Trái thường vẫn màu bình thường", nil)
    self:Toggle(T.esp, "ESPDist", "Hiện số mét tới bản thân", nil, nil)
    self:Slider(T.esp, "ESPLimit", "Số nhãn tối đa", "Máy yếu để 30-40", 10, 200, 5, " nhãn", nil)
    self:Button(T.esp, "Xoá toàn bộ nhãn ESP", nil, function()
        self:ClearESP()
        self.SeenAt = {}
        self:Notify("Đã xoá nhãn ESP", "ok")
    end)
    self:Hint(T.esp, "Màu theo phẩm chất: trái thường = trắng, hiếm / legendary / mythical = 7 sắc cầu vồng đổi màu liên tục. Đồng hồ đếm từ lúc máy bạn nhìn thấy vật đó, không phải giờ spawn của server.")

    -------------------------------------------------------------------------
    -- ĐÁNH QUÁI
    -------------------------------------------------------------------------
    T.fight = self:Tab("Đánh quái", "Farm trên không, spam trái, combo, melee liên tục", "⚔")

    self:Group(T.fight, "Farm trên không", "Đánh 1 cái từng con → bay lên trời → đánh từ trên xuống")
    self:Toggle(T.fight, "AirFarm", "Bật farm trên không", "Áp dụng cho melee, kiếm và trái", function(v)
        if v then self:StartAirFarm() end
    end)
    self:Slider(T.fight, "AirHeight", "Độ cao bay", "Cao quá thì hitbox không tới", 20, 300, 5, " stud", nil)
    self:Toggle(T.fight, "AirGatherHit", "Gom quái trước khi bay", "TP sát từng con đánh 1 cái cho tụ lại", nil)
    self:Toggle(T.fight, "AirKeepHeight", "Giữ độ cao khi đánh", nil, nil)

    self:Group(T.fight, "Farm bằng trái ác quỷ", "Spam skill 1 → cuối, tự ngắm, hồi chiêu là dùng")
    self:Toggle(T.fight, "FruitFarm", "Bật farm bằng trái", nil, function(v)
        if v then self:StartFruitFarm() end
    end)
    self:Slider(T.fight, "FruitSkillCount", "Spam tới chiêu thứ", "Trái thường có 4 chiêu, thức tỉnh có 5", 1, 6, 1, "", nil)
    self:Toggle(T.fight, "FruitAimMode", "Tự ngắm vào quái", "Xoay camera + mặt về mục tiêu", nil)
    self:Slider(T.fight, "KeepRange", "Khoảng cách đứng đánh", nil, 3, 30, 1, " m", nil)

    self:Group(T.fight, "Melee đánh thường liên tục", "Không nghỉ, không chờ skill")
    self:Toggle(T.fight, "MeleeSpam", "Auto đánh thường liên tục", "Tự cầm melee và bấm M1 không dừng", function(v)
        if v then self:StartMeleeSpam() end
    end)
    self:Slider(T.fight, "M1Delay", "Nghỉ giữa 2 đòn", "0.1 = nhanh, dễ lỗi hitbox", 0.05, 1, 0.05, "s", nil)

    self:Group(T.fight, "Combo melee + trái + kiếm", "Đổi vũ khí liên tục trong một đòn")
    self:Toggle(T.fight, "ComboMode", "Bật combo", nil, function(v)
        if v then self:StartCombo() end
    end)
    self:Text(T.fight, "ComboOrder", "Thứ tự vũ khí trong combo", "Melee,Fruit,Sword", nil)

    self:Group(T.fight, "Ghim tâm mục tiêu", "Khóa vào 1 con / 1 người và bám theo")
    self:Toggle(T.fight, "TargetLock", "Ghim tâm", nil, function(v)
        if v then self:StartTargetLock() end
    end)
    self:Text(T.fight, "LockName", "Tên mục tiêu cần ghim", "VD: Bandit hoặc tên người chơi", nil)
    self:Toggle(T.fight, "LockTP", "TP bám theo mục tiêu", "Tắt = chỉ xoay tâm", nil)
    self:Button(T.fight, "Ghim mục tiêu gần nhất", "Lấy con quái gần bạn nhất", function()
        local m = self:NearestMob(self.Cfg.FarmRadius or 1200)
        if m then
            self.Cfg.LockName = m.name
            self:Notify("Đã ghim: " .. m.name, "ok")
        else
            self:Notify("Không thấy quái quanh đây", "warn")
        end
    end)

    self:Group(T.fight, "Tốc độ & dame thật", "Nhanh nhưng phải trừ máu thật")
    self:Chips(T.fight, "FarmSpeed", "Chế độ farm", {
        { label = "Nhanh", value = "fast" },
        { label = "Cân bằng", value = "mid" },
        { label = "An toàn", value = "safe" },
    }, function(v)
        if v == "fast" then
            self.Cfg.M1Delay = 0.09
            self.Cfg.SkillDelay = 0.12
            self.Cfg.SkillCooldown = 0.9
            self.Cfg.Stealth = false
        elseif v == "mid" then
            self.Cfg.M1Delay = 0.14
            self.Cfg.SkillDelay = 0.2
            self.Cfg.SkillCooldown = 1.1
        else
            self.Cfg.M1Delay = 0.25
            self.Cfg.SkillDelay = 0.35
            self.Cfg.SkillCooldown = 1.5
            self.Cfg.Stealth = true
        end
        self:RepaintKey("M1Delay", true)
        self:RepaintKey("SkillDelay", true)
        self:RepaintKey("SkillCooldown", true)
        self:RepaintKey("Stealth", true)
        self:Notify("Đã đổi tốc độ farm: " .. tostring(v), "info")
    end)
    self:Toggle(T.fight, "RealDamageCheck", "Kiểm tra dame thật", "Không trừ máu thì đổi vũ khí, tránh đánh suông", nil)
    self:Slider(T.fight, "FarmRadius", "Bán kính tìm quái", nil, 100, 4000, 50, " m", nil)
    self:Slider(T.fight, "HPStop", "Dừng khi máu dưới", nil, 0, 90, 5, "%", nil)
    self:Button(T.fight, "Test dame 1 con gần nhất", "Kiểm tra có trừ máu thật không", function()
        local m = self:NearestMob(self.Cfg.FarmRadius or 1200)
        if not m then
            self:Notify("Không thấy quái", "warn")
            return
        end
        task.spawn(function()
            local res, swings = self:KillTargetPro({ model = m.model, part = m.part, hum = m.hum, name = m.name }, 4)
            self:Notify("Test: " .. tostring(res) .. " • " .. tostring(swings) .. " cú", res == "dead" and "ok" or "warn")
        end)
    end, "primary")
    self:Hint(T.fight, "Farm trên không = gom quái bằng TP rồi đánh từ trên xuống, hợp với trái và kiếm. Nếu quái không mất máu: tăng 'Khoảng cách đứng đánh' lên 10-14, kiểm tra đã cầm đúng vũ khí chưa.")

    -------------------------------------------------------------------------
    -- NGƯỜI CHƠI
    -------------------------------------------------------------------------
    T.players = self:Tab("Người chơi", "TP, săn, bounty, đi theo, danh sách server", "☺")

    self:Group(T.players, "Server hiện tại", "Đếm người + hồ sơ từng người")
    local plCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 96),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.players,
    })
    corner(plCard, 9)
    stroke(plCard, Theme.line, 1, 0.5)
    local plLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -12),
        Position = UDim2.fromOffset(9, 6),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "Bấm 'Quét server' để xem danh sách",
        Parent = plCard,
    })
    self:Button(T.players, "Quét server", "Đếm số người + level + bounty + vũ khí", function()
        local lines = {}
        table.insert(lines, "Tổng: " .. tostring(#Players:GetPlayers()) .. " người")
        for _, snap in ipairs(self:PlayerCacheRefresh()) do
            table.insert(lines, string.format("%s • Lv %d • ☠%s • %s",
                tostring(snap.name), snap.level or 0, tostring(snap.bountyText),
                tostring(snap.sword or snap.fruit or snap.melee or snap.gun or "?")))
        end
        plLbl.Text = table.concat(lines, "\n")
        self:LogLine("Server có " .. tostring(#Players:GetPlayers()) .. " người chơi")
    end, "primary")

    self:Group(T.players, "TP & săn người chơi", "Chỉ dùng ở server của bạn")
    self:Button(T.players, "TP tới người gần nhất", nil, function()
        local snap = self:NearestPlayer(100000)
        if snap then
            self:TP(snap.pos, true)
            self:Notify("TP tới " .. snap.name, "ok")
        else
            self:Notify("Server không có người khác", "warn")
        end
    end)
    self:Text(T.players, "TPPlayer", "TP theo tên người chơi", "Nhập tên rồi Enter", function(v)
        if v and v ~= "" then self:TPToPlayer(v) end
    end)
    self:Toggle(T.players, "HuntPlayers", "Săn người chơi", "TP tới và đánh liên tục", function(v)
        if v then self:StartHunt() end
    end)
    self:Toggle(T.players, "HuntSkipFriends", "Bỏ qua bạn bè", nil, nil)
    self:Slider(T.players, "PvPRadius", "Bán kính tìm người chơi", nil, 50, 5000, 50, " m", nil)
    self:Toggle(T.players, "BountyHunt", "Chỉ săn người có bounty", nil, nil)
    self:Slider(T.players, "BountyMin", "Bounty tối thiểu", nil, 0, 50000000, 100000, "", nil)

    self:Group(T.players, "Đi theo người chơi", "Bám đuôi, giữ khoảng cách")
    self:Toggle(T.players, "FollowPlayer", "Bật đi theo", nil, function(v)
        if v then self:StartFollow() end
    end)
    self:Text(T.players, "FollowName", "Tên người cần đi theo", "Rỗng = người gần nhất", nil)
    self:Slider(T.players, "FollowGap", "Khoảng cách giữ", nil, 3, 60, 1, " m", nil)

    -------------------------------------------------------------------------
    -- BOSS & BIỂN
    -------------------------------------------------------------------------
    T.boss = self:Tab("Boss & Biển", "Đồng hồ boss, TP boss, sea beast", "☠")

    self:Group(T.boss, "Boss", "Thời gian + TP săn")
    self:Toggle(T.boss, "ESPBoss", "ESP boss + đồng hồ", nil, nil)
    self:Toggle(T.boss, "BossTimer", "Ước lượng hồi sinh trên ESP", "Hiện 'hồi ~Xm' cho boss có mốc", nil)
    self:Toggle(T.boss, "BossWatch", "Báo khi boss xuất hiện", "Thông báo + webhook", nil)
    self:Toggle(T.boss, "BossTP", "Auto TP săn boss", "Bay tới boss gần nhất và đánh", function(v)
        if v then self:StartBossTP() end
    end)
    self:Toggle(T.boss, "AutoBoss", "Auto boss cũ (đánh từ xa)", nil, function(v)
        if v then self:StartBoss() end
    end)
    self:Button(T.boss, "TP tới boss gần nhất", nil, function()
        local w = self:WorldData()
        if #w.bosses == 0 then
            self:Notify("Không thấy boss trong map này", "warn")
            return
        end
        self:TP(w.bosses[1].pos, true)
        self:Notify("TP tới boss: " .. w.bosses[1].name, "ok")
    end, "primary")
    self:Button(T.boss, "Quét boss + thời gian xuất hiện", nil, function()
        local w = self:WorldData()
        if #w.bosses == 0 then
            self:Notify("Không thấy boss", "warn")
            return
        end
        for _, b in ipairs(w.bosses) do
            local key = "boss_" .. tostring(b.obj)
            local age = self.SeenAt[key] and (os.clock() - self.SeenAt[key]) or 0
            self:LogLine(string.format("%s • đã thấy %s • cách %dm", b.name, self:FmtClock(age),
                math.floor((b.pos - (self:HRP() and self:HRP().Position or Vector3.zero)).Magnitude)))
        end
        self:Notify("Đã ghi " .. tostring(#w.bosses) .. " boss vào Nhật ký", "ok")
    end)

    self:Group(T.boss, "Biển / sea beast", "Săn quái biển và tàu")
    self:Toggle(T.boss, "SeaHunt", "Săn sea beast", "TP tới sea beast gần nhất", function(v)
        if v then self:StartSeaHunt() end
    end)
    self:Slider(T.boss, "SeaRadius", "Bán kính tìm sea beast", nil, 500, 20000, 500, " m", nil)
    self:Toggle(T.boss, "SeaFarm", "Farm sea cũ", nil, function(v)
        if v then self:StartSeaFarm() end
    end)
    self:Button(T.boss, "Bay ra biển", "Bay lên mặt nước để đi thuyền", function()
        self:TPSea()
    end)

    -------------------------------------------------------------------------
    -- RAID
    -------------------------------------------------------------------------
    T.raid = self:Tab("Raid", "Đảo này xong → bay sang đảo kế → cuối raid nâng trái", "◇")

    self:Group(T.raid, "Raid pro", "Tự bấm máy raid, dọn từng đảo, sang đảo tiếp")
    self:Toggle(T.raid, "RaidPro", "Bật raid pro", nil, function(v)
        if v then self:StartRaidPro() end
    end)
    self:Toggle(T.raid, "RaidIslandHop", "Tự sang đảo tiếp theo", "Hết quái → tìm cổng/prompt đảo kế", nil)
    self:Toggle(T.raid, "RaidFruitBoost", "Cuối raid nâng cấp trái", "Bấm F + remote nâng trái, rồi dừng", nil)
    self:Button(T.raid, "Vào raid ngay (1 lần)", nil, function()
        self:RaidStep(true)
    end, "primary")
    self:Button(T.raid, "Nâng trái ngay (bấm F)", nil, function()
        self:RaidFruitBoost()
    end)
    self:Group(T.raid, "Raid cũ")
    self:Toggle(T.raid, "RaidLoop", "Auto raid lặp", nil, function(v)
        if v then self:StartRaidLoop() end
    end)
    self:Hint(T.raid, "Raid pro dựa vào prompt thật trong map (Next / Island / Continue). Nếu game đổi tên nút, bấm tay 1 lần rồi bật lại. Chip raid phải có sẵn trong túi.")

    -------------------------------------------------------------------------
    -- BẢN ĐỒ
    -------------------------------------------------------------------------
    T.map = self:Tab("Bản đồ", "TP đảo kiểu bay trên trời • ra biển", "▤")

    self:Group(T.map, "TP theo tên", "Nhập tên đảo bất kỳ")
    self:Text(T.map, "MapName", "Tên đảo", "VD: Hydra, Castle, Great Tree", function(v)
        if v and v ~= "" then self:TPIslandByName(v) end
    end)
    self:Button(T.map, "TP ra biển / bay lên", nil, function()
        self:TPSea()
    end)
    self:Button(T.map, "Bay ra biển (bật Fly luôn)", "Đi trên mặt nước bằng fly tốc độ thấp", function()
        local hum = self:Hum()
        if hum then hum.PlatformStand = false end
        self.Cfg.Fly = true
        self:RepaintKey("Fly")
        self:StartFly()
        task.wait(0.2)
        self:TPSea()
        self:Notify("Đã bật Fly — kéo cần để bay trên biển", "ok")
    end)
    self:Slider(T.map, "AirHeight", "Độ cao khi bay tới đảo", nil, 20, 300, 5, " stud", nil)

    local function islandButtons(sea, title)
        self:Group(T.map, title, "TP tới đảo, tự bay trên trời rồi hạ xuống")
        for i, isl in ipairs(self.Islands) do
            if isl.sea == sea then
                self:Button(T.map, isl.name, nil, function()
                    self:TPIsland(i)
                end)
            end
        end
    end
    islandButtons(1, "Biển 1 (First Sea)")
    islandButtons(2, "Biển 2 (Second Sea)")
    islandButtons(3, "Biển 3 (Third Sea)")

    -------------------------------------------------------------------------
    -- TIỆN ÍCH
    -------------------------------------------------------------------------
    T.util = self:Tab("Tiện ích", "Code, quest hiếm, nâng vũ khí, farm xương", "✧")

    self:Group(T.util, "Auto code", "Tự bỏ qua code hết hạn / đã dùng")
    self:Toggle(T.util, "AutoCode", "Nhập code tự động", "Chạy 1 lần, tự lưu code đã dùng", function(v)
        if v then self:AutoCodeStep() end
    end)
    self:Text(T.util, "Codes", "Code thêm (cách nhau dấu phẩy)", "TENCODE hoặc TENCODE|2026-12-31", nil)
    self:Button(T.util, "Xem danh sách code + hạn", nil, function()
        local n = 0
        for _, c in ipairs(self.CodeList) do
            local state = self:CodeExpired(c.exp) and "HẾT HẠN" or "còn dùng"
            self:LogLine(string.format("%s • %s • %s", c.code, tostring(c.exp or "?"), state))
            n = n + 1
        end
        self:Notify("Có " .. n .. " code trong danh sách (xem Nhật ký)", "info")
    end)

    self:Group(T.util, "Quest hiếm / quest ẩn", "Tìm prompt rare / hidden / cursed")
    self:Toggle(T.util, "AutoRareQuest", "Auto nhận quest hiếm", nil, function(v)
        if v then self:StartRareQuest() end
    end)
    self:Text(T.util, "RareQuestList", "Từ khóa quest cần tìm", "Rare,Hidden,Cursed,Legendary", nil)

    self:Group(T.util, "Nâng cấp vũ khí", "Bấm Blacksmith / bảng nâng cấp")
    self:Toggle(T.util, "AutoWeaponUpgrade", "Auto nâng cấp vũ khí", nil, function(v)
        if v then self:StartUpgrade() end
    end)
    self:Text(T.util, "UpgradeKeywords", "Từ khóa NPC nâng cấp", "Blacksmith,Upgrade", nil)

    self:Group(T.util, "Farm xương", "Xương rơi từ skeleton / zombie")
    self:Toggle(T.util, "BoneFarm", "Auto farm xương", "Đánh mob rơi xương + nhặt xương", function(v)
        if v then self:StartBones() end
    end)

    self:Group(T.util, "Chống lag / chống văng", "Dọn hiệu ứng + bộ nhớ")
    self:Toggle(T.util, "CrashGuardPro", "Chống lag / văng nâng cao", "FPS thấp tự hạ đồ họa", nil)
    self:Slider(T.util, "ClearMemoryEvery", "Dọn bộ nhớ mỗi", "0 = tắt", 0, 60, 5, " phút", nil)
    self:Button(T.util, "Dọn rác ngay", nil, function()
        self:CleanEffects()
        collectgarbage("collect")
        self:Notify("Đã dọn hiệu ứng + bộ nhớ", "ok")
    end)

    self.Panels = T
    return T
end

---------------------------------------------------------------------------
-- 35.6 PANELS v4.2 — người bán + trăng tròn
---------------------------------------------------------------------------
function Zaka:BuildPanels4()
    local T = self.Panels

    T.vendor = self:Tab("Người bán", "Dò chỗ bán haki / vật phẩm đặc biệt • trăng tròn", "◍")

    self:Group(T.vendor, "Mở shop", "Bấm là tự TP tới người bán + mở bảng bán")
    self:Button(T.vendor, "Mở shop trái ác quỷ", "Blox Fruit Dealer", function()
        self:OpenShopKind("fruit")
    end, "primary")
    self:Button(T.vendor, "Mở shop kiếm", "Sword / Blade Dealer", function()
        self:OpenShopKind("sword")
    end)
    self:Button(T.vendor, "Mở shop súng", "Gun Dealer", function()
        self:OpenShopKind("gun")
    end)
    self:Button(T.vendor, "Mở shop melee / võ", "Martial arts / fighting style", function()
        self:OpenShopKind("melee")
    end)
    self:Button(T.vendor, "Mở shop haki", "Haki / Ability Dealer", function()
        self:OpenShopKind("haki")
    end)
    self:Button(T.vendor, "Xem shop đang mở bán gì", "Đọc chữ trên bảng shop", function()
        local items = self:ShopNow()
        if #items == 0 then
            self:Notify("Chưa có shop nào mở hoặc shop trống", "warn")
            return
        end
        local shown = {}
        for i, t in ipairs(items) do
            if i > 10 then break end
            table.insert(shown, t)
        end
        self:Notify("Shop: " .. table.concat(shown, " • "), "info")
        for _, t in ipairs(shown) do self:LogLine("shop: " .. tostring(t)) end
    end)

    self:Group(T.vendor, "Người bán haki", "Buso / Ken / Geppo / Soru")
    local hakiCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.vendor,
    })
    corner(hakiCard, 9)
    stroke(hakiCard, Theme.line, 1, 0.5)
    local hakiLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -10),
        Position = UDim2.fromOffset(9, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "Bấm 'Dò người bán haki' để quét map",
        Parent = hakiCard,
    })
    self:Button(T.vendor, "Dò người bán haki", "Quét NPC bán haki trong map hiện tại", function()
        local list = self:ScanVendors("haki")
        if #list == 0 then
            hakiLbl.Text = "Không thấy người bán haki ở map này"
            self:Notify("Không thấy người bán haki — thử đổi biển/đảo", "warn")
            return
        end
        local lines = {}
        for i, v in ipairs(list) do
            if i > 5 then break end
            table.insert(lines, string.format("%s • %dm", v.name, math.floor(v.dist)))
        end
        hakiLbl.Text = table.concat(lines, "\n")
        self:Notify("Thấy " .. tostring(#list) .. " chỗ bán haki", "ok")
    end, "primary")
    self:Button(T.vendor, "TP tới người bán haki gần nhất", "Bay tới và bấm mở shop", function()
        self:TPVendor("haki")
    end)

    self:Group(T.vendor, "Vật phẩm đặc biệt / khó tìm", "Peddler, trader, shop sự kiện, đồ hiếm")
    local specCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.vendor,
    })
    corner(specCard, 9)
    stroke(specCard, Theme.line, 1, 0.5)
    local specLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -10),
        Position = UDim2.fromOffset(9, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "Bấm 'Dò vật phẩm đặc biệt' để quét map",
        Parent = specCard,
    })
    self:Button(T.vendor, "Dò vật phẩm đặc biệt", "Peddler / trader / shop sự kiện / đồ hiếm", function()
        local list = self:ScanVendors("special")
        if #list == 0 then
            specLbl.Text = "Không thấy người bán đặc biệt ở map này"
            self:Notify("Không thấy người bán đặc biệt", "warn")
            return
        end
        local lines = {}
        for i, v in ipairs(list) do
            if i > 6 then break end
            table.insert(lines, string.format("%s • %dm", v.name, math.floor(v.dist)))
        end
        specLbl.Text = table.concat(lines, "\n")
        self:Notify("Thấy " .. tostring(#list) .. " chỗ bán đặc biệt", "ok")
    end, "primary")
    self:Button(T.vendor, "TP tới chỗ bán đặc biệt gần nhất", nil, function()
        self:TPVendor("special")
    end)

    self:Group(T.vendor, "Kiếm hiếm", "Mở shop người bán kiếm rồi đọc xem đang bán kiếm gì")
    local swordCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.vendor,
    })
    corner(swordCard, 9)
    stroke(swordCard, Theme.line, 1, 0.5)
    local swordLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -10),
        Position = UDim2.fromOffset(9, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9,
        TextColor3 = Theme.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "Bấm 'Dò kiếm hiếm' — script sẽ TP tới từng người bán kiếm, mở shop và đọc tên kiếm",
        Parent = swordCard,
    })
    self:Button(T.vendor, "Dò kiếm hiếm", "TP tới tối đa 4 người bán kiếm, mở shop, đọc món đang bán", function()
        local r = self:ScanSwordVendors(4)
        if #r.vendors == 0 then
            swordLbl.Text = "Không thấy người bán kiếm ở map này"
            self:Notify("Không thấy người bán kiếm — sang đảo khác thử lại", "warn")
            return
        end
        local lines = { "Người bán kiếm: " .. tostring(#r.vendors) }
        for i, v in ipairs(r.vendors) do
            if i > 4 then break end
            table.insert(lines, string.format("• %s — %dm", v.name, math.floor(v.dist)))
        end
        if #r.hits > 0 then
            for _, h in ipairs(r.hits) do
                table.insert(lines, "★ " .. tostring(h.vendor.name) .. ": " .. table.concat(h.swords, ", "))
            end
        else
            table.insert(lines, "Không thấy kiếm hiếm trong shop đã mở")
        end
        swordLbl.Text = table.concat(lines, "\n")
        self:Notify(#r.hits > 0 and ("Có kiếm hiếm: " .. table.concat(r.hits[1].swords, ", ")) or "Không thấy kiếm hiếm", #r.hits > 0 and "ok" or "warn")
    end, "primary")
    self:Button(T.vendor, "Mở người bán kiếm gần nhất", "TP + bấm mở shop, không quét toàn map", function()
        local list = self:ScanVendors("sword")
        if #list == 0 then
            self:Notify("Không thấy người bán kiếm", "warn")
            return
        end
        self:OpenVendor(list[1])
        task.wait(0.8)
        local swords = self:RareSwordsInShop()
        if #swords > 0 then
            swordLbl.Text = "Kiếm hiếm: " .. table.concat(swords, ", ")
            self:Notify("Có: " .. table.concat(swords, ", "), "ok")
        else
            swordLbl.Text = "Shop " .. tostring(list[1].name) .. " không có kiếm hiếm"
        end
    end)
    self:Toggle(T.vendor, "SwordWatch", "Tự dò kiếm hiếm mỗi 15s", "Chạy nền, hơi nặng máy", function(v)
        if v then self:StartSwordWatch() end
    end)
    self:Toggle(T.vendor, "SwordAutoOpen", "Tự mở shop khi dò", "Tắt = chỉ liệt kê vị trí", nil)
    self:Text(T.vendor, "RareSwordList", "Thêm tên kiếm hiếm muốn theo dõi", "VD: Dark Blade, Yama", nil)

    self:Group(T.vendor, "Tự động dò", "Chạy nền, không cần bấm")
    self:Toggle(T.vendor, "VendorWatch", "Tự dò người bán haki", "Quét lại mỗi vài giây", function(v)
        if v then self:StartVendorWatch() end
    end)
    self:Toggle(T.vendor, "VendorAutoTP", "Tự TP tới khi phát hiện", "Chỉ TP khi ở xa", nil)
    self:Slider(T.vendor, "VendorInterval", "Giãn cách quét", "Thấp = nặng máy hơn", 4, 30, 2, "s", nil)

    self:Group(T.vendor, "Trăng tròn", "Phát hiện + tự chạy tới Kitsune Island")
    local moonCard = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = T.vendor,
    })
    corner(moonCard, 9)
    stroke(moonCard, Theme.line, 1, 0.5)
    local moonLbl = mk("TextLabel", {
        Size = UDim2.new(1, -18, 1, -8),
        Position = UDim2.fromOffset(9, 4),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 9.5,
        TextColor3 = Theme.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Text = "Bấm 'Kiểm tra ngay'",
        Parent = moonCard,
    })
    self:Button(T.vendor, "Kiểm tra trăng ngay", "Đọc giờ trong game + dấu hiệu trăng tròn", function()
        local m = self:MoonState()
        moonLbl.Text = string.format("%s • giờ %.1fh • %s",
            m.full and "TRĂNG TRÒN" or "chưa tròn", m.clock, m.why ~= "" and m.why or "không có dấu hiệu")
        self:Notify(m.full and "Đang là trăng tròn!" or "Chưa phải trăng tròn", m.full and "ok" or "info")
    end, "primary")
    self:Toggle(T.vendor, "MoonWatch", "Theo dõi trăng tròn", "Báo + webhook khi trăng lên", function(v)
        if v then self:StartMoonWatch() end
    end)
    self:Toggle(T.vendor, "MoonAutoTP", "Trăng tròn thì tự TP tới Kitsune", nil, nil)
    self:Button(T.vendor, "TP tới Kitsune Island", nil, function()
        local k = self:FindWorkspace("Kitsune")
        if #k > 0 then
            self:TP(k[1].pos + Vector3.new(0, self.Cfg.AirHeight or 95, 0), true)
            self:Notify("TP tới " .. k[1].name, "ok")
        else
            self:Notify("Map này không có Kitsune Island", "warn")
        end
    end)
    self:Hint(T.vendor, "Trăng tròn nhận biết theo 3 dấu hiệu: thuộc tính FullMoon của Lighting, vật thể tên 'Full Moon/Moon' trong map, và giờ đêm 22h–2h. Game đổi cơ chế thì chỉnh từ khoá trong code là được.")

    self.Panels = T
    return T
end

---------------------------------------------------------------------------
-- 36. START
---------------------------------------------------------------------------
local ok, err = pcall(function()
    Zaka:LoadConfig()
    Zaka:Init()
end)

if not ok then
    warn("ZakaHub start error: " .. tostring(err))
    if Zaka.Notify then
        pcall(function() Zaka:Notify("Lỗi khởi động: " .. tostring(err), "err") end)
    end
end

return Zaka
