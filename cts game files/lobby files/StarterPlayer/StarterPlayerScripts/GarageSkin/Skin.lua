-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageSkin.Skin
-- Decompile time: 119.19 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Theme = require(script.Parent.Theme)
local u26 = nil
local LightMode = ReplicatedStorage:WaitForChild("LightMode", 10)

if LightMode then
    local success, err = pcall(require, LightMode)

    if success then
        u26 = err
    end
end

local u27 = {}
u27.__index = u27
local BindableEvent = Instance.new("BindableEvent")
local u34 = setmetatable(
    {},
    {__mode = "k"}
)

local function plain(a1) -- Line: 30; upvalues: u26 (ref)
    if u26 then
        return u26.source(a1)
    end

    return a1
end

function u27.tone(a1, a2, a3, a4) -- Line: 23; upvalues: u26 (ref)
    if u26 and a3 ~= nil then
        return u26.paint(a1, a2, a3, a4)
    end

    return a3
end

function u27.opacity() -- Line: 39; upvalues: Theme (val)
    local v1 = shared[Theme.opacityKey]

    if type(v1) ~= "number" then
        return Theme.opacity
    end

    return (math.clamp(v1, Theme.minOpacity, 1))
end

function u27.userScale() -- Line: 47; upvalues: Theme (val)
    local v1 = shared[Theme.scaleKey]

    if type(v1) ~= "number" then
        return 1
    end

    return (math.clamp(v1, Theme.minScale, Theme.maxScale))
end

function u27.faded(a1) -- Line: 55; upvalues: u27 (val)
    if a1 >= 1 then
        return a1
    end

    return 1 - (1 - a1) * u27.opacity()
end

function u27.phone() -- Line: 62
    local CurrentCamera = workspace.CurrentCamera
    local TouchEnabled = game:GetService("UserInputService").TouchEnabled

    if TouchEnabled then
        TouchEnabled = false

        if CurrentCamera ~= nil then
            TouchEnabled = CurrentCamera.ViewportSize.Y <= 600
        end
    end

    return TouchEnabled
end

function u27.resolution() -- Line: 67; upvalues: Theme (val)
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return 1
    end

    return (math.max(1, CurrentCamera.ViewportSize.Y / Theme.referenceHeight))
end

function u27.edgeTransparency(a1) -- Line: 75; upvalues: Theme (val), u27 (val)
    return 1
        - math.clamp(Theme.edgeMin + (Theme.edgeMax - Theme.edgeMin) * (1 - u27.opacity()) + (a1 or 0), 0, 1)
end

function u27.refreshAll() -- Line: 80; upvalues: BindableEvent (val)
    BindableEvent:Fire()
end

u27.settingsChanged = BindableEvent.Event

function u27.neutral(a1) -- Line: 86
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if (math.abs(a1.R - a1.G)) < 0.02 then
            v1 = (math.abs(a1.G - a1.B)) < 0.02
        end
    end

    return v1
end

function u27.scaleOf(a1) -- Line: 90
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale then
            v1 = v1 * UIScale.Scale
        end

        if Parent:IsA("LayerCollector") then
            break
        end

        Parent = Parent.Parent
    end

    return (math.max(v1, 0.01))
end

function u27.brightness(a1) -- Line: 106
    return (a1.R + a1.G + a1.B) / 3
end

function u27.near(a1, a2) -- Line: 110
    local v1 = false

    if (math.abs(a1.R - a2.R)) < 0.03 then
        v1 = false

        if (math.abs(a1.G - a2.G)) < 0.03 then
            v1 = (math.abs(a1.B - a2.B)) < 0.03
        end
    end

    return v1
end

