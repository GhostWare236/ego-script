--[[
    Ego's Hub v3
    Full Multi-Game + HWID Key
]]

-- ===================== KEY SYSTEM =====================
local KEYS = {
    "EGO-LIFETIME-A7K9-M2X4-P8Q1",
    "EGO-LIFETIME-B3N6-R5T8-W1Y4",
    "EGO-LIFETIME-C9F2-H7J0-K4L6",
    "EGO-LIFETIME-D1G5-Q8S3-V7Z0",
    "EGO-LIFETIME-E4H8-N2P6-X9B3",
}
local FILE = "EgosHub_Auth.txt"

local function HWID()
    local id = "UNKNOWN"
    pcall(function()
        if syn and syn.get_hwid then id = syn.get_hwid()
        elseif gethwid then id = gethwid()
        else id = tostring(game:GetService("RbxAnalyticsService"):GetClientId()) end
    end)
    return id
end

local function Valid(key)
    key = (key or ""):gsub("%s+", ""):upper()
    for _,k in pairs(KEYS) do if key == k:upper() then return true end end
    return key:match("^EGO%-LIFETIME%-%w%w%w%w%-%w%w%w%w%-%w%w%w%w$") ~= nil
end

local function Save(key, hwid)
    if writefile then pcall(writefile, FILE, key.."|"..hwid) end
end

local function Load()
    if isfile and isfile(FILE) then
        local ok, data = pcall(readfile, FILE)
        if ok and data then
            local p = string.split(data, "|")
            return p[1], p[2]
        end
    end
end

local function Auth()
    local sk, sh = Load()
    local ch = HWID()
    if sk and Valid(sk) and sh == ch then return true end

    local g = Instance.new("ScreenGui", game.CoreGui)
    g.Name = "EgoKey"
    g.ResetOnSpawn = false

    local f = Instance.new("Frame", g)
    f.Size = UDim2.new(0, 360, 0, 200)
    f.Position = UDim2.new(0.5, -180, 0.5, -100)
    f.BackgroundColor3 = Color3.fromRGB(16,16,20)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0,10)

    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.new(1,0,0,40)
    t.BackgroundTransparency = 1
    t.Text = "Ego's Hub — Enter Key"
    t.TextColor3 = Color3.fromRGB(255,70,70)
    t.Font = Enum.Font.GothamBold
    t.TextSize = 18

    local b = Instance.new("TextBox", f)
    b.Size = UDim2.new(0.85,0,0,36)
    b.Position = UDim2.new(0.075,0,0.35,0)
    b.BackgroundColor3 = Color3.fromRGB(28,28,34)
    b.TextColor3 = Color3.fromRGB(240,240,240)
    b.PlaceholderText = "EGO-LIFETIME-XXXX-XXXX-XXXX"
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)

    local btn = Instance.new("TextButton", f)
    btn.Size = UDim2.new(0.85,0,0,36)
    btn.Position = UDim2.new(0.075,0,0.62,0)
    btn.BackgroundColor3 = Color3.fromRGB(190,40,40)
    btn.Text = "Unlock"
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,6)

    local st = Instance.new("TextLabel", f)
    st.Size = UDim2.new(1,-20,0,20)
    st.Position = UDim2.new(0,10,0.85,0)
    st.BackgroundTransparency = 1
    st.Text = "Key binds to this HWID"
    st.TextColor3 = Color3.fromRGB(150,150,160)
    st.Font = Enum.Font.Gotham
    st.TextSize = 12

    local ok = false
    btn.MouseButton1Click:Connect(function()
        local key = b.Text:gsub("%s+",""):upper()
        if Valid(key) then
            Save(key, ch)
            ok = true
            st.Text = "Accepted — loading..."
            st.TextColor3 = Color3.fromRGB(80,255,120)
            task.wait(0.4)
            g:Destroy()
        else
            st.Text = "Invalid key"
            st.TextColor3 = Color3.fromRGB(255,80,80)
        end
    end)
    while not ok do task.wait(0.1) end
    return true
end

if not Auth() then return end

-- ===================== SERVICES =====================
local Plr = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Light = game:GetService("Lighting")
local TS = game:GetService("TeleportService")
local LP = Plr.LocalPlayer
local Cam = workspace.CurrentCamera
local PID = game.PlaceId

local GAMES = {
    [70945690622875]  = "Anime Ball Knowledge",
    [138981797239274] = "Choose The Stronger Blue Lock",
    [93978595733734]  = "Violence District",
    [83987471098073]  = "Throw Food for Anime Powers",
    [105124493334322] = "Cheat During The Test",
    [93365009198479]  = "Play Chess",
    [142823291]       = "Murder Mystery 2",
    [128516664027669] = "Throw An Egg Into Space",
    [107040934010858] = "Project Egoist",
    [97314337060060]  = "Dah Aim Trainer",
    [73228667647696]  = "Think Fast Word Duel",
    [111801263516291] = "Choose the Stronger Anime",
    [17282336195]     = "Anime Guardians X",
}
local GName = GAMES[PID] or "Universal"

