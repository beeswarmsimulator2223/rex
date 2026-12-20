-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.Debug
-- Decompile time: 63.31 ms

local Players = game:GetService("Players")
local u5 = {}
u5.__index = u5
local u10 = Color3.fromRGB(255, 180, 50)
local u15 = Color3.fromRGB(80, 180, 255)
local u20 = Color3.fromRGB(200, 130, 255)
local u25 = Color3.fromRGB(255, 80, 80)
local u30 = Color3.fromRGB(210, 210, 210)
local u35 = Color3.fromRGB(255, 120, 120)
local u40 = Color3.fromRGB(120, 255, 180)
local u45 = Color3.fromRGB(255, 200, 80)
local u50 = Color3.fromRGB(160, 160, 160)
local u55 = Color3.fromRGB(255, 160, 60)
local u60 = Color3.fromRGB(255, 100, 50)

local function lerpColor(a1, a2, a3) -- Line: 23; types: a1: userdata, a2: userdata, a3: number
    local v1 = math.clamp(a3, 0, 1)
    return Color3.new(a1.R + (a2.R - a1.R) * v1, a1.G + (a2.G - a1.G) * v1, a1.B + (a2.B - a1.B) * v1)
end

local u66 = Color3.fromRGB(80, 220, 80)
local u71 = Color3.fromRGB(255, 220, 50)
local u76 = Color3.fromRGB(255, 60, 60)

local function slipColor(a1)
    -- Line: 32
    -- upvalues: lerpColor (val), u66 (val), u71 (val), u76 (val)
    -- types: a1: number
    if a1 < 3 then
        return lerpColor(u66, u71, a1 / 3)
    end

    return lerpColor(u71, u76, (math.clamp((a1 - 3) / 4, 0, 1)))
end

local function gripColor(a1)
    -- Line: 37
    -- upvalues: lerpColor (val), u71 (val), u66 (val), u76 (val)
    -- types: a1: number
    if a1 > 0.5 then
        return lerpColor(u71, u66, (a1 - 0.5) * 2)
    end

    return lerpColor(u76, u71, a1 * 2)
end

local function fmt(a1) -- Line: 42; types: a1: number
    return string.format("%.1f", a1)
end

local u80 = {"Drive", "Grip", "Lateral", "Slip", "Torque", "TCS", "Speed"}

local function makeBar(a1, a2, a3, a4) -- Line: 46; types: a1: userdata, a2: string, a3: userdata, a4: number
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.Size = UDim2.new(1, -8, 0, 14)
    Frame.BackgroundTransparency = 1
    Frame.LayoutOrder = a4
    Frame.Parent = a1
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Label"
    TextLabel.Size = UDim2.new(0, 52, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
    TextLabel.TextSize = 10
    TextLabel.Font = Enum.Font.RobotoMono
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = a2
    TextLabel.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Track"
    Frame_2.Size = UDim2.new(1, -56, 0, 12)
    Frame_2.Position = UDim2.new(0, 54, 0, 1)
    Frame_2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Frame_2.BorderSizePixel = 0
    Frame_2.ClipsDescendants = true
    Frame_2.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 3)
    UICorner.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Fill"
    Frame_3.Size = UDim2.new(0, 0, 1, 0)
    Frame_3.BackgroundColor3 = a3
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = Frame_2
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0, 3)
    UICorner_2.Parent = Frame_3
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Value"
    TextLabel_2.Size = UDim2.new(1, -4, 1, 0)
    TextLabel_2.Position = UDim2.new(0, 2, 0, 0)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextSize = 9
    TextLabel_2.Font = Enum.Font.RobotoMono
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Right
    TextLabel_2.TextStrokeTransparency = 0.5
    TextLabel_2.ZIndex = 2
    TextLabel_2.Text = ""
    TextLabel_2.Parent = Frame_2

    return Frame
end

local function setBar(a1, a2, a3, a4) -- Line: 86; types: a1: userdata, a2: number, a3: string, a4: userdata?
    local Fill = a1.Track.Fill
    Fill.Size = UDim2.new(math.clamp(math.abs(a2), 0, 1), 0, 1, 0)

    if a4 then
        Fill.BackgroundColor3 = a4
    end

    a1.Track.Value.Text = a3
end

function u5.new() -- Line: 93; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.physics = nil
    v1.enabled = false
    v1.guis = {}
    v1.arrows = {}
    v1.engineGui = nil
    v1.engineBars = {}
    v1.networkGui = nil
    v1.netLabels = nil
    v1._netToken = 0

    return v1