function u27.themeColor() -- Line: 114; upvalues: ReplicatedStorage (val), Theme (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Theme.accent
end

function u27.isTheme(a1, a2) -- Line: 119; upvalues: u27 (val), u26 (ref)
    if typeof(a1) ~= "Color3" then
        return false
    end

    local v1 = a2 or u27.near

    if v1(a1, u27.themeColor()) then
        return true
    end

    local defaultTheme = u26 and u26.defaultTheme and u26.defaultTheme()
    local v2 = false

    if defaultTheme ~= nil then
        v2 = v1(a1, defaultTheme)
    end

    return v2
end

function u27.inkFor(a1) -- Line: 131; upvalues: Theme (val)
    local function lin(a1) -- Line: 132
        return a1 <= 0.04045 and a1 / 12.92 or ((a1 + 0.055) / 1.055) ^ 2.4
    end

    local R = a1.R
    local v1 = R <= 0.04045 and R / 12.92 or ((R + 0.055) / 1.055) ^ 2.4
    local v2 = 0.2126 * v1
    local G = a1.G
    local v3 = G <= 0.04045 and G / 12.92 or ((G + 0.055) / 1.055) ^ 2.4
    local v4 = v2 + 0.7152 * v3
    local B = a1.B
    v1 = B <= 0.04045 and B / 12.92 or ((B + 0.055) / 1.055) ^ 2.4

    return 0.18 < v4 + 0.0722 * v1 and Theme.ink or Theme.text
end

function u27.escape(a1) -- Line: 139
    return (((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

local u60 = Color3.fromRGB(74, 120, 88)

function u27.role(a1) -- Line: 145; upvalues: Theme (val), u60 (val)
    local R = a1.R
    local G = a1.G
    local B = a1.B
    local v1 = math.max(R, G, B)
    local v2 = math.min(R, G, B)
    local v3 = (R + G + B) / 3

    if v1 - v2 < 0.06 then
        if v3 < 0.09 then
            return Theme.panel
        end

        if v3 < 0.22 then
            return Theme.tile
        end

        if v3 < 0.4 then
            return Theme.line
        end

        return Theme.second
    end

    if G + 0.12 < R and B + 0.12 < R then
        return Theme.danger
    end

    if R + 0.1 < G and B + 0.05 < G then
        return u60
    end

    if R <= B and G - 0.02 <= B then
        if v3 < 0.22 then
            return Theme.tile
        end

        return Theme.second
    end

    return a1
end

function u27.weightOf(a1) -- Line: 174
    local Value = a1.FontFace.Weight.Value

    if Value <= 500 then
        return Enum.FontWeight.Medium
    end

    if Value >= 800 then
        return Enum.FontWeight.Heavy
    end

    return Enum.FontWeight.Bold
end

function u27.new() -- Line: 184; upvalues: u27 (val), u34 (val), BindableEvent (val)
    local u3 = setmetatable(
        {},
        u27
    )
    u3.state = setmetatable(
        {},
        {__mode = "k"}
    )
    u3.made = {}
    u3.conns = {}
    u3.fades = setmetatable(
        {},
        {__mode = "k"}
    )
    u3.hooks = {}
    u3.on = true
    u34[u3] = true

    u3:connect(
        BindableEvent.Event,
        function() -- Line: 193; upvalues: u3 (val)
            u3:reapply()
        end
    )

    return u3
end

function u27.owned(a1, a2, a3) -- Line: 199; upvalues: u34 (val)
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a3, a1, a2

    for i in u34, v3, v4 do
        if i ~= v5 and i.on then
            v1 = i.state[v6]
            v2 = v1 and v1[v7]

            if v2 and v2.want ~= nil then
                return true
            end
        end
    end

    return false
end

function u27.legacy(a1, a2) -- Line: 212; upvalues: u34 (val)
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i in u34, v3, v4 do
        if i.on then
            v1 = i.state[v5]
            v2 = v1 and v1[v6]

            if v2 and v2.want ~= nil then
                return v2.legacy
            end
        end
    end

    return v5[v6]
end

function u27:track(a2, a3) -- Line: 225
    local v1 = self.fades[a2]

    if not v1 then
        self.fades[a2] = {}
    end

    v1[a3] = true
end

function u27:fade(a2, a3, a4) -- Line: 234; upvalues: u27 (val)
    if typeof(a2) ~= "Instance" then
        return
    end

    self:map(
        a2,
        a3,
        function(a1) -- Line: 238; upvalues: a4 (val), u27 (upval)
            local v1 = a4

            if v1 == nil then
                v1 = a1
            end

            if type(v1) ~= "number" then
                return a1
            end

            return u27.faded(v1)
        end
    )

    self:track(a2, a3)
end

function u27:surface(a2, a3) -- Line: 251
    if not a2 then
        return
    end

    if self.fadeOn and not a3 then
        self:fade(a2, "BackgroundTransparency", 0)
        return
    end

    self:set(a2, "BackgroundTransparency", 0)
end

function u27:autoFade(a2) -- Line: 262; upvalues: u27 (val)
    if a2 and a2:IsA("GuiObject") then
        self:map(
            a2,
            "BackgroundTransparency",
            function() -- Line: 266; upvalues: self (val), u27 (upval), a2 (val)
                if self.fadeOn and u27.neutral(a2.BackgroundColor3) then
                    return u27.faded(0)
                end

                return 0
            end
        )

        self:track(a2, "BackgroundTransparency")

        self:connect(
            a2:GetPropertyChangedSignal("BackgroundColor3"),
            function() -- Line: 273; upvalues: self (val), a2 (val)
                self:refresh(a2, "BackgroundTransparency")
            end
        )
    end
end

local function keptCorner(a1) -- Line: 279
    local UICorner = a1:FindFirstChildOfClass("UICorner")
    return UICorner and UICorner:GetAttribute("keep") and UICorner or nil
end

local function joinFor(a1) -- Line: 284
    local UICorner = a1:FindFirstChildOfClass("UICorner")
    return (UICorner and UICorner:GetAttribute("keep") and UICorner or nil)
        and Enum.LineJoinMode.Round
        or Enum.LineJoinMode.Miter
end

function u27:edge(a2) -- Line: 288; upvalues: Theme (val), u27 (val)
    if a2 and a2:IsA("GuiObject") then
        local u16 = self:make(
            "UIStroke",
            {
                Name = "SkinEdge",
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = Theme.text,
                Transparency = u27.edgeTransparency(),
            }
        )
        pcall(function() -- Line: 299; upvalues: u16 (val), a2 (val)
            u16.BorderStrokePosition = Enum.BorderStrokePosition.Inner
            local UICorner = a2:FindFirstChildOfClass("UICorner")
            u16.LineJoinMode = (UICorner and UICorner:GetAttribute("keep") and UICorner or nil)
                and Enum.LineJoinMode.Round
                or Enum.LineJoinMode.Miter
        end)

        u16.Parent = a2
        local edges = self.edges or setmetatable(
            {},
            {__mode = "k"}
        )
        self.edges = edges
        self.edges[u16] = 0

        return u16
    end

    return nil
end

function u27:edgeBoost(a2, a3) -- Line: 309; upvalues: u27 (val)
    if a2 and self.edges and self.edges[a2] then
        self.edges[a2] = a3
        a2.Transparency = u27.edgeTransparency(a3)
    end
end

function u27.pivot(a1, a2, a3, a4) -- Line: 316
    if a2 and a2:IsA("GuiObject") then
        a1:map(
            a2,
            "AnchorPoint",
            function() -- Line: 331; upvalues: a3 (val)
                return a3
            end
        )

        a1:map(
            a2,
            "Position",
            function(a1_2) -- Line: 320; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
                local v1 = a1:legacyOf(a2, "AnchorPoint")
                local Size = a2.Size
                local v2 = a3.X - v1.X
                local v3 = a3.Y - v1.Y
                v1 = a1_2
                    + UDim2.new(Size.X.Scale * v2, math.round(Size.X.Offset * v2), Size.Y.Scale * v3, (math.round(Size.Y.Offset * v3)))
                v3 = a4 and a4()

                if v3 then
                    v1 = v1 + v3
                end

                return v1
            end
        )

        a1:connect(
            a2:GetPropertyChangedSignal("Size"),
            function() -- Line: 335; upvalues: a1 (val), a2 (val)
                a1:refresh(a2, "Position")
            end
        )

        a1:connect(
            a2:GetPropertyChangedSignal("AnchorPoint"),
            function() -- Line: 338; upvalues: a1 (val), a2 (val)
                a1:refresh(a2, "Position")
            end
        )
    end
end

function u27.onSettings(a1, a2) -- Line: 343
    table.insert(a1.hooks, a2)
end

function u27.onRevert(a1, a2) -- Line: 347
    local reverters_2 = a1.reverters or {}
    a1.reverters = reverters_2

    table.insert(a1.reverters, a2)
end

function u27:reapply() -- Line: 352; upvalues: u27 (val)
    if not self.on then
        return
    end

    local v1 = nil
    local v2 = nil
    local v3 = self

    for i, j in self.fades, v1, v2 do
        if i.Parent then
            for k in j do
                v3:refresh(i, k)
            end
        end
    end

    for n, m in v3.edges or {} do
        if n.Parent then
            n.Transparency = u27.edgeTransparency(m)
        end
    end

    for i5, i6 in v3.hooks do
        task.spawn(i6)
    end
end

function u27.same(a1, a2) -- Line: 373
    if type(a1) == "number" and type(a2) == "number" then
        return (math.abs(a1 - a2)) < 0.0001
    end

    return a1 == a2
end

local function adopt(a1, a2) -- Line: 382; upvalues: u26 (ref)
    if a1.written == nil then
        a1.legacy = if not u26 then a2 else u26.source(a2)
        a1.written = nil
    else
        local written = a1.written

        if not (if type(a2) ~= "number" or type(written) ~= "number" then
            a2 == written
        else
            (math.abs(a2 - written)) < 0.0001) then
            a1.legacy = if not u26 then a2 else u26.source(a2)
            a1.written = nil
        end
    end
end

function u27:entry(a2, a3) -- Line: 389; upvalues: u26 (ref)
    local v1 = self.state[a2]

    if not v1 then
        self.state[a2] = {}
    end

    local u30 = v1[a3]

    if not u30 then
        if u26 then
            u26.claim(a2, a3)
        end

        local v2 = {}
        local v3 = a2[a3]
        v2.legacy = if not u26 then v3 else u26.source(v3)
        u30 = v2
        v1[a3] = u30
        local PropertyChangedSignal = a2:GetPropertyChangedSignal(a3)
        u30.conn = PropertyChangedSignal:Connect(function()
            -- Line: 402
            -- upvalues: self (val), u30 (ref), a2 (val), a3 (val), u26 (upval)
            if self.on and u30.want ~= nil then
                local v1 = a2[a3]
                local written = u30.written

                if if type(v1) ~= "number" or type(written) ~= "number" then
                    v1 == written
                else
                    (math.abs(v1 - written)) < 0.0001 then
                    return
                end

                u30.legacy = if not u26 then v1 else u26.source(v1)
                local v2 = if not u30.map then u30.want else u30.map(u30.legacy, a2)
                local v3 = if not u26 then
                    v2
                else
                    if v2 == nil then v2 else u26.paint(a2, a3, v2, self)

                if v3 ~= nil then
                    if not (if type(v1) ~= "number" or type(v3) ~= "number" then
                        v1 == v3
                    else
                        (math.abs(v1 - v3)) < 0.0001) then
                        u30.written = v3
                        a2[a3] = v3

                        return
                    end
                end

                u30.written = nil
            end
        end)
    end

    return u30
end

function u27.set(a1, a2, a3, a4) -- Line: 429; upvalues: u26 (ref)
    if typeof(a2) ~= "Instance" then
        return false
    end

    return (pcall(function() -- Line: 433; upvalues: a1 (val), a2 (val), a3 (val), a4 (val), u26 (upval)
        local v1 = a1:entry(a2, a3)
        v1.want = a4
        v1.map = nil
        local v2 = a4
        local v3 = if not u26 then
            v2
        else
            if v2 == nil then v2 else u26.paint(a2, a3, v2, a1)
        local v4 = a2[a3]

        if not (if type(v4) ~= "number" or type(v3) ~= "number" then
            v4 == v3
        else
            (math.abs(v4 - v3)) < 0.0001) then
            v1.written = v3
            a2[a3] = v3
        end
    end))
end

function u27.map(a1, a2, a3, a4) -- Line: 446; upvalues: u26 (ref)
    if typeof(a2) ~= "Instance" then
        return
    end

    pcall(function() -- Line: 450; upvalues: a1 (val), a2 (val), a3 (val), u26 (upval), a4 (val)
        local v1 = a1:entry(a2, a3)
        local v2 = a2[a3]

        if v1.written == nil then
            v1.legacy = if not u26 then v2 else u26.source(v2)
            v1.written = nil
        else
            local written = v1.written

            if not (if type(v2) ~= "number" or type(written) ~= "number" then
                v2 == written
            else
                (math.abs(v2 - written)) < 0.0001) then
                v1.legacy = if not u26 then v2 else u26.source(v2)
                v1.written = nil
            end
        end

        v1.map = a4
        v1.want = true
        local v3 = a4(v1.legacy, a2)
        v2 = if not u26 then v3 else if v3 == nil then v3 else u26.paint(a2, a3, v3, a1)

        if v2 ~= nil then
            local v4 = a2[a3]

            if not (if type(v4) ~= "number" or type(v2) ~= "number" then
                v4 == v2
            else
                (math.abs(v4 - v2)) < 0.0001) then
                v1.written = v2
                a2[a3] = v2
            end
        end
    end)
end

function u27:legacyOf(a2, a3) -- Line: 463
    local v1 = self.state[a2]
    local v2 = v1 and v1[a3]

    if v2 then
        return v2.legacy
    end

    return a2[a3]
end

function u27:refresh(a2, a3) -- Line: 472; upvalues: u26 (ref)
    local v1 = self.state[a2]
    local v2 = v1 and v1[a3]

    if v2 and v2.map then
        local v3 = a2[a3]

        if v2.written == nil then
            v2.legacy = if not u26 then v3 else u26.source(v3)
            v2.written = nil
        else
            local written = v2.written

            if not (if type(v3) ~= "number" or type(written) ~= "number" then
                v3 == written
            else
                (math.abs(v3 - written)) < 0.0001) then
                v2.legacy = if not u26 then v3 else u26.source(v3)
                v2.written = nil
            end
        end

        v3 = v2.map(v2.legacy, a2)
        v1 = if not u26 then
            v3
        else
            if v3 == nil then v3 else u26.paint(a2, a3, v3, self)

        if v1 ~= nil then
            local v4 = a2[a3]

            if not (if type(v4) ~= "number" or type(v1) ~= "number" then
                v4 == v1
            else
                (math.abs(v4 - v1)) < 0.0001) then
                v2.written = v1
                a2[a3] = v1
            end
        end
    end
end

function u27.repaintEntry(a1, a2, a3) -- Line: 486; upvalues: u26 (ref)
    local v1 = a1.state[a2]
    local v2 = v1 and v1[a3]

    if a1.on and v2 and v2.want ~= nil and a2.Parent then
        local v3, want

        if not v2.map then
            want = v2.want
        else
            v3 = a2[a3]

            if v2.written == nil then
                v2.legacy = if not u26 then v3 else u26.source(v3)
                v2.written = nil
            else
                local written = v2.written

                if not (if type(v3) ~= "number" or type(written) ~= "number" then
                    v3 == written
                else
                    (math.abs(v3 - written)) < 0.0001) then
                    v2.legacy = if not u26 then v3 else u26.source(v3)
                    v2.written = nil
                end
            end

            want = v2.map(v2.legacy, a2)
        end

        v3 = want
        local v4 = if not u26 then
            v3
        else
            if v3 == nil then v3 else u26.paint(a2, a3, v3, a1)

        if v4 ~= nil then
            local v5 = a2[a3]

            if not (if type(v5) ~= "number" or type(v4) ~= "number" then
                v5 == v4
            else
                (math.abs(v5 - v4)) < 0.0001) then
                v2.written = v4
                a2[a3] = v4
            end
        end
    end
end

function u27.repaint(a1) -- Line: 506; upvalues: u26 (ref)
    if a1.on and u26 then
        local v1 = nil
        local v2 = nil
        local v3 = a1

        for i, j in a1.state, v1, v2 do
            if i.Parent then
                for k, n in j do
                    if n.want ~= nil
                        and u26.affects(i, k)
                        and not pcall(v3.repaintEntry, v3, i, k) then
                        n.written = nil
                    end
                end
            end
        end
    end
end

local u87 = {}
local u88 = 1
local u89 = false
local u90 = nil

local function queueRepaints() -- Line: 530; upvalues: u87 (val), u88 (ref), u26 (ref), u34 (val)
    local v1, v2
    table.clear(u87)

    u88 = 1

    if not u26 then
        return
    end

    local v3 = nil
    local v4 = nil

    for i in u34, v3, v4 do
        if i.on then
            v1 = nil
            v2 = nil

            for j, k in i.state, v1, v2 do
                if j.Parent then
                    for n, m in k do
                        if m.want ~= nil and u26.affects(j, n) then
                            table.insert(
                                u87,
                                {i, j, n}
                            )
                        end
                    end
                end
            end
        end
    end
end

local function drainRepaints() -- Line: 551; upvalues: u88 (ref), u87 (val), u89 (ref), queueRepaints (val), u90 (ref)
    local v1, v2, v3, v4, v5, v6
    local v7 = os.clock()

    while u88 <= #u87 do
        v1 = u87[u88]
        u88 = u88 + 1
        v2 = v1[1]
        v3 = v1[2]
        v4 = v1[3]

        if v2.on and v3.Parent and not pcall(v2.repaintEntry, v2, v3, v4) then
            v5 = v2.state[v3]
            v6 = v5 and v5[v4]

            if v6 then
                v6.written = nil
            end
        end

        if 0.003 <= os.clock() - v7 then
            return
        end
    end

    if u89 then
        u89 = false
        queueRepaints()

        return
    end

    table.clear(u87)

    u88 = 1

    if u90 then
        u90:Disconnect()

        u90 = nil
    end
end

function u27.repaintAll()
    -- Line: 584
    -- upvalues: u90 (ref), u89 (ref), queueRepaints (val), u87 (val), RunService (val), drainRepaints (val)
    if u90 then
        u89 = true
        return
    end

    queueRepaints()

    if #u87 > 0 then
        u90 = RunService.Heartbeat:Connect(drainRepaints)
    end
end

if u26 then
    u26.changed:Connect(function() -- Line: 596; upvalues: u27 (val)
        u27.repaintAll()
    end)
end

function u27:make(a2, a3) -- Line: 601
    local v1 = Instance.new(a2)

    for i, j in a3 do
        if i ~= "Parent" then
            v1[i] = j
        end
    end

    if a3.Parent then
        v1.Parent = a3.Parent
    end

    table.insert(self.made, v1)

    return v1
end

function u27:connect(a2, a3) -- Line: 615
    local v1 = a2:Connect(a3)
    table.insert(self.conns, v1)

    return v1
end

function u27.sweep(a1) -- Line: 621; upvalues: u26 (ref)
    local v1, v2

    for i = #a1.made, 1, -1 do
        if not a1.made[i].Parent then
            table.remove(a1.made, i)
        end
    end

    local v3 = nil
    local v4 = nil

    for j, k in a1.state, v3, v4 do
        if not j.Parent then
            v1 = nil
            v2 = nil

            for n, m in k, v1, v2 do
                if m.conn then
                    m.conn:Disconnect()
                end

                if u26 then
                    u26.unclaim(j, n)
                end
            end

            a1.state[j] = nil
        end
    end

    for i5 = #a1.conns, 1, -1 do
        if not a1.conns[i5].Connected then
            table.remove(a1.conns, i5)
        end
    end

    local v5 = {a1.limits, a1.transforms}
    v3 = nil
    v4 = nil

    for i6, i7 in v5, v3, v4 do
        for i8 in i7 do
            if not i8.Parent then
                i7[i8] = nil
            end
        end
    end
end

function u27.revert(a1) -- Line: 654; upvalues: u34 (val), u26 (ref)
    local err, success, v1, v2, v3
    local reverters = a1.reverters or {}
    a1.reverters = nil

    for i = #reverters, 1, -1 do
        success, err = pcall(reverters[i])

        if not success then
            warn("[GarageSkin] " .. tostring(err))
        end
    end

    v1.on = false
    u34[v1] = nil

    for j, k in v1.conns do
        k:Disconnect()
    end

    v1.conns = {}
    local v4 = nil
    local v5 = nil

    for n, m in v1.state, v4, v5 do
        v2 = nil
        v3 = nil

        for i5, i6 in m, v2, v3 do
            if i6.conn then
                i6.conn:Disconnect()
            end

            if n.Parent then
                pcall(function() -- Line: 675; upvalues: i6 (val), n (val), i5 (val), u26 (upval)
                    local v1 = i6
                    local v2 = n[i5]

                    if v1.written == nil then
                        v1.legacy = if not u26 then v2 else u26.source(v2)
                        v1.written = nil
                    else
                        local written = v1.written

                        if not (if type(v2) ~= "number" or type(written) ~= "number" then
                            v2 == written
                        else
                            (math.abs(v2 - written)) < 0.0001) then
                            v1.legacy = if not u26 then v2 else u26.source(v2)
                            v1.written = nil
                        end
                    end

                    n[i5] = i6.legacy
                end)
            end

            if u26 then
                u26.unclaim(n, i5)
            end
        end
    end

    v1.state = setmetatable(
        {},
        {__mode = "k"}
    )

    for i7, i8 in v1.made do
        i8:Destroy()
    end

    v1.made = {}
end

function u27.plate(a1, a2, a3) -- Line: 692; upvalues: Theme (val)
    if not a2 then
        return
    end

    if a2:IsA("ImageLabel") or a2:IsA("ImageButton") then
        a1:set(a2, "ImageTransparency", 1)
    end

    a1:set(a2, "BackgroundColor3", a3 or Theme.panel)
    a1:set(a2, "BackgroundTransparency", 0)
    a1:flat(a2)
end

function u27.clear(a1, a2) -- Line: 704
    if not a2 then
        return
    end

    if a2:IsA("ImageLabel") or a2:IsA("ImageButton") then
        a1:set(a2, "ImageTransparency", 1)
    end

    a1:set(a2, "BackgroundTransparency", 1)
end

function u27:hide(a2) -- Line: 714
    if a2 then
        self:set(a2, "Visible", false)
    end
end

local u111 = {"TopLeftRadius", "TopRightRadius", "BottomLeftRadius", "BottomRightRadius"}

function u27:square(a2) -- Line: 722; upvalues: u111 (val)
    if a2 and not a2:GetAttribute("keep") then
        local err, success
        local u9 = UDim.new(0, 0)
        local cornerGate = self.cornerGate

        if cornerGate then
            cornerGate = self.cornerGate(a2)
        end

        local function apply(a1) -- Line: 729; upvalues: cornerGate (val), self (val), a2 (val), u9 (val)
            if not cornerGate then
                self:set(a2, a1, u9)
                return
            end

            self:map(
                a2,
                a1,
                function() -- Line: 734; upvalues: cornerGate (upval), u9 (upval)
                    if cornerGate() then
                        return u9
                    end

                    return nil
                end
            )

            local gated = self.gated or setmetatable(
                {},
                {__mode = "k"}
            )
            self.gated = gated
            local v1 = self.gated[a2] or {}
            v1[a1] = true
            self.gated[a2] = v1
        end

        apply("CornerRadius")

        for i, j in u111 do
            success, err = pcall(function() -- Line: 747; upvalues: a2 (val), j (val)
                return a2[j]
            end)

            if success and err ~= u9 and err ~= a2.CornerRadius then
                apply(j)
            end
        end
    end
end

function u27.refreshGated(a1) -- Line: 756
    local gated = a1.gated or {}
    local v1 = nil
    local v2 = nil

    for i, j in gated, v1, v2 do
        if i.Parent then
            for k in j do
                a1:refresh(i, k)
            end
        end
    end
end

function u27:flat(a2) -- Line: 766
    if not a2 then
        return
    end

    if a2:IsA("GuiObject") then
        self:set(a2, "BorderSizePixel", 0)
    end

    for i, j in a2:GetChildren() do
        if j:IsA("UIGradient") then
            self:set(j, "Enabled", false)
        elseif j:IsA("UICorner") then
            self:square(j)
        elseif not j:IsA("UIStroke") then
            if j.ClassName == "UIShadow" then
                self:set(j, "Enabled", false)
            end
        elseif j.Name ~= "SkinEdge" and j.Name ~= "SkinOutline" then
            self:set(j, "Enabled", false)
        end
    end
end

function u27.tile(a1, a2, a3, a4) -- Line: 788; upvalues: Theme (val), u27 (val)
    if not a2 then
        return
    end

    local v1 = a3 or Theme.tile
    a1:set(a2, "BackgroundColor3", v1)
    a1:surface(a2, a4 or not u27.neutral(v1))
    a1:flat(a2)
end

function u27.isText(a1) -- Line: 798
    return a1 and (a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox"))
end

function u27:shadow(a2, a3, a4) -- Line: 804; upvalues: Theme (val)
    if a2 and a2:IsA("GuiObject") then
        local v1 = nil

        for i, j in a2:GetChildren() do
            if j.ClassName == "UIShadow" then
                v1 = j
                break
            end
        end

        if not v1 then
            local success, err = pcall(function() -- Line: 816; upvalues: self (val), a2 (val)
                return self:make(
                    "UIShadow",
                    {Name = "SkinShadow", Parent = a2}
                )
            end)

            if not success then
                return nil
            end

            v1 = err
        end

        self:set(v1, "Enabled", true)
        self:set(v1, "Color", Theme.black)

        if not self.fadeOn or a4 then
            self:set(v1, "Transparency", a3 or Theme.shadowTransparency)
        else
            self:fade(v1, "Transparency", a3 or Theme.shadowTransparency)
        end

        self:set(v1, "BlurRadius", Theme.shadowBlur)
        self:set(v1, "Offset", (UDim2.fromOffset(0, 2)))
        self:set(v1, "Spread", (UDim2.new()))

        return v1
    end

    return nil
end

function u27:sheen(a2, a3, a4) -- Line: 837; upvalues: Theme (val)
    if a2 and a2:IsA("GuiObject") then
        if not a4
            and a2
            and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))
            and a2.Text ~= "" then
            return nil
        end

        local UIGradient = a2:FindFirstChildOfClass("UIGradient")
            or self:make(
                "UIGradient",
                {Name = "SkinSheen", Parent = a2}
            )
        self:set(UIGradient, "Enabled", true)
        self:set(UIGradient, "Color", a3 and Theme.sheenSoft or Theme.sheen)
        self:set(UIGradient, "Transparency", (NumberSequence.new(0)))
        self:set(UIGradient, "Rotation", Theme.sheenAngle)
        self:set(UIGradient, "Offset", Vector2.zero)

        return UIGradient
    end

    return nil
end

function u27.panel(a1, a2, a3, a4, a5) -- Line: 856; upvalues: Theme (val), u27 (val)
    if not a2 then
        return
    end

    if a2:IsA("ImageLabel") or a2:IsA("ImageButton") then
        a1:set(a2, "ImageTransparency", 1)
    end

    local v1 = a3 or Theme.panel
    a1:set(a2, "BackgroundColor3", v1)

    if not a1.fadeOn or not u27.neutral(v1) or a5 then
        a1:set(a2, "BackgroundTransparency", a4 or Theme.glass)
    else
        a1:fade(a2, "BackgroundTransparency", 0)
    end

    a1:flat(a2)
    a1:shadow(a2, nil, a5)
end

function u27.raised(a1, a2, a3, a4) -- Line: 874; upvalues: Theme (val), u27 (val)
    if not a2 then
        return
    end

    if a2:IsA("ImageLabel") or a2:IsA("ImageButton") then
        a1:set(a2, "ImageTransparency", 1)
    end

    local v1 = a3 or Theme.raised
    a1:set(a2, "BackgroundColor3", v1)

    if not a1.fadeOn or not u27.neutral(v1) then
        a1:set(a2, "BackgroundTransparency", a4 or 0)
    else
        a1:fade(a2, "BackgroundTransparency", 0)
    end

    a1:flat(a2)
    a1:sheen(a2)
end

function u27.lipHeight(a1) -- Line: 892; upvalues: u27 (val), Theme (val)
    local v1 = u27.scaleOf(a1)
    return (math.clamp(math.floor(a1.AbsoluteSize.Y / v1 * Theme.lipShare + 0.5), 1, (math.max(1, (math.floor(Theme.lipMax * (u27.resolution()) / v1 + 0.5))))))
end

function u27:band(a2, a3, a4, a5) -- Line: 899; upvalues: Theme (val), u27 (val)
    local u43 = self:make(
        "Frame",
        {
            BorderSizePixel = 0,
            Name = a3,
            BackgroundColor3 = Theme.black,
            AnchorPoint = Vector2.new(0, if not a4 then 1 else 0),
            Position = UDim2.fromScale(0, if not a4 then 1 else 0),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = a2.ZIndex,
            Parent = a2,
        }
    )
    u43:SetAttribute("tone", "shade")

    if not self.fadeOn then
        u43.BackgroundTransparency = a5
    else
        self:fade(u43, "BackgroundTransparency", a5)
    end

    local u58 = 1

    local function place() -- Line: 917; upvalues: u43 (val), a2 (val), u27 (upval), a4 (val), u58 (ref)
        if u43.Parent and a2.Parent then
            local v1 = u27.scaleOf(a2)
            local v2, v3, v4, v5 = u27.padInset(a2)
            v2 = math.floor(v2 / v1 + 0.5)
            v3 = math.floor(v3 / v1 + 0.5)
            v4 = math.floor(v4 / v1 + 0.5)
            v5 = math.floor(v5 / v1 + 0.5)
            local UICorner = a2:FindFirstChildOfClass("UICorner")
            v1 = UICorner and UICorner:GetAttribute("keep") and UICorner or nil
            local v6 = v1 and math.max(0, v1.CornerRadius.Offset - 1) or 0
            local new = UDim2.new
            local v7 = if not a4 then 1 else 0
            local v8 = a4 and -v4 or v5
            u43.Position = new(0, v6 - v2, v7, v8)
            u43.Size = UDim2.new(1, v2 + v3 - v6 * 2, 0, u58)
        end
    end

    local UIPadding = a2:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        self:connect(UIPadding.Changed, place)
    end

    self:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), place)
    place()

    return u43,
        function(a1) -- Line: 935; upvalues: u58 (ref), place (val)
            u58 = a1
            place()
        end
end

local function textShown(a1) -- Line: 941
    local v1 = a1 and (a1:IsA("TextLabel") or a1:IsA("TextButton") or a1:IsA("TextBox"))

    if v1 then
        v1 = false

        if a1.Text ~= "" then
            v1 = a1.TextTransparency < 1
        end
    end

    return v1
end

function u27.lift(a1, a2, a3, a4) -- Line: 945; upvalues: Theme (val), u26 (ref), u27 (val)
    if a2 and a2:IsA("GuiObject") then
        local u11 = a3
            or function(a1) -- Line: 949; upvalues: Theme (upval)
                if a1 == Enum.GuiState.Press then
                    return Theme.raisedPress
                end

                if a1 == Enum.GuiState.Hover then
                    return Theme.raisedHover
                end

                return Theme.raised
            end
        a1:map(
            a2,
            "BackgroundColor3",
            function(a1) -- Line: 957; upvalues: u11 (ref), a2 (val)
                return u11(a2.GuiState, a1)
            end
        )

        if not a4 then
            a1:autoFade(a2)
        end

        a1:flat(a2)

        if a2:IsA("GuiButton") then
            a1:set(a2, "AutoButtonColor", false)
        end

        local SkinEdge = a2:FindFirstChild("SkinEdge")

        if not SkinEdge then
            SkinEdge = a1:edge(a2)
        end

        if SkinEdge and not SkinEdge:FindFirstChild("SkinBevel") then
            a1:make(
                "UIGradient",
                {
                    Name = "SkinBevel",
                    Rotation = 90,
                    Transparency = Theme.bevel,
                    Parent = SkinEdge,
                }
            )

            if u26 then
                u26.retone(SkinEdge)
            end
        end

        a1:edgeBoost(SkinEdge, Theme.bevelBoost)

        local u84 = a1:sheen(a2, true, true)

        if u84 then
            local v1
            a1:map(
                u84,
                "Enabled",
                function() -- Line: 977; upvalues: a2 (val)
                    local v1 = a2
                    local v2 = v1
                        and (v1:IsA("TextLabel") or v1:IsA("TextButton") or v1:IsA("TextBox"))

                    if v2 then
                        v2 = false

                        if v1.Text ~= "" then
                            v2 = v1.TextTransparency < 1
                        end
                    end

                    return not v2
                end
            )

            local v2 = {"Text", "TextTransparency"}
            local v3 = nil
            local v4 = nil

            for i, j in v2, v3, v4 do
                v1 = a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))

                if v1 then
                    a1:connect(
                        a2:GetPropertyChangedSignal(j),
                        function() -- Line: 982; upvalues: a1 (val), u84 (val)
                            a1:refresh(u84, "Enabled")
                        end
                    )
                end
            end
        end

        local u144, u145 = a1:band(a2, "SkinLip", false, Theme.lipAlpha)

        local function fit() -- Line: 989; upvalues: u144 (val), a2 (val), u27 (upval), u145 (val)
            if u144.Parent and a2.Parent then
                local v1 = u27.lipHeight(a2)

                if a2.GuiState == Enum.GuiState.Press then
                    v1 = math.max(1, v1 - 1)
                end

                u145(v1)
            end
        end

        if u144.Parent and a2.Parent then
            local v5 = u27.lipHeight(a2)

            if a2.GuiState == Enum.GuiState.Press then
                v5 = math.max(1, v5 - 1)
            end

            u145(v5)
        end

        a1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), fit)

        a1:connect(
            a2:GetPropertyChangedSignal("GuiState"),
            function()
                -- Line: 1001
                -- upvalues: a1 (val), a2 (val), SkinEdge (val), Theme (upval), u144 (val), u27 (upval), u145 (val)
                a1:refresh(a2, "BackgroundColor3")

                local v1 = a1
                v1:edgeBoost(SkinEdge, Theme.bevelBoost + (not (a2.GuiState == Enum.GuiState.Idle) and Theme.edgeHover or 0))

                if u144.Parent then
                    if not a2.Parent then
                        return
                    end

                    v1 = u27.lipHeight(a2)

                    if a2.GuiState == Enum.GuiState.Press then
                        v1 = math.max(1, v1 - 1)
                    end

                    u145(v1)
                end
            end
        )

        return SkinEdge, u144
    end

    return nil
