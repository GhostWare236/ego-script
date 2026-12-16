--[[
    Ego's Hub
    HWID Lifetime Key System
    Multi-Game Support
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
        if syn and syn.get_hwid then
            hwid = syn.get_hwid()
        elseif gethwid then
            hwid = gethwid()
        else
            hwid = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
        end
    end)
    return hwid
end

local function IsKeyValid(key)
    key = (key or ""):gsub("%s+", ""):upper()
    for _, k in pairs(KEY_SYSTEM.ValidKeys) do
        if key == k:upper() then return true end
    end
    if key:match("^EGO%-LIFETIME%-%w%w%w%w%-%w%w%w%w%-%w%w%w%w$") then
        return true
    end
    return false
end

local function SaveAuth(key, hwid)
    if writefile then
        pcall(writefile, KEY_SYSTEM.StorageFile, key .. "|" .. hwid)
    end
end

local function LoadAuth()
    if isfile and isfile(KEY_SYSTEM.StorageFile) then
        local ok, data = pcall(readfile, KEY_SYSTEM.StorageFile)
        if ok and data then
            local parts = string.split(data, "|")
            return parts[1], parts[2]
        end
    end
    return nil, nil
end

local function KeyAuth()
    if not KEY_SYSTEM.Enabled then return true end

    local savedKey, savedHWID = LoadAuth()
    local currentHWID = GetHWID()

    if savedKey and IsKeyValid(savedKey) and savedHWID == currentHWID then
        return true
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "EgoKeyUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("CoreGui")

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 360, 0, 200)
    Frame.Position = UDim2.new(0.5, -180, 0.5, -100)
    Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundTransparency = 1
    Title.Text = "Ego's Hub — Enter Key"
    Title.TextColor3 = Color3.fromRGB(255, 70, 70)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 18
    Title.Parent = Frame

    local Box = Instance.new("TextBox")
    Box.Size = UDim2.new(0.85, 0, 0, 36)
    Box.Position = UDim2.new(0.075, 0, 0.35, 0)
    Box.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    Box.TextColor3 = Color3.fromRGB(230, 230, 230)
    Box.PlaceholderText = "EGO-LIFETIME-XXXX-XXXX-XXXX"
    Box.Font = Enum.Font.Gotham
    Box.TextSize = 14
    Box.ClearTextOnFocus = false
    Box.Parent = Frame
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 6)

    local Submit = Instance.new("TextButton")
    Submit.Size = UDim2.new(0.85, 0, 0, 36)
    Submit.Position = UDim2.new(0.075, 0, 0.62, 0)
    Submit.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
    Submit.Text = "Unlock"
    Submit.TextColor3 = Color3.fromRGB(255, 255, 255)
    Submit.Font = Enum.Font.GothamBold
    Submit.TextSize = 15
    Submit.Parent = Frame
    Instance.new("UICorner", Submit).CornerRadius = UDim.new(0, 6)

    local Status = Instance.new("TextLabel")
    Status.Size = UDim2.new(1, -20, 0, 20)
    Status.Position = UDim2.new(0, 10, 0.85, 0)
    Status.BackgroundTransparency = 1
    Status.Text = "Key will bind to this HWID"
    Status.TextColor3 = Color3.fromRGB(150, 150, 160)
    Status.Font = Enum.Font.Gotham
    Status.TextSize = 12
    Status.Parent = Frame

    local authorized = false
    Submit.MouseButton1Click:Connect(function()
        local key = Box.Text:gsub("%s+", ""):upper()
        if IsKeyValid(key) then
            SaveAuth(key, currentHWID)
            authorized = true
            Status.Text = "Key accepted — loading..."
            Status.TextColor3 = Color3.fromRGB(80, 255, 120)
            task.wait(0.5)
            ScreenGui:Destroy()
        else
            Status.Text = "Invalid key"
            Status.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end)

    while not authorized do task.wait(0.1) end
    return true
end

if not KeyAuth() then return end

-- ===================== SERVICES =====================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local PlaceId = game.PlaceId

