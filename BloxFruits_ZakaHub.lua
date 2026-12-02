--[[
================================================================================
  ZakaHub  •  Blox Fruits  •  Delta (Android)
  v1.1  —  bản đầy đủ module + farm theo vũ khí (trái/kiếm/súng/melee)

  Cách dùng: mở Delta -> Script Hub / Editor -> dán toàn bộ file này -> Execute.
  File này chạy độc lập, không cần loadstring từ internet.

  Ghi chú kỹ thuật:
  - Toàn bộ tương tác đi qua remotes thật của game (CommF_ / CommE_).
  - Không hard-code toạ độ map: mọi thứ tìm mob/chest theo object trong workspace,
    nên script không chết khi map update.
  - Mọi lời gọi remote đều đi qua bộ rate-limit + humanize (chống ban tầng hành vi).
================================================================================
]]

---------------------------------------------------------------------------
-- 0. GUARD
---------------------------------------------------------------------------
if _G.ZakaHub_Loaded and type(_G.ZakaHub) == "table" and _G.ZakaHub.Unload then
    pcall(function() _G.ZakaHub:Unload() end)
    task.wait(0.3)
end

if not (task and task.wait) then
    task = {}
    task.wait = wait
    task.spawn = spawn
    task.delay = delay
end

repeat
    task.wait(0.2)
until game:IsLoaded()

---------------------------------------------------------------------------
-- 1. SERVICES
---------------------------------------------------------------------------
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")

local LP = Players.LocalPlayer

local cloneref = cloneref or function(o) return o end
local function genv()
    if getgenv then return getgenv() end
    return _G
end

local firetouch = firetouchinterest or rawget(genv(), "firetouchinterest")
local VirtualUser = game:GetService("VirtualUser")

local unpack = table.unpack or unpack

---------------------------------------------------------------------------
-- 2. CORE OBJECT
---------------------------------------------------------------------------
local Zaka = {}
Zaka.Version = "1.1"
Zaka.Flags = {}
Zaka.Log = {}
Zaka.Connections = {}
Zaka.Gui = {}
Zaka.MobCache = { t = 0, list = {} }
Zaka.ObjectCache = { t = 0, list = {} }
Zaka.QuestIdx = 1
Zaka.LastQuestAt = 0
Zaka.LastMobSeen = 0
Zaka.StartTime = os.clock()
Zaka.ActiveTime = 0

genv().ZakaHub = Zaka
_G.ZakaHub_Loaded = true
_G.ZakaHub = Zaka

math.randomseed(os.time() % 100000)

---------------------------------------------------------------------------
-- 3. CONFIG
---------------------------------------------------------------------------
Zaka.Config = {
    DelayMul = 1.0,        -- hệ số giãn cách (1 = bình thường, 2 = chậm/nín hơn)
    Stealth = false,       -- chế độ nín: TP ngắn, delay dài, không aura lên người
    SlowTP = false,        -- TP từng chặng thay vì nhảy thẳng
    DragMob = true,        -- kéo mob về chỗ mình (farm nhanh hơn)
    Jitter = true,         -- lệch toạ độ ngẫu nhiên vài stud
    AuraPlayers = false,   -- đánh cả người chơi (mặc định TẮT cho an toàn)
    AuraRadius = 30,
    SpeedValue = 40,
    Webhook = "",
    BreakEvery = 0,        -- phút, 0 = tắt
    BreakFor = 45,         -- giây nghỉ
    HPStop = 30,           -- % máu, dưới mức này tạm dừng farm
    HopWhenStuck = 0,      -- giây không tìm thấy mob -> hop (0 = tắt)
    QuestName = "",        -- ép tên quest thủ công (rỗng = tự chọn)
    FruitWatch = "Kitsune,Dragon,Leopard,Dough,Venom,Shadow,Control,Spirit,Mammoth,T-Rex",
    ToolName = "",         -- tên vũ khí để luyện mastery
    StatsOrder = "Melee,Defense,Sword,Gun,Blox Fruit",
    Codes = "",            -- danh sách code, cách nhau dấu phẩy
    -- Hệ vũ khí (farm bằng trái / kiếm / súng / melee)
    WeaponType = "Fruit",  -- Fruit | Sword | Gun | Melee
    WeaponName = "",       -- ép tên vũ khí (rỗng = tự lấy cây đầu tiên cùng loại)
    SkillKeys = "Z,X,C,V", -- phím skill bấm lần lượt
    SkillDelay = 0.35,     -- nghỉ giữa 2 skill (giây)
    SkillCooldown = 1.2,   -- hồi tối thiểu cho mỗi phím (giây)
    M1Delay = 0.2,         -- nghỉ giữa 2 đòn đánh thường
    UseSkills = true,
    UseM1 = true,
    AwakenKey = "F",       -- phím thức tỉnh trái
    FarmQuestMob = true,   -- ưu tiên mob của quest đang nhận
    -- Hack hot
    SniperHopAfter = 0,    -- giây không thấy trái mục tiêu -> hop (0 = tắt)
    KenRadius = 40,
    SavedModules = {},
}

local CFG_FILE = "ZakaHub_BloxFruits.json"

function Zaka:SaveConfig()
    if not writefile then return end
    pcall(function()
        writefile(CFG_FILE, HttpService:JSONEncode(self.Config))
    end)
end

function Zaka:LoadConfig()
    if not (readfile and isfile) then return end
    pcall(function()
        if isfile(CFG_FILE) then
            local raw = readfile(CFG_FILE)
            local data = HttpService:JSONDecode(raw)
            for k, v in pairs(data) do
                if self.Config[k] ~= nil and type(self.Config[k]) == type(v) then
                    self.Config[k] = v
                end
            end
        end
    end)
end

Zaka:LoadConfig()

---------------------------------------------------------------------------
-- 4. LOG / NOTIFY
---------------------------------------------------------------------------
function Zaka:LogLine(text)
    local line = string.format("[%s] %s", os.date("%H:%M:%S"), tostring(text))
    table.insert(self.Log, line)
    if #self.Log > 300 then table.remove(self.Log, 1) end
    if self.Gui and self.Gui.LogBox then
        pcall(function()
            self.Gui.LogBox.Text = table.concat(self.Log, "\n", math.max(1, #self.Log - 40))
        end)
    end
end

function Zaka:Notify(text, hold)
    self:LogLine(text)
    if not (self.Gui and self.Gui.ToastHolder) then return end
    local holder = self.Gui.ToastHolder
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(300, 0)
    frame.AutomaticSize = Enum.AutomaticSize.Y
    frame.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    frame.BackgroundTransparency = 0.05
    frame.BorderSizePixel = 0
    frame.Parent = holder

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0, 200, 255)
    stroke.Thickness = 1
    stroke.Transparency = 0.4
    stroke.Parent = frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 7)
    pad.PaddingBottom = UDim.new(0, 7)
    pad.PaddingLeft = UDim.new(0, 10)
    pad.PaddingRight = UDim.new(0, 10)
    pad.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 0)
    label.AutomaticSize = Enum.AutomaticSize.Y
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextColor3 = Color3.fromRGB(230, 240, 255)
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = tostring(text)
    label.Parent = frame

    task.delay(hold or 6, function()
        pcall(function()
            TS:Create(frame, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
            TS:Create(label, TweenInfo.new(0.35), { TextTransparency = 1 }):Play()
            task.wait(0.4)
            frame:Destroy()
        end)
    end)
end

---------------------------------------------------------------------------
-- 5. UTIL — NHÂN VẬT / REMOTE / DI CHUYỂN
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
    if not h then return 0 end
    if h.MaxHealth <= 0 then return 0 end
    return (h.Health / h.MaxHealth) * 100
end

function Zaka:Level()
    local ok, v = pcall(function() return LP.Data.Level.Value end)
    if ok and type(v) == "number" then return v end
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
    local ok, v = pcall(function() return LP.Data.Points.Value end)
    if ok and type(v) == "number" then return v end
    return 0
end

function Zaka:Beli()
    local ok, v = pcall(function() return LP.Data.Beli.Value end)
    if ok and type(v) == "number" then return v end
    return 0
end

function Zaka:Remotes()
    return RS:FindFirstChild("Remotes")
end

local remoteStamp = {}

function Zaka:Invoke(key, ...)
    local remotes = self:Remotes()
    local cf = remotes and remotes:FindFirstChild("CommF_")
    if not cf then return nil end
    local now = os.clock()
    local minGap = 0.35 * (self.Config.DelayMul or 1)
    if remoteStamp[key] and now - remoteStamp[key] < minGap then
        task.wait(minGap - (now - remoteStamp[key]))
    end
    remoteStamp[key] = os.clock()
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
    local mul = self.Config.DelayMul or 1
    local t = base + math.random() * (extra or 0)
    task.wait(t * mul)
end

function Zaka:TP(pos)
    local hrp = self:HRP()
    if not hrp then return false end
    local jitter = Vector3.zero
    if self.Config.Jitter then
        jitter = Vector3.new(math.random(-2, 2), 0, math.random(-2, 2))
    end
    local target = Vector3.new(pos.X, pos.Y + 3, pos.Z) + jitter

    local maxStep = 900
    if self.Config.SlowTP then maxStep = 350 end
    if self.Config.Stealth then maxStep = math.min(maxStep, 260) end

    local guard = 0
    while guard < 40 do
        guard = guard + 1
        hrp = self:HRP()
        if not hrp then return false end
        local cur = hrp.Position
        local delta = target - cur
        local dist = delta.Magnitude
        if dist <= maxStep then
            hrp.CFrame = CFrame.new(target)
            return true
        end
        local step = cur + delta.Unit * maxStep
        hrp.CFrame = CFrame.new(step)
        task.wait(0.05 + math.random() * 0.1)
    end
    return false
end

function Zaka:TPToPart(part)
    if not part then return false end
    local ok, pos = pcall(function() return part.Position end)
    if not ok then return false end
    return self:TP(pos)
end

function Zaka:Touch(part)
    local hrp = self:HRP()
    if not (hrp and part) then return false end
    if firetouch then
        local ok = pcall(function()
            firetouch(hrp, part, 0)
            task.wait()
            firetouch(hrp, part, 1)
        end)
        return ok
    end
    return false
end

function Zaka:Attack()
    local char = self:Char()
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)
end

---------------------------------------------------------------------------
-- 6. UTIL — QUÉT ĐỐI TƯỢNG
---------------------------------------------------------------------------
function Zaka:ScanMobs()
    local list = {}
    local ok = pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("Model") and not Players:GetPlayerFromCharacter(v) then
                local hum = v:FindFirstChildOfClass("Humanoid")
                local hrp = v:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 and v.Name ~= "Chest" then
                    table.insert(list, v)
                end
            end
        end
    end)
    if not ok then list = {} end
    self.MobCache = { t = os.clock(), list = list }
    return list
end

function Zaka:Mobs()
    local gap = 1.5
    if self.ScanGap then gap = self:ScanGap() end
    if os.clock() - self.MobCache.t > gap then
        return self:ScanMobs()
    end
    return self.MobCache.list
end

function Zaka:FindMobs(names, maxDist)
    local pool = self:Mobs()
    local hrp = self:HRP()
    local out = {}
    for _, m in ipairs(pool) do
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

function Zaka:FindLoaded(nameList, keyword)
    local out = {}
    local ok = pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            local n = string.lower(v.Name)
            local hit = false
            if keyword and string.find(n, keyword, 1, true) then hit = true end
            if not hit and nameList then
                for _, nm in ipairs(nameList) do
                    if n == string.lower(nm) or string.find(n, string.lower(nm), 1, true) then
                        hit = true
                        break
                    end
                end
            end
            if hit then
                if v:IsA("BasePart") then
                    table.insert(out, { part = v, obj = v })
                elseif v:IsA("Model") and v.PrimaryPart then
                    table.insert(out, { part = v.PrimaryPart, obj = v })
                elseif v:IsA("Tool") and v:FindFirstChild("Handle") then
                    table.insert(out, { part = v.Handle, obj = v })
                end
            end
        end
    end)
    if not ok then return {} end
    return out
end

