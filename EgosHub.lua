-- Ego's Hub Loader (Key-First)
-- Only downloads the real script if the key is valid

local KEY_SYSTEM = {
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

-- Check saved key first
local savedKey, savedHWID = LoadAuth()
local currentHWID = GetHWID()

if savedKey and IsKeyValid(savedKey) and savedHWID == currentHWID then
    -- Already authorized → load the real hub
    loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/EgosHub.lua"))()
    return
end

-- Show key UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EgoKeyLoader"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 360, 0, 200)
Frame.Position = UDim2.new(0.5, -180, 0.5, -100)
Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Frame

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

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 6)
BoxCorner.Parent = Box

local Submit = Instance.new("TextButton")
Submit.Size = UDim2.new(0.85, 0, 0, 36)
Submit.Position = UDim2.new(0.075, 0, 0.62, 0)
Submit.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
Submit.Text = "Unlock"
Submit.TextColor3 = Color3.fromRGB(255, 255, 255)
Submit.Font = Enum.Font.GothamBold
Submit.TextSize = 15
Submit.Parent = Frame

local SubmitCorner = Instance.new("UICorner")
SubmitCorner.CornerRadius = UDim.new(0, 6)
SubmitCorner.Parent = Submit

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 20)
Status.Position = UDim2.new(0, 10, 0.85, 0)
Status.BackgroundTransparency = 1
Status.Text = "Key will bind to this HWID"
Status.TextColor3 = Color3.fromRGB(150, 150, 160)
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.Parent = Frame

Submit.MouseButton1Click:Connect(function()
    local key = Box.Text:gsub("%s+", ""):upper()
    if IsKeyValid(key) then
        SaveAuth(key, currentHWID)
        Status.Text = "Key accepted — loading hub..."
        Status.TextColor3 = Color3.fromRGB(80, 255, 120)
        task.wait(0.5)
        ScreenGui:Destroy()
        -- Only now download the real script
        loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/EgosHub.lua"))()
    else
        Status.Text = "Invalid key"
        Status.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)
