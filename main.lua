--[[ pottasium.gg | Complete Fixed Main ]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local function req(o)
    local f = (syn and syn.request) or http_request or request
    if not f then return {Success=false, Body=""} end
    o = o or {}
    o.Method = o.Method or "GET"
    o.Headers = o.Headers or {["Content-Type"]="application/json"}
    local ok, r = pcall(f, o)
    return (ok and r) or {Success=false, Body=""}
end

local S = {
    Aimbot=false, AimLock=false, AimbotSticky=false, AimbotPart="Head",
    Radius=180, Lerp=0.25, ShowFOV=false, TeamCheck=false, WallCheck=false,
    SilentAim=false, SilentStick=false, SilentManipulation=false, SilentPart="Head",
    Ragebot=false, Rage360=false, RageAutoFire=false, RageSilent=false,
    Triggerbot=false, AutoKill=false,
    SniperAim=false, SniperSilent=false,
    AutoParry=false, AutoBlock=false, AutoDodge=false, MeleeAura=false,
    MasterESP=false, ESP=false, ESPBox=false, ESPName=false, ESPDistance=false,
    HealthBar=false, ESPTracer=false, Highlights=false, MaxDistance=1000,
    AntiFlash=false, AntiSmoke=false, AntiFog=false, Fullbright=false,
    RapidFire=false, NoSpread=false, NoRecoil=false, InfiniteAmmo=false,
    UnlockAll=false, AllGunSkins=false, SkinChanger=false, WrapChanger=false,
    Fly=false, FlySpeed=55, Noclip=false, SpeedHack=false, Speed=32,
    InfiniteJump=false, Godmode=false, AntiVoid=false, TeleportToPlayer=false,
    AntiFling=false, AntiTeleport=false, FakePos=false, AntiAim=false,
    DeviceSpoof=false, StaffDetector=false, ChatSpam=false, DebugConsole=false,
    AIBotEnabled=false, AIBotFollow=false, AIBotChase=false,
}
_G.pottasiumSettings = S

local FONT = Enum.Font.Montserrat
local FONT_BOLD = Enum.Font.MontserratBold
local BG = Color3.fromRGB(15,15,17)
local SIDE = Color3.fromRGB(18,18,21)
local PANEL = Color3.fromRGB(24,24,28)
local BTN = Color3.fromRGB(32,32,37)
local BTN_ACTIVE = Color3.fromRGB(38,38,43)
local ACCENT = Color3.fromRGB(55,145,255)
local TEXT = Color3.fromRGB(240,240,240)
local DIM = Color3.fromRGB(125,125,135)

local function corner(p,r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 5)
    c.Parent = p
end

local function getParent()
    if gethui then
        local ok, h = pcall(gethui)
        if ok and h then return h end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

if _G.pottasiumGui then pcall(function() _G.pottasiumGui:Destroy() end) end
local gui = Instance.new("ScreenGui")
gui.Name = "pottasium.gg"
gui.ResetOnSpawn = false
gui.Parent = getParent()
_G.pottasiumGui = gui

local Power = Instance.new("TextButton")
Power.Size = UDim2.new(0,40,0,40)
Power.Position = UDim2.new(0,12,0,100)
Power.BackgroundColor3 = SIDE
Power.Text = "</>"
Power.TextColor3 = ACCENT
Power.TextSize = 12
Power.Font = FONT_BOLD
Power.Parent = gui
corner(Power, 8)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,600,0,440)
Main.Position = UDim2.new(0.5,-300,0.5,-220)
Main.BackgroundColor3 = BG
Main.BorderSizePixel = 0
Main.Parent = gui
corner(Main, 10)

local scale = Instance.new("UIScale")
scale.Scale = 0.78
scale.Parent = Main

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,132,1,0)
Sidebar.BackgroundColor3 = SIDE
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
corner(Sidebar, 10)

local BrandRow = Instance.new("Frame")
BrandRow.BackgroundTransparency = 1
BrandRow.Size = UDim2.new(1,-16,0,32)
BrandRow.Position = UDim2.new(0,10,0,10)
BrandRow.Parent = Sidebar