end

function u27.recess(a1, a2) -- Line: 1009; upvalues: Theme (val), u26 (ref), u27 (val)
    if a2 and a2:IsA("GuiObject") then
        local SkinEdge = a2:FindFirstChild("SkinEdge") or a1:edge(a2)

        if SkinEdge and not SkinEdge:FindFirstChild("SkinBevel") then
            a1:make(
                "UIGradient",
                {
                    Name = "SkinBevel",
                    Rotation = 90,
                    Transparency = Theme.recess,
                    Parent = SkinEdge,
                }
            )

            if u26 then
                u26.retone(SkinEdge)
            end
        end

        local u42, u43 = a1:band(a2, "SkinShade", true, Theme.shadeAlpha)

        if u42.Parent and a2.Parent then
            u43(u27.lipHeight(a2))
        end

        a1:connect(
            a2:GetPropertyChangedSignal("AbsoluteSize"),
            function() -- Line: 1021; upvalues: u42 (val), a2 (val), u43 (val), u27 (upval)
                if u42.Parent and a2.Parent then
                    u43(u27.lipHeight(a2))
                end
            end
        )

        return SkinEdge, u42
    end

    return nil
end

function u27.clean(a1, a2) -- Line: 1031
    if not a2 then
        return
    end

    a1:set(a2, "BackgroundTransparency", 1)
    a1:flat(a2)