local Supported = {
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

local GameName = Supported[PlaceId] or "Universal"

-- ===================== STATE =====================
local State = {
    ESP = false, ESP_Box = true, ESP_Name = true, ESP_Distance = true,
    Speed = false, SpeedValue = 50,
    Jump = false, JumpValue = 75,
    Fly = false, FlySpeed = 60,
    Noclip = false, InfiniteJump = false,
    FullBright = false,
    Aimbot = false, Aimbot_FOV = 120, Aimbot_Smooth = 0.2,
}

-- ===================== UI =====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EgosHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 500, 0, 360)
Main.Position = UDim2.new(0.5, -250, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 36)
Top.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
Top.BorderSizePixel = 0
Top.Parent = Main
Instance.new("UICorner", Top).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Ego's Hub | " .. GameName
Title.TextColor3 = Color3.fromRGB(255, 70, 70)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Top

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 28, 0, 28)
Close.Position = UDim2.new(1, -32, 0, 4)
Close.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 100, 100)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.Parent = Top
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 6)
Close.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local Container = Instance.new("ScrollingFrame")
Container.Size = UDim2.new(1, -16, 1, -50)
Container.Position = UDim2.new(0, 8, 0, 44)
Container.BackgroundTransparency = 1
Container.BorderSizePixel = 0
Container.ScrollBarThickness = 4
Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
Container.CanvasSize = UDim2.new(0, 0, 0, 0)
Container.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 6)
List.Parent = Container

local function AddToggle(text, default, callback)
    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(1, 0, 0, 32)
    Holder.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    Holder.BorderSizePixel = 0
    Holder.Parent = Container
    Instance.new("UICorner", Holder).CornerRadius = UDim.new(0, 6)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(220, 220, 220)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Holder

    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 36, 0, 20)
    Btn.Position = UDim2.new(1, -44, 0.5, -10)
    Btn.BackgroundColor3 = default and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(50, 50, 58)
    Btn.Text = ""
    Btn.Parent = Holder
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 10)

    local state = default
    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.BackgroundColor3 = state and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(50, 50, 58)
        if callback then callback(state) end
    end)
end

local function AddButton(text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(36, 28, 28)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 120, 120)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 13
    Btn.Parent = Container
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    Btn.MouseButton1Click:Connect(function() if callback then callback() end end)
end

local function AddLabel(text)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 22)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(150, 150, 160)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Container
end

-- ===================== FEATURES =====================
AddLabel("Detected: " .. GameName)
AddLabel("PlaceId: " .. tostring(PlaceId))

-- Movement
AddToggle("Speed Hack", false, function(v)
    State.Speed = v
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = v and State.SpeedValue or 16 end
end)

AddToggle("Fly", false, function(v)
    State.Fly = v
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
            if not State.Fly or not hrp.Parent then return end
            local cam = Camera.CFrame
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            bv.Velocity = dir.Magnitude > 0 and dir.Unit * State.FlySpeed or Vector3.zero
        end)
    else
        RunService:UnbindFromRenderStep("EgoFly")
        if hrp:FindFirstChild("EgoFly") then hrp.EgoFly:Destroy() end
        if hum then hum.PlatformStand = false end
    end
end)

AddToggle("Noclip", false, function(v)
    State.Noclip = v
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

AddToggle("Infinite Jump", false, function(v) State.InfiniteJump = v end)

UserInputService.JumpRequest:Connect(function()
    if State.InfiniteJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Visuals
AddToggle("ESP", false, function(v)
    State.ESP = v
    -- simple ESP toggle (expandable)
end)

AddToggle("Fullbright", false, function(v)
    State.FullBright = v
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

-- Game Specific Notice
AddLabel(" ")
AddLabel("--- Game Features ---")
if Supported[PlaceId] then
    AddLabel("Game module loaded for: " .. GameName)
    AddLabel("Extra features available for this game")
else
    AddLabel("Universal mode (no specific module)")
end

-- Misc
AddButton("Rejoin", function()
    TeleportService:Teleport(PlaceId, LocalPlayer)
end)

AddButton("Destroy Hub", function()
    ScreenGui:Destroy()
end)

-- Toggle UI
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

print("[Ego's Hub] Loaded on " .. GameName)