local Brand = Instance.new("TextLabel")
Brand.BackgroundTransparency = 1
Brand.Text = "pottasium.gg"
Brand.TextSize = 16
Brand.Font = FONT_BOLD
Brand.TextColor3 = ACCENT
Brand.TextXAlignment = Enum.TextXAlignment.Left
Brand.Size = UDim2.new(0,0,0,24)
Brand.AutomaticSize = Enum.AutomaticSize.X
Brand.Parent = BrandRow

local Underline = Instance.new("Frame")
Underline.BackgroundColor3 = ACCENT
Underline.BorderSizePixel = 0
Underline.Size = UDim2.new(1,0,0,2)
Underline.Position = UDim2.new(0,0,1,-1)
Underline.Parent = Brand

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,20,0,20)
Close.Position = UDim2.new(1,-20,0,2)
Close.BackgroundTransparency = 1
Close.Text = "×"
Close.TextSize = 16
Close.TextColor3 = DIM
Close.Font = FONT_BOLD
Close.Parent = BrandRow

local NavHolder = Instance.new("ScrollingFrame")
NavHolder.BackgroundTransparency = 1
NavHolder.BorderSizePixel = 0
NavHolder.ScrollBarThickness = 2
NavHolder.Size = UDim2.new(1,-10,1,-52)
NavHolder.Position = UDim2.new(0,5,0,46)
NavHolder.Parent = Sidebar
NavHolder.AutomaticCanvasSize = Enum.AutomaticSize.Y

local NavLay = Instance.new("UIListLayout")
NavLay.Padding = UDim.new(0,3)
NavLay.SortOrder = Enum.SortOrder.LayoutOrder
NavLay.Parent = NavHolder

local Pages, NavBtns = {}, {}

local function setTab(name)
    for k,v in pairs(Pages) do v.Visible = (k == name) end
    for k,b in pairs(NavBtns) do
        local active = (k == name)
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = active and BTN_ACTIVE or SIDE,
            BackgroundTransparency = active and 0 or 1
        }):Play()
        b.Icon.TextColor3 = active and ACCENT or DIM
        b.Label.TextColor3 = active and TEXT or DIM
    end
end

local function addGroup(txt)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextSize = 8
    l.Font = FONT
    l.TextColor3 = DIM
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Size = UDim2.new(1,-8,0,14)
    l.Parent = NavHolder
end

local function addNav(name, display, glyph)
    local b = Instance.new("TextButton")
    b.AutoButtonColor = false
    b.BackgroundTransparency = 1
    b.BackgroundColor3 = SIDE
    b.Text = ""
    b.Size = UDim2.new(1,0,0,26)
    b.Parent = NavHolder
    corner(b, 5)

    local ic = Instance.new("TextLabel")
    ic.Name = "Icon"
    ic.BackgroundTransparency = 1
    ic.Text = glyph
    ic.TextSize = 11
    ic.Font = FONT_BOLD
    ic.TextColor3 = DIM
    ic.Size = UDim2.new(0,18,0,18)
    ic.Position = UDim2.new(0,6,0.5,-9)
    ic.Parent = b

    local lb = Instance.new("TextLabel")
    lb.Name = "Label"
    lb.BackgroundTransparency = 1
    lb.Text = display
    lb.TextSize = 10
    lb.Font = FONT
    lb.TextColor3 = DIM
    lb.TextXAlignment = Enum.TextXAlignment.Left
    lb.Size = UDim2.new(1,-26,1,0)
    lb.Position = UDim2.new(0,24,0,0)
    lb.Parent = b

    b.Activated:Connect(function() setTab(name) end)
    NavBtns[name] = b
end

local Content = Instance.new("Frame")
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0,132,0,0)
Content.Size = UDim2.new(1,-132,1,0)
Content.Parent = Main

