-- Script path: game:GetService("ReplicatedStorage").HalloweenCard
-- Decompile time: 174.84 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HalloweenData = require(script.Parent:WaitForChild("HalloweenData"))
local u28 = {attribute = "halloween_event", icon = HalloweenData.images.button}
local LocalPlayer = Players.LocalPlayer
local u37 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u42 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
local u43 = {}
u43.panel = Color3.fromRGB(10, 10, 10)
u43.base = Color3.fromRGB(15, 15, 15)
u43.raised = Color3.fromRGB(40, 40, 40)
u43.hover = Color3.fromRGB(52, 52, 52)
u43.line = Color3.fromRGB(35, 35, 35)
u43.well = Color3.fromRGB(8, 8, 8)
u43.text = Color3.fromRGB(255, 255, 255)
u43.text2 = Color3.fromRGB(200, 200, 200)
u43.hint = Color3.fromRGB(128, 128, 128)
u43.accent = Color3.fromRGB(189, 203, 255)
u43.black = Color3.new(0, 0, 0)
u43.candy = Color3.fromRGB(255, 138, 44)
u43.candyFill = Color3.fromRGB(214, 98, 26)
u43.warm = Color3.fromRGB(46, 26, 12)
u43.prize = Color3.fromRGB(34, 20, 10)
u43.grand = Color3.fromRGB(12, 30, 16)
u43.green = Color3.fromRGB(90, 210, 110)
u43.greenFill = Color3.fromRGB(46, 150, 72)
u43.greenTop = Color3.fromRGB(180, 255, 190)
u43.glowTop = Color3.fromRGB(255, 206, 150)

local function faded(a1) -- Line: 53
    return 1 - (1 - a1) * 0.5
end

local u145 = 0.5
local u160 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.45, 0.7),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u175 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.55, 0.7),
    (NumberSequenceKeypoint.new(1, 0)),
})

local function themeColor() -- Line: 61; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(117, 74, 255)
end

local u177 = {}

local function new_3(a1, a2, a3) -- Line: 71
    local v1 = Instance.new(a1)

    for k, v in pairs(a2) do
        v1[k] = v
    end

    if a3 then
        v1.Parent = a3
    end

    return v1
end

local function at(a1, a2, a3, a4, a5) -- Line: 82; upvalues: u177 (val)
    local v1 = u177[a1]
    return (UDim2.fromScale(a2 / v1[1], a3 / v1[2])), UDim2.fromScale(a4 / v1[1], a5 / v1[2])
end

local function frame(a1, a2, a3, a4, a5, a6, a7) -- Line: 87; upvalues: u177 (val)
    local v1 = u177[a1]
    local v2 = UDim2.fromScale(a3 / v1[1], a4 / v1[2])
    local v3 = UDim2.fromScale(a5 / v1[1], a6 / v1[2])
    v1 = Instance.new(a7 or "Frame")

    for k, v in pairs({
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Name = a2,
        Position = v2,
        Size = v3,
    }) do
        v1[k] = v
    end

    if a1 then
        v1.Parent = a1
    end

    if v1:IsA("GuiButton") then
        v1.AutoButtonColor = false

        if v1:IsA("TextButton") then
            v1.Text = ""
        end
    end

    u177[v1] = {a5, a6}

    return v1
end

local function text(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 100; upvalues: u177 (val), u37 (val), u43 (val)
    local v1 = u177[a1]
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        TextStrokeTransparency = 1,
        Name = a2,
        Text = a3,
        Position = UDim2.fromScale(a4 / v1[1], a5 / v1[2]),
        Size = UDim2.fromScale(a6 / v1[1], a7 / v1[2]),
        FontFace = u37,
        TextColor3 = u43.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    v1 = Instance.new("TextLabel")

    for k, v in pairs(v2) do
        v1[k] = v
    end

    if a1 then
        v1.Parent = a1
    end

    local _pairs = pairs

    for k2, i in _pairs(
        a8 or {}
    ) do
        v1[k2] = i
    end

    return v1
end

local function image(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 113; upvalues: u177 (val)
    local v1 = u177[a1]
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Name = a2,
        Image = a3 or "",
        Position = UDim2.fromScale(a4 / v1[1], a5 / v1[2]),
        Size = UDim2.fromScale(a6 / v1[1], a7 / v1[2]),
        ScaleType = Enum.ScaleType.Fit,
    }
    v1 = Instance.new("ImageLabel")

    for k, v in pairs(v2) do
        v1[k] = v
    end

    if a1 then
        v1.Parent = a1
    end

    local _pairs = pairs

    for k2, i in _pairs(
        a8 or {}
    ) do
        v1[k2] = i
    end

    return v1
end

local function shadow(a1) -- Line: 123; upvalues: u43 (val)
    pcall(function() -- Line: 124; upvalues: u43 (upval), a1 (val)
        local v1 = {
            Name = "SkinShadow",
            Color = u43.black,
            Transparency = 0.75,
            BlurRadius = UDim.new(0, 20),
            Offset = UDim2.fromOffset(0, 2),
        }
        local v2 = a1
        local UIShadow = Instance.new("UIShadow")

        for k, v in pairs(v1) do
            UIShadow[k] = v
        end

        if v2 then
            UIShadow.Parent = v2
        end
    end)
end

local function sheen(a1) -- Line: 130
    local v1 = {
        Name = "SkinSheen",
        Rotation = 72,
        Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.72, 0.72, 0.72)),
    }
    local UIGradient = Instance.new("UIGradient")

    for k, v in pairs(v1) do
        UIGradient[k] = v
    end

    if a1 then
        UIGradient.Parent = a1
    end
end

local function band(a1, a2, a3, a4, a5) -- Line: 134; upvalues: u43 (val)
    local v1 = {
        BorderSizePixel = 0,
        Name = a2,
        BackgroundColor3 = u43.black,
        BackgroundTransparency = 1 - (1 - a4) * 0.5,
        AnchorPoint = Vector2.new(0, if not a3 then 1 else 0),
        Position = UDim2.fromScale(0, if not a3 then 1 else 0),
        Size = UDim2.new(1, 0, 0, a5 or 2),
    }
    local v2 = Instance.new("Frame")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    if a1 then
        v2.Parent = a1
    end

    return v2
end

local function edge(a1, a2) -- Line: 139; upvalues: u43 (val)
    local v1 = {
        Name = "SkinEdge",
        Thickness = 1,
        Transparency = 0.6950000000000001,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = u43.text,
    }
    local u9 = Instance.new("UIStroke")

    for k, v in pairs(v1) do
        u9[k] = v
    end

    pcall(function() -- Line: 142; upvalues: u9 (val)
        u9.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        u9.LineJoinMode = Enum.LineJoinMode.Miter
    end)

    local UIGradient = Instance.new("UIGradient")

    for k2, i in pairs({Name = "SkinBevel", Rotation = 90, Transparency = a2}) do
        UIGradient[k2] = i
    end

    if u9 then
        UIGradient.Parent = u9
    end

    u9.Parent = a1

    return u9
end

local function raised(a1)
    -- Line: 151
    -- upvalues: u43 (val), u145 (val), edge (val), u160 (val), sheen (val), band (val)
    a1.BackgroundColor3 = u43.raised
    a1.BackgroundTransparency = u145

    edge(a1, u160)
    sheen(a1)
    band(a1, "SkinLip", false, 0.3, 2)

    if a1:IsA("GuiButton") then
        a1.MouseEnter:Connect(function() -- Line: 158; upvalues: a1 (val), u43 (upval)
            if not a1:GetAttribute("picked") then
                a1.BackgroundColor3 = u43.hover
            end
        end)

        a1.MouseLeave:Connect(function() -- Line: 163; upvalues: a1 (val), u43 (upval)
            if not a1:GetAttribute("picked") then
                a1.BackgroundColor3 = u43.raised
            end
        end)
    end
end

local function card(a1) -- Line: 171; upvalues: u43 (val), sheen (val), band (val)
    a1.BackgroundColor3 = u43.base
    a1.BackgroundTransparency = 0.55

    sheen(a1)
    band(a1, "SkinLip", false, 0.3, 2)
end

local function tint(a1, a2) -- Line: 178; upvalues: u43 (val)
    local warm = a2 and u43.warm or u43.base
    a1.BackgroundColor3 = warm
    a1.BackgroundTransparency = if not a2 then 0.55 else 0.3