---------------------------------------------------------------------------
-- 7. DATA — QUEST / BOSS / FRUIT
---------------------------------------------------------------------------
-- { Level yêu cầu, Tên quest truyền vào remote, { tên mob trong workspace } }
Zaka.Quests = {
    { 1,    "Bandit",            { "Bandit" } },
    { 10,   "Monkey",            { "Monkey" } },
    { 20,   "Gorilla",           { "Gorilla" } },
    { 30,   "Pirate",            { "Pirate" } },
    { 40,   "Brute",             { "Brute" } },
    { 55,   "Swordsman",         { "Swordsman" } },
    { 70,   "Sky Bandit",        { "Sky Bandit" } },
    { 90,   "Dark Master",       { "Dark Master" } },
    { 110,  "Prisoner",          { "Prisoner" } },
    { 130,  "Dangerous Prisoner",{ "Dangerous Prisoner" } },
    { 150,  "Toga Warrior",      { "Toga Warrior" } },
    { 175,  "Gladiator",         { "Gladiator" } },
    { 200,  "Military Soldier",  { "Military Soldier" } },
    { 225,  "Military Spy",      { "Military Spy" } },
    { 275,  "Fishman Warrior",   { "Fishman Warrior" } },
    { 325,  "Fishman Commando",  { "Fishman Commando" } },
    { 400,  "Fishman Lord",      { "Fishman Lord" } },
    { 450,  "God's Guard",       { "God's Guard" } },
    { 500,  "Shanda",            { "Shanda" } },
    { 550,  "Royal Guard",       { "Royal Guard" } },
    { 625,  "Magma Ninja",       { "Magma Ninja" } },
    { 700,  "Pirate",            { "Pirate" } },
    { 775,  "Water Fighter",     { "Water Fighter" } },
    { 850,  "Sea Soldier",       { "Sea Soldier" } },
    { 900,  "Arctic Warrior",    { "Arctic Warrior" } },
    { 975,  "Snow Trooper",      { "Snow Trooper" } },
    { 1050, "Winter Warrior",    { "Winter Warrior" } },
    { 1125, "Reborn Skeleton",   { "Reborn Skeleton" } },
    { 1200, "Living Zombie",     { "Living Zombie" } },
    { 1275, "Demonic Soul",      { "Demonic Soul" } },
    { 1350, "Posessed Mummy",    { "Posessed Mummy" } },
    { 1425, "Pirate Millionaire",{ "Pirate Millionaire" } },
    { 1500, "Pistol Billionaire",{ "Pistol Billionaire" } },
    { 1575, "Dragon Crew Archer",{ "Dragon Crew Archer" } },
    { 1650, "Dragon Crew Warrior", { "Dragon Crew Warrior" } },
    { 1725, "Female Islander",   { "Female Islander" } },
    { 1800, "Giant Islander",    { "Giant Islander" } },
    { 1900, "Marine Captain",    { "Marine Captain" } },
    { 2000, "Forest Pirate",     { "Forest Pirate" } },
    { 2100, "Mythological Pirate", { "Mythological Pirate" } },
    { 2200, "Jungle Pirate",     { "Jungle Pirate" } },
    { 2300, "Musketeer Pirate",  { "Musketeer Pirate" } },
    { 2400, "Reborn Skeleton",   { "Reborn Skeleton" } },
}

Zaka.Bosses = {
    "Saber Expert", "Gorilla King", "Bobby", "The Saw", "Yeti",
    "Fajita", "Cursed Captain", "Rip Indra", "Don Swan", "Order",
    "Darkbeard", "Longma", "Soul Reaper", "Ice Admiral", "Captain Caviar",
    "Cake Queen", "Cake Prince", "Dough King", "Katakuri", "Thunder God",
    "Stone", "Diamond", "Jeremy", "Smoke Admiral", "Wysper",
}

Zaka.Fruits = {
    "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame",
    "Falcon", "Ice", "Sand", "Dark", "Diamond", "Light", "Rubber", "Barrier",
    "Ghost", "Magma", "Door", "Love", "Quake", "Buddha", "String", "Phoenix",
    "Rumble", "Paw", "Gravity", "Dough", "Shadow", "Venom", "Control",
    "Spirit", "Dragon", "Leopard", "Kitsune", "Mammoth", "T-Rex", "Yeti",
    "Gas", "Sound", "Creation", "Portal", "Pain", "Blizzard", "Warp",
}

---------------------------------------------------------------------------
-- 8. GUI FRAMEWORK
---------------------------------------------------------------------------
local ACCENT = Color3.fromRGB(0, 205, 255)
local BG = Color3.fromRGB(16, 17, 22)
local PANEL = Color3.fromRGB(23, 24, 31)
local ROW = Color3.fromRGB(31, 33, 42)
local TXT = Color3.fromRGB(226, 234, 246)
local MUTED = Color3.fromRGB(150, 160, 178)

local function inst(class, props)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        o[k] = v
    end
    return o
end

local function corner(parent, r)
    local c = inst("UICorner", { CornerRadius = UDim.new(0, r or 8) })
    c.Parent = parent
    return c
end

function Zaka:Hint(tab, text)
    local l = inst("TextLabel", {
        Size = UDim2.new(1, -8, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextColor3 = MUTED,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = text,
        Parent = tab,
    })
    local p = inst("UIPadding", {
        PaddingLeft = UDim.new(0, 2),
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 4),
    })
    p.Parent = l
    return l
end

function Zaka:Section(tab, text)
    local l = inst("TextLabel", {
        Size = UDim2.new(1, -8, 0, 22),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = ACCENT,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "  " .. string.upper(text),
        Parent = tab,
    })
    return l
end

function Zaka:Toggle(tab, key, label, default, callback)
    self.Flags[key] = default or false
    local row = inst("Frame", {
        Size = UDim2.new(1, -8, 0, 32),
        BackgroundColor3 = ROW,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(row, 7)

    local txt = inst("TextLabel", {
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = TXT,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = label,
        Parent = row,
    })

    local box = inst("Frame", {
        Size = UDim2.fromOffset(40, 18),
        Position = UDim2.new(1, -50, 0.5, -9),
        BackgroundColor3 = Color3.fromRGB(52, 55, 68),
        BorderSizePixel = 0,
        Parent = row,
    })
    corner(box, 9)

    local knob = inst("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = UDim2.fromOffset(2, 2),
        BackgroundColor3 = Color3.fromRGB(150, 155, 170),
        BorderSizePixel = 0,
        Parent = box,
    })
    corner(knob, 7)

    local btn = inst("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
        Parent = row,
    })

    local function paint(v)
        if v then
            box.BackgroundColor3 = ACCENT
            knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            TS:Create(knob, TweenInfo.new(0.15), { Position = UDim2.fromOffset(24, 2) }):Play()
        else
            box.BackgroundColor3 = Color3.fromRGB(52, 55, 68)
            knob.BackgroundColor3 = Color3.fromRGB(150, 155, 170)
            TS:Create(knob, TweenInfo.new(0.15), { Position = UDim2.fromOffset(2, 2) }):Play()
        end
    end

    paint(self.Flags[key])

    btn.MouseButton1Click:Connect(function()
        local v = not Zaka.Flags[key]
        Zaka.Flags[key] = v
        paint(v)
        if callback then
            task.spawn(function()
                local ok, err = pcall(callback, v)
                if not ok then Zaka:Notify("Lỗi " .. label .. ": " .. tostring(err)) end
            end)
        end
    end)

    return row
end

function Zaka:Button(tab, label, callback, color)
    local b = inst("TextButton", {
        Size = UDim2.new(1, -8, 0, 30),
        BackgroundColor3 = color or ROW,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = TXT,
        Text = label,
        AutoButtonColor = true,
        Parent = tab,
    })
    corner(b, 7)
    b.MouseButton1Click:Connect(function()
        task.spawn(function()
            local ok, err = pcall(callback)
            if not ok then Zaka:Notify("Lỗi: " .. tostring(err)) end
        end)
    end)
    return b
end

function Zaka:Slider(tab, key, label, min, max, default, suffix, callback)
    self.Config[key] = default
    local holder = inst("Frame", {
        Size = UDim2.new(1, -8, 0, 46),
        BackgroundColor3 = ROW,
        BorderSizePixel = 0,
        Parent = tab,
    })
    corner(holder, 7)

    local name = inst("TextLabel", {
        Size = UDim2.new(1, -90, 0, 20),
        Position = UDim2.fromOffset(10, 4),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = TXT,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = label,
        Parent = holder,
    })

    local val = inst("TextLabel", {
        Size = UDim2.fromOffset(80, 20),
        Position = UDim2.new(1, -90, 0, 4),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = ACCENT,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = tostring(default) .. (suffix or ""),
        Parent = holder,
    })

    local bar = inst("Frame", {
        Size = UDim2.new(1, -20, 0, 6),
        Position = UDim2.new(0, 10, 1, -16),
        BackgroundColor3 = Color3.fromRGB(48, 51, 64),
        BorderSizePixel = 0,
        Parent = holder,
    })
    corner(bar, 3)

    local fill = inst("Frame", {
        Size = UDim2.new((default - min) / math.max(1, (max - min)), 0, 1, 0),
        BackgroundColor3 = ACCENT,
        BorderSizePixel = 0,
        Parent = bar,
    })
    corner(fill, 3)

    local hit = inst("TextButton", {
        Size = UDim2.new(1, 0, 2, 14),
        Position = UDim2.new(0, 0, 0, -7),
        BackgroundTransparency = 1,
        Text = "",
        Parent = bar,
    })

    local function setFromX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + (max - min) * rel + 0.5)
        Zaka.Config[key] = v
        fill.Size = UDim2.new(rel, 0, 1, 0)
        val.Text = tostring(v) .. (suffix or "")
        if callback then
            task.spawn(function() pcall(callback, v) end)
        end
    end

    hit.MouseButton1Down:Connect(function() setFromX(UIS:GetMouseLocation().X) end)
    local dragging = false
    hit.MouseButton1Down:Connect(function() dragging = true end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    hit.MouseButton1Click:Connect(function() setFromX(UIS:GetMouseLocation().X) end)

    return holder
end

function Zaka:TextBox(tab, key, placeholder, default, callback)
    self.Config[key] = default or ""
    local box = inst("TextBox", {
        Size = UDim2.new(1, -8, 0, 30),
        BackgroundColor3 = ROW,
        BorderSizePixel = 0,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = TXT,
        PlaceholderText = placeholder,
        PlaceholderColor3 = MUTED,
        Text = default or "",
        ClearTextOnFocus = false,
        Parent = tab,
    })
    corner(box, 7)
    box.FocusLost:Connect(function()
        Zaka.Config[key] = box.Text
        if callback then
            task.spawn(function() pcall(callback, box.Text) end)
        end
    end)
    return box
end

local function newTab(holder, name)
    local frame = inst("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = ACCENT,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = holder,
    })
    local layout = inst("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    layout.Parent = frame
    local pad = inst("UIPadding", {
        PaddingLeft = UDim.new(0, 2),
        PaddingRight = UDim.new(0, 6),
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 10),
    })
    pad.Parent = frame
    return frame
end