local PagesHolder = Instance.new("Frame")
PagesHolder.BackgroundTransparency = 1
PagesHolder.Position = UDim2.new(0,10,0,12)
PagesHolder.Size = UDim2.new(1,-20,1,-24)
PagesHolder.Parent = Content

local function newPage(n, isChat)
    local p = Instance.new("ScrollingFrame")
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = ACCENT
    p.Size = UDim2.new(1,0,1,0)
    p.Visible = false
    p.Parent = PagesHolder
    if not isChat then
        local g = Instance.new("UIGridLayout")
        g.CellSize = UDim2.new(0.48,-4,0,240)
        g.CellPadding = UDim2.new(0,6,0,6)
        g.SortOrder = Enum.SortOrder.LayoutOrder
        g.Parent = p
        p.Changed:Connect(function() p.CanvasSize = UDim2.new(0,0,0,g.AbsoluteContentSize.Y + 20) end)
        p.CanvasSize = UDim2.new(0,0,0,300)
    end
    Pages[n] = p
    return p
end

local function chk(par, txt, k, y)
    local row = Instance.new("TextButton")
    row.AutoButtonColor = false
    row.BackgroundTransparency = 1
    row.Text = ""
    row.Size = UDim2.new(1,0,0,20)
    row.Position = UDim2.new(0,0,0,y)
    row.Parent = par

    local box = Instance.new("Frame")
    box.Size = UDim2.new(0,12,0,12)
    box.Position = UDim2.new(0,4,0,4)
    box.BackgroundColor3 = S[k] and ACCENT or Color3.fromRGB(55,55,60)
    box.Parent = row
    corner(box, 2)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextSize = 10
    lbl.Font = FONT
    lbl.TextColor3 = TEXT
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Size = UDim2.new(1,-24,1,0)
    lbl.Position = UDim2.new(0,22,0,0)
    lbl.Parent = row

    row.Activated:Connect(function()
        S[k] = not S[k]
        TweenService:Create(box, TweenInfo.new(0.12), {
            BackgroundColor3 = S[k] and ACCENT or Color3.fromRGB(55,55,60)
        }):Play()
    end)
end

local function card(par, ord, title, fn)
    local f = Instance.new("Frame")
    f.BackgroundColor3 = PANEL
    f.LayoutOrder = ord
    f.Parent = par
    corner(f, 6)
    local h = Instance.new("TextLabel")
    h.BackgroundTransparency = 1
    h.Text = title
    h.TextSize = 10
    h.Font = FONT_BOLD
    h.TextColor3 = DIM
    h.TextXAlignment = Enum.TextXAlignment.Center
    h.Size = UDim2.new(1,0,0,20)
    h.Parent = f
    local c = Instance.new("Frame")
    c.BackgroundTransparency = 1
    c.Size = UDim2.new(1,-8,1,-24)
    c.Position = UDim2.new(0,4,0,20)
    c.Parent = f
    fn(c)
end

addGroup("COMBAT")
addNav("aimbot","aimbot","⌖")
addNav("silent aim","silent aim","✧")
addNav("ragebot","ragebot","⚔")
addNav("triggerbot","triggerbot","⚡")
addNav("esp","esp","▣")
addGroup("GAME")
addNav("visuals","visuals","◉")
addNav("skins","skins","🎨")
addNav("movement","movement","✈")
addGroup("SYSTEM")
addNav("misc","misc","⚙")
addNav("ai chat","ai chat","🤖")

local pAim = newPage("aimbot")
card(pAim,1,"aimbot",function(c)
    chk(c,"enable","Aimbot",2)
    chk(c,"aim lock","AimLock",22)
    chk(c,"sticky aim","AimbotSticky",42)
    chk(c,"team check","TeamCheck",62)
    chk(c,"show fov","ShowFOV",82)
end)

local pSilent = newPage("silent aim")
card(pSilent,1,"silent aim",function(c)
    chk(c,"enable","SilentAim",2)
    chk(c,"silent stick","SilentStick",22)
    chk(c,"manipulation","SilentManipulation",42)
    chk(c,"team check","TeamCheck",62)
end)