end

function u5:_createGui(a2)
    -- Line: 107
    -- upvalues: u80 (val), u76 (val), u10 (val), u66 (val), u15 (val), u20 (val), u25 (val), u30 (val), makeBar (val)
    -- types: self: table, a2: userdata
    local v1 = (#u80 + 1) * 16 + 10
    local v2 = Instance.new("BillboardGui")
    v2.Name = "DebugOverlay"
    v2.Adornee = a2
    v2.Size = UDim2.new(0, 240, 0, v1)
    v2.StudsOffset = Vector3.new(0, 3, 0)
    v2.AlwaysOnTop = true
    v2.Parent = a2
    local Frame = Instance.new("Frame")
    Frame.Name = "BG"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.Parent = v2
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 6)
    UICorner.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 2)
    UIListLayout.Parent = Frame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 4)
    UIPadding.PaddingTop = UDim.new(0, 4)
    UIPadding.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Header"
    Frame_2.Size = UDim2.new(1, -8, 0, 14)
    Frame_2.BackgroundTransparency = 1
    Frame_2.LayoutOrder = 0
    Frame_2.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Dot"
    Frame_3.Size = UDim2.new(0, 8, 0, 8)
    Frame_3.Position = UDim2.new(0, 0, 0.5, -4)
    Frame_3.BackgroundColor3 = u76
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = Frame_2
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(1, 0)
    UICorner_2.Parent = Frame_3
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Title"
    TextLabel.Size = UDim2.new(1, -12, 1, 0)
    TextLabel.Position = UDim2.new(0, 12, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextSize = 11
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = ""
    TextLabel.Parent = Frame_2
    local v3 = {
        Drive = u10,
        Grip = u66,
        Lateral = u15,
        Slip = u66,
        Torque = u20,
        TCS = u25,
        Speed = u30,
    }
    local v4 = {}

    for i, v in ipairs(u80) do
        v4[v] = (makeBar(Frame, v, v3[v], i))
    end

    v3 = {billboard = v2, bars = v4, dot = Frame_3, title = TextLabel}
    self.guis[a2] = v3

    return v3
end

function u5:_createArrow(a2) -- Line: 164; upvalues: u60 (val); types: self: table, a2: userdata
    local Terrain = workspace.Terrain
    local BoxHandleAdornment = Instance.new("BoxHandleAdornment")
    BoxHandleAdornment.Name = "ForceShaft"
    BoxHandleAdornment.Adornee = Terrain
    BoxHandleAdornment.Color3 = u60
    BoxHandleAdornment.Transparency = 0.3
    BoxHandleAdornment.AlwaysOnTop = true
    BoxHandleAdornment.ZIndex = 5
    BoxHandleAdornment.Size = Vector3.new(0.15000000596046448, 0.15000000596046448, 1)
    BoxHandleAdornment.Parent = Terrain
    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Name = "ForceHead"
    ConeHandleAdornment.Adornee = Terrain
    ConeHandleAdornment.Color3 = u60
    ConeHandleAdornment.Transparency = 0.3
    ConeHandleAdornment.AlwaysOnTop = true
    ConeHandleAdornment.ZIndex = 5
    ConeHandleAdornment.Radius = 0.25
    ConeHandleAdornment.Height = 0.5
    ConeHandleAdornment.Parent = Terrain
    local v1 = {shaft = BoxHandleAdornment, head = ConeHandleAdornment}
    self.arrows[a2] = v1

    return v1
end

function u5:_createEngineGui()
    -- Line: 198
    -- upvalues: Players (val), u35 (val), u20 (val), u30 (val), u40 (val), u55 (val), u50 (val), u45 (val), u25 (val)
    local Frame_2, Frame_3, Frame_4, TextLabel, TextLabel_2, UICorner, UICorner_2
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    local v1 = Instance.new("ScreenGui")
    v1.Name = "EngineDebug"
    v1.ResetOnSpawn = false
    v1.DisplayOrder = 10
    v1.Parent = PlayerGui
    self.engineGui = v1
    local Frame = Instance.new("Frame")
    Frame.Name = "Panel"
    Frame.Size = UDim2.new(0, 260, 0, 205)
    Frame.Position = UDim2.new(1, -272, 1, -217)
    Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.Parent = v1
    v1 = Instance.new("UICorner")
    v1.CornerRadius = UDim.new(0, 6)
    v1.Parent = Frame
    v1 = Instance.new("UIListLayout")
    v1.SortOrder = Enum.SortOrder.LayoutOrder
    v1.Padding = UDim.new(0, 3)
    v1.Parent = Frame
    v1 = Instance.new("UIPadding")
    v1.PaddingLeft = UDim.new(0, 6)
    v1.PaddingTop = UDim.new(0, 6)
    v1.PaddingRight = UDim.new(0, 6)
    v1.Parent = Frame
    v1 = Instance.new("TextLabel")
    v1.Name = "Header"
    v1.Size = UDim2.new(1, 0, 0, 18)
    v1.BackgroundTransparency = 1
    v1.TextColor3 = Color3.new(1, 1, 1)
    v1.TextSize = 12
    v1.Font = Enum.Font.GothamBold
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.Text = "ENGINE"
    v1.LayoutOrder = 0
    v1.Parent = Frame

    for i, v in ipairs({
        {name = "RPM", order = 1, color = u35},
        {name = "Torque", order = 2, color = u20},
        {name = "Speed", order = 3, color = u30},
        {name = "Gear", order = 4, color = u40},
        {name = "HP", order = 5, color = u55},
        {name = "Weight", order = 6, color = u50},
        {name = "HP/T", order = 7, color = u45},
        {name = "ESC", order = 8, color = u25},
    }) do
        Frame_2 = Instance.new("Frame")
        Frame_2.Name = v.name
        Frame_2.Size = UDim2.new(1, 0, 0, 18)
        Frame_2.BackgroundTransparency = 1
        Frame_2.LayoutOrder = v.order
        Frame_2.Parent = Frame
        TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Label"
        TextLabel.Size = UDim2.new(0, 52, 1, 0)
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
        TextLabel.TextSize = 11
        TextLabel.Font = Enum.Font.RobotoMono
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.Text = v.name
        TextLabel.Parent = Frame_2
        Frame_3 = Instance.new("Frame")
        Frame_3.Name = "Track"
        Frame_3.Size = UDim2.new(1, -56, 0, 16)
        Frame_3.Position = UDim2.new(0, 54, 0, 1)
        Frame_3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        Frame_3.BorderSizePixel = 0
        Frame_3.ClipsDescendants = true
        Frame_3.Parent = Frame_2
        UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 3)
        UICorner.Parent = Frame_3
        Frame_4 = Instance.new("Frame")
        Frame_4.Name = "Fill"
        Frame_4.Size = UDim2.new(0, 0, 1, 0)
        Frame_4.BackgroundColor3 = v.color
        Frame_4.BorderSizePixel = 0
        Frame_4.Parent = Frame_3
        UICorner_2 = Instance.new("UICorner")
        UICorner_2.CornerRadius = UDim.new(0, 3)
        UICorner_2.Parent = Frame_4
        TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "Value"
        TextLabel_2.Size = UDim2.new(1, -4, 1, 0)
        TextLabel_2.Position = UDim2.new(0, 2, 0, 0)
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel_2.TextSize = 10
        TextLabel_2.Font = Enum.Font.RobotoMono
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Right
        TextLabel_2.TextStrokeTransparency = 0.5
        TextLabel_2.ZIndex = 2
        TextLabel_2.Text = ""
        TextLabel_2.Parent = Frame_3
        self.engineBars[v.name] = Frame_2
    end
