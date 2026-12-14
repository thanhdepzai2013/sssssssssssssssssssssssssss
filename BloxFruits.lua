
-- ULTIMATE BLUE MENU v1.0
-- Roblox Studio - LocalScript
-- Place in StarterPlayerScripts

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "UltimateBlueMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local BLUE = Color3.fromRGB(0, 170, 255)
local DARK = Color3.fromRGB(8, 16, 28)
local PANEL = Color3.fromRGB(13, 29, 46)
local WHITE = Color3.fromRGB(230, 245, 255)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(420, 360)
main.Position = UDim2.new(0.5, -210, 0.5, -180)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = BLUE
stroke.Thickness = 1.5
stroke.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(10, 48, 75)
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "ULTIMATE BLUE"
title.TextColor3 = WHITE
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 30)
minimize.Position = UDim2.new(1, -42, 0, 9)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = WHITE
minimize.BackgroundColor3 = BLUE
minimize.Parent = header
Instance.new("UICorner", minimize)

-- Drag menu
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    main.Size = minimized
        and UDim2.fromOffset(420, 48)
        or UDim2.fromOffset(420, 360)
    minimize.Text = minimized and "+" or "-"
end)

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 58)
sidebar.Size = UDim2.fromOffset(115, 290)
sidebar.BackgroundColor3 = PANEL
sidebar.Parent = main
Instance.new("UICorner", sidebar)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(135, 58)
content.Size = UDim2.fromOffset(275, 290)
content.BackgroundColor3 = PANEL
content.Parent = main
Instance.new("UICorner", content)

local pages = {}
local function createPage(name)
    local page = Instance.new("Frame")
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
    return page
end

local function switchPage(name)
    for n, page in pairs(pages) do
        page.Visible = n == name
    end
end

local function tab(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 0, 38)
    button.Position = UDim2.fromOffset(5, y)
    button.BackgroundColor3 = Color3.fromRGB(20, 55, 80)
    button.TextColor3 = WHITE
    button.Text = name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = sidebar
    Instance.new("UICorner", button)
    button.MouseButton1Click:Connect(function()
        switchPage(name)
    end)
end

local function addToggle(page, name, y, callback)
    local enabled = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(28, 48, 67)
    button.TextColor3 = WHITE
    button.Text = name .. " [OFF]"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = page
    Instance.new("UICorner", button)

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name .. (enabled and " [ON]" or " [OFF]")
        button.BackgroundColor3 = enabled
            and BLUE
            or Color3.fromRGB(28, 48, 67)
        callback(enabled)
    end)
end

local function addAction(page, name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = BLUE
    button.TextColor3 = WHITE
    button.Text = name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = page
    Instance.new("UICorner", button)
    button.MouseButton1Click:Connect(callback)
end

-- Pages
local farm = createPage("FARM")
local visual = createPage("ESP")
local utility = createPage("UTILITY")

tab("FARM", 10)
tab("ESP", 55)
tab("UTILITY", 100)

-- Farm page
addToggle(farm, "AUTO FARM", 15, function(on)
    print("Auto Farm is a placeholder:", on)
end)

local farmInfo = Instance.new("TextLabel")
farmInfo.Size = UDim2.new(1, -20, 0, 100)
farmInfo.Position = UDim2.fromOffset(10, 70)
farmInfo.BackgroundTransparency = 1
farmInfo.Text = "Auto Farm is not implemented.\nUse this menu in your own Roblox game."
farmInfo.TextColor3 = WHITE
farmInfo.TextWrapped = true
farmInfo.Font = Enum.Font.Gotham
farmInfo.TextSize = 12
farmInfo.Parent = farm

-- ESP system
local espEnabled = {}
local highlights = {}

local function clearESP(category)
    for obj, highlight in pairs(highlights) do
        if obj:GetAttribute("ESPType") == category then
            highlight:Destroy()
            highlights[obj] = nil
        end
    end
end

local function updateESP(category, tag, enabled, color)
    espEnabled[category] = enabled

    if not enabled then
        clearESP(category)
        return
    end

    local function addObject(obj)
        if not obj:IsA("Model") and not obj:IsA("BasePart") then
            return
        end

        if highlights[obj] then return end

        local h = Instance.new("Highlight")
        h.Name = "BlueESP"
        h.FillColor = color
        h.OutlineColor = WHITE
        h.FillTransparency = 0.7
        h.Adornee = obj
        h.Parent = gui
        h:SetAttribute("ESPType", category)
        obj:SetAttribute("ESPType", category)
        highlights[obj] = h
    end

    for _, obj in ipairs(CollectionService:GetTagged(tag)) do
        addObject(obj)
    end
end

addToggle(visual, "ESP NPC", 10, function(on)
    updateESP("NPC", "NPC", on, Color3.fromRGB(0, 255, 120))
end)

addToggle(visual, "ESP BOSS", 55, function(on)
    updateESP("BOSS", "Boss", on, Color3.fromRGB(255, 70, 70))
end)

addToggle(visual, "ESP CHEST", 100, function(on)
    updateESP("CHEST", "Chest", on, Color3.fromRGB(255, 210, 0))
end)

-- Player ESP
local playerHighlights = {}

addToggle(visual, "ESP PLAYER", 145, function(on)
    for _, h in pairs(playerHighlights) do
        h:Destroy()
    end
    table.clear(playerHighlights)

    if on then
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= player and other.Character then
                local h = Instance.new("Highlight")
                h.FillColor = BLUE
                h.Adornee = other.Character
                h.Parent = gui
                playerHighlights[other] = h
            end
        end
    end
end)

-- Utility page
local originalShadows = Lighting.GlobalShadows
local originalQuality = settings().Rendering.QualityLevel

addToggle(utility, "FIX LAG", 10, function(on)
    if on then
        Lighting.GlobalShadows = false
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or
               obj:IsA("Trail") or
               obj:IsA("Smoke") or
               obj:IsA("Fire") then
                obj.Enabled = false
            end
        end
    else
        Lighting.GlobalShadows = originalShadows
        settings().Rendering.QualityLevel = originalQuality
    end
end)

addAction(utility, "TELEPORT TO CHEST", 60, function()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local nearest, distance = nil, math.huge

    for _, chest in ipairs(CollectionService:GetTagged("Chest")) do
        local part = chest:IsA("BasePart") and chest
            or chest:FindFirstChildWhichIsA("BasePart", true)

        if part then
            local d = (root.Position - part.Position).Magnitude
            if d < distance then
                nearest = part
                distance = d
            end
        end
    end

    if nearest then
        root.CFrame = nearest.CFrame + Vector3.new(0, 5, 0)
    else
        warn("No tagged chest found")
    end
end)

switchPage("FARM")

print("ULTIMATE BLUE MENU LOADED")