end

function u27.pad(a1, a2, a3, a4) -- Line: 1039
    if a2 and a2:IsA("GuiObject") then
        local UIPadding = a2:FindFirstChildOfClass("UIPadding")

        if not UIPadding then
            return a1:make(
                "UIPadding",
                {
                    Name = "SkinPad",
                    PaddingLeft = UDim.new(0, a3),
                    PaddingRight = UDim.new(0, a3),
                    PaddingTop = UDim.new(0, a4),
                    PaddingBottom = UDim.new(0, a4),
                    Parent = a2,
                }
            )
        end

        a1:set(UIPadding, "PaddingLeft", (UDim.new(0, a3)))
        a1:set(UIPadding, "PaddingRight", (UDim.new(0, a3)))
        a1:set(UIPadding, "PaddingTop", (UDim.new(0, a4)))
        a1:set(UIPadding, "PaddingBottom", (UDim.new(0, a4)))

        return UIPadding
    end

    return nil
end

function u27:text(a2, a3, a4) -- Line: 1061; upvalues: Theme (val)
    if not a2 or not a2:IsA("TextLabel") and not a2:IsA("TextButton") and not a2:IsA("TextBox") then
        return
    end

    self:set(a2, "FontFace", (Font.new(Theme.family, a3 or Enum.FontWeight.Bold, a2.FontFace.Style)))

    if a4 then
        self:set(a2, "TextColor3", a4)
    end

    self:set(a2, "TextStrokeTransparency", 1)
    self:set(a2, "BackgroundTransparency", 1)
    self:flat(a2)