end

local function recess(a1) -- Line: 183; upvalues: u43 (val), u145 (val), edge (val), u175 (val), band (val)
    a1.BackgroundColor3 = u43.well
    a1.BackgroundTransparency = u145

    edge(a1, u175)
    band(a1, "SkinShade", true, 0.55, 2)
end

local u191 = {}

local function dots(a1, a2) -- Line: 193; upvalues: u43 (val), u191 (val)
    local v1 = {
        Name = "bg",
        Image = "rbxassetid://78091330615237",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 0,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(150, 150),
        ImageColor3 = u43.candy,
        ImageTransparency = a2 or 0.8,
        Size = UDim2.fromScale(1, 1),
    }
    local v2 = Instance.new("ImageLabel")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    if a1 then
        v2.Parent = a1
    end

    v1 = {
        Rotation = -90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.36),
            NumberSequenceKeypoint.new(0.36, 0.71),
            (NumberSequenceKeypoint.new(1, 1)),
        }),
    }
    local UIGradient = Instance.new("UIGradient")

    for k2, i in pairs(v1) do
        UIGradient[k2] = i
    end

    if v2 then
        UIGradient.Parent = v2
    end

    table.insert(u191, v2)

    return v2
end

local function mark() -- Line: 206; upvalues: u43 (val)
    local v1 = {
        Name = "Selected",
        Thickness = 2,
        Color = u43.text,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    local u7 = Instance.new("UIStroke")

    for k, v in pairs(v1) do
        u7[k] = v
    end

    local v2 = {Rotation = 90, Color = ColorSequence.new(u43.glowTop, u43.candyFill)}
    local u30 = Instance.new("UIGradient")

    for k2, i in pairs(v2) do
        u30[k2] = i
    end

    if u7 then
        u30.Parent = u7
    end

    local u45 = nil
    pcall(function() -- Line: 210; upvalues: u45 (ref), u43 (upval)
        local v1 = {
            Name = "SelectedGlow",
            Transparency = 0.55,
            Color = u43.candy,
            BlurRadius = UDim.new(0, 14),
            Offset = UDim2.new(),
            Spread = UDim2.new(),
        }
        local v2 = Instance.new("UIShadow")

        for k, v in pairs(v1) do
            v2[k] = v
        end

        u45 = v2
    end)

    return {
        set = function(a1, a2, a3) -- Line: 215; upvalues: u30 (val), u43 (upval), u7 (val), u45 (ref)
            local v1 = u30
            local v2 = a3 and ColorSequence.new(u43.greenTop, u43.greenFill)
                or ColorSequence.new(u43.glowTop, u43.candyFill)
            v1.Color = v2
            u7.Parent = a2

            if u45 then
                v1 = u45
                local green = a3 and u43.green or u43.candy
                v1.Color = green
                u45.Parent = a2
            end
        end,
    }
end

local function fillbar(a1, a2, a3, a4, a5, a6)
    -- Line: 226
    -- upvalues: frame (val), u43 (val), u145 (val), edge (val), u175 (val), band (val), text (val)
    local v1 = frame(a1, a2, a3, a4, a5, a6)
    v1.BackgroundColor3 = u43.well
    v1.BackgroundTransparency = u145

    edge(v1, u175)
    band(v1, "SkinShade", true, 0.55, 2)

    local v2 = {
        Name = "Fill",
        BorderSizePixel = 0,
        BackgroundColor3 = u43.candyFill,
        Size = UDim2.fromScale(0, 1),
    }
    local v3 = Instance.new("Frame")

    for k, v in pairs(v2) do
        v3[k] = v
    end

    if v1 then
        v3.Parent = v1
    end

    return v3,
        (text(
            v1,
            "Value",
            "",
            0,
            a6 * 0.24,
            a5,
            a6 * 0.52,
            {ZIndex = 2, TextXAlignment = Enum.TextXAlignment.Center}
        )), v1
end

local function thinbar(a1, a2, a3, a4, a5, a6, a7) -- Line: 234; upvalues: frame (val), u43 (val)
    local v1 = frame(a1, a2, a3, a4, a5, a6)
    v1.BackgroundColor3 = u43.line
    v1.BackgroundTransparency = 0
    local v2 = {Name = "Fill", BorderSizePixel = 0, BackgroundColor3 = a7, Size = UDim2.fromScale(0, 1)}
    local v3 = Instance.new("Frame")

    for k, v in pairs(v2) do
        v3[k] = v
    end

    if v1 then
        v3.Parent = v1
    end

    return v3, v1
end

local function web(a1, a2, a3, a4, a5) -- Line: 242; upvalues: image (val), HalloweenData (val)
    return (image(
        a1,
        "Web",
        HalloweenData.images.web,
        a2,
        a3,
        a4,
        a4,
        {ImageTransparency = 0.55, ZIndex = 0, Rotation = a5 or 0}
    ))
end

local u197 = nil

local function asset(a1, a2) -- Line: 248; upvalues: u197 (ref), ReplicatedStorage (val)
    u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
    local v1 = u197 and u197:FindFirstChild(a1)

    return v1 and v1:FindFirstChild(a2)
end

local function viewport(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 254; upvalues: u177 (val)
    local v1 = u177[a1]
    local v2 = UDim2.fromScale(a4 / v1[1], a5 / v1[2])
    local v3 = UDim2.fromScale(a6 / v1[1], a7 / v1[2])
    local v4 = {
        BackgroundTransparency = 1,
        LightDirection = Vector3.new(-0.5, -1, -0.699999988079071),
        Name = a2,
        Position = v2,
        Size = v3,
        Ambient = Color3.fromRGB(150, 150, 156),
        LightColor = Color3.fromRGB(255, 248, 240),
    }
    v1 = Instance.new("ViewportFrame")

    for k, v in pairs(v4) do
        v1[k] = v
    end

    if a1 then
        v1.Parent = a1
    end

    if not a3 then
        return v1
    end

    v3 = a3:Clone()
    local v5, v6 = a8, a9

    for i, i2 in ipairs(v3:GetDescendants()) do
        if i2:IsA("Light")
            or i2:IsA("ParticleEmitter")
            or i2:IsA("BillboardGui")
            or i2:IsA("LuaSourceContainer") then
            i2:Destroy()
        end
    end

    v3:PivotTo((CFrame.new()))

    v3.Parent = v1
    local BoundingBox, BoundingBox_2 = v3:GetBoundingBox()
    v3 = Instance.new("Camera")

    for k2, j in pairs({FieldOfView = 20}) do
        v3[k2] = j
    end

    if v1 then
        v3.Parent = v1
    end

    local v7 = (math.max(BoundingBox_2.X, BoundingBox_2.Y, BoundingBox_2.Z)) * 0.62
        / 0.17632698070846498
    v3.CFrame = (CFrame.new(BoundingBox.Position))
        * CFrame.Angles(0, math.rad(180 + (v5 or -28)), 0)
        * CFrame.Angles(math.rad(v6 or -16), 0, 0)
        * CFrame.new(0, 0, v7)
    v1.CurrentCamera = v3

    return v1
end

local function squareFace(a1, a2, a3, a4, a5)
    -- Line: 280
    -- upvalues: HalloweenData (val), viewport (val), u197 (ref), ReplicatedStorage (val), image (val), u43 (val)
    local v1 = HalloweenData.squares[a2]

    if v1.free then
        u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
        local Pickups = u197 and u197:FindFirstChild("Pickups")

        return (viewport(a1, "Preview", Pickups and Pickups:FindFirstChild("Jack-o'-Lantern"), a3, a4, a5, a5))
    end

    local v2 = HalloweenData.images[v1.stat]

    if v2 then
        local v3 = a5 * 0.2
        return (image(
            a1,
            "Preview",
            v2,
            a3 + v3,
            a4 + v3,
            a5 - v3 * 2,
            a5 - v3 * 2,
            {ImageColor3 = u43.text2}
        ))
    end

    local stat = v1.stat
    u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
    v2 = u197 and u197:FindFirstChild("Pickups")

    return (viewport(a1, "Preview", v2 and v2:FindFirstChild(stat), a3, a4, a5, a5))
end

local function prizeTile(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 294
    -- upvalues: frame (val), u43 (val), dots (val), edge (val), u160 (val), sheen (val), band (val)
    local v1 = frame(a1, a2, a3 + 5, a4 + 5, a5 - 10, a5 - 10, "TextButton")
    v1.BackgroundColor3 = a6 or u43.prize
    v1.BackgroundTransparency = 0.1
    local v2 = dots(v1, 0.55)

    if a7 then
        v2.ImageColor3 = a7
    end

    edge(v1, u160)
    sheen(v1)
    band(v1, "SkinLip", false, 0.3, 2)

    return v1
end

local function rewardFace(a1, a2, a3, a4, a5)
    -- Line: 308
    -- upvalues: viewport (val), u197 (ref), ReplicatedStorage (val), image (val), HalloweenData (val), u43 (val)
    -- upvalues: text (val), u42 (val)
    local v1

    if a2.kind == "decor" then
        local id = a2.id
        u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
        local Decors = u197 and u197:FindFirstChild("Decors")

        return (viewport(a1, "Preview", Decors and Decors:FindFirstChild(id), a3, a4, a5, a5, -30, -18))
    end

    if a2.kind == "crate" then
        local Crates = ReplicatedStorage:FindFirstChild("Crates")
        v1 = tostring(a2.id)
        u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
        local Crates_2 = u197 and u197:FindFirstChild("Crates")

        return (viewport(a1, "Preview", Crates_2 and Crates_2:FindFirstChild(v1) or Crates and Crates:FindFirstChild((tostring(a2.id))), a3, a4, a5, a5, -32, -18))
    end

    if a2.kind ~= "camo" then
        return (text(
            a1,
            "Preview",
            "“”",
            a3,
            a4 + a5 * 0.2,
            a5,
            a5 * 0.55,
            {
                FontFace = u42,
                TextColor3 = u43.accent,
                TextXAlignment = Enum.TextXAlignment.Center,
            }
        ))
    end

    local v2 = a5 * 0.12
    local v3 = image(
        a1,
        "Preview",
        HalloweenData.camos[a2.id],
        a3 + v2,
        a4 + v2,
        a5 - v2 * 2,
        a5 - v2 * 2,
        {ScaleType = Enum.ScaleType.Crop}
    )
    v1 = {
        Thickness = 1,
        Transparency = 0.8,
        Color = u43.text,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }
    v2 = Instance.new("UIStroke")

    for k, v in pairs(v1) do
        v2[k] = v
    end

    if v3 then
        v2.Parent = v3
    end

    return v3
end

local function commas(a1) -- Line: 326
    return (tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local function readState() -- Line: 331; upvalues: LocalPlayer (val), HalloweenData (val), HttpService (val)
    local Attribute = LocalPlayer:GetAttribute(HalloweenData.stateAttribute)

    if type(Attribute) == "string" and Attribute ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, Attribute)

        if success and type(err) == "table" then
            err.s = not (type(err.s) ~= "table") and err.s or {}
            err.got = not (type(err.got) ~= "table") and err.got or {}
            err.candy = tonumber(err.candy) or 0

            return err
        end
    end

    return {candy = 0, s = {}, got = {}}
end

local function lineCount(a1, a2, a3) -- Line: 345; upvalues: HalloweenData (val)
    local v1 = 0

    for i, v in ipairs(HalloweenData.cells(a2, a3)) do
        if HalloweenData.done(a1, v) then
            v1 = v1 + 1
        end
    end

    return v1
end

local function timeLeft() -- Line: 356; upvalues: HalloweenData (val)
    local ends = HalloweenData.ends
    local Attribute = workspace:GetAttribute("halloween_event_end")

    if type(Attribute) == "number" and Attribute < ends then
        ends = Attribute
    end

    local v1 = math.max(0, (math.floor(ends - (HalloweenData.now()))))
    local Attribute_2 = workspace:GetAttribute("halloween_event_start")
    local v2 = not (type(Attribute_2) ~= "number") and Attribute_2 or HalloweenData.starts
    local v3 = v2 < ends and math.clamp(v1 / (ends - v2), 0, 1) or nil
    local v4 = v1 // 86400
    local v5 = v1 % 86400 // 3600
    local v6 = v1 % 3600 // 60

    return v4 > 0 and string.format("ENDS IN %dD %dH", v4, v5)
        or v5 > 0 and string.format("ENDS IN %dH %dM", v5, v6)
            or string.format("ENDS IN %dM", v6), v3
end

local function nextMilestone(a1) -- Line: 371; upvalues: HalloweenData (val)
    for i, v in ipairs(HalloweenData.bag) do
        if a1 < v.at then
            return v
        end
    end

    return nil
end

local function bagReward(a1, a2) -- Line: 381; upvalues: HalloweenData (val)
    return not (a1.kind ~= "crate") and HalloweenData.crateFor(a1, a2, "bag" .. a1.at)
        or a1
end

local u209 = nil
local u210 = nil
local u211 = {}
local u212 = {}
local u213 = {}
local u214 = false
local u215 = "CARD"
local u216 = nil

local function phone() -- Line: 392
    local CurrentCamera = workspace.CurrentCamera
    local v1 = false

    if CurrentCamera ~= nil then
        v1 = CurrentCamera.ViewportSize.Y <= 600
    end

    return v1
end

local function fitWindow() -- Line: 397; upvalues: u210 (ref)
    if u210 then
        local v1 = u210
        local fromScale = UDim2.fromScale
        local CurrentCamera = workspace.CurrentCamera
        local v2 = false

        if CurrentCamera ~= nil then
            v2 = CurrentCamera.ViewportSize.Y <= 600
        end

        v1.Size = fromScale(0.97, if not v2 then 0.72 else 0.94)
    end
end

local function showTab(a1)
    -- Line: 403
    -- upvalues: u215 (ref), u211 (val), u212 (val), ReplicatedStorage (val), u43 (val), u145 (val)
    local THEME, Value, v1
    u215 = a1
    local v2 = a1

    for k, v in pairs(u211) do
        v1 = k == v2
        v.Visible = v1
    end

    for k2, i in pairs(u212) do
        v1 = k2 == v2
        i:SetAttribute("picked", v1)

        if not v1 then
            Value = u43.raised
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value = THEME and THEME:IsA("Color3Value") and THEME.Value
                or Color3.fromRGB(117, 74, 255)
                or u43.raised
        end

        i.BackgroundColor3 = Value
        i.BackgroundTransparency = if not v1 then u145 else 0
    end
end

local function setFill(a1, a2, a3, a4) -- Line: 416
    a1.Size = UDim2.fromScale(a4 > 0 and math.clamp(a3 / a4, 0, 1) or 1, 1)
    a2.Text = (tostring((math.floor(a3))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
        .. " / "
            .. tostring((math.floor(a4))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

local function showLink(a1, a2, a3, a4, a5, a6)
    -- Line: 421
    -- upvalues: rewardFace (val), HalloweenData (val), u43 (val)
    a1.Visible = a2 ~= nil

    if not a2 then
        return
    end

    if a1:GetAttribute("reward") ~= a3 then
        a1:SetAttribute("reward", a3)

        for i, v in ipairs(a1.Icon:GetChildren()) do
            v:Destroy()
        end

        rewardFace(a1.Icon, a2, 0, 0, 52)
    end

    a1.Name_.Text = HalloweenData.rewardName(a2)
    a1.Kind.Text = a3 .. " " .. string.lower(HalloweenData.rewardKind(a2))
    a1.Count.Text = if not a6 then a4 .. " / " .. a5 else "CLAIMED"
    local Count_2 = a1.Count
    local candy = a6 and u43.candy or u43.text2
    Count_2.TextColor3 = candy
end

local function showLanes(a1, a2) -- Line: 442; upvalues: u211 (val), u213 (val), u177 (val)
    local v1, v2, v3, v4
    local CARD = u211.CARD

    if a1 then
        local laneRow = u213.laneRow
        local laneRow_2 = u213.laneRow
        v2 = 9 + (a1 - 1) * 78
        v3 = u177[CARD]
        v1 = UDim2.fromScale(9 / v3[1], v2 / v3[2])
        v4 = UDim2.fromScale(468 / v3[1], 78 / v3[2])
        laneRow.Position = v1
        laneRow_2.Size = v4
    end

    if a2 then
        local laneCol = u213.laneCol
        local laneCol_2 = u213.laneCol
        v2 = 9 + (a2 - 1) * 78
        v3 = u177[CARD]
        v1 = UDim2.fromScale(v2 / v3[1], 9 / v3[2])
        v4 = UDim2.fromScale(78 / v3[1], 468 / v3[2])
        laneCol.Position = v1
        laneCol_2.Size = v4
    end

    u213.laneRow.Visible = a1 ~= nil
    u213.laneCol.Visible = a2 ~= nil
end

local function select(a1, a2)
    -- Line: 454
    -- upvalues: u216 (ref), readState (val), u213 (val), u43 (val), HalloweenData (val), squareFace (val)
    -- upvalues: showLink (val), lineCount (val), showLanes (val), rewardFace (val)
    local full_2, v1, v2, v3
    u216 = {a1, a2}
    local v4 = readState()
    local panel = u213.panel

    for i, v in ipairs(panel.Preview:GetChildren()) do
        if v:IsA("GuiObject") and v.Name == "Preview" then
            v:Destroy()
        end
    end

    local panelFill = u213.panelFill
    local greenFill = not (a1 ~= "full") and u43.greenFill or u43.candyFill
    panelFill.BackgroundColor3 = greenFill

    if a1 ~= "square" then
        local full, rows_2, v5, v6
        v2 = not (a1 ~= "row") and a2 or nil
        v3 = not (a1 ~= "col") and a2 or nil

        showLanes(v2, v3)

        if a1 == "row" then
            full = {
                (not (a1 ~= "row") and HalloweenData.rows or HalloweenData.cols)[a2],
            }
            v2 = (if a1 ~= "row" then "Column " else "Row ") .. a2
            v3 = lineCount(v4, a1, a2)
            v5 = v4.got[a1 .. a2] == true
            rows_2 = not (a1 ~= "row") and u213.rows or u213.cols
            full_2 = rows_2[a2]
        elseif a1 ~= "col" then
            full = HalloweenData.full
            v2 = "Full card"
            v3 = 0
            v6 = #HalloweenData.squares

            for i2 = 1, v6 do
                if HalloweenData.done(v4, i2) then
                    v3 = v3 + 1
                end
            end

            v5 = v4.got.full1 == true
            full_2 = u213.full
        else
            full = {
                (not (a1 ~= "row") and HalloweenData.rows or HalloweenData.cols)[a2],
            }
            v2 = (if a1 ~= "row" then "Column " else "Row ") .. a2
            v3 = lineCount(v4, a1, a2)
            v5 = v4.got[a1 .. a2] == true
            rows_2 = not (a1 ~= "row") and u213.rows or u213.cols
            full_2 = rows_2[a2]
        end

        rewardFace(panel.Preview, full[1], 0, 0, 110)

        v6 = {}

        for i3, j in ipairs(full) do
            table.insert(v6, (HalloweenData.rewardName(j)))
        end

        panel.Title.Text = table.concat(v6, " and ")
        panel.Hint.Text = if v1 ~= "full" then
            "Finish every square in " .. string.lower(v2)
        else
            "Finish every square on the card"
        panel.Bar.Visible = true
        v6 = not (v1 ~= "full") and #HalloweenData.squares or 5
        local panelFill_3 = u213.panelFill
        local panelValue_2 = u213.panelValue
        panelFill_3.Size = UDim2.fromScale(v6 > 0 and math.clamp(v3 / v6, 0, 1) or 1, 1)
        panelValue_2.Text = (tostring((math.floor(v3))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
            .. " / "
                .. tostring((math.floor(v6))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        u213.panelValue.Text = if not v5 then v2 .. "  " .. v3 .. " / " .. v6 else "CLAIMED"
        panel.Links.Visible = false
    else
        local v7 = HalloweenData.squares[a2]
        full_2 = u213.squares[a2]

        squareFace(panel.Preview, a2, 0, 0, 110)

        v2, v3 = HalloweenData.progress(v4, a2)
        panel.Title.Text = v7.text
        panel.Hint.Text = not v7.free and HalloweenData.hints[v7.stat] or ""
        panel.Bar.Visible = not v7.free

        if not v7.free then
            local panelFill_2 = u213.panelFill
            local panelValue = u213.panelValue
            panelFill_2.Size = UDim2.fromScale(v3 > 0 and math.clamp(v2 / v3, 0, 1) or 1, 1)
            panelValue.Text = (tostring((math.floor(v2))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
                .. " / "
                    .. tostring((math.floor(v3))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        end

        v3 = (a2 - 1) // 5 + 1
        v2 = (a2 - 1) % 5 + 1
        panel.Links.Visible = true
        local Row = panel.Links.Row
        local v8 = HalloweenData.rows[v3]
        local v9 = lineCount(v4, "row", v3)
        local v10 = v4.got["row" .. v3] == true

        showLink(Row, v8, "Row " .. v3, v9, 5, v10)

        local Col = panel.Links.Col
        v8 = HalloweenData.cols[v2]
        v9 = lineCount(v4, "col", v2)
        v10 = v4.got["col" .. v2] == true

        showLink(Col, v8, "Column " .. v2, v9, 5, v10)
        showLanes(v3, v2)

        v1 = a1
    end

    u213.selected:set(full_2, v1 == "full")
end

local function refresh()
    -- Line: 520
    -- upvalues: u210 (ref), readState (val), HalloweenData (val), u213 (val), timeLeft (val), u43 (val)
    -- upvalues: rewardFace (val), u177 (val), u216 (ref), select (val)
    if u210 and u210.Parent then
        local Icon, Need, Status_2, at, bagFill, bagValue, candy_4, candy_5, candy_7, candy_8, rewardName,
            sideBagFill, sideBagValue, sideNext, v1, v2, v3, v4, v5, warm, warm_2
        local v6 = readState()
        local v7 = 0
        local v8 = #HalloweenData.bag + 11

        for k in pairs(v6.got) do
            if k ~= "full2" then
                v7 = v7 + 1
            end
        end

        u213.rewards.Text = (math.min(v7, v8)) .. " / " .. v8
        local v9, v10 = timeLeft()
        u213.ends.Text = v9 or ""
        u213.timerBg.Visible = v10 ~= nil

        if v10 then
            u213.timer.Size = UDim2.fromScale(v10, 1)
        end

        for i, v in ipairs(u213.squares) do
            v1, v2 = HalloweenData.progress(v6, i)
            warm_2 = v2 <= v1 and u43.warm or u43.base
            v.BackgroundColor3 = warm_2
            v.BackgroundTransparency = if not v10 then 0.55 else 0.3

            if u213.squareCount[i] then
                v3 = u213.squareCount[i]
                v3.Text = v1 .. "/" .. v2
                v3 = u213.squareCount[i]
                candy_8 = v10 and u43.candy or u43.text2
                v3.TextColor3 = candy_8
                v3 = u213.squareBar[i]
                v3.Size = UDim2.fromScale(v2 > 0 and v1 / v2 or 1, 1)
            end
        end

        local function claim(a1, a2, a3) -- Line: 549; upvalues: u43 (upval)
            local SkinLip = a1:FindFirstChild("SkinLip")

            if SkinLip then
                SkinLip.BackgroundColor3 = if not a2 then
                    u43.black
                else
                    a3 or u43.candy or u43.black
                SkinLip.BackgroundTransparency = if not a2 then 0.65 else 0
                SkinLip.Size = UDim2.new(1, 0, 0, if not a2 then 2 else 3)
            end
        end

        for i2 = 1, 5 do
            claim(u213.rows[i2], v6.got["row" .. i2] == true)
            claim(u213.cols[i2], v6.got["col" .. i2] == true)
        end

        claim(u213.full, v6.got.full1 == true, u43.green)

        local candy = v6.candy

        for i3, j in ipairs(HalloweenData.bag) do
            if candy < j.at then
                v9 = j
                at = v9 and v9.at or HalloweenData.bag[#HalloweenData.bag].at
                bagFill = u213.bagFill
                bagValue = u213.bagValue
                v5 = math.min(v6.candy, at)
                bagFill.Size = UDim2.fromScale(at > 0 and math.clamp(v5 / at, 0, 1) or 1, 1)
                bagValue.Text = (tostring((math.floor(v5))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
                    .. " / "
                        .. tostring((math.floor(at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
                sideBagFill = u213.sideBagFill
                sideBagValue = u213.sideBagValue
                v5 = math.min(v6.candy, at)
                sideBagFill.Size = UDim2.fromScale(at > 0 and math.clamp(v5 / at, 0, 1) or 1, 1)
                sideBagValue.Text = (tostring((math.floor(v5))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
                    .. " / "
                        .. tostring((math.floor(at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
                sideNext = u213.sideNext

                if not v9 then
                    v4 = "All Candy Bag rewards claimed"
                else
                    rewardName = HalloweenData.rewardName
                    v4 = "Next: "
                        .. rewardName(not (v9.kind ~= "crate") and HalloweenData.crateFor(v9, v6, "bag" .. v9.at) or v9)
                        or "All Candy Bag rewards claimed"
                end

                sideNext.Text = v4
                u213.bagSelected:set(nil)

                for i4, k2 in ipairs(HalloweenData.bag) do
                    v8 = u213.bagRows[i4]
                    v1 = true

                    if v6.got["bag" .. k2.at] ~= true then
                        candy_4 = v6.candy
                        v1 = k2.at <= candy_4
                    end

                    if k2.kind == "crate" then
                        v2 = not (k2.kind ~= "crate")
                            and HalloweenData.crateFor(k2, v6, "bag" .. k2.at)
                            or k2

                        if (v8:GetAttribute("crate")) ~= v2.id then
                            v8:SetAttribute("crate", v2.id)

                            Icon = v8.Icon

                            for i5, n in ipairs(Icon:GetChildren()) do
                                if n.Name == "Preview" then
                                    n:Destroy()
                                end
                            end

                            rewardFace(Icon, v2, 0, 0, u177[Icon][1])
                        end

                        v8.Reward.Text = HalloweenData.rewardName(v2)
                        v8.Icon.Count.Label.Text = "x" .. v2.count
                    end

                    warm = v1 and u43.warm or u43.base
                    v8.BackgroundColor3 = warm
                    v8.BackgroundTransparency = if not v1 then 0.55 else 0.3
                    Need = v8.Need
                    candy_5 = v1 and u43.candy or u43.text
                    Need.TextColor3 = candy_5
                    v8.Status.Text = if not v1 then
                        (tostring((math.floor(v6.candy))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
                            .. " / "
                                .. tostring((math.floor(k2.at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
                    else
                        "Claimed"
                    Status_2 = v8.Status
                    candy_7 = v1 and u43.candy or u43.text2
                    Status_2.TextColor3 = candy_7

                    if v9 and k2 == v9 then
                        u213.bagSelected:set(v8)
                    end
                end

                if u216 then
                    select(u216[1], u216[2])
                end

                return
            end
        end

        v9 = nil
        at = v9 and v9.at or HalloweenData.bag[#HalloweenData.bag].at
        bagFill = u213.bagFill
        bagValue = u213.bagValue
        v5 = math.min(v6.candy, at)
        bagFill.Size = UDim2.fromScale(at > 0 and math.clamp(v5 / at, 0, 1) or 1, 1)
        bagValue.Text = (tostring((math.floor(v5))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
            .. " / "
                .. tostring((math.floor(at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        sideBagFill = u213.sideBagFill
        sideBagValue = u213.sideBagValue
        v5 = math.min(v6.candy, at)
        sideBagFill.Size = UDim2.fromScale(at > 0 and math.clamp(v5 / at, 0, 1) or 1, 1)
        sideBagValue.Text = (tostring((math.floor(v5))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
            .. " / "
                .. tostring((math.floor(at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
        sideNext = u213.sideNext

        if not v9 then
            v4 = "All Candy Bag rewards claimed"
        else
            rewardName = HalloweenData.rewardName
            v4 = "Next: "
                .. rewardName(not (v9.kind ~= "crate") and HalloweenData.crateFor(v9, v6, "bag" .. v9.at) or v9)
                or "All Candy Bag rewards claimed"
        end

        sideNext.Text = v4
        u213.bagSelected:set(nil)

        for i6, m in ipairs(HalloweenData.bag) do
            v8 = u213.bagRows[i6]
            v1 = true

            if v6.got["bag" .. m.at] ~= true then
                candy_4 = v6.candy
                v1 = m.at <= candy_4
            end

            if m.kind == "crate" then
                v2 = not (m.kind ~= "crate")
                    and HalloweenData.crateFor(m, v6, "bag" .. m.at)
                    or m

                if (v8:GetAttribute("crate")) ~= v2.id then
                    v8:SetAttribute("crate", v2.id)

                    Icon = v8.Icon

                    for i7, i52 in ipairs(Icon:GetChildren()) do
                        if i52.Name == "Preview" then
                            i52:Destroy()
                        end
                    end

                    rewardFace(Icon, v2, 0, 0, u177[Icon][1])
                end

                v8.Reward.Text = HalloweenData.rewardName(v2)
                v8.Icon.Count.Label.Text = "x" .. v2.count
            end

            warm = v1 and u43.warm or u43.base
            v8.BackgroundColor3 = warm
            v8.BackgroundTransparency = if not v1 then 0.55 else 0.3
            Need = v8.Need
            candy_5 = v1 and u43.candy or u43.text
            Need.TextColor3 = candy_5
            v8.Status.Text = if not v1 then
                (tostring((math.floor(v6.candy))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
                    .. " / "
                        .. tostring((math.floor(m.at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
            else
                "Claimed"
            Status_2 = v8.Status
            candy_7 = v1 and u43.candy or u43.text2
            Status_2.TextColor3 = candy_7

            if v9 and m == v9 then
                u213.bagSelected:set(v8)
            end
        end

        if u216 then
            select(u216[1], u216[2])
        end
    end
end

local function tab(a1, a2, a3)
    -- Line: 600
    -- upvalues: frame (val), raised (val), text (val), showTab (val), u212 (val)
    local v1 = frame(a1, a2, a3, 7, 72, 32, "TextButton")
    raised(v1)

    text(
        v1,
        "Label",
        a2,
        0,
        10,
        72,
        13,
        {TextXAlignment = Enum.TextXAlignment.Center}
    )

    v1.Activated:Connect(function() -- Line: 604; upvalues: showTab (upval), a2 (val)
        showTab(a2)
    end)

    u212[a2] = v1
end

local function buildCardPage()
    -- Line: 610
    -- upvalues: frame (val), u210 (ref), u211 (val), image (val), HalloweenData (val), u43 (val), u213 (val)
    -- upvalues: sheen (val), band (val), squareFace (val), text (val), thinbar (val), select (val), u28 (val)
    -- upvalues: prizeTile (val), rewardFace (val), mark (val), u145 (val), edge (val), u175 (val), u42 (val)
    -- upvalues: fillbar (val)
    local cols, rows, v1, v2, v3, v4, v5, v6
    local u115 = frame(u210, "Card", 0, 48, 940, 492)
    u211.CARD = u115

    image(
        u115,
        "Web",
        HalloweenData.images.web,
        0,
        0,
        120,
        120,
        {ImageTransparency = 0.55, Rotation = 0, ZIndex = 0}
    )

    local function lane(a1) -- Line: 614; upvalues: frame (upval), u115 (val), u43 (upval)
        local v1 = frame(u115, a1, 0, 0, 72, 72)
        v1.BackgroundColor3 = u43.candy
        v1.BackgroundTransparency = 0.86
        v1.ZIndex = 0
        v1.Visible = false
        local v2 = {
            Name = "Edge",
            Thickness = 1,
            Transparency = 0.6,
            Color = u43.candy,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }
        local UIStroke = Instance.new("UIStroke")

        for k, v in pairs(v2) do
            UIStroke[k] = v
        end

        if v1 then
            UIStroke.Parent = v1
        end

        return v1
    end

    local RowLane = lane("RowLane")
    local ColLane = lane("ColLane")
    u213.laneRow = RowLane
    u213.laneCol = ColLane
    u213.squares = {}
    u213.squareCount = {}
    u213.squareBar = {}
    u213.rows = {}
    u213.cols = {}

    for i, v in ipairs(HalloweenData.squares) do
        v4 = (i - 1) // 5
        v5 = (i - 1) % 5
        v1 = frame(u115, string.format("Square%02d", i), 12 + v5 * 78, 12 + v4 * 78, 72, 72, "TextButton")
        v1.BackgroundColor3 = u43.base
        v1.BackgroundTransparency = 0.55

        sheen(v1)
        band(v1, "SkinLip", false, 0.3, 2)

        if not v.free then
            squareFace(v1, i, 11, 0, 50)

            u213.squareCount[i] = (text(v1, "Count", "", 6, 49, 60, 16))
            u213.squareBar[i] = (thinbar(v1, "Progress", 6, 67, 60, 3, u43.candy))
        else
            squareFace(v1, i, 11, 0, 50)

            text(
                v1,
                "Free",
                "FREE",
                0,
                50,
                72,
                16,
                {TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = u43.candy}
            )
        end

        v1.Activated:Connect(function() -- Line: 637; upvalues: select (upval), i (val), u28 (upval), v (val)
            select("square", i)
            u28.combatNote(v.stat)
        end)

        u213.squares[i] = v1
    end

    local function rewardTile(a1, a2, a3, a4, a5, a6)
        -- Line: 646
        -- upvalues: prizeTile (upval), u115 (val), u43 (upval), rewardFace (upval), select (upval)
        local v1 = a5 == "full"
        local v2 = prizeTile(u115, a1, a2, a3, 72, v1 and u43.grand or nil, v1 and u43.green or nil)

        rewardFace(v2, a4, 3, 3, 56)

        v2.Activated:Connect(function() -- Line: 650; upvalues: select (upval), a5 (val), a6 (val)
            select(a5, a6)
        end)

        return v2
    end

    for i2 = 1, 5 do
        rows = u213.rows
        v5 = "Row" .. i2
        v2 = (i2 - 1) * 78 + 12
        v3 = HalloweenData.rows[i2]
        rows[i2] = (rewardTile(v5, 402, v2, v3, "row", i2))
        cols = u213.cols
        v5 = "Col" .. i2
        v6 = (i2 - 1) * 78 + 12
        v3 = HalloweenData.cols[i2]
        cols[i2] = (rewardTile(v5, v6, 402, v3, "col", i2))
    end

    u213.full = rewardTile("FullCard", 402, 402, HalloweenData.full[1], "full", 1)
    u213.selected = mark()
    local v7 = frame(u115, "Details", 488, 12, 440, 468)
    v7.BackgroundColor3 = u43.base
    v7.BackgroundTransparency = u145

    image(
        v7,
        "Web",
        HalloweenData.images.web,
        340,
        0,
        100,
        100,
        {ImageTransparency = 0.55, Rotation = 90, ZIndex = 0}
    )

    u213.panel = v7
    local v8 = frame(v7, "Preview", 14, 14, 110, 110)
    v8.BackgroundColor3 = u43.well
    v8.BackgroundTransparency = u145

    edge(v8, u175)
    band(v8, "SkinShade", true, 0.55, 2)

    text(
        v7,
        "Title",
        "",
        138,
        18,
        288,
        44,
        {
            TextWrapped = true,
            TextScaled = false,
            TextSize = 1,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )

    local Title = v7.Title
    ;(Title:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 676; upvalues: Title (val)
        Title.TextSize = math.max(9, (math.floor(Title.AbsoluteSize.Y / 2.25)))
    end)

    Title.TextSize = math.max(9, (math.floor(Title.AbsoluteSize.Y / 2.25)))
    text(
        v7,
        "Hint",
        "",
        138,
        62,
        288,
        14,
        {FontFace = u42, TextColor3 = u43.text2}
    )

    v4, v5 = fillbar(v7, "Bar", 138, 88, 288, 30)
    u213.panelFill = v4
    u213.panelValue = v5
    local u221 = frame(v7, "Links", 14, 140, 412, 150)

    text(
        u221,
        "Header",
        "COUNTS TOWARD",
        0,
        0,
        200,
        13,
        {TextColor3 = u43.hint}
    )

    local function link(a1, a2)
        -- Line: 686
        -- upvalues: frame (upval), u221 (val), u43 (upval), sheen (upval), band (upval), text (upval), u42 (upval)
        local v1 = frame(u221, a1, 0, a2, 412, 60)
        v1.BackgroundColor3 = u43.base
        v1.BackgroundTransparency = 0.55

        sheen(v1)
        band(v1, "SkinLip", false, 0.3, 2)
        frame(v1, "Icon", 4, 4, 52, 52)
        text(v1, "Name_", "", 66, 11, 240, 16)

        text(
            v1,
            "Kind",
            "",
            66,
            33,
            240,
            14,
            {FontFace = u42, TextColor3 = u43.hint}
        )

        text(
            v1,
            "Count",
            "",
            300,
            21,
            100,
            16,
            {TextXAlignment = Enum.TextXAlignment.Right}
        )

        v1:SetAttribute("reward", "")

        return v1
    end

    link("Row", 20)
    link("Col", 88)

    text(
        v7,
        "BagHeader",
        "CANDY BAG",
        14,
        376,
        200,
        13,
        {TextColor3 = u43.hint}
    )

    v5, v6 = fillbar(v7, "BagBar", 14, 396, 412, 30)
    u213.sideBagFill = v5
    u213.sideBagValue = v6
    u213.sideNext = text(
        v7,
        "Next",
        "",
        14,
        436,
        412,
        15,
        {FontFace = u42, TextColor3 = u43.text2}
    )
end

local function buildBagPage()
    -- Line: 705
    -- upvalues: frame (val), u210 (ref), u211 (val), image (val), HalloweenData (val), u213 (val), fillbar (val)
    -- upvalues: u43 (val), sheen (val), band (val), u145 (val), edge (val), u175 (val), rewardFace (val), text (val)
    -- upvalues: u42 (val), mark (val)
    local v1, v2, v3
    local v4 = frame(u210, "Bag", 0, 48, 940, 492)
    u211.BAG = v4

    image(
        v4,
        "Web",
        HalloweenData.images.web,
        0,
        0,
        120,
        120,
        {ImageTransparency = 0.55, Rotation = 0, ZIndex = 0}
    )

    local v5, v6 = fillbar(v4, "Progress", 12, 12, 916, 32)
    u213.bagFill = v5
    u213.bagValue = v6
    u213.bagRows = {}

    for i, v in ipairs(HalloweenData.bag) do
        v1 = (i - 1) // 2
        v2 = (i - 1) % 2
        v3 = frame(v4, "Milestone" .. i, 12 + v2 * 464, 56 + v1 * 145.33333333333334, 452, 133.33333333333334)
        v3.BackgroundColor3 = u43.base
        v3.BackgroundTransparency = 0.55

        sheen(v3)
        band(v3, "SkinLip", false, 0.3, 2)

        v2 = frame(v3, "Icon", 10, 10, 113.33333333333334, 113.33333333333334)
        v2.BackgroundColor3 = u43.well
        v2.BackgroundTransparency = u145

        edge(v2, u175)
        band(v2, "SkinShade", true, 0.55, 2)

        if v.kind == "crate" then
            v1 = frame(v2, "Count", 65.33333333333334, 87.33333333333334, 42, 20)
            v1.BackgroundColor3 = u43.black
            v1.BackgroundTransparency = 0.25
            v1.ZIndex = 3

            text(
                v1,
                "Label",
                "",
                0,
                3,
                42,
                14,
                {
                    ZIndex = 4,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextColor3 = u43.candy,
                }
            )
        else
            rewardFace(v2, v, 0, 0, 113.33333333333334)
        end

        text(v3, "Need", tostring((math.floor(v.at))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), 137.33333333333334, 26.66666666666667, 160, 18)
        text(v3, "Reward", if v.kind ~= "crate" then HalloweenData.rewardName(v) else "", 137.33333333333334, 54.66666666666667, 298.66666666666663, 15)

        text(
            v3,
            "Status",
            "",
            137.33333333333334,
            78.66666666666667,
            298.66666666666663,
            13,
            {FontFace = u42, TextColor3 = u43.text2}
        )

        u213.bagRows[i] = v3
    end

    u213.bagSelected = mark()
end

local function buildInfoPage()
    -- Line: 738
    -- upvalues: frame (val), u210 (ref), u211 (val), image (val), HalloweenData (val), u43 (val), sheen (val)
    -- upvalues: band (val), dots (val), viewport (val), u197 (ref), ReplicatedStorage (val), text (val), u42 (val)
    local name, text2, v1, v2, v3, v4
    local v5 = frame(u210, "Info", 0, 48, 940, 492)
    u211.INFO = v5

    image(
        v5,
        "Web",
        HalloweenData.images.web,
        0,
        0,
        120,
        120,
        {ImageTransparency = 0.55, Rotation = 0, ZIndex = 0}
    )

    for i, v in ipairs(HalloweenData.pickups) do
        v1 = (i - 1) // 3
        v2 = (i - 1) % 3
        v3 = frame(v5, "Pickup" .. i, 12 + v2 * 308, 12 + v1 * 158.66666666666666, 300, 150.66666666666666)
        text2 = HalloweenData.rarity[v.rarity] or u43.text2
        v3.BackgroundColor3 = u43.base
        v3.BackgroundTransparency = 0.55

        sheen(v3)
        band(v3, "SkinLip", false, 0.3, 2)

        v3.BackgroundColor3 = u43.base:Lerp(text2, 0.16)
        v3.BackgroundTransparency = 0.35
        dots(v3, 0.82).ImageColor3 = text2
        v4 = {
            Name = "RarityBar",
            BorderSizePixel = 0,
            BackgroundColor3 = text2,
            Size = UDim2.new(0, 3, 1, 0),
        }
        v1 = Instance.new("Frame")

        for k, i2 in pairs(v4) do
            v1[k] = i2
        end

        if v3 then
            v1.Parent = v3
        end

        name = v.name
        u197 = u197 or ReplicatedStorage:FindFirstChild("HalloweenAssets")
        v2 = u197 and u197:FindFirstChild("Pickups")

        viewport(v3, "Preview", v2 and v2:FindFirstChild(name), 10, 19.83333333333333, 111, 111)

        v4 = if not v.note then 36.16 else 24.106666666666666
        text(v3, "Name", string.upper(v.name), 133, v4, 157, 14)

        text(
            v3,
            "Rarity",
            v.rarity,
            133,
            v4 + 24,
            157,
            13,
            {FontFace = u42, TextColor3 = HalloweenData.rarity[v.rarity]}
        )

        text(
            v3,
            "Value",
            v.candyMax and v.candy .. " to " .. v.candyMax .. " candy" or v.candy .. " candy",
            133,
            v4 + 47,
            157,
            14,
            {TextColor3 = u43.candy}
        )

        if v.note then
            text(
                v3,
                "Note",
                v.note,
                133,
                v4 + 71,
                157,
                13,
                {FontFace = u42, TextColor3 = u43.hint}
            )
        end
    end
end

local function build()
    -- Line: 768
    -- upvalues: u177 (val), u191 (val), u209 (ref), u210 (ref), u43 (val), dots (val), frame (val), u145 (val)
    -- upvalues: text (val), tab (val), u213 (val), raised (val), u28 (val), thinbar (val), buildCardPage (val)
    -- upvalues: buildBagPage (val), buildInfoPage (val), readState (val), HalloweenData (val), select (val)
    -- upvalues: showTab (val), u215 (ref), refresh (val), u214 (ref), LocalPlayer (val), fitWindow (val)
    local v1, v2
    table.clear(u177)
    table.clear(u191)

    local v3 = {
        Name = "HalloweenCard",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1001,
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v4 = Instance.new("ScreenGui")

    for k, v in pairs(v3) do
        v4[k] = v
    end

    u209 = v4
    v3 = {
        Name = "Window",
        BorderSizePixel = 0,
        BackgroundTransparency = 0.05,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = u43.panel,
    }
    local v5 = u209
    v4 = Instance.new("Frame")

    for k2, i in pairs(v3) do
        v4[k2] = i
    end

    if v5 then
        v4.Parent = v5
    end

    u210 = v4
    v4 = {
        AspectRatio = 1.7407407407407407,
        AspectType = Enum.AspectType.FitWithinMaxSize,
        DominantAxis = Enum.DominantAxis.Height,
    }
    v3 = u210
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    for k3, j in pairs(v4) do
        UIAspectRatioConstraint[k3] = j
    end

    if v3 then
        UIAspectRatioConstraint.Parent = v3
    end

    v3 = u210
    u177[v3] = {940, 540}
    local u82 = u210

    pcall(function() -- Line: 124; upvalues: u43 (upval), u82 (val)
        local v1 = {
            Name = "SkinShadow",
            Color = u43.black,
            Transparency = 0.75,
            BlurRadius = UDim.new(0, 20),
            Offset = UDim2.fromOffset(0, 2),
        }
        local v2 = u82
        local UIShadow = Instance.new("UIShadow")

        for k, v in pairs(v1) do
            UIShadow[k] = v
        end

        if v2 then
            UIShadow.Parent = v2
        end
    end)

    dots(u210, 0.82)

    if u210 then
        v4 = u210
        local fromScale = UDim2.fromScale
        local CurrentCamera = workspace.CurrentCamera
        v1 = false

        if CurrentCamera ~= nil then
            v1 = CurrentCamera.ViewportSize.Y <= 600
        end

        v4.Size = fromScale(0.97, if not v1 then 0.72 else 0.94)
    end

    v4 = frame(u210, "Header", 0, 0, 940, 46)
    v4.BackgroundColor3 = u43.base
    v4.BackgroundTransparency = u145

    text(v4, "Title", "HALLOWEEN EVENT", 14, 16, 170, 14)
    tab(v4, "CARD", 196)
    tab(v4, "BAG", 274)
    tab(v4, "INFO", 352)

    u213.ends = text(
        v4,
        "Ends",
        "",
        510,
        17,
        170,
        12,
        {TextColor3 = u43.text2, TextXAlignment = Enum.TextXAlignment.Right}
    )
    text(
        v4,
        "RewardsLabel",
        "REWARDS",
        700,
        17,
        90,
        12,
        {TextColor3 = u43.hint, TextXAlignment = Enum.TextXAlignment.Right}
    )

    u213.rewards = text(
        v4,
        "Rewards",
        "0 / 0",
        800,
        15,
        84,
        16,
        {TextColor3 = u43.candy}
    )
    v3 = frame(v4, "Close", 896, 6, 34, 34, "TextButton")
    v3.Modal = true

    raised(v3)

    text(
        v3,
        "X",
        "X",
        0,
        10,
        34,
        14,
        {TextXAlignment = Enum.TextXAlignment.Center}
    )

    v3.Activated:Connect(function() -- Line: 795; upvalues: u28 (upval)
        u28.close()
    end)

    v1, v2 = thinbar(u210, "Timer", 0, 46, 940, 2, u43.text)
    u213.timer = v1
    u213.timerBg = v2

    buildCardPage()
    buildBagPage()
    buildInfoPage()

    v3 = readState()
    v4 = 13
    v5 = #HalloweenData.squares

    for k4 = 1, v5 do
        if not HalloweenData.done(v3, k4) then
            v4 = k4
            break
        end
    end

    select("square", v4)
    showTab(u215)
    refresh()

    local function retile() -- Line: 816; upvalues: u210 (upval), u191 (upval)
        local v1 = math.max(40, (math.floor(150 * u210.AbsoluteSize.Y / 540 + 0.5)))

        for i, v in ipairs(u191) do
            v.TileSize = UDim2.fromOffset(v1, v1)
        end
    end

    ;(u210:GetPropertyChangedSignal("AbsoluteSize")):Connect(retile)
    retile()

    if not u214 then
        u214 = true
        ;(LocalPlayer:GetAttributeChangedSignal(HalloweenData.stateAttribute)):Connect(refresh)

        local CurrentCamera_2 = workspace.CurrentCamera

        if CurrentCamera_2 then
            (CurrentCamera_2:GetPropertyChangedSignal("ViewportSize")):Connect(fitWindow)
        end
    end

    task.spawn(function() -- Line: 834; upvalues: u209 (upval), refresh (upval)
        while u209 do
            if not u209.Parent then
                break
            end

            if u209.Enabled then
                refresh()
            end

            task.wait(30)
        end
    end)

    u209.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

function u28.enabled() -- Line: 845; upvalues: HalloweenData (val), u28 (val), LocalPlayer (val)
    if HalloweenData.over() then
        return false
    end

    local v1 = true

    if workspace:GetAttribute(u28.attribute) ~= true then
        v1 = LocalPlayer:GetAttribute(HalloweenData.accessAttribute) == true
    end

    return v1
end

function u28.isOpen() -- Line: 852; upvalues: u209 (ref)
    local Enabled = false

    if u209 ~= nil then
        Enabled = u209.Enabled
    end

    return Enabled
end

u28.garage = false

local function closeall() -- Line: 860; upvalues: ReplicatedStorage (val)
    local closeall = ReplicatedStorage:FindFirstChild("closeall")
    return closeall and closeall:IsA("BindableEvent") and closeall or nil
end

local u234 = nil

local function liftNotifications(a1) -- Line: 869; upvalues: LocalPlayer (val), u234 (ref), u209 (ref)
    local Notifications = LocalPlayer.PlayerGui:FindFirstChild("Notifications")

    if Notifications and Notifications:IsA("ScreenGui") then
        if a1 and u234 == nil then
            u234 = Notifications.DisplayOrder
            Notifications.DisplayOrder = (u209 and u209.DisplayOrder or 1001) + 1

            return
        end

        if not a1 and u234 ~= nil then
            Notifications.DisplayOrder = u234
            u234 = nil
        end
    end
end

local function hide() -- Line: 883; upvalues: u209 (ref), LocalPlayer (val), u234 (ref), u28 (val)
    if not u209 then
        return
    end

    u209.Enabled = false
    local Notifications = LocalPlayer.PlayerGui:FindFirstChild("Notifications")

    if Notifications and Notifications:IsA("ScreenGui") and u234 ~= nil then
        Notifications.DisplayOrder = u234
        u234 = nil
    end

    if u28.garage then
        _G.halloweenshowing = false
    end
end

function u28.blocked() -- Line: 895; upvalues: u28 (val), LocalPlayer (val), HalloweenData (val)
    local v1 = not u28.garage

    if v1 then
        v1 = false

        if workspace:GetAttribute("custom") == true then
            v1 = LocalPlayer:GetAttribute(HalloweenData.accessAttribute) ~= true
        end
    end

    return v1
end

local u238 = {
    Kill = "Kills",
    Assist = "Assists",
    Cap = "Captures",
    Scout = "Scouts",
    ["Lost Soul"] = "Lost Souls",
}
local u244 = {}

function u28.combatNote(a1)
    -- Line: 904
    -- upvalues: u238 (val), u28 (val), u244 (val), ReplicatedStorage (val), LocalPlayer (val), u234 (ref), u209 (ref)
    -- upvalues: u43 (val)
    local u2 = u238[a1]

    if u2 and u28.blocked() and not (os.clock() - (u244[a1] or 0) < 2.5) then
        u244[a1] = (os.clock())
        local Notification = ReplicatedStorage:FindFirstChild("Notification")
        local Notifications_2 = LocalPlayer.PlayerGui:FindFirstChild("Notifications")
        local Notifications = Notifications_2

        if Notifications then
            Notifications = Notifications_2:FindFirstChild("Notifications")
        end

        if Notification and Notifications then
            local v1 = LocalPlayer.PlayerGui:FindFirstChild("Notifications")

            if v1 and v1:IsA("ScreenGui") and u234 == nil then
                u234 = v1.DisplayOrder
                v1.DisplayOrder = (u209 and u209.DisplayOrder or 1001) + 1
            end

            pcall(function() -- Line: 915; upvalues: Notification (val), Notifications (val), u2 (val), u43 (upval)
                (require(Notification)).New(
                    Notifications,
                    u2 .. " only count in public or PvE servers!",
                    false,
                    {TextColor3 = u43.candy}
                )
            end)
        end
    end
end

function u28.open(a1)
    -- Line: 921
    -- upvalues: u28 (val), ReplicatedStorage (val), u209 (ref), build (val), showTab (val), refresh (val)
    local closeall, v1

    if not u28.enabled() then
        return
    end

    if not u28.garage then
        if _G.coll_stats then
            pcall(_G.coll_stats)
        end

        closeall = ReplicatedStorage:FindFirstChild("closeall")
        v1 = closeall and closeall:IsA("BindableEvent") and closeall or nil

        if v1 then
            v1:Fire(script)
        end

        if not u209 or not u209.Parent then
            build()
        end

        if a1 then
            showTab(a1)
        end

        refresh()

        u209.Enabled = true

        if u28.garage then
            _G.halloweenshowing = true
        end

        return
    end

    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.showing5 then
        if _G.coll_stats then
            pcall(_G.coll_stats)
        end

        closeall = ReplicatedStorage:FindFirstChild("closeall")
        v1 = closeall and closeall:IsA("BindableEvent") and closeall or nil

        if v1 then
            v1:Fire(script)
        end

        if not u209 or not u209.Parent then
            build()
        end

        if a1 then
            showTab(a1)
        end

        refresh()

        u209.Enabled = true

        if u28.garage then
            _G.halloweenshowing = true
        end
    end
end

function u28.close() -- Line: 949; upvalues: u209 (ref), LocalPlayer (val), u234 (ref), u28 (val)
    if not u209 then
        return
    end

    u209.Enabled = false
    local Notifications = LocalPlayer.PlayerGui:FindFirstChild("Notifications")

    if Notifications and Notifications:IsA("ScreenGui") and u234 ~= nil then
        Notifications.DisplayOrder = u234
        u234 = nil
    end

    if u28.garage then
        _G.halloweenshowing = false
    end
end

task.spawn(function()
    -- Line: 953
    -- upvalues: ReplicatedStorage (val), u28 (val), u209 (ref), LocalPlayer (val), u234 (ref)
    local closeall = ReplicatedStorage:WaitForChild("closeall", 30)

    if closeall and closeall:IsA("BindableEvent") then
        closeall.Event:Connect(function(a1)
            -- Line: 956
            -- upvalues: u28 (upval), u209 (upval), LocalPlayer (upval), u234 (upval)
            if a1 ~= script and u28.isOpen() then
                if not u209 then
                    return
                end

                u209.Enabled = false
                local Notifications = LocalPlayer.PlayerGui:FindFirstChild("Notifications")

                if Notifications and Notifications:IsA("ScreenGui") and u234 ~= nil then
                    Notifications.DisplayOrder = u234
                    u234 = nil
                end

                if u28.garage then
                    _G.halloweenshowing = false
                end
            end
        end)
    end
end)

function u28.toggle(a1) -- Line: 964; upvalues: u28 (val)
    if u28.isOpen() then
        u28.close()
        return
    end

    u28.open(a1)
end

function u28.watch(a1) -- Line: 973; upvalues: u28 (val), HalloweenData (val), LocalPlayer (val)
    local function run() -- Line: 974; upvalues: u28 (upval), a1 (val)
        local v1 = u28.enabled()

        if not v1 then
            u28.close()
        end

        a1(v1)
    end

    local v1 = u28.enabled()

    if not v1 then
        u28.close()
    end

    a1(v1)

    if not HalloweenData.over() then
        task.delay(HalloweenData.ends - HalloweenData.now() + 1, run)
    end

    ;(LocalPlayer:GetAttributeChangedSignal(HalloweenData.accessAttribute)):Connect(run)

    return (workspace:GetAttributeChangedSignal(u28.attribute)):Connect(run)
end

function u28.button(a1, a2, a3) -- Line: 991; upvalues: u28 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a1
    TextButton.Text = ""
    TextButton.AutoButtonColor = false
    TextButton.BorderSizePixel = 0
    TextButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    TextButton.BackgroundTransparency = 0
    local _pairs = pairs

    for k, v in _pairs(
        a3 or {}
    ) do
        TextButton[k] = v
    end

    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = a2 or "icon"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = u28.icon
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = UDim2.fromScale(0.72, 0.72)
    ImageLabel.Parent = TextButton

    TextButton.Activated:Connect(function() -- Line: 1012; upvalues: u28 (upval)
        u28.toggle()
    end)

    return TextButton
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1018; upvalues: u28 (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.Escape and u28.isOpen() then
        u28.close()
    end
end)

return u28