end

function u5:_createNetworkGui() -- Line: 291; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return
    end

    local v1 = Instance.new("ScreenGui")
    v1.Name = "NetworkDebug"
    v1.ResetOnSpawn = false
    v1.DisplayOrder = 10
    v1.Parent = PlayerGui
    self.networkGui = v1
    local Frame = Instance.new("Frame")
    Frame.Name = "Panel"
    Frame.Size = UDim2.new(0, 280, 0, 156)
    Frame.Position = UDim2.new(1, -292, 0, 12)
    Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.Parent = v1
    v1 = Instance.new("UICorner")
    v1.CornerRadius = UDim.new(0, 6)
    v1.Parent = Frame
    v1 = Instance.new("UIPadding")
    v1.PaddingLeft = UDim.new(0, 8)
    v1.PaddingRight = UDim.new(0, 8)
    v1.PaddingTop = UDim.new(0, 4)
    v1.PaddingBottom = UDim.new(0, 4)
    v1.Parent = Frame
    v1 = Instance.new("UIListLayout")
    v1.SortOrder = Enum.SortOrder.LayoutOrder
    v1.Padding = UDim.new(0, 2)
    v1.Parent = Frame
    v1 = Instance.new("TextLabel")
    v1.Name = "Header"
    v1.Size = UDim2.new(1, 0, 0, 16)
    v1.BackgroundTransparency = 1
    v1.TextColor3 = Color3.fromRGB(255, 180, 50)
    v1.TextSize = 12
    v1.Font = Enum.Font.GothamBold
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.LayoutOrder = 0
    v1.Text = "NETWORK  (avg 10s)"
    v1.Parent = Frame

    local function makeRow(a1, a2, a3)
        -- Line: 331
        -- upvalues: Frame (val)
        -- types: a1: string, a2: number, a3: userdata
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = a1
        Frame_2.Size = UDim2.new(1, 0, 0, 32)
        Frame_2.BackgroundTransparency = 1
        Frame_2.LayoutOrder = a2
        Frame_2.Parent = Frame
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Label"
        TextLabel.Size = UDim2.new(0, 130, 1, 0)
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextSize = 11
        TextLabel.Font = Enum.Font.RobotoMono
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel.Text = ""
        TextLabel.Parent = Frame_2
        local Frame_3 = Instance.new("Frame")
        Frame_3.Name = "Graph"
        Frame_3.Size = UDim2.new(1, -132, 1, -4)
        Frame_3.Position = UDim2.new(0, 132, 0, 2)
        Frame_3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        Frame_3.BackgroundTransparency = 0.3
        Frame_3.BorderSizePixel = 0
        Frame_3.ClipsDescendants = true
        Frame_3.Parent = Frame_2
        local v1 = Instance.new("UICorner")
        v1.CornerRadius = UDim.new(0, 3)
        v1.Parent = Frame_3
        v1 = Instance.new("Path2D")
        v1.Name = "Line"
        v1.Color3 = a3
        v1.Thickness = 1.5
        v1.Visible = true
        v1.Parent = Frame_3
        local TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "Max"
        TextLabel_2.Size = UDim2.new(0, 36, 0, 10)
        TextLabel_2.Position = UDim2.new(1, -38, 0, 1)
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.TextColor3 = Color3.fromRGB(150, 150, 150)
        TextLabel_2.TextSize = 9
        TextLabel_2.Font = Enum.Font.RobotoMono
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Right
        TextLabel_2.Text = ""
        TextLabel_2.Parent = Frame_3

        return {label = TextLabel, path = v1, maxLbl = TextLabel_2, samples = {}}
    end

    self.netLabels = {
        send = makeRow("Send", 1, Color3.fromRGB(120, 200, 255)),
        phys = makeRow("Phys", 2, Color3.fromRGB(255, 180, 80)),
        recv = makeRow("Recv", 3, Color3.fromRGB(180, 255, 130)),
        ping = makeRow("Ping", 4, Color3.fromRGB(255, 120, 120)),
    }