end

function u27:label(a2, a3, a4) -- Line: 1074; upvalues: Theme (val)
    if not a2 or not a2:IsA("TextLabel") and not a2:IsA("TextButton") and not a2:IsA("TextBox") then
        return
    end

    self:set(a2, "FontFace", (Font.new(Theme.family, a3 or Enum.FontWeight.Bold, a2.FontFace.Style)))

    if a4 then
        self:set(a2, "TextColor3", a4)
    end

    self:set(a2, "TextStrokeTransparency", 1)
end

function u27.tint(a1, a2, a3) -- Line: 1085
    if not a2 or not a2:IsA("TextLabel") and not a2:IsA("TextButton") and not a2:IsA("TextBox") then
        return
    end

    if a3 then
        a1:set(a2, "TextColor3", a3)
    end

    a1:set(a2, "TextStrokeTransparency", 1)
    a1:set(a2, "BackgroundTransparency", 1)
    a1:flat(a2)
end

function u27.thousands(a1) -- Line: 1097
    return (a1:gsub(
        "%f[%w%.,#]%d%d%d%d+%f[^%w%.,]",
        function(a1) -- Line: 1098
            return (a1:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
        end
    ))
end

function u27:transform(a2, a3, a4) -- Line: 1104
    local v1 = a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))

    if not v1 then
        return
    end

    local transforms = self.transforms or setmetatable(
        {},
        {__mode = "k"}
    )
    self.transforms = transforms
    local u30 = self.transforms[a2]

    if not u30 then
        u30 = {}
        self.transforms[a2] = u30

        self:map(
            a2,
            "Text",
            function(a1) -- Line: 1113; upvalues: u30 (ref), a2 (val)
                local v1 = a1

                for i, j in u30 do
                    v1 = j.fn(v1, a2)
                end

                return v1
            end
        )
    end

    for i, j in u30 do
        if j.key == a3 then
            j.fn = a4
            self:refresh(a2, "Text")

            return
        end
    end

    table.insert(
        u30,
        {key = a3, fn = a4}
    )

    self:refresh(a2, "Text")