function Zaka:BuildGui()
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    local gui = inst("ScreenGui", { Name = "ZakaHub", ResetOnSpawn = false, IgnoreGuiInset = true })
    local ok = pcall(function() gui.Parent = parent end)
    if not ok or not gui.Parent then
        gui.Parent = LP:WaitForChild("PlayerGui")
    end

    local win = inst("Frame", {
        Size = UDim2.fromOffset(496, 330),
        Position = UDim2.new(0.5, -248, 0.5, -165),
        BackgroundColor3 = BG,
        BorderSizePixel = 0,
        Active = true,
        Parent = gui,
    })
    corner(win, 12)
    local wstroke = inst("UIStroke", {
        Color = ACCENT, Thickness = 1.4, Transparency = 0.35, Parent = win,
    })

    local scale = inst("UIScale", { Parent = win })
    local function fit()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local s = math.min(1, (vp.X - 20) / 496, (vp.Y - 20) / 330)
        scale.Scale = math.max(0.62, s)
    end
    fit()
    if workspace.CurrentCamera then
        table.insert(self.Connections, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
    end

    local header = inst("Frame", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        Parent = win,
    })
    corner(header, 12)

    inst("TextLabel", {
        Size = UDim2.new(1, -140, 1, 0),
        Position = UDim2.fromOffset(14, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = TXT,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "ZakaHub  •  Blox Fruits  v" .. Zaka.Version,
        Parent = header,
    })

    local lvlLabel = inst("TextLabel", {
        Size = UDim2.fromOffset(120, 40),
        Position = UDim2.new(1, -150, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = ACCENT,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "Lv ?",
        Parent = header,
    })

    local close = inst("TextButton", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(1, -36, 0, 5),
        BackgroundColor3 = Color3.fromRGB(45, 47, 58),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = TXT,
        Text = "×",
        Parent = header,
    })
    corner(close, 8)

    local fab = inst("TextButton", {
        Size = UDim2.fromOffset(46, 46),
        Position = UDim2.new(0, 12, 0.45, 0),
        BackgroundColor3 = ACCENT,
        Font = Enum.Font.GothamBold,
        TextSize = 20,
        TextColor3 = Color3.fromRGB(8, 12, 18),
        Text = "Z",
        Visible = false,
        Parent = gui,
    })
    corner(fab, 23)

    local fabDrag, fabStart
    fab.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            fabDrag = input.Position
            fabStart = fab.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if fabDrag and (input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - fabDrag
            if math.abs(d.X) + math.abs(d.Y) > 6 then
                fab.Position = UDim2.new(
                    fabStart.X.Scale, fabStart.X.Offset + d.X,
                    fabStart.Y.Scale, fabStart.Y.Offset + d.Y
                )
            end
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
            fabDrag = nil
        end
    end)

    close.MouseButton1Click:Connect(function()
        win.Visible = false
        fab.Visible = true
    end)
    fab.MouseButton1Click:Connect(function()
        win.Visible = true
        fab.Visible = false
    end)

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
            dragStart = nil
        end
    end)

    -- sidebar
    local side = inst("Frame", {
        Size = UDim2.new(0, 118, 1, -48),
        Position = UDim2.fromOffset(6, 44),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        Parent = win,
    })
    corner(side, 10)

    local sideList = inst("ScrollingFrame", {
        Size = UDim2.new(1, -6, 1, -8),
        Position = UDim2.fromOffset(3, 4),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Parent = side,
    })
    local sideLayout = inst("UIListLayout", { Padding = UDim.new(0, 4), Parent = sideList })

    local body = inst("Frame", {
        Size = UDim2.new(1, -132, 1, -48),
        Position = UDim2.fromOffset(126, 44),
        BackgroundColor3 = PANEL,
        BorderSizePixel = 0,
        Parent = win,
    })
    corner(body, 10)

    local content = inst("Frame", {
        Size = UDim2.new(1, -12, 1, -12),
        Position = UDim2.fromOffset(6, 6),
        BackgroundTransparency = 1,
        Parent = body,
    })

    -- toast
    local toasts = inst("Frame", {
        Size = UDim2.fromOffset(300, 200),
        Position = UDim2.new(1, -310, 0, 46),
        BackgroundTransparency = 1,
        Parent = gui,
    })
    local toastLayout = inst("UIListLayout", { Padding = UDim.new(0, 6), Parent = toasts })

    -- log box
    local logFrame = inst("Frame", {
        Size = UDim2.new(1, 0, 0, 46),
        Position = UDim2.new(0, 0, 1, -46),
        BackgroundColor3 = Color3.fromRGB(12, 13, 17),
        BorderSizePixel = 0,
        Parent = win,
    })
    local logBox = inst("TextLabel", {
        Size = UDim2.new(1, -16, 1, -6),
        Position = UDim2.fromOffset(8, 3),
        BackgroundTransparency = 1,
        Font = Enum.Font.Code,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(120, 220, 190),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = "ZakaHub sẵn sàng.",
        Parent = logFrame,
    })

    self.Gui = {
        Root = gui,
        Window = win,
        Content = content,
        Tabs = {},
        TabButtons = {},
        ToastHolder = toasts,
        LogBox = logBox,
        LevelLabel = lvlLabel,
        SideList = sideList,
        SideLayout = sideLayout,
    }
    return self.Gui
end

function Zaka:Tab(name)
    local g = self.Gui
    local frame = newTab(g.Content, name)
    local btn = inst("TextButton", {
        Size = UDim2.new(1, -4, 0, 30),
        BackgroundColor3 = ROW,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = TXT,
        Text = name,
        AutoButtonColor = true,
        Parent = g.SideList,
    })
    corner(btn, 7)

    local function select()
        for _, f in pairs(g.Tabs) do f.Visible = false end
        for _, b in pairs(g.TabButtons) do b.BackgroundColor3 = ROW end
        frame.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(40, 60, 78)
    end

    btn.MouseButton1Click:Connect(select)
    table.insert(g.Tabs, frame)
    table.insert(g.TabButtons, btn)
    if #g.Tabs == 1 then select() end
    return frame
end

---------------------------------------------------------------------------
-- 9. SCAN THẾ GIỚI (1 lượt duy nhất, dùng cho ESP + auto collect)
---------------------------------------------------------------------------
Zaka.World = { t = 0, fruits = {}, chests = {}, bosses = {}, drops = {}, mobs = {} }

local function hasWord(name, list)
    local ln = string.lower(tostring(name))
    for _, w in ipairs(list) do
        if ln == string.lower(w) or string.find(ln, string.lower(w), 1, true) then
            return true, w
        end
    end
    return false, nil
end

