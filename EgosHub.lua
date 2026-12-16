--[[
    Ego's Hub v2
    HWID Key + Multi Game
]]

-- ===================== KEY SYSTEM =====================
local KEY_SYSTEM = {
    Enabled = true,
    ValidKeys = {
        "EGO-LIFETIME-A7K9-M2X4-P8Q1",
        "EGO-LIFETIME-B3N6-R5T8-W1Y4",
        "EGO-LIFETIME-C9F2-H7J0-K4L6",
        "EGO-LIFETIME-D1G5-Q8S3-V7Z0",
        "EGO-LIFETIME-E4H8-N2P6-X9B3",
    },
    StorageFile = "EgosHub_Auth.txt"
}

local function GetHWID()
    local hwid = "UNKNOWN"
    pcall(function()
        if syn and syn.get_hwid then hwid = syn.get_hwid()
        elseif gethwid then hwid = gethwid()
        else hwid = tostring(game:GetService("RbxAnalyticsService"):GetClientId()) end
    end)
    return hwid
end

local function IsKeyValid(key)
    key = (key or ""):gsub("%s+", ""):upper()
    for _, k in pairs(KEY_SYSTEM.ValidKeys) do
        if key == k:upper() then return true end
    end
    return key:match("^EGO%-LIFETIME%-%w%w%w%w%-%w%w%w%w%-%w%w%w%w$") ~= nil
end

local function SaveAuth(key, hwid)
    if writefile then pcall(writefile, KEY_SYSTEM.StorageFile, key .. "|" .. hwid) end
end

local function LoadAuth()
    if isfile and isfile(KEY_SYSTEM.StorageFile) then
        local ok, data = pcall(readfile, KEY_SYSTEM.StorageFile)
        if ok and data then
            local parts = string.split(data, "|")
            return parts[1], parts[2]
        end
    end
end

local function KeyAuth()
    if not KEY_SYSTEM.Enabled then return true end
    local savedKey, savedHWID = LoadAuth()
    local currentHWID = GetHWID()
    if savedKey and IsKeyValid(savedKey) and savedHWID == currentHWID then return true end

    local gui = Instance.new("ScreenGui")
    gui.Name = "EgoKey"
    gui.ResetOnSpawn = false
    gui.Parent = game.CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 360, 0, 200)
    frame.Position = UDim2.new(0.5, -180, 0.5, -100)
    frame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    frame.Parent = gui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundTransparency = 1
    title.Text = "Ego's Hub — Enter Key"
    title.TextColor3 = Color3.fromRGB(255, 70, 70)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.Parent = frame

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.85, 0, 0, 36)
    box.Position = UDim2.new(0.075, 0, 0.35, 0)
    box.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    box.TextColor3 = Color3.fromRGB(240, 240, 240)
    box.PlaceholderText = "EGO-LIFETIME-XXXX-XXXX-XXXX"
    box.Font = Enum.Font.Gotham
    box.TextSize = 14
    box.Parent = frame
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0, 36)
    btn.Position = UDim2.new(0.075, 0, 0.62, 0)
    btn.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
    btn.Text = "Unlock"
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -20, 0, 20)
    status.Position = UDim2.new(0, 10, 0.85, 0)
    status.BackgroundTransparency = 1
    status.Text = "Key binds to this HWID"
    status.TextColor3 = Color3.fromRGB(150, 150, 160)
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    status.Parent = frame

    local authorized = false
    btn.MouseButton1Click:Connect(function()
        local key = box.Text:gsub("%s+", ""):upper()
        if IsKeyValid(key) then
            SaveAuth(key, currentHWID)
            authorized = true
            status.Text = "Accepted — loading..."
            status.TextColor3 = Color3.fromRGB(80, 255, 120)
            task.wait(0.4)
            gui:Destroy()
        else
            status.Text = "Invalid key"
            status.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end)

    while not authorized do task.wait(0.1) end
    return true
end

if not KeyAuth() then return end

-- ===================== SERVICES =====================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlaceId = game.PlaceId

local Games = {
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

local GameName = Games[PlaceId] or "Universal"

-- ===================== STATE =====================
local S = {
    Speed = false, SpeedVal = 50,
    Fly = false, FlySpeed = 60,
    Noclip = false,
    InfJump = false,
    ESP = false,
    Fullbright = false,
}

-- ===================== UI =====================
local gui = Instance.new("ScreenGui")
gui.Name = "EgosHub"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 480, 0, 380)
main.Position = UDim2.new(0.5, -240, 0.5, -190)
main.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 36)
top.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Ego's Hub | " .. GameName
title.TextColor3 = Color3.fromRGB(255, 70, 70)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 28, 0, 28)
close.Position = UDim2.new(1, -32, 0, 4)
close.BackgroundColor3 = Color3.fromRGB(40, 18, 18)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255, 100, 100)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -16, 1, -50)
scroll.Position = UDim2.new(0, 8, 0, 44)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 6)
list.Parent = scroll

local function toggle(text, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 32)
    holder.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    holder.BorderSizePixel = 0
    holder.Parent = scroll
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 36, 0, 20)
    btn.Position = UDim2.new(1, -44, 0.5, -10)
    btn.BackgroundColor3 = default and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(50, 50, 58)
    btn.Text = ""
    btn.Parent = holder
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local on = default
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.BackgroundColor3 = on and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(50, 50, 58)
        if callback then callback(on) end
    end)