end

function u27.upper(a1, a2) -- Line: 1132
    a1:transform(
        a2,
        "upper",
        function(a1) -- Line: 1133; upvalues: a2 (val)
            if a2.RichText then
                return a1
            end

            return string.upper(a1)
        end
    )
end

function u27.commas(a1, a2) -- Line: 1141; upvalues: u27 (val)
    a1:transform(a2, "commas", u27.thousands)
end

function u27.button(a1, a2, a3, a4) -- Line: 1145; upvalues: Theme (val), u27 (val)
    local Bold, text_2

    if not a2 then
        return
    end

    a1:set(a2, "BackgroundColor3", a3 or Theme.second)
    a1:surface(a2, not (u27.neutral(a3 or Theme.second)))
    a1:flat(a2)

    if a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox")) then
        a1:label(a2, Enum.FontWeight.Bold, a4 or Theme.text)
    end

    local v1, v2 = a4, a1

    for i, j in a2:GetChildren() do
        if j:IsA("TextLabel") then
            Bold = Enum.FontWeight.Bold
            text_2 = v1 or Theme.text

            v2:text(j, Bold, text_2)
        end
    end
end

function u27.input(a1, a2, a3, a4) -- Line: 1162; upvalues: Theme (val), u27 (val)
    if not a2 then
        return
    end

    a1:set(a2, "BackgroundColor3", a3 or Theme.tile)

    local fadeOn = a1.fadeOn and not a4 and u27.neutral(a3 or Theme.tile)
    a1:surface(a2, not fadeOn)
    a1:flat(a2)

    if fadeOn and not a2:FindFirstChild("SkinEdge") then
        a1:edge(a2)
    end

    if a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox")) then
        a1:label(a2, Enum.FontWeight.Medium, Theme.text)
    end

    if a2:IsA("TextBox") then
        a1:set(a2, "PlaceholderColor3", Theme.hint)
    end
end

function u27:cap(a2, a3) -- Line: 1181
    if not a2 or not a2:IsA("TextLabel") and not a2:IsA("TextButton") and not a2:IsA("TextBox") then
        return nil
    end

    local UITextSizeConstraint = a2:FindFirstChildOfClass("UITextSizeConstraint")

    if not UITextSizeConstraint then
        return self:make(
            "UITextSizeConstraint",
            {Name = "SkinCap", MaxTextSize = a3, Parent = a2}
        )
    end

    self:set(UITextSizeConstraint, "MaxTextSize", a3)

    return UITextSizeConstraint
end

function u27:applyLimits(a2) -- Line: 1193
    local limits = self.limits and self.limits[a2]

    if limits and limits.cap and limits.cap.Parent then
        local v1
        local fit = limits.fns.fit or limits.legacy
        local v2 = fit and fit() or nil
        local v3 = nil
        local v4 = nil

        for i, j in limits.fns, v3, v4 do
            if i ~= "fit" then
                v1 = j()

                if v1 then
                    if not v2 or v1 < v2 then
                        v2 = v1
                    end
                end
            end
        end

        v2 = math.max(8, (math.floor(v2 or 100)))

        if limits.cap.Name == "SkinCap" then
            limits.cap.MaxTextSize = v2
            return
        end

        self:set(limits.cap, "MaxTextSize", v2)
    end
end

function u27:limit(a2, a3, a4, a5) -- Line: 1216
    local v1 = a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))

    if not v1 then
        return
    end

    local limits = self.limits or setmetatable(
        {},
        {__mode = "k"}
    )
    self.limits = limits
    v1 = self.limits[a2]

    if not v1 then
        local UITextSizeConstraint = a2:FindFirstChildOfClass("UITextSizeConstraint")
        v1 = {fns = {}, watched = {}}

        if UITextSizeConstraint then
            local MaxTextSize = UITextSizeConstraint.MaxTextSize

            function v1.legacy() -- Line: 1227; upvalues: MaxTextSize (val)
                return MaxTextSize
            end
        end

        v1.cap = self:cap(a2, 100)
        self.limits[a2] = v1
    end

    v1.fns[a3] = a4

    for i, j in {a2, a5} do
        if j and not v1.watched[j] then
            v1.watched[j] = true
            self:connect(
                j:GetPropertyChangedSignal("AbsoluteSize"),
                function() -- Line: 1238; upvalues: self (val), a2 (val)
                    self:applyLimits(a2)
                end
            )
        end
    end

    self:applyLimits(a2)
end

function u27.fit(a1, a2, a3, a4, a5) -- Line: 1246
    local u5 = a4 or a2
    local v1 = u5

    a1:limit(
        a2,
        "fit",
        function() -- Line: 1248; upvalues: u5 (ref), a5 (val), a3 (val)
            if not u5.Parent then
                return nil
            end

            return (math.max(a5 or 8, (math.floor(u5.AbsoluteSize.Y * a3 + 0.5))))
        end,
        v1
    )
end

function u27:keepClear(a2, a3) -- Line: 1256; upvalues: u27 (val)
    if a2 and a2:IsA("GuiObject") then
        local function line() -- Line: 1260; upvalues: a2 (val), a3 (val)
            return a2.AbsolutePosition.Y + a2.AbsoluteSize.Y - a3
        end

        local function inside(a1) -- Line: 1263; upvalues: a2 (val)
            local Y = a1.AbsolutePosition.Y
            local v1 = Y + a1.AbsoluteSize.Y
            local v2 = false

            if Y < a2.AbsolutePosition.Y + a2.AbsoluteSize.Y then
                v2 = a2.AbsolutePosition.Y < v1
            end

            return v2
        end

        local function text(a1) -- Line: 1268; upvalues: self (val), a2 (val), a3 (val), u27 (upval)
            local v1 = a2
            self:limit(
                a1,
                "clear",
                function() -- Line: 1269; upvalues: a1 (val), a2 (upval), a3 (upval), u27 (upval)
                    if a1.Parent and a2.Parent and a1.Visible then
                        local Y = a1.AbsolutePosition.Y
                        local v1 = Y + a1.AbsoluteSize.Y
                        local v2 = false

                        if Y < a2.AbsolutePosition.Y + a2.AbsoluteSize.Y then
                            v2 = a2.AbsolutePosition.Y < v1
                        end

                        if v2 then
                            local v3
                            v2 = a2.AbsolutePosition.Y + a2.AbsoluteSize.Y - a3
                            _, _, v1, v3 = u27.padInset(a1)
                            local v4 = a1.AbsolutePosition.Y + v1
                            v1 = a1.AbsolutePosition.Y + a1.AbsoluteSize.Y - v3

                            if v1 <= v2 then
                                return nil
                            end

                            if a1.TextYAlignment == Enum.TextYAlignment.Top then
                                return v2 - v4
                            end

                            if a1.TextYAlignment == Enum.TextYAlignment.Bottom then
                                return nil
                            end

                            return 2 * (v2 - (v4 + v1) / 2)
                        end
                    end

                    return nil
                end,
                v1
            )

            self:connect(
                a1:GetPropertyChangedSignal("AbsolutePosition"),
                function() -- Line: 1287; upvalues: self (upval), a1 (val)
                    self:applyLimits(a1)
                end
            )
        end

        local function image(a1) -- Line: 1291; upvalues: self (val), a2 (val), u27 (upval), a3 (val)
            local u1 = {y = 0}
            self:offset(
                a1,
                "Position",
                function() -- Line: 1293; upvalues: u1 (val)
                    return UDim2.fromOffset(0, -u1.y)
                end
            )

            local function check()
                -- Line: 1296
                -- upvalues: a1 (val), a2 (upval), u27 (upval), u1 (val), a3 (upval), self (upval)
                if a1.Parent and a2.Parent then
                    local v1 = 0
                    local Y = a1.AbsoluteSize.Y
                    local v2 = a2.AbsoluteSize.Y * 0.9 <= Y

                    if a1.Visible and not v2 then
                        local Y_2 = a1.AbsolutePosition.Y
                        local v3 = Y_2 + a1.AbsoluteSize.Y
                        local v4 = false

                        if Y_2 < a2.AbsolutePosition.Y + a2.AbsoluteSize.Y then
                            v4 = a2.AbsolutePosition.Y < v3
                        end

                        if v4 then
                            v4 = u27.scaleOf(a1.Parent)
                            v1 = math.max(0, (math.ceil((a1.AbsolutePosition.Y + a1.AbsoluteSize.Y + u1.y * v4 - (a2.AbsolutePosition.Y + a2.AbsoluteSize.Y - a3)) / v4)))
                        end
                    end

                    if v1 ~= u1.y then
                        u1.y = v1
                        self:refresh(a1, "Position")
                    end
                end
            end

            task.defer(check)

            self:connect(
                a1:GetPropertyChangedSignal("AbsoluteSize"),
                function() -- Line: 1313; upvalues: check (val)
                    task.defer(check)
                end
            )

            self:connect(
                a2:GetPropertyChangedSignal("AbsoluteSize"),
                function() -- Line: 1316; upvalues: check (val)
                    task.defer(check)
                end
            )
        end

        local v1 = a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))

        if v1 then
            text(a2)
        end

        for i, j in a2:GetDescendants() do
            if j and (j:IsA("TextLabel") or j:IsA("TextButton") or j:IsA("TextBox")) then
                text(j)
            elseif j:IsA("ImageLabel") then
                if not self:isDots(j) then
                    image(j)
                end
            elseif j:IsA("ImageButton") and not self:isDots(j) then
                image(j)
            end
        end
    end