-- ===================== STATE =====================
local S = {
    Speed = false, SpeedVal = 55,
    Fly = false, FlySpeed = 60,
    Noclip = false,
    InfJump = false,
    Fullbright = false,
    ESP = false,
}

-- ===================== UI LIB =====================
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "EgosHub"
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 500, 0, 400)
main.Position = UDim2.new(0.5, -250, 0.5, -200)
main.BackgroundColor3 = Color3.fromRGB(14,14,18)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,10)

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,38)
top.BackgroundColor3 = Color3.fromRGB(20,20,26)
top.BorderSizePixel = 0
Instance.new("UICorner", top).CornerRadius = UDim.new(0,10)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,-40,1,0)
title.Position = UDim2.new(0,12,0,0)
title.BackgroundTransparency = 1
title.Text = "Ego's Hub | "..GName
title.TextColor3 = Color3.fromRGB(255,70,70)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left

local close = Instance.new("TextButton", top)
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(1,-34,0,4)
close.BackgroundColor3 = Color3.fromRGB(40,18,18)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255,100,100)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
Instance.new("UICorner", close).CornerRadius = UDim.new(0,6)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local scroll = Instance.new("ScrollingFrame", main)
scroll.Size = UDim2.new(1,-16,1,-52)
scroll.Position = UDim2.new(0,8,0,46)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0,0,0,0)

local list = Instance.new("UIListLayout", scroll)
list.Padding = UDim.new(0,6)

local function addToggle(txt, def, cb)
    local h = Instance.new("Frame", scroll)
    h.Size = UDim2.new(1,0,0,32)
    h.BackgroundColor3 = Color3.fromRGB(22,22,28)
    h.BorderSizePixel = 0
    Instance.new("UICorner", h).CornerRadius = UDim.new(0,6)

    local l = Instance.new("TextLabel", h)
    l.Size = UDim2.new(1,-50,1,0)
    l.Position = UDim2.new(0,10,0,0)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = Color3.fromRGB(220,220,220)
    l.Font = Enum.Font.Gotham
    l.TextSize = 13
    l.TextXAlignment = Enum.TextXAlignment.Left

    local b = Instance.new("TextButton", h)
    b.Size = UDim2.new(0,36,0,20)
    b.Position = UDim2.new(1,-44,0.5,-10)
    b.BackgroundColor3 = def and Color3.fromRGB(180,40,40) or Color3.fromRGB(50,50,58)
    b.Text = ""
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)

    local on = def
    b.MouseButton1Click:Connect(function()
        on = not on
        b.BackgroundColor3 = on and Color3.fromRGB(180,40,40) or Color3.fromRGB(50,50,58)
        if cb then cb(on) end
    end)
end

local function addBtn(txt, cb)
    local b = Instance.new("TextButton", scroll)
    b.Size = UDim2.new(1,0,0,32)
    b.BackgroundColor3 = Color3.fromRGB(34,26,26)
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(255,120,120)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
    b.MouseButton1Click:Connect(function() if cb then cb() end end)
end

local function addLabel(txt)
    local l = Instance.new("TextLabel", scroll)
    l.Size = UDim2.new(1,0,0,22)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = Color3.fromRGB(140,140,150)
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
end

-- ===================== UNIVERSAL FEATURES =====================
addLabel("Detected: "..GName)

addToggle("Speed Hack", false, function(v)
    S.Speed = v
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = v and S.SpeedVal or 16 end
end)

addToggle("Fly", false, function(v)
    S.Fly = v
    local c = LP.Character
    if not c then return end
    local hrp = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    if v then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "EgoFly"
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Parent = hrp
        hum.PlatformStand = true
        RS:BindToRenderStep("EgoFly", Enum.RenderPriority.Character.Value, function()
            if not S.Fly or not hrp.Parent then return end
            local cam = Cam.CFrame
            local d = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then d -= Vector3.yAxis end
            bv.Velocity = d.Magnitude > 0 and d.Unit * S.FlySpeed or Vector3.zero
        end)
    else
        RS:UnbindFromRenderStep("EgoFly")
        if hrp:FindFirstChild("EgoFly") then hrp.EgoFly:Destroy() end
        if hum then hum.PlatformStand = false end
    end
end)

addToggle("Noclip", false, function(v)
    S.Noclip = v
    if v then
        RS:BindToRenderStep("EgoNoclip", Enum.RenderPriority.Character.Value, function()
            local c = LP.Character
            if c then for _,p in pairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
        end)
    else RS:UnbindFromRenderStep("EgoNoclip") end
end)