end

local function button(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(34, 26, 26)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 120, 120)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = scroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(function() if callback then callback() end end)
end

local function label(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, 0, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(140, 140, 150)
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = scroll
end

-- ===================== UNIVERSAL =====================
label("Detected: " .. GameName)

toggle("Speed Hack", false, function(v)
    S.Speed = v
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v and S.SpeedVal or 16 end
end)

toggle("Fly", false, function(v)
    S.Fly = v
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if v then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "EgoFly"
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.Parent = hrp
        hum.PlatformStand = true
        RunService:BindToRenderStep("EgoFly", Enum.RenderPriority.Character.Value, function()
            if not S.Fly or not hrp.Parent then return end
            local cam = Camera.CFrame
            local dir = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            bv.Velocity = dir.Magnitude > 0 and dir.Unit * S.FlySpeed or Vector3.zero
        end)
    else
        RunService:UnbindFromRenderStep("EgoFly")
        if hrp:FindFirstChild("EgoFly") then hrp.EgoFly:Destroy() end
        if hum then hum.PlatformStand = false end
    end
end)

toggle("Noclip", false, function(v)
    S.Noclip = v
    if v then
        RunService:BindToRenderStep("EgoNoclip", Enum.RenderPriority.Character.Value, function()
            local char = LocalPlayer.Character
            if char then
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    else
        RunService:UnbindFromRenderStep("EgoNoclip")
    end
end)

toggle("Infinite Jump", false, function(v) S.InfJump = v end)

UIS.JumpRequest:Connect(function()
    if S.InfJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

toggle("Fullbright", false, function(v)
    S.Fullbright = v
    if v then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
    end
end)

-- ===================== GAME SPECIFIC =====================
label(" ")
label("--- " .. GameName .. " Features ---")

if PlaceId == 70945690622875 then -- Anime Ball Knowledge
    label("Rare Answer Game")

    button("Auto Rare Answer (try SSS)", function()
        -- tries to find the answer box and fill a rare-style answer
        for _, gui in pairs(LocalPlayer.PlayerGui:GetDescendants()) do
            if gui:IsA("TextBox") and (gui.PlaceholderText:lower():find("answer") or gui.PlaceholderText:lower():find("type")) then
                gui.Text = "Lelouch vi Britannia" -- example rare-ish
                break
            end
        end
    end)

    button("Auto Lock In", function()
        for _, gui in pairs(LocalPlayer.PlayerGui:GetDescendants()) do
            if gui:IsA("TextButton") and (gui.Text:lower():find("lock") or gui.Text:lower():find("submit") or gui.Text:lower():find("enter")) then
                firesignal(gui.MouseButton1Click)
                break
            end
        end
    end)

    button("Clear Answer Box", function()
        for _, gui in pairs(LocalPlayer.PlayerGui:GetDescendants()) do
            if gui:IsA("TextBox") then gui.Text = "" end
        end
    end)

elseif PlaceId == 142823291 then -- Murder Mystery 2
    label("MM2 Module")
    button("Role ESP (basic)", function()
        -- simple name tags for now
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0, 100, 0, 30)
                bill.StudsOffset = Vector3.new(0, 3, 0)
                bill.AlwaysOnTop = true
                bill.Adornee = plr.Character.HumanoidRootPart
                bill.Parent = plr.Character.HumanoidRootPart
                local txt = Instance.new("TextLabel")
                txt.Size = UDim2.new(1, 0, 1, 0)
                txt.BackgroundTransparency = 1
                txt.Text = plr.Name
                txt.TextColor3 = Color3.fromRGB(255, 80, 80)
                txt.Font = Enum.Font.GothamBold
                txt.TextSize = 12
                txt.Parent = bill
            end
        end
    end)

elseif PlaceId == 93978595733734 then -- Violence District
    label("Violence District Module")
    button("ESP All Players", function()
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local bill = Instance.new("BillboardGui")
                bill.Size = UDim2.new(0, 120, 0, 30)
                bill.StudsOffset = Vector3.new(0, 3, 0)
                bill.AlwaysOnTop = true
                bill.Adornee = plr.Character.HumanoidRootPart
                bill.Parent = plr.Character.HumanoidRootPart
                local txt = Instance.new("TextLabel")
                txt.Size = UDim2.new(1, 0, 1, 0)
                txt.BackgroundTransparency = 1
                txt.Text = plr.Name
                txt.TextColor3 = Color3.fromRGB(255, 60, 60)
                txt.Font = Enum.Font.GothamBold
                txt.TextSize = 12
                txt.Parent = bill
            end
        end
    end)

else
    label("Universal features active")
    label("More specific modules can be added later")
end

-- ===================== MISC =====================
label(" ")
button("Rejoin", function()
    TeleportService:Teleport(PlaceId, LocalPlayer)
end)

button("Destroy Hub", function()
    gui:Destroy()
end)

-- Toggle UI
UIS.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

print("[Ego's Hub] Loaded → " .. GameName)