end

local u150 = Color3.fromRGB(52, 52, 52)

function u27.closeX(a1, a2) -- Line: 1334; upvalues: Theme (val), u150 (val)
    if not a2 then
        return
    end

    local v1 = a1

    for i, j in a2:GetChildren() do
        if not j:IsA("GuiObject") then
            if j:IsA("UIStroke") or j:IsA("UIGradient") or j.ClassName == "UIShadow" then
                v1:set(j, "Enabled", false)
            end
        elseif j.Name ~= "SkinX" then
            v1:hide(j)
        elseif j:IsA("UIStroke") or j:IsA("UIGradient") or j.ClassName == "UIShadow" then
            v1:set(j, "Enabled", false)
        end
    end

    if a2:IsA("TextButton") then
        v1:set(a2, "TextTransparency", 1)
        v1:set(a2, "TextStrokeTransparency", 1)
    elseif a2:IsA("ImageButton") then
        v1:set(a2, "ImageTransparency", 1)
    end

    v1:set(a2, "BackgroundTransparency", 1)
    v1:set(a2, "BorderSizePixel", 0)

    if a2:IsA("GuiButton") then
        v1:set(a2, "AutoButtonColor", false)
    end

    local u90 = v1:make(
        "Frame",
        {
            Name = "SkinX",
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.line,
            ZIndex = a2.ZIndex + 1,
            Parent = a2,
        }
    )

    if v1.fadeOn then
        v1:fade(u90, "BackgroundTransparency", 0)
    end

    v1:make(
        "UIAspectRatioConstraint",
        {AspectRatio = 1, Parent = u90}
    )

    local u125 = v1:make(
        "UITextSizeConstraint",
        {
            Name = "SkinCap",
            MaxTextSize = 14,
            Parent = v1:make(
                "TextLabel",
                {
                    Name = "Glyph",
                    BackgroundTransparency = 1,
                    Text = "X",
                    TextStrokeTransparency = 1,
                    TextScaled = true,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = Theme.text,
                    FontFace = Theme.bold,
                    ZIndex = a2.ZIndex + 2,
                    Parent = u90,
                }
            ),
        }
    )

    local function fit() -- Line: 1383; upvalues: u90 (val), a2 (val), u125 (val)
        if u90.Parent and a2.Parent then
            local v1
            local v2 = math.min(a2.AbsoluteSize.X, a2.AbsoluteSize.Y)
            u90.Position = UDim2.new(1, -(if not (v2 < 34) then math.clamp(math.floor(v2 * 0.14 + 0.5), 4, 8) else 0), 0.5, 0)
            u90.Size = UDim2.new(1, -v1 * 2, 1, -v1 * 2)
            u125.MaxTextSize = math.max(8, (math.floor((v2 - v1 * 2) * 0.5 + 0.5)))
        end
    end

    fit()
    v1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), fit)

    if a2:IsA("GuiButton") then
        v1:connect(
            a2.MouseEnter,
            function() -- Line: 1396; upvalues: u90 (val), u150 (upval)
                u90.BackgroundColor3 = u150
            end
        )

        v1:connect(
            a2.MouseLeave,
            function() -- Line: 1399; upvalues: u90 (val), Theme (upval)
                u90.BackgroundColor3 = Theme.line
            end
        )
    end
end

function u27:dots(a2, a3) -- Line: 1405
    if not a2 then
        return
    end

    if not a2:IsA("ImageLabel") and not a2:IsA("ImageButton") then
        return
    end

    for i, j in a2:GetChildren() do
        if j:IsA("UICorner") then
            self:square(j)
        end
    end

    if self.fadeOn and not a3 then
        self:fade(a2, "ImageTransparency")
    end
end

function u27.isDots(a1, a2) -- Line: 1419; upvalues: Theme (val)
    return if a2:IsA("ImageLabel") then
        (a2.Image:match("%d+$")) == Theme.dots:match("%d+$")
    else
        a2:IsA("ImageButton") and (a2.Image:match("%d+$")) == Theme.dots:match("%d+$")
end

function u27.each(a1, a2, a3) -- Line: 1423
    local err, success

    if not a2 then
        return
    end

    local function run(a1) -- Line: 1427; upvalues: a3 (val)
        local success, err = pcall(a3, a1)

        if not success then
            warn("[GarageSkin] " .. tostring(err))
        end
    end

    for i, j in a2:GetDescendants() do
        success, err = pcall(a3, j)

        if not success then
            warn("[GarageSkin] " .. tostring(err))
        end
    end

    a1:connect(
        a2.DescendantAdded,
        function(a1_2) -- Line: 1436; upvalues: a1 (val), a3 (val)
            task.defer(function() -- Line: 1437; upvalues: a1 (upval), a1_2 (val), a3 (upval)
                if a1.on and a1_2.Parent then
                    local success, err = pcall(a3, a1_2)

                    if not success then
                        warn("[GarageSkin] " .. tostring(err))
                    end
                end
            end)
        end
    )
end

function u27.kids(a1, a2, a3) -- Line: 1445
    local err, success

    if not a2 then
        return
    end

    local function run(a1) -- Line: 1449; upvalues: a3 (val)
        local success, err = pcall(a3, a1)

        if not success then
            warn("[GarageSkin] " .. tostring(err))
        end
    end

    for i, j in a2:GetChildren() do
        success, err = pcall(a3, j)

        if not success then
            warn("[GarageSkin] " .. tostring(err))
        end
    end

    a1:connect(
        a2.ChildAdded,
        function(a1_2) -- Line: 1458; upvalues: a1 (val), a2 (val), a3 (val)
            task.defer(function() -- Line: 1459; upvalues: a1 (upval), a1_2 (val), a2 (upval), a3 (upval)
                if a1.on and a1_2.Parent == a2 then
                    local success, err = pcall(a3, a1_2)

                    if not success then
                        warn("[GarageSkin] " .. tostring(err))
                    end
                end
            end)
        end
    )
end

function u27.generic(a1, a2) -- Line: 1467; upvalues: Theme (val), u27 (val)
    if a2:IsA("UICorner") then
        a1:square(a2)
        return
    end

    if a2:IsA("UIGradient") then
        local Parent = a2.Parent

        if Parent and a1:isDots(Parent) then
            return
        end

        a1:set(a2, "Enabled", false)

        return
    end

    if a2:IsA("UIStroke") then
        if a2.Name ~= "SkinEdge" and a2.Name ~= "SkinOutline" then
            if a2.ApplyStrokeMode == Enum.ApplyStrokeMode.Contextual then
                local Parent_2 = a2.Parent

                if Parent_2
                    and (Parent_2:IsA("TextLabel") or Parent_2:IsA("TextButton") or Parent_2:IsA("TextBox")) then
                    a1:set(a2, "Enabled", false)
                    return
                end
            end

            a1:set(a2, "Color", Theme.line)
            a1:set(a2, "Transparency", 0)
            a1:set(a2, "Thickness", 1)
            a1:set(a2, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)

            return
        end

        return
    end

    if a2.ClassName == "UIShadow" then
        a1:set(a2, "Enabled", false)
        return
    end

    if a2:IsA("GuiObject") then
        if a1:isDots(a2) then
            a1:dots(a2)
            return
        end

        local v1 = a2 and (a2:IsA("TextLabel") or a2:IsA("TextButton") or a2:IsA("TextBox"))

        if v1 then
            a1:label(a2, u27.weightOf(a2), nil)

            if a2:IsA("TextBox") then
                a1:set(a2, "PlaceholderColor3", Theme.hint)
            end
        end

        if a2:IsA("ScrollingFrame") then
            a1:set(a2, "ScrollBarImageColor3", Theme.hint)
        end

        if a2.BackgroundTransparency < 0.95
            and not a2:IsA("ImageLabel")
            and not a2:IsA("ViewportFrame") then
            a1:set(a2, "BorderSizePixel", 0)

            a1:map(
                a2,
                "BackgroundColor3",
                function(a1) -- Line: 1505; upvalues: u27 (upval)
                    return u27.role(a1)
                end
            )

            a1:map(
                a2,
                "BackgroundTransparency",
                function(a1_2) -- Line: 1508; upvalues: a1 (val), u27 (upval), a2 (val)
                    if a1_2 >= 0.95 then
                        return a1_2
                    end

                    if a1.fadeOn and u27.neutral(a2.BackgroundColor3) then
                        return u27.faded(0)
                    end

                    return 0
                end
            )

            a1:track(a2, "BackgroundTransparency")
        end
    end