end

local function _pushSample(a1, a2, a3, a4) -- Line: 379; types: a2: number, a3: string, a4: string
    local samples = a1.samples
    table.insert(samples, a2)

    while #samples > 60 do
        table.remove(samples, 1)
    end

    local v1 = math.min(#samples, 10)
    local v2 = 0
    local v3 = #samples - v1 + 1
    local v4 = #samples

    for i = v3, v4 do
        v2 = v2 + samples[i]
    end

    a1.label.Text = string.format("%s " .. a4, a3, v1 > 0 and v2 / v1 or 0)
    v4 = 1

    for i2, v in ipairs(samples) do
        if v4 < v then
            v4 = v
        end
    end

    a1.maxLbl.Text = string.format("%.0f", v4)
    v2 = {}

    if not (#samples >= 2) then
        table.insert(v2, (Path2DControlPoint.new((UDim2.fromScale(0, 0.5)))))
        table.insert(v2, (Path2DControlPoint.new((UDim2.fromScale(0, 0.5)))))
    else
        local v5, v6

        for i3, j in ipairs(samples) do
            v5 = (i3 - 1) / 59
            v6 = (1 - (math.clamp(j / v4, 0, 1))) * 0.9 + 0.05

            table.insert(v2, (Path2DControlPoint.new((UDim2.fromScale(v5, v6)))))
        end
    end

    a1.path:SetControlPoints(v2)
end

function u5:_updateNetworkOnce() -- Line: 418; upvalues: _pushSample (val)
    local netLabels = self.netLabels

    if not netLabels then
        return
    end

    local Stats = game:GetService("Stats")
    _pushSample(netLabels.send, Stats.DataSendKbps, "Send", "%6.1f kbps")
    _pushSample(netLabels.phys, Stats.PhysicsSendKbps, "Phys", "%6.1f kbps")
    _pushSample(netLabels.recv, Stats.DataReceiveKbps, "Recv", "%6.1f kbps")

    local success, err = pcall(function() -- Line: 425; upvalues: Stats (val)
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    _pushSample(netLabels.ping, success and err or 0, "Ping", "%6.0f ms ")
end

function u5.setPhysics(a1, a2) -- Line: 431
    a1.physics = a2
end

function u5.setEnabled(a1, a2) -- Line: 435; types: a1: table, a2: boolean
    a1.enabled = a2

    if a2 then
        if not a1.networkGui then
            a1:_createNetworkGui()
        end

        a1:_updateNetworkOnce()

        a1._netToken = a1._netToken + 1
        local _netToken = a1._netToken

        task.spawn(function() -- Line: 442; upvalues: a1 (val), _netToken (val)
            while a1.enabled do
                if a1._netToken ~= _netToken then
                    break
                end

                task.wait(1)

                if a1.enabled and a1._netToken == _netToken then
                    a1:_updateNetworkOnce()
                end
            end
        end)

        return
    end

    a1._netToken = a1._netToken + 1

    for k, v in pairs(a1.guis) do
        v.billboard:Destroy()
    end

    table.clear(a1.guis)

    for k2, i in pairs(a1.arrows) do
        i.shaft:Destroy()
        i.head:Destroy()
    end

    table.clear(a1.arrows)

    if a1.engineGui then
        a1.engineGui:Destroy()

        a1.engineGui = nil
    end

    table.clear(a1.engineBars)

    if a1.networkGui then
        a1.networkGui:Destroy()

        a1.networkGui = nil
    end

    a1.netLabels = nil
end

function u5.isEnabled(a1) -- Line: 463
    return a1.enabled
end

function u5.step(a1)
    -- Line: 467
    -- upvalues: u66 (val), u76 (val), u10 (val), u71 (val), u15 (val), u20 (val), u25 (val), u30 (val), u80 (val)
    -- upvalues: u35 (val), u40 (val), u55 (val), u50 (val), u45 (val)
    if a1.enabled and a1.physics then
        local Drive, Fill_10, Fill_11, Fill_12, Fill_13, Fill_14, Fill_15, Fill_9, Force, Grip, Lateral, Magnitude,
            Slip, Speed_2, TCS, Torque_2, contactPos, debug_4, name, slipAmount_2, v1, v2, v3, v4, v5, v6, v7, v8, v9,
            v10, v11
        local v12, v13, v14, v15 = a1.physics:getDebugData()
        local physics = a1.physics and a1.physics.body
        local v16 = #v12
        v16 = 3
            / math.max(if not physics then 5000 else if not (v16 > 0) then 5000 else physics.AssemblyMass * workspace.Gravity / v16, 1)
        local v17 = a1

        for i, v in ipairs(v12) do
            if not v.part:GetAttribute("FixedWheel") then
                v11 = v17.guis[v.part] or v17:_createGui(v.part)
                debug_4 = v.debug
                name = v.name

                if v.powered then
                    name = name .. " [PWR]"
                end

                v1 = name .. " " .. v.steerMode
                v11.title.Text = v1
                v11.dot.BackgroundColor3 = if not v.grounded then u76 else u66

                if not debug_4 then
                    for i2, i3 in ipairs(u80) do
                        v7 = v11.bars[i3]
                        v7.Track.Fill.Size = UDim2.new(0, 0, 1, 0)
                        v7.Track.Value.Text = "-"
                    end
                else
                    v1 = math.max(debug_4.staticGrip, 1)
                    v2 = debug_4.effGrip / v1
                    Drive = v11.bars.Drive
                    v4 = debug_4.driveForce / v1
                    v5 = string.format("%.1f", debug_4.driveForce)
                    Fill_9 = Drive.Track.Fill
                    Fill_9.Size = UDim2.new(math.clamp(math.abs(v4), 0, 1), 0, 1, 0)

                    if u10 then
                        Fill_9.BackgroundColor3 = u10
                    end

                    Drive.Track.Value.Text = v5
                    Grip = v11.bars.Grip
                    v4 = (string.format("%.1f", debug_4.effGrip))
                        .. "/" .. string.format("%.1f", debug_4.staticGrip)

                    if not (v2 > 0.5) then
                        v8 = math.clamp(v2 * 2, 0, 1)
                        v5 = Color3.new(u76.R + (u71.R - u76.R) * v8, u76.G + (u71.G - u76.G) * v8, u76.B + (u71.B - u76.B) * v8)
                    else
                        v8 = math.clamp((v2 - 0.5) * 2, 0, 1)
                        v5 = Color3.new(u71.R + (u66.R - u71.R) * v8, u71.G + (u66.G - u71.G) * v8, u71.B + (u66.B - u71.B) * v8)
                    end

                    Fill_10 = Grip.Track.Fill
                    Fill_10.Size = UDim2.new(math.clamp(math.abs(v2), 0, 1), 0, 1, 0)

                    if v5 then
                        Fill_10.BackgroundColor3 = v5
                    end

                    Grip.Track.Value.Text = v4
                    Lateral = v11.bars.Lateral
                    v4 = (math.abs(debug_4.latForce)) / math.max(debug_4.effGrip, 1)
                    v5 = string.format("%.1f", debug_4.latForce)
                    Fill_11 = Lateral.Track.Fill
                    Fill_11.Size = UDim2.new(math.clamp(math.abs(v4), 0, 1), 0, 1, 0)

                    if u15 then
                        Fill_11.BackgroundColor3 = u15
                    end

                    Lateral.Track.Value.Text = v5
                    Slip = v11.bars.Slip
                    v4 = debug_4.slipAmount / 10
                    v5 = string.format("%.1f", debug_4.slipAmount)
                    slipAmount_2 = debug_4.slipAmount

                    if not (slipAmount_2 < 3) then
                        v9 = math.clamp(math.clamp((slipAmount_2 - 3) / 4, 0, 1), 0, 1)
                        v6 = Color3.new(u71.R + (u76.R - u71.R) * v9, u71.G + (u76.G - u71.G) * v9, u71.B + (u76.B - u71.B) * v9)
                    else
                        v9 = math.clamp(slipAmount_2 / 3, 0, 1)
                        v6 = Color3.new(u66.R + (u71.R - u66.R) * v9, u66.G + (u71.G - u66.G) * v9, u66.B + (u71.B - u66.B) * v9)
                    end

                    Fill_12 = Slip.Track.Fill
                    Fill_12.Size = UDim2.new(math.clamp(math.abs(v4), 0, 1), 0, 1, 0)

                    if v6 then
                        Fill_12.BackgroundColor3 = v6
                    end

                    Slip.Track.Value.Text = v5
                    v3 = math.abs(debug_4.baseDrive or 0) / v1
                    Torque_2 = v11.bars.Torque
                    v5 = string.format("%.1f", v3 * 100) .. "%"
                    Fill_13 = Torque_2.Track.Fill
                    Fill_13.Size = UDim2.new(math.clamp(math.abs(v3), 0, 1), 0, 1, 0)

                    if u20 then
                        Fill_13.BackgroundColor3 = u20
                    end

                    Torque_2.Track.Value.Text = v5
                    v3 = 1 - (1 - (debug_4.tcsCut or 0)) * (1 - (debug_4.reserveCut or 0))
                    TCS = v11.bars.TCS
                    v5 = (string.format("%.1f", v3 * 100))
                        .. "% rs" .. string.format("%.1f", (debug_4.reserveShare or 0) * 100)
                    v6 = if not (v3 > 0.01) then u66 else u25
                    Fill_14 = TCS.Track.Fill
                    Fill_14.Size = UDim2.new(math.clamp(math.abs(v3), 0, 1), 0, 1, 0)

                    if v6 then
                        Fill_14.BackgroundColor3 = v6
                    end

                    TCS.Track.Value.Text = v5
                    Speed_2 = v11.bars.Speed
                    v5 = math.abs(debug_4.vLong) / 100
                    v6 = string.format("%.1f", debug_4.vLong) .. " s/s"
                    Fill_15 = Speed_2.Track.Fill
                    Fill_15.Size = UDim2.new(math.clamp(math.abs(v5), 0, 1), 0, 1, 0)

                    if u30 then
                        Fill_15.BackgroundColor3 = u30
                    end

                    Speed_2.Track.Value.Text = v6
                end

                v11 = v17.arrows[v.part] or v17:_createArrow(v.part)

                if not v.vecForce or not v.grounded then
                    v11.shaft.Visible = false
                    v11.head.Visible = false
                else
                    Force = v.vecForce.Force
                    Magnitude = Force.Magnitude

                    if not (Magnitude > 1) then
                        v11.shaft.Visible = false
                        v11.head.Visible = false
                    else
                        v4 = Force / Magnitude
                        v6 = math.max(Magnitude * v16 - 0.5, 0.1)
                        contactPos = v.contactPos or v.part.Position
                        v7 = contactPos + v4 * (v6 * 0.5)
                        v8 = contactPos + v4 * v6
                        v11.shaft.Size = Vector3.new(0.15, 0.15, v6)
                        v11.shaft.CFrame = CFrame.lookAt(v7, v8)
                        v11.shaft.Visible = true
                        v11.head.CFrame = CFrame.lookAt(v8, v8 + v4)
                        v11.head.Visible = true
                        v8 = if not debug_4 then
                            0
                        else
                            if not (0 < debug_4.staticGrip) then
                                0
                            else
                                Magnitude / debug_4.staticGrip

                        if v8 < 0.7 then
                            v7 = u66
                        elseif not (v8 < 1) then
                            v10 = math.clamp(math.clamp(v8 - 1, 0, 1), 0, 1)
                            v7 = Color3.new(u71.R + (u76.R - u71.R) * v10, u71.G + (u76.G - u71.G) * v10, u71.B + (u76.B - u71.B) * v10)
                        else
                            v10 = math.clamp((v8 - 0.7) / 0.3, 0, 1)
                            v7 = Color3.new(u66.R + (u71.R - u66.R) * v10, u66.G + (u71.G - u66.G) * v10, u66.B + (u71.B - u66.B) * v10)
                        end

                        v11.shaft.Color3 = v7
                        v11.head.Color3 = v7
                    end
                end
            end
        end

        if not v17.engineGui then
            v17:_createEngineGui()
        end

        if v17.engineGui then
            v16 = v17.physics.REDLINE_RPM or 5500
            local v18 = v15 or 0
            local v19 = if not (v16 * 0.9 < v18) then
                if not (v16 * 0.7 < v18) then u35 else u71
            else
                u76
            local RPM = v17.engineBars.RPM
            local v20 = v18 / v16
            local v21 = (math.floor(v18)) .. " rpm"
            local Fill = RPM.Track.Fill
            Fill.Size = UDim2.new(math.clamp(math.abs(v20), 0, 1), 0, 1, 0)

            if v19 then
                Fill.BackgroundColor3 = v19
            end

            RPM.Track.Value.Text = v21
            v19 = 0

            for i4, j in ipairs(v12) do
                if j.powered and j.debug then
                    v19 = (math.abs(j.debug.baseDrive or 0))
                        / math.max(j.debug.staticGrip or 1, 1)
                    break
                end
            end

            local Torque = v17.engineBars.Torque
            v21 = string.format("%.1f", v19 * 100) .. "%"
            local Fill_2 = Torque.Track.Fill
            Fill_2.Size = UDim2.new(math.clamp(math.abs(v19), 0, 1), 0, 1, 0)

            if u20 then
                Fill_2.BackgroundColor3 = u20
            end

            Torque.Track.Value.Text = v21
            v19 = math.abs(v13)
            v16 = v17.physics.MAX_SPEED or 200
            local Speed = v17.engineBars.Speed
            v20 = v19 / v16
            v21 = (string.format("%.1f", v19)) .. " s/s"
            local Fill_3 = Speed.Track.Fill
            Fill_3.Size = UDim2.new(math.clamp(math.abs(v20), 0, 1), 0, 1, 0)

            if u30 then
                Fill_3.BackgroundColor3 = u30
            end

            Speed.Track.Value.Text = v21
            v19 = v14 or 1
            v16 = if v19 ~= 0 then tostring(v19) else "R"
            local GEAR_RATIOS = v17.physics.GEAR_RATIOS or {1}
            local v22 = #GEAR_RATIOS
            local Gear = v17.engineBars.Gear
            local Fill_4 = Gear.Track.Fill
            Fill_4.Size = UDim2.new(math.clamp(math.abs(if v19 ~= 0 then v19 / v22 else 1), 0, 1), 0, 1, 0)

            if u40 then
                Fill_4.BackgroundColor3 = u40
            end

            Gear.Track.Value.Text = v16
            v22 = shared.engineMult or 1
            v19 = if not (v22 <= 0) then 0.25 + 0.75 * v22 else 0
            v16 = (v17.physics.DRIVE_FORCE or 0) / 10 * v19
            v20 = (v17.physics.vehicleMass or 0) / 100

            if not (v22 >= 1) then
                v4 = math.clamp(v19, 0, 1)
                v1 = Color3.new(u76.R + (u55.R - u76.R) * v4, u76.G + (u55.G - u76.G) * v4, u76.B + (u55.B - u76.B) * v4)
            else
                v1 = u55
            end

            local HP = v17.engineBars.HP
            v3 = math.clamp(v16 / 1500, 0, 1)
            v4 = (math.floor(v16)) .. " hp"
            local Fill_5 = HP.Track.Fill
            Fill_5.Size = UDim2.new(math.clamp(math.abs(v3), 0, 1), 0, 1, 0)

            if v1 then
                Fill_5.BackgroundColor3 = v1
            end

            HP.Track.Value.Text = v4
            local Weight = v17.engineBars.Weight
            v3 = math.clamp(v20 / 60, 0, 1)
            v4 = (string.format("%.1f", v20)) .. " t"
            local Fill_6 = Weight.Track.Fill
            Fill_6.Size = UDim2.new(math.clamp(math.abs(v3), 0, 1), 0, 1, 0)

            if u50 then
                Fill_6.BackgroundColor3 = u50
            end

            Weight.Track.Value.Text = v4
            v2 = v17.engineBars["HP/T"]
            v3 = math.clamp((if not (v20 > 0) then 0 else v16 / v20) / 30, 0, 1)
            v4 = (string.format("%.1f", v21)) .. " hp/t"
            v5 = if not (v22 >= 1) then v1 else u45
            local Fill_7 = v2.Track.Fill
            Fill_7.Size = UDim2.new(math.clamp(math.abs(v3), 0, 1), 0, 1, 0)

            if v5 then
                Fill_7.BackgroundColor3 = v5
            end

            v2.Track.Value.Text = v4
            v2 = 0
            v3 = 0

            for i5, k in ipairs(v12) do
                if k.debug then
                    v2 = math.max(v2, k.debug.escCut or 0)
                    v3 = math.max(v3, k.debug.escLatCut or 0)
                end
            end

            v1 = math.max(v2, v3)
            local ESC = v17.engineBars.ESC
            v5 = (string.format("%.1f", v2 * 100))
                .. "% L" .. string.format("%.1f", v3 * 100)
            v6 = if not (v1 > 0.01) then u66 else u76
            local Fill_8 = ESC.Track.Fill
            Fill_8.Size = UDim2.new(math.clamp(math.abs(v1), 0, 1), 0, 1, 0)

            if v6 then
                Fill_8.BackgroundColor3 = v6
            end

            ESC.Track.Value.Text = v5
        end
    end
end

function u5.refreshArrows(a1) -- Line: 594
    if a1.enabled and a1.physics then
        local Force, Magnitude, WorldPosition, v1, v2, v3, v4, v5
        local v6 = a1.physics:getDebugData()
        local body = a1.physics.body
        local v7 = #v6
        v7 = 3
            / math.max(if not body then 5000 else if not (v7 > 0) then 5000 else body.AssemblyMass * workspace.Gravity / v7, 1)

        for i, v in ipairs(v6) do
            if not v.part:GetAttribute("FixedWheel") then
                v5 = a1.arrows[v.part]

                if v5 and v.vecForce and v.grounded then
                    Force = v.vecForce.Force
                    Magnitude = Force.Magnitude

                    if Magnitude > 1 then
                        v1 = Force / Magnitude
                        v2 = math.max(Magnitude * v7 - 0.5, 0.1)
                        WorldPosition = if not v.vecForce.Attachment0 then
                            v.part.Position
                        else
                            v.vecForce.Attachment0.WorldPosition
                        v3 = WorldPosition + v1 * (v2 * 0.5)
                        v4 = WorldPosition + v1 * v2
                        v5.shaft.Size = Vector3.new(0.15, 0.15, v2)
                        v5.shaft.CFrame = CFrame.lookAt(v3, v4)
                        v5.head.CFrame = CFrame.lookAt(v4, v4 + v1)
                    end
                end
            end
        end
    end
end

return u5