-- Apple Cat Hub
-- Legitimate in-experience companion UI for Roblox experiences you own.
-- Place this ModuleScript beside sea1.lua, sea2.lua, and sea3.lua.
-- Call require(loader).Start(playerGui) from a LocalScript.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local SeaModules = {
    [1] = require(script.Parent:WaitForChild("sea1")),
    [2] = require(script.Parent:WaitForChild("sea2")),
    [3] = require(script.Parent:WaitForChild("sea3")),
}

local Hub = {}

local COLORS = {
    background = Color3.fromRGB(13, 13, 15),
    surface = Color3.fromRGB(24, 24, 27),
    elevated = Color3.fromRGB(34, 34, 38),
    text = Color3.fromRGB(245, 245, 247),
    muted = Color3.fromRGB(158, 158, 166),
    border = Color3.fromRGB(58, 58, 64),
    accent = Color3.fromRGB(225, 225, 230),
}

local function create(className, properties, parent)
    local instance = Instance.new(className)
    for key, value in pairs(properties) do
        instance[key] = value
    end
    instance.Parent = parent
    return instance
end

local function getSea()
    local config = ReplicatedStorage:FindFirstChild("AppleCatConfig")
    if not config then
        return nil, "Missing ReplicatedStorage.AppleCatConfig"
    end

    local sea = config:GetAttribute("Sea")
    if typeof(sea) ~= "number" or sea % 1 ~= 0 or not SeaModules[sea] then
        return nil, "Sea attribute must be 1, 2, or 3"
    end

    return sea, nil
end

local function addCorner(parent, radius)
    create("UICorner", { CornerRadius = UDim.new(0, radius or 10) }, parent)
end

local function addStroke(parent)
    create("UIStroke", {
        Color = COLORS.border,
        Thickness = 1,
        Transparency = 0.15,
    }, parent)
end

local function buildPanel(playerGui, sea, moduleData)
    local screen = create("ScreenGui", {
        Name = "AppleCatHub",
        ResetOnSpawn = false,
        IgnoreGuiInset = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, playerGui)

    local panel = create("Frame", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(460, 340),
        BackgroundColor3 = COLORS.background,
        BorderSizePixel = 0,
    }, screen)
    addCorner(panel, 14)
    addStroke(panel)

    local header = create("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = COLORS.surface,
        BorderSizePixel = 0,
    }, panel)
    addCorner(header, 14)

    create("TextLabel", {
        Name = "Title",
        Position = UDim2.fromOffset(18, 9),
        Size = UDim2.new(1, -80, 0, 25),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "APPLE CAT HUB",
        TextColor3 = COLORS.text,
        TextSize = 17,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    create("TextLabel", {
        Name = "Subtitle",
        Position = UDim2.fromOffset(19, 34),
        Size = UDim2.new(1, -90, 0, 17),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        Text = moduleData.subtitle,
        TextColor3 = COLORS.muted,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local close = create("TextButton", {
        Name = "Close",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 12),
        Size = UDim2.fromOffset(34, 34),
        BackgroundColor3 = COLORS.elevated,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = "×",
        TextColor3 = COLORS.text,
        TextSize = 22,
        AutoButtonColor = true,
    }, header)
    addCorner(close, 8)
    close.Activated:Connect(function()
        screen:Destroy()
    end)

    local seaLabel = create("TextLabel", {
        Name = "Sea",
        Position = UDim2.fromOffset(18, 78),
        Size = UDim2.new(1, -36, 0, 28),
        BackgroundColor3 = COLORS.surface,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = moduleData.title,
        TextColor3 = COLORS.text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, panel)
    addCorner(seaLabel, 8)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 11),
    }, seaLabel)

    local content = create("ScrollingFrame", {
        Name = "Content",
        Position = UDim2.fromOffset(18, 116),
        Size = UDim2.new(1, -36, 1, -134),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = COLORS.muted,
    }, panel)

    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, content)

    for index, section in ipairs(moduleData.sections) do
        local card = create("Frame", {
            Name = "Section" .. index,
            Size = UDim2.new(1, -6, 0, 68),
            BackgroundColor3 = COLORS.surface,
            BorderSizePixel = 0,
            LayoutOrder = index,
        }, content)
        addCorner(card, 9)

        create("TextLabel", {
            Position = UDim2.fromOffset(12, 9),
            Size = UDim2.new(1, -24, 0, 19),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamSemibold,
            Text = section.title,
            TextColor3 = COLORS.text,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)

        create("TextLabel", {
            Position = UDim2.fromOffset(12, 30),
            Size = UDim2.new(1, -24, 0, 29),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = section.description,
            TextColor3 = COLORS.muted,
            TextSize = 11,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }, card)
    end

    return screen
end

function Hub.Start(playerGui)
    assert(typeof(playerGui) == "Instance" and playerGui:IsA("PlayerGui"), "Start expects a PlayerGui")

    local existing = playerGui:FindFirstChild("AppleCatHub")
    if existing then
        existing:Destroy()
    end

    local sea, err = getSea()
    if not sea then
        warn("[Apple Cat Hub] " .. err)
        return nil, err
    end

    return buildPanel(playerGui, sea, SeaModules[sea])
end

return Hub