end

function u27:offset(a2, a3, a4) -- Line: 1522
    self:map(
        a2,
        a3,
        function(a1) -- Line: 1523; upvalues: a4 (val)
            local v1 = a4()

            if not v1 then
                return a1
            end

            return a1 + v1
        end
    )
end

function u27.restShift(a1, a2, a3) -- Line: 1532
    local Parent = a1 and a1.Parent

    if Parent and Parent:IsA("GuiBase2d") then
        return Parent.AbsolutePosition.Y + a2.Y.Scale * Parent.AbsoluteSize.Y
            + a2.Y.Offset
            + (1 - a1.AnchorPoint.Y) * a1.AbsoluteSize.Y
            + (a3 or 0)
            - a1.AbsolutePosition.Y
            - a1.AbsoluteSize.Y
    end

    return 0
end

function u27.settle(a1, a2, a3, a4, a5) -- Line: 1545
    if a2 and a2:IsA("GuiObject") then
        a1:map(
            a2,
            "Position",
            function(a1) -- Line: 1549; upvalues: a2 (val), a4 (val), a3 (val), a5 (val)
                local v1
                local Parent = a2.Parent
                local AbsoluteSize = Parent and Parent:IsA("GuiBase2d") and Parent.AbsoluteSize
                    or Vector2.zero
                local v2 = a1
                local v3 = a4()

                if v3 and 0.5 <= v3.Magnitude then
                    v1 = 1
                        - math.clamp(Vector2.new((a1.X.Scale - a3.X.Scale) * AbsoluteSize.X + a1.X.Offset - a3.X.Offset, (a1.Y.Scale - a3.Y.Scale) * AbsoluteSize.Y + a1.Y.Offset - a3.Y.Offset).Magnitude / v3.Magnitude, 0, 1)

                    if v1 > 0 then
                        v2 = v2
                            + UDim2.fromOffset(math.floor(v3.X * v1 + 0.5), (math.floor(v3.Y * v1 + 0.5)))
                    end
                end

                local pad = a5 and a5.pad or 0

                if a5 and a5.x and a3.X.Scale < a5.x and 0 < AbsoluteSize.X then
                    local v4 = math.clamp((a1.X.Scale - a3.X.Scale) / (a5.x - a3.X.Scale), 0, 1)
                    local v5 = a2.AnchorPoint.X * a2.AbsoluteSize.X
                        - (a5.x - 1) * AbsoluteSize.X
                        + 2
                        + pad
                    v1 = v5 + (a5.edge and a5.edge(a2) or 0)

                    if v4 > 0 and v1 > 0 then
                        v2 = v2 + UDim2.fromOffset(math.floor(v1 * v4 + 0.5), 0)
                    end
                end

                if a5 and a5.y and a3.Y.Scale < a5.y and pad > 0 then
                    local v6 = math.clamp((a1.Y.Scale - a3.Y.Scale) / (a5.y - a3.Y.Scale), 0, 1)

                    if v6 > 0 then
                        v2 = v2 + UDim2.fromOffset(0, (math.floor(pad * v6 + 0.5)))
                    end
                end

                return v2
            end
        )
    end
end

function u27.padInset(a1) -- Line: 1582; upvalues: u27 (val)
    local UIPadding = a1 and a1:FindFirstChildOfClass("UIPadding")

    if not UIPadding then
        return 0, 0, 0, 0
    end

    local AbsoluteSize = a1.AbsoluteSize
    local v1 = u27.scaleOf(a1)

    return UIPadding.PaddingLeft.Scale * AbsoluteSize.X
        + UIPadding.PaddingLeft.Offset * v1,
        UIPadding.PaddingRight.Scale * AbsoluteSize.X
            + UIPadding.PaddingRight.Offset * v1,
        UIPadding.PaddingTop.Scale * AbsoluteSize.Y
            + UIPadding.PaddingTop.Offset * v1,
        UIPadding.PaddingBottom.Scale * AbsoluteSize.Y
            + UIPadding.PaddingBottom.Offset * v1
end

function u27.underline(a1, a2, a3, a4) -- Line: 1595; upvalues: Theme (val), u27 (val)
    if not a2 then
        return nil
    end

    local u36 = a1:make(
        "Frame",
        {
            Name = "SkinUnderline",
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.accent,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 2),
            ZIndex = a2.ZIndex + 2,
            Visible = a3 ~= false,
            Parent = a2,
        }
    )

    local function place() -- Line: 1610; upvalues: u36 (val), a2 (val), u27 (upval), a4 (val)
        if u36.Parent and a2.Parent then
            local v1, v2, v3
            local v4 = u27.scaleOf(a2)
            v1, v2, _, v3 = u27.padInset(a2)
            v1 = v1 / v4
            v2 = v2 / v4
            v3 = v3 / v4
            local v5 = a4 and a4() or 0
            u36.AnchorPoint = v5 > 0 and Vector2.zero or Vector2.new(0, 1)
            v4 = false

            if v5 <= 0 then
                local UICorner = a2:FindFirstChildOfClass("UICorner")
                v4 = UICorner and UICorner:GetAttribute("keep") and UICorner or nil
            end

            local Offset = v4 and v4.BottomLeftRadius.Offset or 0
            u36.Position = UDim2.new(0, Offset - math.floor(v1 + 0.5), 1, (math.floor(v3 + v5 + 0.5)))
            u36.Size = UDim2.new(1, (math.floor(v1 + v2 + 0.5)) - Offset * 2, 0, 2)
        end
    end

    place()
    a1:connect(a2:GetPropertyChangedSignal("AbsoluteSize"), place)

    local UIPadding = a2:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        a1:connect(UIPadding.Changed, place)
    end

    if not a4 then
        a1:keepClear(a2, 4)
    end

    return u36, place
end

function u27.divider(a1, a2, a3) -- Line: 1636; upvalues: Theme (val)
    if not a2 then
        return nil
    end

    return a1:make(
        "Frame",
        {
            Name = "SkinDivider",
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.line,
            AnchorPoint = Vector2.new(0, 1),
            Position = a3 or UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = a2.ZIndex + 1,
            Parent = a2,
        }
    )
end

function u27.topZ(a1) -- Line: 1652
    local ZIndex = a1:IsA("GuiObject") and a1.ZIndex or 1

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and ZIndex < j.ZIndex then
            ZIndex = j.ZIndex
        end
    end

    return ZIndex
end

function u27.inner(a1, a2, a3) -- Line: 1662; upvalues: u27 (val)
    if not a2 then
        return
    end

    a1:set(a2, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
    a1:set(a2, "LineJoinMode", Enum.LineJoinMode.Miter)
    a1:set(a2, "ZIndex", (u27.topZ(a3 or a2.Parent)) + 1)
end

function u27.outline(a1, a2, a3, a4) -- Line: 1671; upvalues: Theme (val), u27 (val)
    if not a2 then
        return nil
    end

    local u19 = a1:make(
        "UIStroke",
        {
            Name = "SkinOutline",
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = a3 or Theme.accent,
            Thickness = a4 or 2,
        }
    )
    pcall(function() -- Line: 1681; upvalues: u19 (val), a2 (val), u27 (upval)
        u19.BorderStrokePosition = Enum.BorderStrokePosition.Inner
        local UICorner = a2:FindFirstChildOfClass("UICorner")
        u19.LineJoinMode = (UICorner and UICorner:GetAttribute("keep") and UICorner or nil)
            and Enum.LineJoinMode.Round
            or Enum.LineJoinMode.Miter
        u19.ZIndex = u27.topZ(a2) + 1
    end)

    u19.Parent = a2

    return u19
end

function u27.find(a1, a2, a3) -- Line: 1690
    local v1 = a2

    for i in string.gmatch(a3, "[^%.]+") do
        if not v1 then
            return nil
        end

        v1 = v1:FindFirstChild(i)
    end

    return v1
end

return u27