function Zaka:ScanWorld()
    local w = { t = os.clock(), fruits = {}, chests = {}, bosses = {}, drops = {}, mobs = {} }
    local ok = pcall(function()
        for _, v in ipairs(workspace:GetDescendants()) do
            local isPart = v:IsA("BasePart")
            local isModel = v:IsA("Model")
            local isTool = v:IsA("Tool")
            if isPart or isModel or isTool then
                local pos = nil
                if isPart then
                    pos = v.Position
                elseif isModel and v.PrimaryPart then
                    pos = v.PrimaryPart.Position
                elseif isTool and v:FindFirstChild("Handle") then
                    pos = v.Handle.Position
                end

                if pos then
                    local ln = string.lower(v.Name)

                    if string.find(ln, "chest", 1, true) and not v:FindFirstChildOfClass("Humanoid") then
                        table.insert(w.chests, { obj = v, pos = pos, name = v.Name })
                    end

                    local okFruit, fname = hasWord(v.Name, Zaka.Fruits)
                    if okFruit and not v:FindFirstChildOfClass("Humanoid") then
                        table.insert(w.fruits, { obj = v, pos = pos, name = fname })
                    end

                    if isTool then
                        table.insert(w.drops, { obj = v, pos = pos, name = v.Name })
                    end

                    if isModel and not Players:GetPlayerFromCharacter(v) then
                        local hum = v:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local isBoss = false
                            for _, b in ipairs(Zaka.Bosses) do
                                if string.find(ln, string.lower(b), 1, true) then
                                    isBoss = true
                                    break
                                end
                            end
                            table.insert(w.mobs, { obj = v, pos = pos, name = v.Name, boss = isBoss })
                            if isBoss then
                                table.insert(w.bosses, { obj = v, pos = pos, name = v.Name })
                            end
                        end
                    end
                end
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

---------------------------------------------------------------------------
-- 10. MODULE — AUTO FARM LEVEL / QUEST
---------------------------------------------------------------------------
function Zaka:PickQuest()
    local manual = self.Config.QuestName
    if manual and manual ~= "" then
        for _, q in ipairs(self.Quests) do
            if string.find(string.lower(q[2]), string.lower(manual), 1, true) then
                return q
            end
        end
    end
    local lvl = self:Level()
    local best = self.Quests[1]
    for _, q in ipairs(self.Quests) do
        if q[1] <= lvl + 3 then best = q end
    end
    return best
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
        self:Sleep(0.5, 0.3)
        self:Invoke("quest_start", "StartQuest", q[2], q[1])
        self.CurrentQuestKey = key
        self.KillsThisQuest = 0
        self:LogLine("Nhận quest: " .. q[2] .. " (Lv " .. tostring(q[1]) .. ")")
    else
        -- chỉ nhắc lại quest, KHÔNG abandon (abandon sẽ reset tiến độ)
        self:Invoke("quest_keep", "StartQuest", q[2], q[1])
    end
end

function Zaka:TryTurnIn(q)
    -- cách 1: remote hoàn thành quest (nếu bản game hỗ trợ)
    self:Invoke("complete_quest", "CompleteQuest", q[2])
    self:Sleep(0.3, 0.2)

    -- cách 2: tìm NPC quest giver (có ClickDetector, tên khớp quest) rồi bấm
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
        self:Sleep(0.7, 0.5)
        pcall(function()
            if fireclickdetector then
                fireclickdetector(best)
            end
        end)
        self:LogLine("Thử trả quest tại NPC: " .. tostring(best.Parent.Name))
    end
    self.LastTurnIn = os.clock()
end

function Zaka:FarmStep()
    if not self:Alive() then
        self:Sleep(2, 1)
        return
    end
    if self:HPPercent() < (self.Config.HPStop or 0) then
        self:Notify("Máu thấp (" .. math.floor(self:HPPercent()) .. "%) — nghỉ hồi máu")
        self:Sleep(4, 3)
        return
    end

    local q = self:PickQuest()
    self:StartQuest(q)

    local found = self:FindMobs(q[3])
    if #found == 0 then
        self.IdleSince = self.IdleSince or os.clock()
        local now = os.clock()
        if (self.LastMobSeen or 0) == 0 then self.LastMobSeen = now end
        if now - self.LastMobSeen > 25 then
            self.LastMobSeen = now
            self.StepQuestIdx = ((self.StepQuestIdx or 1) % #self.Quests) + 1
            local alt = self.Quests[self.StepQuestIdx]
            self:Notify("Không thấy mob " .. q[3][1] .. " — thử trả quest rồi đổi quest: " .. alt[2])
            pcall(function() self:TryTurnIn(q) end)
            self.CurrentQuestKey = nil
            self.LastQuestAt = 0
        else
            self:Sleep(0.8, 0.6)
        end
        return
    end
    self.LastMobSeen = os.clock()
    self.IdleSince = nil

    local target = found[1]
    self:TPToPart(target.part)
    self:Sleep(0.15, 0.2)

    local t0 = os.clock()
    while self.Flags.FarmLevel and os.clock() - t0 < 14 do
        local model = target.model
        if not model or not model.Parent then break end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end

        local hrp = self:HRP()
        local part = model:FindFirstChild("HumanoidRootPart")
        if hrp and part then
            if self.Config.DragMob then
                pcall(function()
                    part.CFrame = hrp.CFrame * CFrame.new(0, 0, -2.5)
                end)
            else
                self:Touch(part)
            end
        end

        self:Attack()
        self:Sleep(0.22, 0.18)
    end

    self.KillsThisQuest = (self.KillsThisQuest or 0) + 1

    if self.KillsThisQuest >= 12 or (os.clock() - (self.LastTurnIn or 0) > 60) then
        self:TryTurnIn(q)
        self.KillsThisQuest = 0
    end

    if self.Flags.AutoCollect then
        pcall(function() self:CollectNearby(90) end)
    end
end

function Zaka:StartFarm()
    if self.FarmRunning then return end
    self.FarmRunning = true
    task.spawn(function()
        self:Notify("Bắt đầu auto farm level")
        while self.Flags.FarmLevel do
            local ok, err = pcall(function() self:FarmStep() end)
            if not ok then
                self:LogLine("FarmStep lỗi: " .. tostring(err))
                self:Sleep(1, 1)
            end
            task.wait()
        end
        self.FarmRunning = false
        self:Notify("Đã dừng auto farm level")
    end)
end

---------------------------------------------------------------------------
-- 11. MODULE — AUTO CHEST
---------------------------------------------------------------------------
function Zaka:ChestStep()
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp then return end
    if #w.chests == 0 then
        self.IdleSince = self.IdleSince or os.clock()
        self:Sleep(0.9, 0.6)
        return
    end
    self.IdleSince = nil

    local best, bestD = nil, math.huge
    for _, c in ipairs(w.chests) do
        local d = (c.pos - hrp.Position).Magnitude
        if d < bestD then best, bestD = c, d end
    end

    if best then
        if bestD > 6 then
            self:TP(best.pos)
            self:Sleep(0.12, 0.15)
        end
        local obj = best.obj
        if obj:IsA("BasePart") then
            self:Touch(obj)
        else
            for _, p in ipairs(obj:GetDescendants()) do
                if p:IsA("BasePart") then self:Touch(p) end
            end
        end
        self:Sleep(0.3, 0.25)
    end
end

function Zaka:StartChest()
    if self.ChestRunning then return end
    self.ChestRunning = true
    task.spawn(function()
        self:Notify("Bắt đầu auto chest")
        while self.Flags.AutoChest do
            local ok, err = pcall(function() self:ChestStep() end)
            if not ok then
                self:LogLine("Chest lỗi: " .. tostring(err))
                self:Sleep(1, 1)
            end
            task.wait()
        end
        self.ChestRunning = false
        self:Notify("Đã dừng auto chest")
    end)
end

---------------------------------------------------------------------------
-- 12. MODULE — AUTO BOSS
---------------------------------------------------------------------------
function Zaka:BossStep()
    local w = self:WorldData()
    if #w.bosses == 0 then
        self.IdleSince = self.IdleSince or os.clock()
        self:Sleep(1.2, 0.8)
        return
    end
    self.IdleSince = nil
    local hrp = self:HRP()
    if not hrp then return end

    local best, bestD
    for _, b in ipairs(w.bosses) do
        local d = (b.pos - hrp.Position).Magnitude
        if not bestD or d < bestD then best, bestD = b, d end
    end
    if not best then return end

    self:TP(best.pos)
    local t0 = os.clock()
    while self.Flags.AutoBoss and os.clock() - t0 < 40 do
        local obj = best.obj
        if not obj or not obj.Parent then break end
        local hum = obj:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end
        local part = obj:FindFirstChild("HumanoidRootPart")
        local myHrp = self:HRP()
        if part and myHrp then
            pcall(function() part.CFrame = myHrp.CFrame * CFrame.new(0, 0, -3) end)
            self:Touch(part)
        end
        self:Attack()
        self:Sleep(0.25, 0.2)
    end
end

function Zaka:StartBoss()
    if self.BossRunning then return end
    self.BossRunning = true
    task.spawn(function()
        self:Notify("Bắt đầu auto boss")
        while self.Flags.AutoBoss do
            local ok, err = pcall(function() self:BossStep() end)
            if not ok then
                self:LogLine("Boss lỗi: " .. tostring(err))
                self:Sleep(1, 1)
            end
            task.wait()
        end
        self.BossRunning = false
        self:Notify("Đã dừng auto boss")
    end)
end

---------------------------------------------------------------------------
-- 13. MODULE — AUTO RAID
---------------------------------------------------------------------------
function Zaka:StartRaid()
    task.spawn(function()
        self:Notify("Thử auto raid...")
        self:Invoke("raid_buy", "Raids", "Buy")
        self:Sleep(1, 0.6)
        local variants = {
            { "Raids", "Start" },
            { "Raids", "StartRaid" },
            { "Raids", "Join" },
            { "Raids", "Next" },
        }
        for _, v in ipairs(variants) do
            local res = self:Invoke("raid_" .. tostring(v[2]), unpack(v))
            self:LogLine("Raid " .. tostring(v[2]) .. " -> " .. tostring(res))
            self:Sleep(0.8, 0.4)
        end
        self:Notify("Nếu raid chưa vào: đứng gần NPC raid và bấm lại")
    end)
end

---------------------------------------------------------------------------
-- 14. MODULE — AUTO MASTERY (luyện vũ khí)
---------------------------------------------------------------------------
function Zaka:EquipToolByName(name)
    local char = self:Char()
    if not char then return false end
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return false end
    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") and (name == "" or string.find(string.lower(t.Name), string.lower(name), 1, true)) then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function() hum:EquipTool(t) end)
                return true
            end
        end
    end
    return false
end

function Zaka:MasteryStep(toolName)
    if not self:EquipToolByName(toolName or "") then
        self:Sleep(1, 0.5)
        return
    end
    local w = self:WorldData()
    local hrp = self:HRP()
    if not (hrp and #w.mobs > 0) then
        self:Sleep(0.8, 0.6)
        return
    end
    local best, bestD
    for _, m in ipairs(w.mobs) do
        local d = (m.pos - hrp.Position).Magnitude
        if not bestD or d < bestD then best, bestD = m, d end
    end
    if not best then return end
    self:TP(best.pos)
    local t0 = os.clock()
    while self.Flags.AutoMastery and os.clock() - t0 < 10 do
        local obj = best.obj
        if not obj or not obj.Parent then break end
        local hum = obj:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end
        local part = obj:FindFirstChild("HumanoidRootPart")
        local myHrp = self:HRP()
        if part and myHrp then
            pcall(function() part.CFrame = myHrp.CFrame * CFrame.new(0, 0, -3) end)
        end
        self:Attack()
        self:Sleep(0.2, 0.15)
    end
end

function Zaka:StartMastery()
    if self.MasteryRunning then return end
    self.MasteryRunning = true
    task.spawn(function()
        local tool = self.Config.ToolName or ""
        self:Notify("Luyện mastery: " .. (tool == "" and "tool đang cầm" or tool))
        while self.Flags.AutoMastery do
            local ok = pcall(function() self:MasteryStep(tool) end)
            if not ok then self:Sleep(1, 0.5) end
            task.wait()
        end
        self.MasteryRunning = false
        self:Notify("Đã dừng luyện mastery")
    end)
end

---------------------------------------------------------------------------
-- 15. MODULE — KILL AURA
---------------------------------------------------------------------------
function Zaka:StartAura()
    if self.AuraRunning then return end
    self.AuraRunning = true
    task.spawn(function()
        while self.Flags.KillAura do
            local ok = pcall(function()
                local hrp = self:HRP()
                if not hrp then return end
                local radius = self.Config.AuraRadius or 30
                local w = self:WorldData()

                for _, m in ipairs(w.mobs) do
                    if (m.pos - hrp.Position).Magnitude <= radius then
                        local part = m.obj:FindFirstChild("HumanoidRootPart")
                        if part then
                            pcall(function() part.CFrame = hrp.CFrame * CFrame.new(0, 0, -2) end)
                        end
                    end
                end

                if self.Config.AuraPlayers then
                    for _, pl in ipairs(Players:GetPlayers()) do
                        if pl ~= LP and pl.Character then
                            local php = pl.Character:FindFirstChild("HumanoidRootPart")
                            if php and (php.Position - hrp.Position).Magnitude <= radius then
                                pcall(function() php.CFrame = hrp.CFrame * CFrame.new(0, 0, -2) end)
                            end
                        end
                    end
                end

                self:Attack()
            end)
            if not ok then self:Sleep(1, 0.5) end
            task.wait(0.12 + math.random() * 0.1)
        end
        self.AuraRunning = false
    end)
end

---------------------------------------------------------------------------
-- 16. MODULE — ESP
---------------------------------------------------------------------------
Zaka.ESPDraw = {}

local function newDrawingText(size)
    if not Drawing then return nil end
    local ok, d = pcall(function()
        local t = Drawing.new("Text")
        t.Size = size or 14
        t.Center = true
        t.Outline = true
        t.OutlineColor = Color3.new(0, 0, 0)
        t.Transparency = 1
        t.Visible = false
        return t
    end)
    if ok then return d end
    return nil
end

local function newBillboard(part, text, color)
    local bb = Instance.new("BillboardGui")
    bb.Size = UDim2.fromOffset(200, 40)
    bb.AlwaysOnTop = true
    bb.Adornee = part
    bb.Parent = part

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromScale(1, 1)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextColor3 = color
    lbl.TextStrokeTransparency = 0
    lbl.Text = text
    lbl.Parent = bb
    return bb
end

function Zaka:ESPRefresh()
    local mode = Drawing ~= nil
    local seen = {}
    local w = self:WorldData()
    local cam = workspace.CurrentCamera
    local cap = self.Config.LowEnd and 30 or 70
    local count = 0

    local function render(key, label, color, pos, part)
        if count >= cap then return end
        count = count + 1
        seen[key] = true
        local slot = self.ESPDraw[key]
        if not slot then
            if mode then
                local t = newDrawingText(14)
                if t then
                    slot = { drawing = t }
                    self.ESPDraw[key] = slot
                end
            elseif part then
                slot = { bb = newBillboard(part, label, color) }
                self.ESPDraw[key] = slot
            end
        end
        if not slot then return end
        if slot.drawing then
            local sp, onScreen = cam:WorldToViewportPoint(pos)
            if onScreen and sp.Z > 0 then
                slot.drawing.Position = Vector2.new(sp.X, sp.Y)
                slot.drawing.Text = label
                slot.drawing.Color = color
                slot.drawing.Visible = true
            else
                slot.drawing.Visible = false
            end
        elseif slot.bb and part then
            if slot.bb.Adornee ~= part then
                pcall(function() slot.bb.Adornee = part end)
            end
        end
    end

    if self.Flags.ESPFruit then
        for _, f in ipairs(w.fruits) do
            local part = f.obj:IsA("BasePart") and f.obj or f.obj.PrimaryPart
            render("fruit_" .. tostring(f.obj), "[FRUIT] " .. f.name, Color3.fromRGB(255, 215, 0), f.pos, part)
        end
    end
    if self.Flags.ESPChest then
        for _, c in ipairs(w.chests) do
            local part = c.obj:IsA("BasePart") and c.obj or c.obj.PrimaryPart
            render("chest_" .. tostring(c.obj), "[CHEST]", Color3.fromRGB(120, 255, 160), c.pos, part)
        end
    end
    if self.Flags.ESPBoss then
        for _, b in ipairs(w.bosses) do
            local part = b.obj:IsA("BasePart") and b.obj or b.obj.PrimaryPart
            render("boss_" .. tostring(b.obj), "[BOSS] " .. b.name, Color3.fromRGB(255, 90, 90), b.pos, part)
        end
    end
    if self.Flags.ESPPlayer then
        local myPos = self:HRP() and self:HRP().Position or Vector3.zero
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LP and pl.Character then
                local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    render(
                        "pl_" .. pl.Name,
                        pl.Name .. " [" .. math.floor((hrp.Position - myPos).Magnitude) .. "]",
                        Color3.fromRGB(120, 200, 255),
                        hrp.Position,
                        hrp
                    )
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

function Zaka:StartESP()
    if self.ESPThread then return end
    self.ESPThread = true
    task.spawn(function()
        while self.ESPThread do
            local any = self.Flags.ESPFruit or self.Flags.ESPChest
                or self.Flags.ESPBoss or self.Flags.ESPPlayer
            if any then
                local ok, err = pcall(function() self:ESPRefresh() end)
                if not ok then self:LogLine("ESP lỗi: " .. tostring(err)) end
                task.wait(self.Config.LowEnd and 0.6 or 0.35)
            else
                if next(self.ESPDraw) ~= nil then self:ClearESP() end
                task.wait(1)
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
-- 17. MODULE — AUTO COLLECT DROP / FRUIT
---------------------------------------------------------------------------
function Zaka:CollectNearby(radius)
    local w = self:WorldData()
    local hrp = self:HRP()
    if not hrp then return end
    for _, d in ipairs(w.drops) do
        local dist = (d.pos - hrp.Position).Magnitude
        if dist <= (radius or 120) then
            self:TP(d.pos)
            self:Sleep(0.1, 0.1)
            if d.obj:IsA("Tool") and d.obj:FindFirstChild("Handle") then
                self:Touch(d.obj.Handle)
            end
        end
    end
end

function Zaka:StartCollect()
    if self.CollectRunning then return end
    self.CollectRunning = true
    task.spawn(function()
        self:Notify("Bắt đầu nhặt item rơi")
        while self.Flags.AutoCollect do
            local ok = pcall(function()
                local w = self:WorldData()
                local hrp = self:HRP()
                if not hrp then return end
                for _, d in ipairs(w.drops) do
                    if (d.pos - hrp.Position).Magnitude < 400 then
                        self:TP(d.pos)
                        if d.obj:IsA("Tool") and d.obj:FindFirstChild("Handle") then
                            self:Touch(d.obj.Handle)
                        end
                        self:Sleep(0.12, 0.1)
                        break
                    end
                end
                for _, f in ipairs(w.fruits) do
                    if (f.pos - hrp.Position).Magnitude < 900 then
                        self:Notify("Thấy trái: " .. f.name)
                        self:TP(f.pos)
                        if f.obj:IsA("BasePart") then
                            self:Touch(f.obj)
                        elseif f.obj:FindFirstChild("Handle") then
                            self:Touch(f.obj.Handle)
                        end
                        self:Sleep(0.5, 0.3)
                        break
                    end
                end
            end)
            if not ok then self:Sleep(1, 0.5) end
            self:Sleep(0.5, 0.4)
        end
        self.CollectRunning = false
    end)
end

---------------------------------------------------------------------------
-- 18. MODULE — SERVER HOP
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
    self:Notify("Đang đổi server" .. (reason and (" (" .. reason .. ")") or ""))
    local servers = self:GetServers()
    local candidates = {}
    for _, s in ipairs(servers) do
        if s.id and s.playing and s.maxPlayers and s.playing < (s.maxPlayers - 2) then
            table.insert(candidates, s)
        end
    end
    if #candidates == 0 then
        self:Notify("Không lấy được danh sách server — thử lại sau")
        return
    end
    table.sort(candidates, function(a, b) return (a.playing or 0) < (b.playing or 0) end)
    local pick = candidates[math.random(1, math.min(6, #candidates))]
    self:SendWebhook("Hop server: " .. tostring(pick.id))
    local ok = pcall(function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, LP)
    end)
    if not ok then
        pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
    end
end

---------------------------------------------------------------------------
-- 19. MODULE — TIỆN ÍCH (stats / haki / code / webhook / afk)
---------------------------------------------------------------------------
function Zaka:StartStats()
    if self.StatsRunning then return end
    self.StatsRunning = true
    task.spawn(function()
        local order = self.Config.StatsOrder or "Melee,Defense,Sword,Gun,Blox Fruit"
        local list = {}
        for wpart in string.gmatch(order, "([^,]+)") do
            table.insert(list, (string.gsub(wpart, "^%s*(.-)%s*$", "%1")))
        end
        if #list == 0 then list = { "Melee" } end
        local i = 1
        while self.Flags.AutoStats do
            local pts = self:Points()
            if pts > 0 then
                local stat = list[i] or "Melee"
                self:Invoke("addpoint_" .. stat, "AddPoint", stat, 1)
                i = (i % #list) + 1
                self:Sleep(0.3, 0.2)
            else
                self:Sleep(2, 1)
            end
            task.wait()
        end
        self.StatsRunning = false
    end)
end

function Zaka:BuyHaki(which)
    local res = self:Invoke("haki_" .. which, "BuyHaki", which)
    self:Notify("Mua " .. which .. " -> " .. tostring(res))
end

function Zaka:RedeemCodes()
    local raw = self.Config.Codes or ""
    local n = 0
    for code in string.gmatch(raw, "([^,%s]+)") do
        n = n + 1
        local res = self:Invoke("redeem_" .. code, "Redeem", code)
        self:LogLine("Code " .. code .. " -> " .. tostring(res))
        self:Sleep(1.2, 0.6)
    end
    self:Notify("Đã thử " .. n .. " code (code hết hạn sẽ không nhận được)")
end

function Zaka:SendWebhook(text)
    local url = self.Config.Webhook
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

function Zaka:StartAntiAFK()
    if self.AFKConn then return end
    self.AFKConn = LP.Idled:Connect(function()
        if not self.Flags.AntiAFK then return end
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
end

---------------------------------------------------------------------------
-- 20. MODULE — DI CHUYỂN
---------------------------------------------------------------------------
function Zaka:StartFly()
    if self.FlyThread then return end
    self.FlyThread = true
    task.spawn(function()
        while self.Flags.Fly do
            local hrp = self:HRP()
            local hum = self:Hum()
            if hrp and hum then
                hum.PlatformStand = true
                local cam = workspace.CurrentCamera
                hrp.Velocity = cam.CFrame.LookVector * 65 + Vector3.new(0, 6, 0)
            end
            task.wait(0.06)
        end
        local hum = self:Hum()
        if hum then pcall(function() hum.PlatformStand = false end) end
        self.FlyThread = false
    end)
end

function Zaka:NoclipLoop()
    if self.NoclipConn then return end
    self.NoclipConn = RunService.Stepped:Connect(function()
        if not self.Flags.Noclip then return end
        local char = self:Char()
        if char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end

function Zaka:ApplySpeed(v)
    if self.SpeedThread then return end
    self.SpeedThread = true
    task.spawn(function()
        while self.SpeedThread do
            task.wait(1)
            if self.Flags.SpeedHack then
                local hum = self:Hum()
                if hum then pcall(function() hum.WalkSpeed = v end) end
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 21. CHỐNG LAG CHO MÁY YẾU
---------------------------------------------------------------------------
Zaka.Config.LowEnd = false
Zaka.Config.AutoLowEnd = true
Zaka.Config.AggressiveClean = false
Zaka.Config.AutoRejoin = true
Zaka.Config.AutoResume = true
Zaka.Config.FPS = 0

function Zaka:ScanGap()
    if self.Config.LowEnd then return 3.0 end
    return 1.5
end

function Zaka:ApplyLowGraphics(on)
    pcall(function()
        if settings and settings().Rendering then
            settings().Rendering.QualityLevel = on
                and Enum.QualityLevel.Level01
                or Enum.QualityLevel.Automatic
        end
    end)
    pcall(function() Lighting.GlobalShadows = not on end)
    pcall(function()
        Lighting.FogEnd = on and 900 or 100000
        Lighting.FogStart = on and 200 or 0
    end)

    for _, v in ipairs(Lighting:GetChildren()) do
        if v:IsA("PostEffect") or v:IsA("BloomEffect") or v:IsA("BlurEffect")
            or v:IsA("SunRaysEffect") then
            pcall(function()
                if on then
                    v.Enabled = false
                else
                    v.Enabled = true
                end
            end)
        end
    end

    pcall(function()
        workspace.Terrain.WaterWaveSize = on and 0 or 0.15
        workspace.Terrain.WaterWaveSpeed = on and 0 or 10
        workspace.Terrain.WaterReflectance = on and 0 or 0.2
    end)

    if on and self.Config.AggressiveClean then
        self:CleanEffects()
    end
end

function Zaka:CleanEffects()
    task.spawn(function()
        local removed = 0
        pcall(function()
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke")
                    or v:IsA("Fire") or v:IsA("Sparkles") then
                    pcall(function()
                        v.Enabled = false
                        removed = removed + 1
                    end)
                end
            end
        end)
        pcall(function() collectgarbage("collect") end)
        self:ClearESP()
        self:LogLine("Dọn hiệu ứng: " .. tostring(removed))
    end)
end

function Zaka:StartAutoQuality()
    if self.QualityConn then return end
    local frames, acc = 0, 0
    self.QualityConn = RunService.Heartbeat:Connect(function(dt)
        acc = acc + dt
        frames = frames + 1
        if acc >= 3 then
            local fps = math.floor(frames / acc)
            self.Config.FPS = fps
            frames, acc = 0, 0
            if self.Config.AutoLowEnd and fps > 0 and fps < 26 and not self.Config.LowEnd then
                self.Config.LowEnd = true
                self:ApplyLowGraphics(true)
                self:Notify("Máy đang " .. fps .. " FPS — tự bật chế độ máy yếu")
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 22. CHỐNG VĂNG / TREO LÂU (watchdog + auto rejoin + auto resume)
---------------------------------------------------------------------------
Zaka.KeepFlags = {
    FarmLevel = true, AutoChest = true, AutoBoss = true, KillAura = true,
    AutoCollect = true, AntiAFK = true, WeaponFarm = true, AutoMasteryType = true,
    FruitSniper = true, AutoHaki = true, InfJump = true, SeaFarm = true,
    RaidLoop = true, Noclip = true,
}

function Zaka:SaveModules()
    local on = {}
    for k, v in pairs(self.Flags) do
        if v and self.KeepFlags[k] then
            on[k] = true
        end
    end
    self.Config.SavedModules = on
    self:SaveConfig()
end

function Zaka:ResumeModules()
    local saved = self.Config.SavedModules
    if type(saved) ~= "table" then return end
    if saved.FarmLevel then self.Flags.FarmLevel = true; self:StartFarm() end
    if saved.AutoChest then self.Flags.AutoChest = true; self:StartChest() end
    if saved.AutoBoss then self.Flags.AutoBoss = true; self:StartBoss() end
    if saved.KillAura then self.Flags.KillAura = true; self:StartAura() end
    if saved.AutoCollect then self.Flags.AutoCollect = true; self:StartCollect() end
    if saved.AntiAFK then self.Flags.AntiAFK = true end
    if saved.WeaponFarm then self.Flags.WeaponFarm = true; self:StartWeaponFarm() end
    if saved.AutoMasteryType then self.Flags.AutoMasteryType = true; self:StartMasteryType() end
    if saved.FruitSniper then self.Flags.FruitSniper = true; self:StartFruitSniper() end
    if saved.AutoHaki then self.Flags.AutoHaki = true; self:StartAutoHaki() end
    if saved.InfJump then self.Flags.InfJump = true end
    if saved.SeaFarm then self.Flags.SeaFarm = true; self:StartSeaFarm() end
    if saved.RaidLoop then self.Flags.RaidLoop = true; self:StartRaidLoop() end
    self:Notify("Đã khôi phục module lần chạy trước")
end

function Zaka:StartCrashGuard()
    if self.GuardStarted then return end
    self.GuardStarted = true

    LP.CharacterAdded:Connect(function(char)
        task.wait(2)
        local hum = char:WaitForChild("Humanoid", 10)
        if hum and self.Flags.SpeedHack then
            pcall(function() hum.WalkSpeed = self.Config.SpeedValue end)
        end
        self.LastMobSeen = 0
        self:LogLine("Hồi sinh xong, chạy tiếp")
    end)

    -- watchdog: kẹt nhân vật / quá tải
    task.spawn(function()
        local noChar = 0
        local lastGc = os.clock()
        while _G.ZakaHub_Loaded do
            task.wait(2)
            if not self:Char() then
                noChar = noChar + 2
                if noChar > 12 then
                    noChar = 0
                    self:Invoke("respawn_remote", "LoadCharacter")
                    pcall(function() self:Fire("respawn_evt", "LoadCharacter") end)
                    self:LogLine("Nhân vật không load — thử hồi sinh")
                end
            else
                noChar = 0
            end
            if self.Config.LowEnd and os.clock() - lastGc > 45 then
                lastGc = os.clock()
                pcall(function() collectgarbage("collect") end)
            end
        end
    end)

    -- mất kết nối -> tự vào lại
    pcall(function()
        local cg = game:GetService("CoreGui")
        local prompt = cg:WaitForChild("RobloxPromptGui", 8)
        local overlay = prompt and prompt:WaitForChild("promptOverlay", 8)
        if overlay then
            overlay.ChildAdded:Connect(function(child)
                if child.Name == "ErrorPrompt" and self.Config.AutoRejoin then
                    task.wait(math.random(5, 12))
                    pcall(function() TeleportService:Teleport(game.PlaceId, LP) end)
                end
            end)
        end
    end)
end

---------------------------------------------------------------------------
-- 23. VÒNG ĐIỀU KHIỂN — AUTO BREAK + NHÃN
---------------------------------------------------------------------------
function Zaka:StartScheduler()
    if self.Scheduler then return end
    self.Scheduler = true
    task.spawn(function()
        local lastTick = os.clock()
        while self.Scheduler do
            task.wait(1)
            local now = os.clock()
            local dt = now - lastTick
            lastTick = now

            local busy = self.Flags.FarmLevel or self.Flags.AutoChest or self.Flags.AutoBoss
                or self.Flags.KillAura or self.Flags.AutoMastery or self.Flags.AutoCollect
                or self.Flags.WeaponFarm or self.Flags.AutoMasteryType or self.Flags.SeaFarm
                or self.Flags.RaidLoop or self.Flags.FruitSniper

            if busy then
                self.ActiveTime = self.ActiveTime + dt
            end

            if self.Gui and self.Gui.LevelLabel then
                pcall(function()
                    self.Gui.LevelLabel.Text = string.format(
                        "Lv %d • %d FPS • %.0f ph", self:Level(), self.Config.FPS or 0, self.ActiveTime / 60
                    )
                end)
            end

            if busy and now - (self.LastSaveAt or 0) > 30 then
                self.LastSaveAt = now
                self:SaveModules()
            end

            if busy and (self.Config.HopWhenStuck or 0) > 0 and self.IdleSince
                and os.clock() - self.IdleSince > self.Config.HopWhenStuck then
                self.IdleSince = nil
                self:Notify("Bí " .. tostring(self.Config.HopWhenStuck) .. "s — đổi server")
                self:Hop("bí")
                task.wait(8)
            end

            if busy and (self.Config.BreakEvery or 0) > 0
                and self.ActiveTime > self.Config.BreakEvery * 60 then
                local saved = {}
                for k, v in pairs(self.Flags) do
                    if v then saved[k] = true end
                end
                self:Notify("Nghỉ an toàn " .. tostring(self.Config.BreakFor) .. "s")
                for k in pairs(saved) do self.Flags[k] = false end
                self.ActiveTime = 0
                task.wait(self.Config.BreakFor or 45)
                for k in pairs(saved) do self.Flags[k] = true end
                if self.Flags.FarmLevel then self:StartFarm() end
                if self.Flags.AutoChest then self:StartChest() end
                if self.Flags.AutoBoss then self:StartBoss() end
                if self.Flags.KillAura then self:StartAura() end
                if self.Flags.AutoCollect then self:StartCollect() end
                if self.Flags.WeaponFarm then self:StartWeaponFarm() end
                if self.Flags.AutoMasteryType then self:StartMasteryType() end
                if self.Flags.SeaFarm then self:StartSeaFarm() end
                self:Notify("Chạy tiếp")
            end
        end
    end)
end

---------------------------------------------------------------------------
-- 24. TELEPORT MENU
---------------------------------------------------------------------------
Zaka.Travel = {
    { "Đảo chính (Biển 1)", "TravelMain" },
    { "Biển 2 (Dressrosa)", "TravelDressrosa" },
    { "Biển 3 (Zou)", "TravelZou" },
}

function Zaka:TravelTo(place)
    self:Invoke("travel_" .. place, place)
    self:Notify("Đang di chuyển: " .. place)
end

function Zaka:TPToPlayer(name)
    for _, pl in ipairs(Players:GetPlayers()) do
        if string.find(string.lower(pl.Name), string.lower(name), 1, true) and pl.Character then
            local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                self:TP(hrp.Position)
                self:Notify("TP tới " .. pl.Name)
                return
            end
        end
    end
    self:Notify("Không thấy người chơi: " .. tostring(name))
end

function Zaka:StopAll()
    for k in pairs(self.Flags) do self.Flags[k] = false end
    self:ClearESP()
    pcall(function() self:SaveModules() end)
    self:Notify("Đã dừng tất cả module")
end

---------------------------------------------------------------------------
-- 24B. HỆ VŨ KHÍ — FARM BẰNG TRÁI / KIẾM / SÚNG / MELEE
---------------------------------------------------------------------------
local VIM = game:GetService("VirtualInputManager")

Zaka.WeaponKeywords = {
    Fruit = { "fruit" },
    Sword = {
        "sword", "blade", "katana", "cutlass", "saber", "scythe", "trident",
        "bisento", "rengoku", "dagger", "scimitar", "rapier", "falchion",
        "wando", "kabutomaru", "saishi", "cane", "mace", "anchor", "glaive",
        "spear", "polearm", "axe", "hammer", "longsword", "greatsword",
        "saddi", "shisui", "yama", "tushita", "canvander", "twin hooks",
        "buddy", "koko", "fox lamp", "hook",
    },
    Gun = {
        "gun", "rifle", "bow", "pistol", "cannon", "launcher", "sling",
        "bazooka", "musket", "flintlock", "revolver", "kabucha", "bizarre",
        "dragonstorm", "acidum", "mortar", "harpoon", "carbine",
    },
    Melee = {
        "melee", "combat", "karate", "black leg", "death step", "claw",
        "dragon talon", "talon", "superhuman", "godhuman", "sanguine",
        "fishman", "sharkman", "dragon breath", "electro", "pole", "kung fu",
    },
}

Zaka.KeyMap = {
    Z = Enum.KeyCode.Z, X = Enum.KeyCode.X, C = Enum.KeyCode.C,
    V = Enum.KeyCode.V, F = Enum.KeyCode.F, E = Enum.KeyCode.E,
    Q = Enum.KeyCode.Q, R = Enum.KeyCode.R, G = Enum.KeyCode.G,
    T = Enum.KeyCode.T, B = Enum.KeyCode.B, N = Enum.KeyCode.N,
    M = Enum.KeyCode.M, H = Enum.KeyCode.H, Y = Enum.KeyCode.Y,
    U = Enum.KeyCode.U, J = Enum.KeyCode.J, K = Enum.KeyCode.K,
    L = Enum.KeyCode.L, P = Enum.KeyCode.P, O = Enum.KeyCode.O,
    I = Enum.KeyCode.I,
}

local function splitList(str)
    local out = {}
    if not str then return out end
    for part in string.gmatch(tostring(str), "[^,%s]+") do
        if part ~= "" then table.insert(out, part) end
    end
    return out
end
Zaka.SplitList = splitList

function Zaka:ObjPos(obj)
    if not obj then return nil end
    local ok, pos = pcall(function()
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Model") then
            local p = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        if obj:IsA("Tool") then
            local h = obj:FindFirstChild("Handle")
            return h and h.Position or nil
        end
        return nil
    end)
    if ok then return pos end
    return nil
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

function Zaka:ClassifyTool(tool)
    if not tool then return nil end
    local ok, name = pcall(function() return string.lower(tool.Name) end)
    if not ok or not name then return nil end
    for _, wt in ipairs({ "Fruit", "Sword", "Gun", "Melee" }) do
        for _, kw in ipairs(self.WeaponKeywords[wt]) do
            if string.find(name, kw, 1, true) then
                return wt
            end
        end
    end
    return nil
end

function Zaka:CurrentTool()
    local char = self:Char()
    if not char then return nil end
    return char:FindFirstChildOfClass("Tool")
end

function Zaka:EquipWeapon(wt, preferred)
    wt = wt or self.Config.WeaponType or "Fruit"
    preferred = preferred or self.Config.WeaponName or ""

    local cur = self:CurrentTool()
    if cur and self:ClassifyTool(cur) == wt then
        if preferred == "" or string.find(string.lower(cur.Name), string.lower(preferred), 1, true) then
            return cur
        end
    end

    local best
    for _, t in ipairs(self:AllTools()) do
        if self:ClassifyTool(t) == wt and t:IsDescendantOf(LP) then
            if preferred ~= "" then
                if string.find(string.lower(t.Name), string.lower(preferred), 1, true) then
                    best = t
                    break
                end
            elseif not best then
                best = t
            end
        end
    end

    if not best and preferred ~= "" then
        for _, t in ipairs(self:AllTools()) do
            if self:ClassifyTool(t) == wt then best = t; break end
        end
    end

    if not best then
        if not self.WarnedNoWeapon or os.clock() - self.WarnedNoWeapon > 30 then
            self.WarnedNoWeapon = os.clock()
            self:Notify("Không thấy vũ khí loại " .. tostring(wt) .. " trong túi")
        end
        return nil
    end

    local hum = self:Hum()
    if not hum then return nil end
    local ok = pcall(function() hum:EquipTool(best) end)
    if not ok then return nil end
    task.wait(0.12)
    return best
end

function Zaka:PressKey(name, hold)
    local keyName = string.upper(tostring(name or ""))
    local key = self.KeyMap[keyName]
    if not key then return false end
    if not self.SkillCd then self.SkillCd = {} end

    local now = os.clock()
    local cd = (self.Config.SkillCooldown or 1.2) * (self.Config.DelayMul or 1)
    if (self.SkillCd[keyName] or 0) > now then return false end
    self.SkillCd[keyName] = now + cd + math.random() * 0.3

    local ok = pcall(function()
        VIM:SendKeyEvent(true, key, false, game)
        task.wait(hold or 0.06)
        VIM:SendKeyEvent(false, key, false, game)
    end)
    if not ok then
        pcall(function() keypress(key) end)
        task.wait(0.06)
        pcall(function() keyrelease(key) end)
    end
    return true
end

function Zaka:PickWeaponTarget()
    local hrp = self:HRP()
    if not hrp then return nil end

    if self.Config.FarmQuestMob ~= false then
        local okQ, q = pcall(function() return self:PickQuest() end)
        if okQ and q then
            local found = self:FindMobs(q[3])
            if #found > 0 then
                return { model = found[1].model, part = found[1].part }
            end
        end
    end

    local w = self:WorldData()
    local best, bestD
    for _, m in ipairs(w.mobs) do
        local ok, d = pcall(function() return (m.pos - hrp.Position).Magnitude end)
        if ok and d and d < 4000 then
            if not bestD or d < bestD then
                best, bestD = m, d
            end
        end
    end
    if best then
        return { model = best.obj, part = best.obj:FindFirstChild("HumanoidRootPart") }
    end
    return nil
end

function Zaka:WeaponFarmStep()
    if not self:Alive() then self:Sleep(1.5, 1); return end
    if self:HPPercent() < (self.Config.HPStop or 0) then
        self:Sleep(3, 2)
        return
    end

    local wt = self.Config.WeaponType or "Fruit"
    local tool = self:EquipWeapon(wt, self.Config.WeaponName)
    if not tool then
        self:Sleep(2, 1)
        return
    end

    local target = self:PickWeaponTarget()
    if not target then
        self.IdleSince = self.IdleSince or os.clock()
        self:Sleep(1, 0.6)
        return
    end
    self.IdleSince = nil

    self:TPToPart(target.part)
    self:Sleep(0.15, 0.2)

    local keys = splitList(self.Config.SkillKeys or "Z,X,C,V")
    local t0 = os.clock()
    while self.Flags.WeaponFarm and os.clock() - t0 < 12 do
        local model = target.model
        if not model or not model.Parent then break end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then break end

        local hrp = self:HRP()
        local part = model:FindFirstChild("HumanoidRootPart")
        if hrp and part then
            pcall(function() part.CFrame = hrp.CFrame * CFrame.new(0, 0, -3.2) end)
        end

        if self.Config.UseSkills ~= false then
            for _, k in ipairs(keys) do
                if not self.Flags.WeaponFarm then break end
                self:PressKey(k)
                self:Sleep(self.Config.SkillDelay or 0.35, 0.2)
            end
        end
        if self.Config.UseM1 ~= false then
            self:Attack()
            self:Sleep(self.Config.M1Delay or 0.2, 0.15)
        end
    end

    if self.Flags.AutoCollect then
        pcall(function() self:CollectNearby(90) end)
    end
end

function Zaka:StartWeaponFarm()
    if self.WeaponFarmRunning then return end
    self.WeaponFarmRunning = true
    task.spawn(function()
        self:Notify("Farm bằng " .. tostring(self.Config.WeaponType or "Fruit"))
        while self.Flags.WeaponFarm do
            local ok, err = pcall(function() self:WeaponFarmStep() end)
            if not ok then
                self:LogLine("WeaponFarm lỗi: " .. tostring(err))
                self:Sleep(1, 0.8)
            end
            task.wait()
        end
        self.WeaponFarmRunning = false
        self:Notify("Đã dừng farm bằng vũ khí")
    end)
end

-- Luyện mastery theo loại: đổi qua từng vũ khí cùng loại, mỗi cây 45s
function Zaka:MasteryTypeStep()
    local wt = self.Config.WeaponType or "Fruit"
    self.MasteryRotate = (self.MasteryRotate or 0) + 1
    local list = {}
    for _, t in ipairs(self:AllTools()) do
        if self:ClassifyTool(t) == wt then table.insert(list, t) end
    end
    if #list == 0 then
        self:Sleep(2, 1)
        return
    end

    local idx = ((self.MasteryRotate - 1) % #list) + 1
    local tool = list[idx]
    local hum = self:Hum()
    if not hum or not tool then return end
    pcall(function() hum:EquipTool(tool) end)
    task.wait(0.2)

    local keys = splitList(self.Config.SkillKeys or "Z,X,C,V")
    local target = self:PickWeaponTarget()
    if not target then self:Sleep(1, 0.5); return end

    self:TPToPart(target.part)
    local t0 = os.clock()
    while self.Flags.AutoMasteryType and os.clock() - t0 < 45 do
        local model = target.model
        if not model or not model.Parent then break end
        local h = model:FindFirstChildOfClass("Humanoid")
        if not h or h.Health <= 0 then break end
        local hrp = self:HRP()
        local part = model:FindFirstChild("HumanoidRootPart")
        if hrp and part then
            pcall(function() part.CFrame = hrp.CFrame * CFrame.new(0, 0, -3.2) end)
        end
        for _, k in ipairs(keys) do
            if not self.Flags.AutoMasteryType then break end
            self:PressKey(k)
            self:Sleep(0.3, 0.2)
        end
        self:Attack()
        self:Sleep(0.2, 0.15)
    end
end

function Zaka:StartMasteryType()
    if self.MasteryTypeRunning then return end
    self.MasteryTypeRunning = true
    task.spawn(function()
        self:Notify("Luyện mastery loại " .. tostring(self.Config.WeaponType or "Fruit"))
        while self.Flags.AutoMasteryType do
            local ok = pcall(function() self:MasteryTypeStep() end)
            if not ok then self:Sleep(1, 0.8) end
            task.wait()
        end
        self.MasteryTypeRunning = false
    end)
end

function Zaka:AutoAwaken()
    local key = self.Config.AwakenKey or "F"
    self:PressKey(key, 0.08)
end

---------------------------------------------------------------------------
-- 24C. HACK HOT — SNIPER TRÁI / HAKI / KEN / SEA BEAST / RAID / INF JUMP
---------------------------------------------------------------------------
Zaka.SeaTargets = {
    "Sea Beast", "Terror Shark", "Ship", "Pirate Ship", "Marine Ship",
    "Fishman", "Island Turtle", "Sea King", "Kraken",
}

function Zaka:FruitSniperStep()
    local watch = splitList(self.Config.FruitWatch or "")
    if #watch == 0 then return false end

    local w = self:WorldData()
    for _, f in ipairs(w.fruits) do
        local nm = string.lower(f.name or "")
        for _, want in ipairs(watch) do
            if string.find(nm, string.lower(want), 1, true) then
                local pos = self:ObjPos(f.obj)
                if pos then
                    self:Notify("Thấy trái " .. tostring(f.name) .. " — bay tới nhặt")
                    self:TP(pos)
                    self:Sleep(0.35, 0.25)
                    pcall(function() self:Touch(f.obj:IsA("BasePart") and f.obj or f.obj:FindFirstChildWhichIsA("BasePart")) end)
                    self:CollectNearby(30)
                    self:SendWebhook("ZakaHub: thấy " .. tostring(f.name))
                    return true
                end
            end
        end
    end
    return false
end

function Zaka:StartFruitSniper()
    if self.SniperRunning then return end
    self.SniperRunning = true
    self.SniperMissSince = os.clock()
    task.spawn(function()
        self:Notify("Bật sniper trái: " .. tostring(self.Config.FruitWatch))
        while self.Flags.FruitSniper do
            local ok, found = pcall(function() return self:FruitSniperStep() end)
            if ok and found then
                self.SniperMissSince = os.clock()
                self:Sleep(2, 1)
            else
                local after = self.Config.SniperHopAfter or 0
                if after > 0 and os.clock() - (self.SniperMissSince or os.clock()) > after then
                    self.SniperMissSince = os.clock()
                    self:Notify("Không thấy trái mục tiêu — đổi server")
                    pcall(function() self:Hop("sniper trái") end)
                    self:Sleep(6, 2)
                end
                self:Sleep(1.5, 1)
            end
        end
        self.SniperRunning = false
        self:Notify("Đã tắt sniper trái")
    end)
end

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

function Zaka:StartAutoHaki()
    if self.HakiRunning then return end
    self.HakiRunning = true
    task.spawn(function()
        while self.Flags.AutoHaki do
            pcall(function()
                local tool = self:FindHakiTool()
                if tool then
                    local hum = self:Hum()
                    if hum then
                        pcall(function() hum:EquipTool(tool) end)
                        task.wait(0.15)
                        pcall(function() tool:Activate() end)
                    end
                end
            end)
            self:Sleep(4, 2)
        end
        self.HakiRunning = false
    end)
end

function Zaka:StartKenDodge()
    if self.KenRunning then return end
    self.KenRunning = true
    task.spawn(function()
        while self.Flags.KenDodge do
            pcall(function()
                local hrp = self:HRP()
                if not hrp then return end
                local radius = self.Config.KenRadius or 40
                local threat = false
                for _, pl in ipairs(Players:GetPlayers()) do
                    if pl ~= LP and pl.Character then
                        local p = pl.Character:FindFirstChild("HumanoidRootPart")
                        if p and (p.Position - hrp.Position).Magnitude < radius then
                            threat = true
                            break
                        end
                    end
                end
                if threat then
                    local tool = self:FindHakiTool()
                    if tool then
                        local hum = self:Hum()
                        if hum then
                            pcall(function() hum:EquipTool(tool) end)
                            task.wait(0.1)
                            pcall(function() tool:Activate() end)
                        end
                    end
                end
            end)
            self:Sleep(1.2, 0.8)
        end
        self.KenRunning = false
    end)
end

function Zaka:StartInfJump()
    if self.InfJumpConn then
        pcall(function() self.InfJumpConn:Disconnect() end)
    end
    self.InfJumpConn = UIS.JumpRequest:Connect(function()
        if self.Flags.InfJump then
            local hum = self:Hum()
            if hum then
                pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
            end
        end
    end)
end

function Zaka:StartSeaFarm()
    if self.SeaRunning then return end
    self.SeaRunning = true
    task.spawn(function()
        while self.Flags.SeaFarm do
            local ok = pcall(function()
                local hrp = self:HRP()
                if not hrp then return end
                local best, bestD
                for _, v in ipairs(workspace:GetDescendants()) do
                    if (v:IsA("Model") or v:IsA("BasePart")) and not Players:GetPlayerFromCharacter(v) then
                        local nm = string.lower(v.Name)
                        local matched = false
                        for _, kw in ipairs(self.SeaTargets) do
                            if string.find(nm, string.lower(kw), 1, true) then matched = true; break end
                        end
                        if matched then
                            local pos = self:ObjPos(v)
                            local hp = nil
                            local hum = v:FindFirstChildOfClass("Humanoid")
                            if hum then hp = hum.Health end
                            if pos and (hp == nil or hp > 0) then
                                local d = (pos - hrp.Position).Magnitude
                                if not bestD or d < bestD then best, bestD = v, d end
                            end
                        end
                    end
                end
                if best then
                    local pos = self:ObjPos(best)
                    if pos then
                        self:TP(pos)
                        self:Sleep(0.4, 0.3)
                        local hum = best:FindFirstChildOfClass("Humanoid")
                        if hum then
                            local part = best:FindFirstChild("HumanoidRootPart")
                            local myHrp = self:HRP()
                            if part and myHrp then
                                pcall(function() part.CFrame = myHrp.CFrame * CFrame.new(0, 0, -4) end)
                            end
                        end
                        self:Attack()
                        for _, k in ipairs(splitList(self.Config.SkillKeys or "Z,X,C,V")) do
                            self:PressKey(k)
                            self:Sleep(0.25, 0.2)
                        end
                    end
                else
                    self:Sleep(1.5, 1)
                end
            end)
            if not ok then self:Sleep(1, 0.8) end
            task.wait()
        end
        self.SeaRunning = false
    end)
end

function Zaka:StartRaidLoop()
    if self.RaidRunning then return end
    self.RaidRunning = true
    task.spawn(function()
        while self.Flags.RaidLoop do
            pcall(function()
                self:Invoke("buy_microchip", "Microchip")
                self:Sleep(1.2, 0.8)
                self:StartRaid()
                self:Sleep(45, 10)
            end)
            self:Sleep(5, 3)
        end
        self.RaidRunning = false
    end)
end

function Zaka:QuickEquipWeapon()
    local wt = self.Config.WeaponType or "Fruit"
    local t = self:EquipWeapon(wt, self.Config.WeaponName)
    if t then
        self:Notify("Đã trang bị: " .. t.Name .. " (" .. wt .. ")")
    else
        self:Notify("Không tìm thấy vũ khí " .. wt)
    end
end

function Zaka:SetWeaponType(wt)
    self.Config.WeaponType = wt
    self:SaveConfig()
    self:Notify("Loại vũ khí: " .. tostring(wt))
    pcall(function() self:QuickEquipWeapon() end)
end

---------------------------------------------------------------------------
-- 25. BUILD GUI
---------------------------------------------------------------------------
function Zaka:BuildPanels()
    local T = {}

    -- FARM
    T.farm = self:Tab("Farm")
    self:Section(T.farm, "Auto farm")
    self:Toggle(T.farm, "FarmLevel", "Auto farm level + quest", false, function(v)
        if v then self:StartFarm() end
        self:SaveModules()
    end)
    self:Toggle(T.farm, "AutoCollect", "Tự nhặt item / trái rơi", false, function(v)
        if v then self:StartCollect() end
        self:SaveModules()
    end)
    self:Slider(T.farm, "HPStop", "Dừng khi máu dưới", 0, 90, self.Config.HPStop, "%")
    self:TextBox(T.farm, "QuestName", "Ép tên quest (rỗng = tự chọn theo level)", self.Config.QuestName)
    self:Button(T.farm, "Trả / nhận quest ngay", function()
        local q = self:PickQuest()
        self:TryTurnIn(q)
        self.CurrentQuestKey = nil
        self:StartQuest(q, true)
        self:Notify("Đã thử trả + nhận lại quest: " .. q[2])
    end)
    self:Hint(T.farm, "Farm level tự nhận quest theo level, tìm mob trong map, kéo mob và đánh. Không hard-code toạ độ nên map update vẫn chạy.")

    -- CHEST / BOSS
    T.world = self:Tab("Chest / Boss")
    self:Section(T.world, "Thu thập")
    self:Toggle(T.world, "AutoChest", "Auto chest", false, function(v)
        if v then self:StartChest() end
        self:SaveModules()
    end)
    self:Toggle(T.world, "AutoBoss", "Auto boss", false, function(v)
        if v then self:StartBoss() end
        self:SaveModules()
    end)
    self:Button(T.world, "Auto raid (thử tự vào)", function() self:StartRaid() end)
    self:Slider(T.world, "HopWhenStuck", "Đổi server nếu bí (giây, 0 = tắt)", 0, 300, self.Config.HopWhenStuck, "s")
    self:Button(T.world, "Đổi server ngay", function() self:Hop("thủ công") end)

    -- COMBAT
    T.combat = self:Tab("Chiến đấu")
    self:Section(T.combat, "Kill aura")
    self:Toggle(T.combat, "KillAura", "Kill aura (mob)", false, function(v)
        if v then self:StartAura() end
    end)
    self:Slider(T.combat, "AuraRadius", "Bán kính aura", 5, 120, self.Config.AuraRadius)
    self:Toggle(T.combat, "AuraPlayers", "Đánh cả người chơi (dễ bị report)", false)
    self:Section(T.combat, "Luyện vũ khí")
    self:Toggle(T.combat, "AutoMastery", "Auto mastery", false, function(v)
        if v then self:StartMastery() end
    end)
    self:TextBox(T.combat, "ToolName", "Tên vũ khí (rỗng = tool đang cầm)", self.Config.ToolName or "")

    -- ESP
    T.esp = self:Tab("ESP")
    self:Section(T.esp, "Hiển thị")
    self:Toggle(T.esp, "ESPFruit", "ESP trái", false)
    self:Toggle(T.esp, "ESPChest", "ESP chest", false)
    self:Toggle(T.esp, "ESPBoss", "ESP boss", false)
    self:Toggle(T.esp, "ESPPlayer", "ESP người chơi", false)
    self:Hint(T.esp, "ESP tự giới hạn số nhãn khi bật chế độ máy yếu để không tụt FPS.")

    -- MOVE
    T.move = self:Tab("Di chuyển")
    self:Section(T.move, "Bay / xuyên")
    self:Toggle(T.move, "Fly", "Fly (theo hướng camera)", false, function(v)
        if v then self:StartFly() end
    end)
    self:Toggle(T.move, "Noclip", "Noclip", false, function(v)
        if v then self:NoclipLoop() end
    end)
    self:Toggle(T.move, "SpeedHack", "Speed", false, function(v)
        if v then
            self:ApplySpeed(self.Config.SpeedValue)
            local hum = self:Hum()
            if hum then hum.WalkSpeed = self.Config.SpeedValue end
        else
            local hum = self:Hum()
            if hum then hum.WalkSpeed = 16 end
        end
    end)
    self:Slider(T.move, "SpeedValue", "Tốc độ chạy", 16, 300, self.Config.SpeedValue, "", function(v)
        local hum = self:Hum()
        if hum and self.Flags.SpeedHack then hum.WalkSpeed = v end
    end)
    self:Section(T.move, "Dịch chuyển")
    for _, tv in ipairs(self.Travel) do
        self:Button(T.move, "→ " .. tv[1], function() self:TravelTo(tv[2]) end)
    end
    local tpBox
    tpBox = self:TextBox(T.move, "TPPlayer", "Tên người chơi để TP tới", "", function(v)
        if v ~= "" then self:TPToPlayer(v) end
    end)

    -- UTIL
    T.util = self:Tab("Tiện ích")
    self:Section(T.util, "Điểm & haki")
    self:Toggle(T.util, "AutoStats", "Auto chia điểm", false, function(v)
        if v then self:StartStats() end
    end)
    self:TextBox(T.util, "StatsOrder", "Thứ tự chia điểm (cách nhau dấu phẩy)", self.Config.StatsOrder or "Melee,Defense,Sword,Gun,Blox Fruit")
    self:Button(T.util, "Mua Geppo", function() self:BuyHaki("Geppo") end)
    self:Button(T.util, "Mua Soru", function() self:BuyHaki("Soru") end)
    self:Button(T.util, "Mua Buso (Haki vũ trang)", function() self:BuyHaki("Buso") end)
    self:Section(T.util, "Code & thông báo")
    self:TextBox(T.util, "Codes", "Danh sách code, cách nhau dấu phẩy", "")
    self:Button(T.util, "Nhập toàn bộ code", function() self:RedeemCodes() end)
    self:TextBox(T.util, "Webhook", "Webhook Discord (tuỳ chọn)", self.Config.Webhook)
    self:Button(T.util, "Test webhook", function() self:SendWebhook("Test từ ZakaHub") end)
    self:Section(T.util, "Chống AFK")
    self:Toggle(T.util, "AntiAFK", "Anti AFK (treo không bị đá)", false)

    -- HỆ VŨ KHÍ
    T.weapon = self:Tab("Vũ khí")
    self:Section(T.weapon, "Chọn loại farm")
    self:Button(T.weapon, "TRÁI ÁC QUỶ", function() self:SetWeaponType("Fruit") end, Color3.fromRGB(60, 44, 96))
    self:Button(T.weapon, "KIẾM", function() self:SetWeaponType("Sword") end, Color3.fromRGB(34, 62, 92))
    self:Button(T.weapon, "SÚNG", function() self:SetWeaponType("Gun") end, Color3.fromRGB(40, 78, 58))
    self:Button(T.weapon, "MELEE (tay không)", function() self:SetWeaponType("Melee") end, Color3.fromRGB(84, 52, 40))
    self:Button(T.weapon, "→ Trang bị ngay", function() self:QuickEquipWeapon() end)
    self:TextBox(T.weapon, "WeaponName", "Ép tên vũ khí (rỗng = tự chọn cùng loại)", self.Config.WeaponName or "")
    self:Section(T.weapon, "Auto farm theo vũ khí")
    self:Toggle(T.weapon, "WeaponFarm", "Auto farm bằng vũ khí đang chọn", false, function(v)
        if v then self:StartWeaponFarm() end
        self:SaveModules()
    end)
    self:Toggle(T.weapon, "UseSkills", "Dùng skill (Z X C V)", self.Config.UseSkills, function(v)
        self.Config.UseSkills = v
        self:SaveConfig()
    end)
    self:Toggle(T.weapon, "UseM1", "Đánh thường liên tục", self.Config.UseM1, function(v)
        self.Config.UseM1 = v
        self:SaveConfig()
    end)
    self:TextBox(T.weapon, "SkillKeys", "Phím skill, cách nhau dấu phẩy (Z,X,C,V)", self.Config.SkillKeys or "Z,X,C,V")
    self:Slider(T.weapon, "SkillDelay", "Nghỉ giữa 2 skill", 0.1, 1.5, self.Config.SkillDelay or 0.35, "s")
    self:Slider(T.weapon, "SkillCooldown", "Hồi mỗi phím skill", 0.3, 5, self.Config.SkillCooldown or 1.2, "s")
    self:Slider(T.weapon, "M1Delay", "Nghỉ giữa 2 đòn thường", 0.05, 1, self.Config.M1Delay or 0.2, "s")
    self:Toggle(T.weapon, "FarmQuestMob", "Ưu tiên mob của quest", self.Config.FarmQuestMob, function(v)
        self.Config.FarmQuestMob = v
        self:SaveConfig()
    end)
    self:Button(T.weapon, "Thức tỉnh trái (bấm phím F)", function() self:AutoAwaken() end, Color3.fromRGB(96, 60, 36))
    self:Section(T.weapon, "Luyện mastery theo loại")
    self:Toggle(T.weapon, "AutoMasteryType", "Luyện mastery mọi cây cùng loại", false, function(v)
        if v then self:StartMasteryType() end
        self:SaveModules()
    end)
    self:Hint(T.weapon, "Chọn loại → script tự lấy vũ khí đúng loại trong túi (trái: tên có 'Fruit', kiếm theo bộ từ khoá, súng, melee). Không có cây nào thì báo trong log.")

    -- HACK HOT
    T.hot = self:Tab("Hack hot")
    self:Section(T.hot, "Sniper trái")
    self:Toggle(T.hot, "FruitSniper", "Sniper trái theo danh sách", false, function(v)
        if v then self:StartFruitSniper() end
        self:SaveModules()
    end)
    self:TextBox(T.hot, "FruitWatch", "Tên trái cần tìm, cách nhau dấu phẩy", self.Config.FruitWatch or "")
    self:Slider(T.hot, "SniperHopAfter", "Không thấy thì đổi server sau (0 = tắt)", 0, 300, self.Config.SniperHopAfter or 0, "s")
    self:Section(T.hot, "Haki / né đòn")
    self:Toggle(T.hot, "AutoHaki", "Tự bật haki (Buso / Observation)", false, function(v)
        if v then self:StartAutoHaki() end
        self:SaveModules()
    end)
    self:Toggle(T.hot, "KenDodge", "Auto né khi có người tới gần (Ken)", false, function(v)
        if v then self:StartKenDodge() end
    end)
    self:Slider(T.hot, "KenRadius", "Bán kính bật né", 10, 120, self.Config.KenRadius or 40)
    self:Section(T.hot, "Di chuyển / treo máy")
    self:Toggle(T.hot, "InfJump", "Nhảy vô hạn", false, function(v)
        if v then self:StartInfJump() end
        self:SaveModules()
    end)
    self:Toggle(T.hot, "SeaFarm", "Farm sea beast / tàu", false, function(v)
        if v then self:StartSeaFarm() end
        self:SaveModules()
    end)
    self:Toggle(T.hot, "RaidLoop", "Auto raid lặp (tự mua chip)", false, function(v)
        if v then self:StartRaidLoop() end
        self:SaveModules()
    end)
    self:Hint(T.hot, "Mấy cái phụ thuộc remote của game (raid, mua chip) có thể lệch sau update — bấm tay 1 lần rồi bật lại.")

    -- ANTI BAN / HIỆU NĂNG
    T.perf = self:Tab("Chống ban / Máy yếu")
    self:Section(T.perf, "Hành vi")
    self:Toggle(T.perf, "Stealth", "Chế độ nín (chậm + an toàn)", self.Config.Stealth, function(v)
        self.Config.Stealth = v
        self:SaveConfig()
    end)
    self:Slider(T.perf, "DelayMul", "Hệ số giãn cách", 1, 4, self.Config.DelayMul, "x", function(v)
        self.Config.DelayMul = v
        self:SaveConfig()
    end)
    self:Toggle(T.perf, "SlowTP", "TP từng chặng (ít bị soi)", self.Config.SlowTP, function(v)
        self.Config.SlowTP = v
        self:SaveConfig()
    end)
    self:Toggle(T.perf, "Jitter", "Lệch toạ độ ngẫu nhiên", self.Config.Jitter, function(v)
        self.Config.Jitter = v
        self:SaveConfig()
    end)
    self:Slider(T.perf, "BreakEvery", "Tự nghỉ sau mỗi (phút, 0 = tắt)", 0, 180, self.Config.BreakEvery, "p", function(v)
        self.Config.BreakEvery = v
        self:SaveConfig()
    end)
    self:Slider(T.perf, "BreakFor", "Thời gian nghỉ", 10, 300, self.Config.BreakFor, "s", function(v)
        self.Config.BreakFor = v
        self:SaveConfig()
    end)
    self:Section(T.perf, "Hiệu năng")
    self:Toggle(T.perf, "LowEnd", "Chế độ máy yếu (giảm lag)", self.Config.LowEnd, function(v)
        self.Config.LowEnd = v
        self:ApplyLowGraphics(v)
        self:SaveConfig()
    end)
    self:Toggle(T.perf, "AutoLowEnd", "Tự bật máy yếu khi FPS thấp", self.Config.AutoLowEnd, function(v)
        self.Config.AutoLowEnd = v
        self:SaveConfig()
    end)
    self:Toggle(T.perf, "AggressiveClean", "Dọn hiệu ứng mạnh tay", self.Config.AggressiveClean, function(v)
        self.Config.AggressiveClean = v
        self:SaveConfig()
    end)
    self:Button(T.perf, "Dọn rác bộ nhớ ngay", function()
        pcall(function() collectgarbage("collect") end)
        self:CleanEffects()
    end)
    self:Section(T.perf, "Ổn định")
    self:Toggle(T.perf, "AutoRejoin", "Tự vào lại khi mất kết nối", self.Config.AutoRejoin, function(v)
        self.Config.AutoRejoin = v
        self:SaveConfig()
    end)
    self:Toggle(T.perf, "AutoResume", "Tự chạy lại module sau khi load", self.Config.AutoResume, function(v)
        self.Config.AutoResume = v
        self:SaveConfig()
    end)
    self:Button(T.perf, "LƯU CẤU HÌNH", function()
        self:SaveConfig()
        self:Notify("Đã lưu cấu hình")
    end, Color3.fromRGB(34, 70, 60))
    self:Button(T.perf, "DỪNG TẤT CẢ", function() self:StopAll() end, Color3.fromRGB(96, 38, 46))

    self.Panels = T
    return T
end

---------------------------------------------------------------------------
-- 26. INIT / UNLOAD
---------------------------------------------------------------------------
function Zaka:Init()
    self:BuildGui()
    self:BuildPanels()
    self:StartScheduler()
    self:StartESP()
    self:StartAntiAFK()
    self:StartAutoQuality()
    self:StartCrashGuard()
    self:NoclipLoop()

    if self.Config.LowEnd then
        self:ApplyLowGraphics(true)
    end

    local hotkeyConn = UIS.InputBegan:Connect(function(input, busy)
        if busy then return end
        if input.KeyCode == Enum.KeyCode.RightControl then
            if self.Gui and self.Gui.Window then
                self.Gui.Window.Visible = not self.Gui.Window.Visible
            end
        end
    end)
    table.insert(self.Connections, hotkeyConn)

    self:Notify("ZakaHub v" .. self.Version .. " đã load. FPS: " .. tostring(self.Config.FPS or 0))

    if self.Config.AutoResume then
        pcall(function() self:ResumeModules() end)
    end
end

function Zaka:Unload()
    self.Scheduler = false
    self.ESPThread = false
    pcall(function() self:StopAll() end)
    pcall(function() self:ClearESP() end)

    for _, c in ipairs(self.Connections) do
        pcall(function() c:Disconnect() end)
    end
    self.Connections = {}

    for _, key in ipairs({ "QualityConn", "NoclipConn", "AFKConn", "InfJumpConn" }) do
        local c = self[key]
        if c then pcall(function() c:Disconnect() end) end
        self[key] = nil
    end

    if self.Gui and self.Gui.Root then
        pcall(function() self.Gui.Root:Destroy() end)
    end
    self.SpeedThread = false
    self.FlyThread = false
    self.Gui = {}
    _G.ZakaHub_Loaded = false
end

---------------------------------------------------------------------------
-- 27. START
---------------------------------------------------------------------------
local ok, err = pcall(function()
    Zaka:LoadConfig()
    Zaka:Init()
end)

if not ok then
    if Zaka.Notify then
        Zaka:Notify("Lỗi khởi động: " .. tostring(err))
    else
        warn("ZakaHub start error: " .. tostring(err))
    end
end

return Zaka