local pRage = newPage("ragebot")
card(pRage,1,"ragebot",function(c)
    chk(c,"enable","Ragebot",2)
    chk(c,"360 fov","Rage360",22)
    chk(c,"rage silent","RageSilent",42)
    chk(c,"auto fire","RageAutoFire",62)
end)

local pTrig = newPage("triggerbot")
card(pTrig,1,"triggerbot",function(c)
    chk(c,"enable","Triggerbot",2)
    chk(c,"auto kill","AutoKill",22)
    chk(c,"team check","TeamCheck",42)
end)

local pESP = newPage("esp")
card(pESP,1,"esp",function(c)
    chk(c,"master esp","MasterESP",2)
    chk(c,"enable esp","ESP",22)
    chk(c,"box","ESPBox",42)
    chk(c,"names","ESPName",62)
    chk(c,"health bar","HealthBar",82)
    chk(c,"distance","ESPDistance",102)
    chk(c,"tracers","ESPTracer",122)
    chk(c,"highlights","Highlights",142)
end)

local pVis = newPage("visuals")
card(pVis,1,"visuals",function(c)
    chk(c,"anti flash","AntiFlash",2)
    chk(c,"anti smoke","AntiSmoke",22)
    chk(c,"anti fog","AntiFog",42)
    chk(c,"fullbright","Fullbright",62)
end)

local pSkins = newPage("skins")
card(pSkins,1,"weapons",function(c)
    chk(c,"rapid fire","RapidFire",2)
    chk(c,"no spread","NoSpread",22)
    chk(c,"no recoil","NoRecoil",42)
    chk(c,"infinite ammo","InfiniteAmmo",62)
    chk(c,"unlock all","UnlockAll",82)
    chk(c,"skin changer","SkinChanger",102)
    chk(c,"wrap changer","WrapChanger",122)
end)

local pMove = newPage("movement")
card(pMove,1,"movement",function(c)
    chk(c,"fly","Fly",2)
    chk(c,"noclip","Noclip",22)
    chk(c,"speed hack","SpeedHack",42)
    chk(c,"inf jump","InfiniteJump",62)
    chk(c,"godmode","Godmode",82)
    chk(c,"anti void","AntiVoid",102)
    chk(c,"tp to player","TeleportToPlayer",122)
end)

local pMisc = newPage("misc")
card(pMisc,1,"misc",function(c)
    chk(c,"anti fling","AntiFling",2)
    chk(c,"anti teleport","AntiTeleport",22)
    chk(c,"fake position","FakePos",42)
    chk(c,"anti aim","AntiAim",62)
    chk(c,"device spoof","DeviceSpoof",82)
    chk(c,"staff detector","StaffDetector",102)
    chk(c,"ai bot","AIBotEnabled",122)
end)

local pAI = newPage("ai chat", true)
pAI.CanvasSize = UDim2.new(0,0,0,0)
local logBox = Instance.new("ScrollingFrame")
logBox.BackgroundColor3 = PANEL
logBox.BorderSizePixel = 0
logBox.Size = UDim2.new(1,0,0.78,0)
logBox.ScrollBarThickness = 2
logBox.AutomaticCanvasSize = Enum.AutomaticSize.Y
logBox.Parent = pAI
corner(logBox, 6)

local ll = Instance.new("UIListLayout")
ll.Padding = UDim.new(0,4)
ll.Parent = logBox

local inp = Instance.new("TextBox")
inp.BackgroundColor3 = Color3.fromRGB(30,30,35)
inp.PlaceholderText = "Ask pottasium AI..."
inp.PlaceholderColor3 = DIM
inp.TextColor3 = TEXT
inp.TextSize = 11
inp.Font = FONT
inp.Size = UDim2.new(0.78,-4,0,28)
inp.Position = UDim2.new(0,0,0.80,0)
inp.Parent = pAI
corner(inp, 5)