addToggle("Infinite Jump", false, function(v) S.InfJump = v end)
UIS.JumpRequest:Connect(function()
    if S.InfJump then
        local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

addToggle("Fullbright", false, function(v)
    S.Fullbright = v
    if v then
        Light.Brightness = 2
        Light.ClockTime = 14
        Light.FogEnd = 1e5
        Light.GlobalShadows = false
    else
        Light.Brightness = 1
        Light.GlobalShadows = true
    end
end)

addToggle("Player ESP", false, function(v)
    S.ESP = v
    if v then
        for _,p in pairs(Plr:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Name = "EgoESP"
                bill.Size = UDim2.new(0,120,0,30)
                bill.StudsOffset = Vector3.new(0,3,0)
                bill.AlwaysOnTop = true
                bill.Adornee = p.Character.HumanoidRootPart
                bill.Parent = p.Character.HumanoidRootPart
                local t = Instance.new("TextLabel", bill)
                t.Size = UDim2.new(1,0,1,0)
                t.BackgroundTransparency = 1
                t.Text = p.Name
                t.TextColor3 = Color3.fromRGB(255,80,80)
                t.Font = Enum.Font.GothamBold
                t.TextSize = 12
            end
        end
    else
        for _,p in pairs(Plr:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local e = p.Character.HumanoidRootPart:FindFirstChild("EgoESP")
                if e then e:Destroy() end
            end
        end
    end
end)

-- ===================== GAME MODULES =====================
addLabel(" ")
addLabel("--- "..GName.." ---")

if PID == 70945690622875 then -- Anime Ball Knowledge
    addBtn("Auto Fill Rare Answer", function()
        for _,v in pairs(LP.PlayerGui:GetDescendants()) do
            if v:IsA("TextBox") then
                v.Text = "Lelouch vi Britannia"
            end
        end
    end)
    addBtn("Auto Lock In / Submit", function()
        for _,v in pairs(LP.PlayerGui:GetDescendants()) do
            if v:IsA("TextButton") and (v.Text:lower():find("lock") or v.Text:lower():find("submit") or v.Text:lower():find("enter")) then
                pcall(function() firesignal(v.MouseButton1Click) end)
            end
        end
    end)

elseif PID == 105124493334322 then -- Cheat During The Test
    addBtn("Auto Answer Exam", function()
        for _,v in pairs(LP.PlayerGui:GetDescendants()) do
            if v:IsA("TextButton") and (v.Text:lower():find("a") or v.Text:lower():find("b") or v.Text:lower():find("c") or v.Text:lower():find("d")) then
                pcall(function() firesignal(v.MouseButton1Click) end)
            end
        end
    end)
    addBtn("Click All Buttons", function()
        for _,v in pairs(LP.PlayerGui:GetDescendants()) do
            if v:IsA("TextButton") then pcall(function() firesignal(v.MouseButton1Click) end) end
        end
    end)

elseif PID == 142823291 then -- Murder Mystery 2
    addBtn("ESP All Players", function()
        for _,p in pairs(Plr:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0,100,0,30)
                bill.StudsOffset = Vector3.new(0,3,0)
                bill.AlwaysOnTop = true
                bill.Adornee = p.Character.HumanoidRootPart
                bill.Parent = p.Character.HumanoidRootPart
                local t = Instance.new("TextLabel", bill)
                t.Size = UDim2.new(1,0,1,0)
                t.BackgroundTransparency = 1
                t.Text = p.Name
                t.TextColor3 = Color3.fromRGB(255,70,70)
                t.Font = Enum.Font.GothamBold
                t.TextSize = 12
            end
        end
    end)

elseif PID == 93978595733734 then -- Violence District
    addBtn("ESP Survivors + Killer", function()
        for _,p in pairs(Plr:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0,120,0,30)
                bill.StudsOffset = Vector3.new(0,3,0)
                bill.AlwaysOnTop = true
                bill.Adornee = p.Character.HumanoidRootPart
                bill.Parent = p.Character.HumanoidRootPart
                local t = Instance.new("TextLabel", bill)
                t.Size = UDim2.new(1,0,1,0)
                t.BackgroundTransparency = 1
                t.Text = p.Name
                t.TextColor3 = Color3.fromRGB(255,60,60)
                t.Font = Enum.Font.GothamBold
                t.TextSize = 12
            end
        end
    end)

elseif PID == 97314337060060 then -- Dah Aim Trainer
    addBtn("ESP All", function()
        for _,p in pairs(Plr:GetPlayers()) do
            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0,100,0,30)
                bill.StudsOffset = Vector3.new(0,3,0)
                bill.AlwaysOnTop = true
                bill.Adornee = p.Character.HumanoidRootPart
                bill.Parent = p.Character.HumanoidRootPart
                local t = Instance.new("TextLabel", bill)
                t.Size = UDim2.new(1,0,1,0)
                t.BackgroundTransparency = 1
                t.Text = p.Name
                t.TextColor3 = Color3.fromRGB(255,80,80)
                t.Font = Enum.Font.GothamBold
                t.TextSize = 12
            end
        end
    end)

else
    addLabel("Universal features ready")
    addLabel("Game-specific actions available above")
end

-- ===================== MISC =====================
addLabel(" ")
addBtn("Rejoin Server", function() TS:Teleport(PID, LP) end)
addBtn("Destroy Hub", function() gui:Destroy() end)

UIS.InputBegan:Connect(function(i,g)
    if not g and i.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

print("[Ego's Hub v3] Loaded on "..GName)
