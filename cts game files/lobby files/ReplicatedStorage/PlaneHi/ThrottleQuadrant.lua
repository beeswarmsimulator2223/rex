-- Script path: game:GetService("ReplicatedStorage").PlaneHi.ThrottleQuadrant
-- Decompile time: 42.02 ms

local u0 = {}
u0.__index = u0

local function rgb(a1, a2, a3) -- Line: 4
    return Color3.fromRGB(a1, a2, a3)
end

local u6 = Color3.fromRGB(255, 104, 104)
local u11 = Color3.fromRGB(62, 62, 62)
local u16 = Color3.fromRGB(235, 235, 235)
local u21 = Color3.fromRGB(160, 160, 160)
local u26 = Color3.fromRGB(187, 248, 27)
local u31 = Color3.fromRGB(170, 236, 40)
local u36 = Color3.fromRGB(255, 104, 104)
local u41 = Color3.fromRGB(245, 189, 70)
local u46 = Color3.fromRGB(5, 5, 5)
local u51 = Color3.fromRGB(62, 62, 62)
local u52 = {}
u52.cont = Color3.fromRGB(46, 128, 78)
u52.takeoff = Color3.fromRGB(166, 118, 28)
u52.reheat = Color3.fromRGB(184, 72, 36)
u52.reverse = Color3.fromRGB(150, 38, 30)
u52.fail = Color3.fromRGB(96, 28, 24)
local u78 = {}
u78.cont = Color3.fromRGB(122, 236, 160)
u78.takeoff = Color3.fromRGB(245, 189, 70)
u78.reheat = Color3.fromRGB(255, 128, 72)
u78.reverse = Color3.fromRGB(255, 96, 82)
u78.fail = Color3.fromRGB(255, 104, 104)
local u104 = {out = true, fail = true}
local u108 = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold)

local function frame(a1, a2, a3) -- Line: 48
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.BorderSizePixel = 0

    for k, v in pairs(a3) do
        Frame[k] = v
    end

    Frame.Parent = a1

    return Frame
end

local function label(a1, a2, a3) -- Line: 57; upvalues: u108 (val), u21 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.FontFace = u108
    TextLabel.TextSize = 13
    TextLabel.TextColor3 = u21
    TextLabel.TextStrokeTransparency = 1

    for k, v in pairs(a3) do
        TextLabel[k] = v
    end

    TextLabel.Parent = a1

    return TextLabel
end

local function chevron(a1, a2) -- Line: 71; upvalues: u16 (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Image = "rbxasset://textures/triangle.png"
    ImageLabel.ImageColor3 = u16
    ImageLabel.Size = UDim2.fromOffset(6, 7)
    ImageLabel.ZIndex = a2
    ImageLabel.Parent = a1

    return ImageLabel
end

local function set(a1, a2, a3) -- Line: 83
    if a1.Text ~= a2 then
        a1.Text = a2
    end

    if a3 and a1.TextColor3 ~= a3 then
        a1.TextColor3 = a3
    end
end

local function stripes(a1) -- Line: 88
    local Frame, v1
    local v2 = {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)}
    local v3 = Instance.new("Frame")
    v3.Name = "stripes"
    v3.BorderSizePixel = 0

    for k, v in pairs(v2) do
        v3[k] = v
    end

    v3.Parent = a1

    for i = 0, 26 do
        v1 = {
            Rotation = 45,
            BackgroundTransparency = 0.55,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, i * 12 + -36),
            Size = UDim2.fromOffset(5, 96),
            BackgroundColor3 = Color3.new(0, 0, 0),
        }
        Frame = Instance.new("Frame")
        Frame.Name = "s"
        Frame.BorderSizePixel = 0

        for k2, j in pairs(v1) do
            Frame[k2] = j
        end

        Frame.Parent = v3
    end

    return v3
end