local snd = Instance.new("TextButton")
snd.BackgroundColor3 = ACCENT
snd.Text = "Send"
snd.TextColor3 = Color3.new(1,1,1)
snd.TextSize = 11
snd.Font = FONT_BOLD
snd.Size = UDim2.new(0.22,-4,0,28)
snd.Position = UDim2.new(0.78,4,0.80,0)
snd.Parent = pAI
corner(snd, 5)

local function msg(who, txt)
    local m = Instance.new("TextLabel")
    m.BackgroundTransparency = 1
    m.Text = who .. ": " .. tostring(txt)
    m.TextSize = 11
    m.Font = FONT
    m.TextWrapped = true
    m.TextColor3 = (who == "AI") and ACCENT or TEXT
    m.TextXAlignment = Enum.TextXAlignment.Left
    m.Size = UDim2.new(1,-10,0,0)
    m.AutomaticSize = Enum.AutomaticSize.Y
    m.Parent = logBox
    task.wait(0.05)
    logBox.CanvasPosition = Vector2.new(0, logBox.AbsoluteCanvasSize.Y)
end

local function ask(q)
    msg("You", q)
    local res = req({
        Url = "https://text.pollinations.ai/" .. HttpService:UrlEncode(q) .. "?model=openai",
        Method = "GET"
    })
    local reply = (res.Success and res.Body ~= "" and res.Body) or "AI offline."
    msg("AI", reply)
end

snd.Activated:Connect(function()
    if inp.Text ~= "" then
        local q = inp.Text
        inp.Text = ""
        task.spawn(function() ask(q) end)
    end
end)

msg("AI", "pottasium AI ready.")

local on = true
Power.Activated:Connect(function()
    on = not on
    Main.Visible = on
end)
Close.Activated:Connect(function()
    Main.Visible = false
end)

local dr, st, sp
BrandRow.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dr = true
        st = i.Position
        sp = Main.Position
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dr = false
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - st
        Main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
    end
end)

local ESP = {}
local function addESP(p)
    local hl = Instance.new("Highlight")
    hl.FillColor = Color3.fromRGB(255,50,50)
    hl.Enabled = false
    local b = Instance.new("BillboardGui")
    b.Size = UDim2.new(0,120,0,40)
    b.AlwaysOnTop = true
    b.StudsOffset = Vector3.new(0,3,0)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,0,1,0)
    l.BackgroundTransparency = 1
    l.TextColor3 = Color3.new(1,1,1)
    l.TextStrokeTransparency = 0
    l.TextSize = 11
    l.Font = FONT_BOLD
    l.Parent = b
    ESP[p] = {hl = hl, b = b, l = l}
end

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then addESP(p) end
end
Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then addESP(p) end
end)
Players.PlayerRemoving:Connect(function(p)
    if ESP[p] then
        ESP[p].hl:Destroy()
        ESP[p].b:Destroy()
        ESP[p] = nil
    end
end)

RunService.RenderStepped:Connect(function()
    for p, o in pairs(ESP) do
        local c = p.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local hd = c and c:FindFirstChild("Head")
        if S.ESP and S.MasterESP and h and h.Health > 0 and hd and not (S.TeamCheck and p.Team == LocalPlayer.Team) then
            if o.hl.Parent ~= c then o.hl.Parent = c end
            o.hl.Enabled = S.Highlights
            o.b.Adornee = hd
            o.b.Parent = c
            o.l.Text = p.Name .. "\n" .. math.floor(h.Health) .. " HP"
        else
            o.hl.Enabled = false
            o.b.Parent = nil
        end
    end

    local ch = LocalPlayer.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        local hrp = ch:FindFirstChild("HumanoidRootPart")
        if hum then
            hum.WalkSpeed = S.SpeedHack and S.Speed or 16
            if S.Godmode then hum.MaxHealth = math.huge; hum.Health = math.huge end
            if S.InfiniteJump then hum.UseJumpPower = true; hum.JumpPower = 60 end
        end
        if S.Noclip then
            for _, v in ipairs(ch:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
        if S.Fly and hrp then hrp.Velocity = Vector3.new(0, S.FlySpeed, 0) end
    end
end)

setTab("aimbot")