function u0.new(a1, a2)
    -- Line: 106
    -- upvalues: u0 (val), u46 (val), u21 (val), u108 (val), u26 (val), u52 (val), u6 (val), stripes (val), u51 (val)
    -- upvalues: u16 (val)
    local Frame, ImageLabel, TextLabel, TextLabel_2, bars, ticks, turbo, turboRows, turbo_2, v1, v2, v3, v4, v5, v6,
        v7
    local v8 = setmetatable(
        {},
        u0
    )
    local v9 = {
        BackgroundTransparency = 0,
        Position = a2 or UDim2.fromOffset(0, 0),
        Size = UDim2.fromOffset(70, 296),
        BackgroundColor3 = u46,
    }
    local u1025 = Instance.new("Frame")
    u1025.Name = "ThrottleQuadrant"
    u1025.BorderSizePixel = 0

    for k, v in pairs(v9) do
        u1025[k] = v
    end

    u1025.Parent = a1
    pcall(function() -- Line: 115; upvalues: u1025 (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Parent = u1025
    end)

    v8.root = u1025
    local v10 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 25),
        Size = UDim2.fromOffset(10, 250),
    }
    v9 = Instance.new("Frame")
    v9.Name = "scale"
    v9.BorderSizePixel = 0

    for k2, i in pairs(v10) do
        v9[k2] = i
    end

    v9.Parent = u1025
    v10 = {}
    local v11 = {Size = UDim2.fromOffset(2, 0), BackgroundColor3 = Color3.fromRGB(96, 232, 150)}
    local v12 = Instance.new("Frame")
    v12.Name = "cont"
    v12.BorderSizePixel = 0

    for k3, j in pairs(v11) do
        v12[k3] = j
    end

    v12.Parent = v9
    v10.cont = v12
    v11 = {Size = UDim2.fromOffset(2, 0), BackgroundColor3 = Color3.fromRGB(254, 192, 53)}
    v12 = Instance.new("Frame")
    v12.Name = "takeoff"
    v12.BorderSizePixel = 0

    for k4, k5 in pairs(v11) do
        v12[k4] = k5
    end

    v12.Parent = v9
    v10.takeoff = v12
    v11 = {
        Visible = false,
        Size = UDim2.fromOffset(2, 0),
        BackgroundColor3 = Color3.fromRGB(255, 110, 60),
    }
    v12 = Instance.new("Frame")
    v12.Name = "reheat"
    v12.BorderSizePixel = 0

    for k6, n in pairs(v11) do
        v12[k6] = n
    end

    v12.Parent = v9
    v10.reheat = v12
    v8.bands = v10
    v8.ticks = {}

    for m = 1, 4 do
        ticks = v8.ticks
        v1 = {
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.fromOffset(if m % 2 ~= 1 then 3 else 4, 2),
            BackgroundColor3 = u21,
            BackgroundTransparency = if m % 2 ~= 1 then 0.35 else 0,
        }
        v7 = Instance.new("Frame")
        v7.Name = "tick"
        v7.BorderSizePixel = 0

        for k7, i5 in pairs(v1) do
            v7[k7] = i5
        end

        v7.Parent = v9
        ticks[m] = v7
    end

    v12 = {
        ZIndex = 2,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromOffset(1, 8),
        Size = UDim2.fromOffset(8, 2),
        BackgroundColor3 = Color3.fromRGB(255, 92, 92),
    }
    v10 = Instance.new("Frame")
    v10.Name = "limit"
    v10.BorderSizePixel = 0

    for k8, i6 in pairs(v12) do
        v10[k8] = i6
    end

    v10.Parent = v9
    v8.limit = v10
    v12 = {Text = "THR", Position = UDim2.fromOffset(0, 2), Size = UDim2.new(1, 0, 0, 16)}
    v10 = Instance.new("TextLabel")
    v10.Name = "caption"
    v10.BackgroundTransparency = 1
    v10.BorderSizePixel = 0
    v10.FontFace = u108
    v10.TextSize = 13
    v10.TextColor3 = u21
    v10.TextStrokeTransparency = 1

    for k9, i7 in pairs(v12) do
        v10[k9] = i7
    end

    v10.Parent = u1025
    v8.caption = v10
    local caption = v8.caption
    v11 = {
        TextSize = 20,
        TextStrokeTransparency = 0.4,
        Visible = false,
        Position = UDim2.new(0, 0, 0, -24),
        Size = UDim2.new(1, 0, 0, 20),
        TextColor3 = u26,
    }
    v10 = Instance.new("TextLabel")
    v10.Name = "setspeed"
    v10.BackgroundTransparency = 1
    v10.BorderSizePixel = 0
    v10.FontFace = u108
    v10.TextSize = 13
    v10.TextColor3 = u21
    v10.TextStrokeTransparency = 1

    for k10, i8 in pairs(v11) do
        v10[k10] = i8
    end

    v10.Parent = caption
    v8.setspeed = v10
    v12 = {
        Text = "IDLE",
        Position = UDim2.fromOffset(0, 275),
        Size = UDim2.new(1, 0, 0, 21),
    }
    v10 = Instance.new("TextLabel")
    v10.Name = "regime"
    v10.BackgroundTransparency = 1
    v10.BorderSizePixel = 0
    v10.FontFace = u108
    v10.TextSize = 13
    v10.TextColor3 = u21
    v10.TextStrokeTransparency = 1

    for k11, i9 in pairs(v12) do
        v10[k11] = i9
    end

    v10.Parent = u1025
    v8.regime = v10
    v12 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Position = UDim2.fromOffset(10, 25),
        Size = UDim2.fromOffset(50, 250),
    }
    v10 = Instance.new("Frame")
    v10.Name = "track"
    v10.BorderSizePixel = 0

    for k12, i10 in pairs(v12) do
        v10[k12] = i10
    end

    v10.Parent = u1025
    v8.track = v10
    v11 = {
        BackgroundTransparency = 0.5,
        ZIndex = 0,
        Visible = false,
        Position = UDim2.fromOffset(0, 220),
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = u52.reverse,
    }
    v12 = Instance.new("Frame")
    v12.Name = "revzone"
    v12.BorderSizePixel = 0

    for k13, i11 in pairs(v11) do
        v12[k13] = i11
    end

    v12.Parent = v10
    v8.revzone = v12
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 90
    UIGradient.Transparency = NumberSequence.new(0.55, 0.1)
    UIGradient.Parent = v8.revzone
    local revzone = v8.revzone
    v7 = {Text = "REV", TextSize = 11, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
    v11 = Instance.new("TextLabel")
    v11.Name = "label"
    v11.BackgroundTransparency = 1
    v11.BorderSizePixel = 0
    v11.FontFace = u108
    v11.TextSize = 13
    v11.TextColor3 = u21
    v11.TextStrokeTransparency = 1

    for k14, i12 in pairs(v7) do
        v11[k14] = i12
    end

    v11.Parent = revzone
    v8.revlabel = v11
    local bands = v8.bands
    v7 = {Size = UDim2.fromOffset(2, 0), BackgroundColor3 = u6}
    local v13 = Instance.new("Frame")
    v13.Name = "rev"
    v13.BorderSizePixel = 0

    for k15, i13 in pairs(v7) do
        v13[k15] = i13
    end

    v13.Parent = v9
    bands.rev = v13
    v8.bars = {}

    for i14 = 1, 8 do
        v1 = "bar" .. i14
        v2 = {
            ZIndex = 1,
            ClipsDescendants = true,
            Size = UDim2.fromOffset(50, 250),
            BackgroundColor3 = u52.cont,
            Visible = i14 == 1,
        }
        v12 = Instance.new("Frame")
        v12.Name = v1
        v12.BorderSizePixel = 0

        for k16, i15 in pairs(v2) do
            v12[k16] = i15
        end

        v12.Parent = v10
        stripes(v12)

        v1 = {ZIndex = 2, Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = u51}
        v9 = Instance.new("Frame")
        v9.Name = "cover"
        v9.BorderSizePixel = 0

        for k17, i16 in pairs(v1) do
            v9[k17] = i16
        end

        v9.Parent = v12
        v2 = {
            BackgroundTransparency = 0.8,
            ZIndex = 3,
            Visible = false,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundColor3 = Color3.fromRGB(255, 110, 60),
        }
        v1 = Instance.new("Frame")
        v1.Name = "ab"
        v1.BorderSizePixel = 0

        for k18, i17 in pairs(v2) do
            v1[k18] = i17
        end

        v1.Parent = v12
        v2 = {
            ZIndex = 3,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = Color3.fromRGB(255, 110, 60),
        }
        Frame = Instance.new("Frame")
        Frame.Name = "gate"
        Frame.BorderSizePixel = 0

        for k19, i18 in pairs(v2) do
            Frame[k19] = i18
        end

        Frame.Parent = v1
        v2 = {
            Text = "AB",
            TextSize = 11,
            ZIndex = 3,
            Position = UDim2.fromOffset(0, 1),
            Size = UDim2.new(1, 0, 0, 12),
            TextColor3 = Color3.fromRGB(255, 110, 60),
        }
        TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "label"
        TextLabel.BackgroundTransparency = 1
        TextLabel.BorderSizePixel = 0
        TextLabel.FontFace = u108
        TextLabel.TextSize = 13
        TextLabel.TextColor3 = u21
        TextLabel.TextStrokeTransparency = 1

        for k20, i19 in pairs(v2) do
            TextLabel[k20] = i19
        end

        TextLabel.Parent = v1
        ImageLabel = Instance.new("ImageLabel")
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.BorderSizePixel = 0
        ImageLabel.Image = "rbxasset://textures/triangle.png"
        ImageLabel.ImageColor3 = u16
        ImageLabel.Size = UDim2.fromOffset(6, 7)
        ImageLabel.ZIndex = 6
        ImageLabel.Parent = u1025
        ImageLabel.Visible = false
        bars = v8.bars
        v3 = {
            frame = v12,
            cover = v9,
            ab = v1,
            chev = ImageLabel,
            fill = u52.cont,
        }
        bars[i14] = v3
    end

    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.BorderSizePixel = 0
    ImageLabel_2.Image = "rbxasset://textures/triangle.png"
    ImageLabel_2.ImageColor3 = u16
    ImageLabel_2.Size = UDim2.fromOffset(6, 7)
    ImageLabel_2.ZIndex = 3
    ImageLabel_2.Parent = u1025
    v8.output = ImageLabel_2
    v8.output.Rotation = -90
    v8.output.AnchorPoint = Vector2.new(0, 0.5)
    v13 = {
        Visible = false,
        Position = UDim2.fromOffset(0, -76),
        Size = UDim2.fromOffset(70, 46),
        BackgroundColor3 = u46,
    }
    v11 = Instance.new("Frame")
    v11.Name = "turbo"
    v11.BorderSizePixel = 0

    for k21, i20 in pairs(v13) do
        v11[k21] = i20
    end

    v11.Parent = u1025
    v8.turbo = v11
    v8.turboRows = {}

    for i2, i21 in ipairs({"TQ", "ITT", "NG"}) do
        v10 = 2 + (i2 - 1) * 14
        turbo = v8.turbo
        v3 = "k" .. i21
        v4 = {
            TextSize = 11,
            Position = UDim2.fromOffset(4, v10),
            Size = UDim2.fromOffset(28, 14),
            Text = i21,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = v3
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.BorderSizePixel = 0
        TextLabel_2.FontFace = u108
        TextLabel_2.TextSize = 13
        TextLabel_2.TextColor3 = u21
        TextLabel_2.TextStrokeTransparency = 1

        for k22, i22 in pairs(v4) do
            TextLabel_2[k22] = i22
        end

        TextLabel_2.Parent = turbo
        turboRows = v8.turboRows
        turbo_2 = v8.turbo
        v5 = "v" .. i21
        v6 = {
            Text = "",
            TextSize = 12,
            Position = UDim2.fromOffset(30, v10),
            Size = UDim2.fromOffset(36, 14),
            TextColor3 = u16,
            TextXAlignment = Enum.TextXAlignment.Right,
        }
        v3 = Instance.new("TextLabel")
        v3.Name = v5
        v3.BackgroundTransparency = 1
        v3.BorderSizePixel = 0
        v3.FontFace = u108
        v3.TextSize = 13
        v3.TextColor3 = u21
        v3.TextStrokeTransparency = 1

        for k23, i23 in pairs(v6) do
            v3[k23] = i23
        end

        v3.Parent = turbo_2
        turboRows[i21] = v3
    end

    v13 = {
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(54, 16),
        BackgroundColor3 = u16,
    }
    v11 = Instance.new("Frame")
    v11.Name = "handle"
    v11.BorderSizePixel = 0

    for k24, i24 in pairs(v13) do
        v11[k24] = i24
    end

    v11.Parent = u1025
    v8.handle = v11
    local handle = v8.handle
    v7 = {
        ZIndex = 5,
        Text = "0",
        Size = UDim2.fromScale(1, 1),
        TextColor3 = Color3.new(0, 0, 0),
    }
    v11 = Instance.new("TextLabel")
    v11.Name = "value"
    v11.BackgroundTransparency = 1
    v11.BorderSizePixel = 0
    v11.FontFace = u108
    v11.TextSize = 13
    v11.TextColor3 = u21
    v11.TextStrokeTransparency = 1

    for k25, i25 in pairs(v7) do
        v11[k25] = i25
    end

    v11.Parent = handle
    v8.value = v11

    return v8
end

function u0.SetVisible(a1, a2) -- Line: 229
    local v1 = not not a2
    a1.root.Visible = v1
end

local function chevronSlot(a1, a2) -- Line: 233
    local v1 = math.floor(a2 / 2)

    if a1 <= v1 then
        return 8 - (v1 - a1) * 6, 90, Vector2.new(1, 0.5)
    end

    return 62 + (a1 - v1 - 1) * 6, -90, Vector2.new(0, 0.5)
end

function u0.Update(a1, a2, a3)
    -- Line: 243
    -- upvalues: u52 (val), u11 (val), u78 (val), u21 (val), u6 (val), u26 (val), u31 (val), u16 (val), u104 (val)
    -- upvalues: u36 (val), u41 (val)
    local fail, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local v12 = math.clamp(a3.throttle or 0, 0, 1)
    local detent = a3.detent
    local v13 = detent or 1
    local v14 = v13 * 0.85
    local v15 = a3.hasreverse == true

    local function at(a1) -- Line: 253
        return (math.floor(8 + (1 - a1) * 204 + 0.5))
    end

    a1.revzone.Visible = true
    local reverse = v15 and u52.reverse or u11

    if a1.revzone.BackgroundColor3 ~= reverse then
        a1.revzone.BackgroundColor3 = reverse
    end

    local revlabel = a1.revlabel
    local v16 = if not v15 then "NO REV" else "REV"
    local reverse_2 = v15 and u78.reverse or u21

    if revlabel.Text ~= v16 then
        revlabel.Text = v16
    end

    if reverse_2 and revlabel.TextColor3 ~= reverse_2 then
        revlabel.TextColor3 = reverse_2
    end

    local v17 = v15 and u6 or u21

    if a1.bands.rev.BackgroundColor3 ~= v17 then
        a1.bands.rev.BackgroundColor3 = v17
    end

    if not a3.autothrottle then
        local caption_2 = a1.caption
        v16 = u21

        if caption_2.Text ~= "THR" then
            caption_2.Text = "THR"
        end

        if v16 and caption_2.TextColor3 ~= v16 then
            caption_2.TextColor3 = v16
        end
    else
        local caption = a1.caption
        v16 = u26

        if caption.Text ~= "A/THR" then
            caption.Text = "A/THR"
        end

        if v16 and caption.TextColor3 ~= v16 then
            caption.TextColor3 = v16
        end
    end

    local autothrottle = a3.autothrottle and a3.speedset
    local setspeed = a1.setspeed
    v16 = false

    if autothrottle ~= nil then
        v16 = autothrottle ~= false
    end

    setspeed.Visible = v16

    if autothrottle then
        local setspeed_2 = a1.setspeed
        v16 = tostring((math.floor(autothrottle + 0.5)))
        v1 = u26

        if setspeed_2.Text ~= v16 then
            setspeed_2.Text = v16
        end

        if v1 and setspeed_2.TextColor3 ~= v1 then
            setspeed_2.TextColor3 = v1
        end
    end

    v17 = math.clamp(a3.reverse or 0, 0, 1)
    a1.handle.Position = UDim2.fromOffset(35, 25 + math.floor(8 + (1 - v12) * 204 + 0.5) + math.floor(v17 * 30 + 0.5))
    local value = a1.value
    v16 = tostring((math.floor(v12 * 100 + 0.5)))

    if value.Text ~= v16 then
        value.Text = v16
    end

    local v18 = a3.autothrottle and u31 or u16

    if a1.handle.BackgroundColor3 ~= v18 then
        a1.handle.BackgroundColor3 = v18
    end

    local v19 = nil

    if u104[a3.engine or ""] then
        v16 = "fail"
        v1 = "FAIL"
        v19 = u36
    elseif v17 > 0.01 then
        v16 = "reverse"
        v1 = "REV"
    elseif a3.reheat then
        v16 = "reheat"
        v1 = "TOGA"
    elseif not detent then
        if v14 <= v12 then
            v16 = "takeoff"
            v1 = "TOGA"
        elseif not (v12 >= 0.005) then
            v16 = "cont"
            v1 = "IDLE"
        else
            v16 = "cont"
            v1 = "CLB"
        end
    elseif detent + 0.001 < v12 then
        v16 = "reheat"
        v1 = "TOGA"
    elseif v14 <= v12 then
        v16 = "takeoff"
        v1 = "TOGA"
    elseif not (v12 >= 0.005) then
        v16 = "cont"
        v1 = "IDLE"
    else
        v16 = "cont"
        v1 = "CLB"
    end

    if not a3.autothrottle or v19 then
        local regime_2 = a1.regime
        v3 = v19 or not (v1 ~= "IDLE") and u21 or u78[v16]

        if regime_2.Text ~= v1 then
            regime_2.Text = v1
        end

        if v3 and regime_2.TextColor3 ~= v3 then
            regime_2.TextColor3 = v3
        end
    else
        local regime = a1.regime
        v2 = u26

        if regime.Text ~= "SPD" then
            regime.Text = "SPD"
        end

        if v2 and regime.TextColor3 ~= v2 then
            regime.TextColor3 = v2
        end
    end

    local engines = a3.engines
    v1 = engines and #engines or 0
    v18 = math.clamp(v1 > 0 and v1 or 1, 1, 8)
    local v20 = math.max(2, (math.floor((50 - (v18 - 1) * 2) / v18)))
    v2 = 1 - math.exp(-a2 / 0.12)
    v3 = u52[v16]
    local v21 = a1

    for i, v in ipairs(a1.bars) do
        v16 = i <= v18
        v.frame.Visible = v16

        if v16 then
            v6 = engines and engines[i]
            v7 = v6 and math.clamp(v6.output or 0, 0, 1) or v12
            v.frame.Position = UDim2.fromOffset((i - 1) * (v20 + 2), 0)
            v.frame.Size = UDim2.fromOffset(v20, 220)
            v.cover.Size = UDim2.new(1, 0, 0, (math.floor(8 + (1 - v7) * 204 + 0.5)))
            v8 = v17 > 0.01 and 212 + math.floor(v7 * 30 + 0.5)
                or math.floor(8 + (1 - v7) * 204 + 0.5)
            v7 = math.floor(v18 / 2)

            if not (i <= v7) then
                v9 = 62 + (i - v7 - 1) * 6
                v10 = -90
                v11 = Vector2.new(0, 0.5)
            else
                v9 = 8 - (v7 - i) * 6
                v10 = 90
                v11 = Vector2.new(1, 0.5)
            end

            v.chev.Visible = v1 > 0
            v.chev.Rotation = v10
            v.chev.AnchorPoint = v11
            v.chev.Position = UDim2.fromOffset(v9, 25 + v8)
            v11 = v6 and v6.failed and u36 or u16

            if v.chev.ImageColor3 ~= v11 then
                v.chev.ImageColor3 = v11
            end

            fail = v6 and v6.failed and u52.fail or v3
            v10 = v.fill:Lerp(fail, v2)

            if (math.abs(v10.R - fail.R)) + math.abs(v10.G - fail.G)
                + math.abs(v10.B - fail.B)
                < 0.004 then
                v10 = fail
            end

            if v10 ~= v.fill then
                v.fill = v10
                v.frame.BackgroundColor3 = v10
            end

            v.ab.Visible = detent ~= nil

            if detent then
                v.ab.Size = UDim2.new(1, 0, 0, (math.floor(8 + (1 - detent) * 204 + 0.5)))
            end
        else
            v.chev.Visible = false
        end
    end

    v21.output.Visible = v1 == 0

    if v1 == 0 then
        v21.output.Position = UDim2.fromOffset(62, 25 + math.floor(8 + (1 - (math.clamp(v4.output or 0, 0, 1))) * 204 + 0.5))
    end

    local tq = v4.tq
    local itt = v4.itt
    local ng = v4.ng
    v21.turbo.Visible = tq ~= nil

    if tq then
        v3 = v4.ittmax or 805
        local TQ = v21.turboRows.TQ
        v5 = ("%d%%"):format((math.floor(tq + 0.5)))
        v6 = tq > 105 and u36 or tq > 100.5 and u41 or u16

        if TQ.Text ~= v5 then
            TQ.Text = v5
        end

        if v6 and TQ.TextColor3 ~= v6 then
            TQ.TextColor3 = v6
        end

        local ITT = v21.turboRows.ITT
        v5 = ("%d"):format((math.floor((itt or 0) + 0.5)))
        v6 = v3 < (itt or 0) and u36 or v3 - 40 < (itt or 0) and u41 or u16

        if ITT.Text ~= v5 then
            ITT.Text = v5
        end

        if v6 and ITT.TextColor3 ~= v6 then
            ITT.TextColor3 = v6
        end

        local NG = v21.turboRows.NG
        v5 = ("%d%%"):format((math.floor((ng or 0) + 0.5)))
        v6 = 104 < (ng or 0) and u36 or u16

        if NG.Text ~= v5 then
            NG.Text = v5
        end

        if v6 and NG.TextColor3 ~= v6 then
            NG.TextColor3 = v6
        end
    end

    v5 = if not v15 then "" else "r"
    local v22 = (tostring(detent)) .. v5

    if v21._laid ~= v22 then
        local fromOffset_6, v23
        v21._laid = v22

        local function span(a1, a2, a3) -- Line: 365
            a1.Position = UDim2.fromOffset(6, a2)
            a1.Size = UDim2.fromOffset(2, (math.max(0, a3 - a2)))
        end

        local cont = v21.bands.cont
        v5 = math.floor(8 + (1 - v14) * 204 + 0.5)
        cont.Position = UDim2.fromOffset(6, v5)
        cont.Size = UDim2.fromOffset(2, (math.max(0, 212 - v5)))
        local takeoff = v21.bands.takeoff
        v5 = math.floor(8 + (1 - v13) * 204 + 0.5)
        v6 = math.floor(8 + (1 - v14) * 204 + 0.5)
        takeoff.Position = UDim2.fromOffset(6, v5)
        takeoff.Size = UDim2.fromOffset(2, (math.max(0, v6 - v5)))
        local rev = v21.bands.rev
        rev.Position = UDim2.fromOffset(6, 220)
        rev.Size = UDim2.fromOffset(2, 30)
        v21.bands.reheat.Visible = detent ~= nil

        if detent then
            local reheat_2 = v21.bands.reheat
            v5 = 8
            v6 = math.floor(8 + (1 - detent) * 204 + 0.5)
            reheat_2.Position = UDim2.fromOffset(6, v5)
            reheat_2.Size = UDim2.fromOffset(2, (math.max(0, v6 - v5)))
        end

        for i2, i3 in ipairs(v21.ticks) do
            fromOffset_6 = UDim2.fromOffset
            v23 = 8 + (1 - (i2 - 1) / 4) * 204 + 0.5
            i3.Position = fromOffset_6(6, (math.floor(v23)))
        end

        v21.limit.Position = UDim2.fromOffset(1, 8)
    end
end

function u0:Destroy() -- Line: 381
    if self.root then
        self.root:Destroy()
    end

    self.root = nil
end

return u0