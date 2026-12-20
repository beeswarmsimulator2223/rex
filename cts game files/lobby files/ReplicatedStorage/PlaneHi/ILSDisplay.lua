-- Script path: game:GetService("ReplicatedStorage").PlaneHi.ILSDisplay
-- Decompile time: 25.84 ms

local v1, v2
local HudLine = require(((((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("HeliHi")):WaitForChild("HeliUI")):WaitForChild("HudLine"))
local u311 = {}
u311.__index = u311
local u312 = Color3.fromRGB(120, 255, 160)
local u313 = Color3.fromRGB(248, 196, 104)
local u314 = Color3.fromRGB(120, 200, 150)
local u315 = Color3.fromRGB(190, 210, 200)
local u316 = Color3.fromRGB(240, 120, 240)
local u317 = {-1, -0.5, 0.5, 1}
local u318 = {}
local u319 = {}

for k, v in pairs({
    ["0"] = {{0, 0, 1, 0, 1, 1, 0, 1, 0, 0}},
    ["1"] = {{0.5, 0, 0.5, 1}, {0.2, 0.8, 0.5, 1}},
    ["2"] = {{0, 1, 1, 1, 1, 0.5, 0, 0.5, 0, 0, 1, 0}},
    ["3"] = {{0, 1, 1, 1, 1, 0, 0, 0}, {0.2, 0.5, 1, 0.5}},
    ["4"] = {{0, 1, 0, 0.45, 1, 0.45}, {0.75, 1, 0.75, 0}},
    ["5"] = {{1, 1, 0, 1, 0, 0.5, 1, 0.5, 1, 0, 0, 0}},
    ["6"] = {{1, 1, 0, 1, 0, 0, 1, 0, 1, 0.5, 0, 0.5}},
    ["7"] = {{0, 1, 1, 1, 0.35, 0}},
    ["8"] = {{0, 0, 1, 0, 1, 1, 0, 1, 0, 0}, {0, 0.5, 1, 0.5}},
    ["9"] = {{1, 0.5, 0, 0.5, 0, 1, 1, 1, 1, 0, 0, 0}},
    L = {{0, 1, 0, 0, 1, 0}},
    C = {{1, 1, 0, 1, 0, 0, 1, 0}},
    R = {{0, 0, 0, 1, 1, 1, 1, 0.5, 0, 0.5}, {0.35, 0.5, 1, 0}},
}) do
    v1 = {}

    for i, i2 in ipairs(v) do
        v2 = #i2 - 2

        for j = 1, v2, 2 do
            table.insert(
                v1,
                {i2[j], i2[j + 1], i2[j + 2], i2[j + 3]}
            )
        end
    end

    u318[k] = v1
end

local function dot(a1, a2, a3) -- Line: 74; upvalues: u315 (val)
    local Frame = Instance.new("Frame")
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = u315
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(a2, a3)
    Frame.ZIndex = 5
    Frame.Parent = a1

    return Frame
end

function u311.new(a1, a2)
    -- Line: 85
    -- upvalues: u311 (val), HudLine (val), u312 (val), u314 (val), u316 (val), u315 (val)
    local Frame_2, Frame_3, gsDots, locDots
    local v1 = setmetatable(
        {},
        u311
    )
    v1._gateStep = 50 * (a2 or 3.57)
    local Frame = Instance.new("Frame")
    Frame.Name = "ILSSymbology"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.ZIndex = 4
    Frame.Visible = false
    Frame.Parent = a1
    v1.root = Frame
    v1.outline = {}

    for i = 1, 4 do
        v1.outline[i] = (HudLine.new(
            Frame,
            {thickness = 2, zIndex = 5, color = u312}
        ))
    end

    v1.centreline = HudLine.new(
        Frame,
        {thickness = 1, zIndex = 5, color = u314}
    )
    v1.paint = {}

    for j = 1, 16 do
        v1.paint[j] = (HudLine.new(
            Frame,
            {thickness = 2, zIndex = 5, color = u312}
        ))
    end

    v1.gates = {}

    for k = 1, 20 do
        v1.gates[k] = (HudLine.new(
            Frame,
            {thickness = 2, zIndex = 5, color = u314}
        ))
    end

    v1.route = {}
    v1.posts = {}

    for n = 1, 32 do
        v1.route[n] = (HudLine.new(
            Frame,
            {thickness = 2, zIndex = 5, color = u316}
        ))
    end

    for m = 1, 6 do
        v1.posts[m] = (HudLine.new(
            Frame,
            {thickness = 1, transparency = 0.5, zIndex = 5, color = u316}
        ))
    end

    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 1)
    TextLabel.Size = UDim2.fromOffset(160, 18)
    TextLabel.Font = Enum.Font.Code
    TextLabel.TextSize = 14
    TextLabel.TextColor3 = u316
    TextLabel.TextStrokeTransparency = 0.4
    TextLabel.Visible = false
    TextLabel.ZIndex = 6
    TextLabel.Parent = Frame
    v1.patternCall = TextLabel
    v1.locDots = {}
    v1.gsDots = {}

    for i5 = 1, 4 do
        locDots = v1.locDots
        Frame_2 = Instance.new("Frame")
        Frame_2.BorderSizePixel = 0
        Frame_2.BackgroundColor3 = u315
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.Size = UDim2.fromOffset(5, 5)
        Frame_2.ZIndex = 5
        Frame_2.Parent = Frame
        locDots[i5] = Frame_2
        gsDots = v1.gsDots
        Frame_3 = Instance.new("Frame")
        Frame_3.BorderSizePixel = 0
        Frame_3.BackgroundColor3 = u315
        Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_3.Size = UDim2.fromOffset(5, 5)
        Frame_3.ZIndex = 5
        Frame_3.Parent = Frame
        gsDots[i5] = Frame_3
    end

    local Frame_4 = Instance.new("Frame")
    Frame_4.BorderSizePixel = 0
    Frame_4.BackgroundColor3 = u315
    Frame_4.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_4.Size = UDim2.fromOffset(1, 16)
    Frame_4.ZIndex = 5
    Frame_4.Parent = Frame
    v1.locCentre = Frame_4
    local Frame_5 = Instance.new("Frame")
    Frame_5.BorderSizePixel = 0
    Frame_5.BackgroundColor3 = u315
    Frame_5.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_5.Size = UDim2.fromOffset(16, 1)
    Frame_5.ZIndex = 5
    Frame_5.Parent = Frame
    v1.gsCentre = Frame_5
    v1.locNeedle = HudLine.new(
        Frame,
        {thickness = 3, zIndex = 6, color = u312}
    )
    v1.gsNeedle = HudLine.new(
        Frame,
        {thickness = 3, zIndex = 6, color = u312}
    )

    return v1
end

function u311:_layout(a2, a3) -- Line: 149; upvalues: u317 (val)
    local v1
    local v2 = a3 + 168
    local v3 = a2 + 250

    for i, v in ipairs(u317) do
        v1 = self.locDots[i]
        v1.Position = UDim2.fromOffset(a2 + v * 96, v2)
        v1 = self.gsDots[i]
        v1.Position = UDim2.fromOffset(v3, a3 + v * 96)
    end

    self.locCentre.Position = UDim2.fromOffset(a2, v2)
    self.gsCentre.Position = UDim2.fromOffset(v3, a3)
end

function u311:_glyph(a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 159; upvalues: u318 (val), u319 (val)
    local v1, v2, v3, v4
    local _hinge = self._hinge
    local _block = self._block
    local _tc = self._tc
    local _ts = self._ts
    local _ipairs = ipairs
    local v5 = u318[a4] or u319
    local v6, v7, v8, v9, v10, v11, v12, v13 = a9, self, a8, a6, a7, a5, a2, a3

    for i, v in _ipairs(v5) do
        v6 = v6 + 1
        v1 = v7.paint[v6]

        if not v1 then
            return v6 - 1
        end

        v2 = _block - (v9 + v[2] * v8)
        v3 = _block - (v9 + v[4] * v8)
        v4 = v13:WorldToScreenPoint((v12:RunwayPoint(v11 + v[1] * v10, _hinge - v2 * _tc, -v2 * _ts)))
        v2 = v13:WorldToScreenPoint((v12:RunwayPoint(v11 + v[3] * v10, _hinge - v3 * _tc, -v3 * _ts)))

        if not (0 < v4.Z) or not (0 < v2.Z) then
            v1:SetVisible(false)
        else
            v7:_seg(v1, Vector2.new(v4.X, v4.Y), (Vector2.new(v2.X, v2.Y)))
        end
    end

    return v6
end

function u311:_paintDesignator(a2, a3, a4) -- Line: 178
    local v1 = a2:GetHalfWidth() * 2
    local v2 = v1 * 0.4
    local v3 = v1 * 1.15
    local v4 = v1 * 0.12
    local v5 = v3 + (a4.side and v3 + v1 * 0.2 or 0)
    local v6 = -v1 * 3
    local v7 = a3.CFrame.Position - (a2:RunwayPoint(0, v6))
    v7 = math.rad((math.clamp(90 - (math.deg((math.atan2(v7.Y, (Vector2.new(v7.X, v7.Z)).Magnitude)))), 0, 90)))
    self._hinge = v6
    self._block = v5
    local v8 = math.cos(v7)
    local v9 = math.sin(v7)
    self._tc = v8
    self._ts = v9
    v8 = 0
    v9 = 0

    if a4.side then
        v9 = self:_glyph(a2, a3, a4.side, -v2 * 0.5, v8, v2, v3, v9)
        v8 = v8 + (v3 + v1 * 0.2)
    end

    v7 = a4.number or ""
    local v10 = #v7
    v6 = -(v10 * v2 + (v10 - 1) * v4) * 0.5

    for i = 1, v10 do
        v9 = self:_glyph(a2, a3, string.sub(v7, i, i), v6, v8, v2, v3, v9)
        v6 = v6 + (v2 + v4)
    end

    return v9
end

local function clipEdge(a1, a2, a3, a4) -- Line: 210
    if a1 == 0 then
        if a2 < 0 then
            return nil
        end

        return a3, a4
    end

    local v1 = a2 / a1

    if a1 < 0 then
        if a4 < v1 then
            return nil
        end

        if a3 < v1 then
            return v1, a4
        end

        return a3, a4
    end

    if v1 < a3 then
        return nil
    end

    if v1 < a4 then
        a4 = v1
    end

    return a3, a4
end

function u311:_seg(a2, a3, a4) -- Line: 226
    local v1, v2
    local X = a3.X
    local Y = a3.Y
    local v3 = a4.X - X
    local v4 = a4.Y - Y
    local v5 = self._vw + 40
    local v6 = self._vh + 40
    local v7 = -v3
    local v8 = X - -40
    local v9 = 0
    local v10 = 1

    if v7 ~= 0 then
        local v11 = v8 / v7

        if not (v7 < 0) then
            if not (v11 < v9) then
                if v11 < v10 then
                    v10 = v11
                end

                v1 = v9
                v2 = v10
            else
                v1 = nil
                v2 = nil
            end
        elseif not (v10 < v11) then
            if v9 < v11 then
                v9 = v11
            end

            v1 = v9
            v2 = v10
        else
            v1 = nil
            v2 = nil
        end
    elseif not (v8 < 0) then
        v1 = v9
        v2 = v10
    else
        v1 = nil
        v2 = nil
    end

    local v12 = v1
    local v13 = v2

    if v12 then
        v7 = v5 - X
        v8 = v12
        v9 = v13

        if v3 ~= 0 then
            v10 = v7 / v3

            if not (v3 < 0) then
                if not (v10 < v8) then
                    if v10 < v9 then
                        v9 = v10
                    end

                    v1 = v8
                    v2 = v9
                else
                    v1 = nil
                    v2 = nil
                end
            elseif not (v9 < v10) then
                if v8 < v10 then
                    v8 = v10
                end

                v1 = v8
                v2 = v9
            else
                v1 = nil
                v2 = nil
            end
        elseif not (v7 < 0) then
            v1 = v8
            v2 = v9
        else
            v1 = nil
            v2 = nil
        end

        v12 = v1
        v13 = v2
    end

    if v12 then
        v7 = -v4
        v8 = Y - -40
        v9 = v12
        v10 = v13

        if v7 ~= 0 then
            v5 = v8 / v7

            if not (v7 < 0) then
                if not (v5 < v9) then
                    if v5 < v10 then
                        v10 = v5
                    end

                    v1 = v9
                    v2 = v10
                else
                    v1 = nil
                    v2 = nil
                end
            elseif not (v10 < v5) then
                if v9 < v5 then
                    v9 = v5
                end

                v1 = v9
                v2 = v10
            else
                v1 = nil
                v2 = nil
            end
        elseif not (v8 < 0) then
            v1 = v9
            v2 = v10
        else
            v1 = nil
            v2 = nil
        end

        v12 = v1
        v13 = v2
    end

    if v12 then
        v7 = v6 - Y
        v8 = v12
        v9 = v13

        if v4 ~= 0 then
            local v14 = v7 / v4

            if not (v4 < 0) then
                if not (v14 < v8) then
                    if v14 < v9 then
                        v9 = v14
                    end

                    v1 = v8
                    v2 = v9
                else
                    v1 = nil
                    v2 = nil
                end
            elseif not (v9 < v14) then
                if v8 < v14 then
                    v8 = v14
                end

                v1 = v8
                v2 = v9
            else
                v1 = nil
                v2 = nil
            end
        elseif not (v7 < 0) then
            v1 = v8
            v2 = v9
        else
            v1 = nil
            v2 = nil
        end

        v12 = v1
        v13 = v2
    end

    if not v12 then
        a2:SetVisible(false)
        return
    end

    a2:Update(Vector2.new(X + v12 * v3, Y + v12 * v4), (Vector2.new(X + v13 * v3, Y + v13 * v4)))
end

function u311:_drawGates(a2, a3, a4) -- Line: 242
    local _gateCorners, v1, v2, v3, v4, v5, v6, v7
    local v8 = 0
    local _gateStep = self._gateStep
    local v9 = math.min(math.ceil(a4 / _gateStep) - 1, (math.floor((a2:GetFinalLength()) / _gateStep)))
    local v10, v11 = a2, self

    for i = v9, (math.max(1, v9 - 5 + 1)), -1 do
        v1 = i * _gateStep
        v2, v3, v4 = v10:GateAt(v1)
        _gateCorners = v11._gateCorners

        if not _gateCorners then
            v11._gateCorners = (table.create(4))
        end

        _gateCorners[1] = (v7:WorldToScreenPoint((v10:RunwayPoint(-v3, -v1, v2 - v4))))
        _gateCorners[2] = (v7:WorldToScreenPoint((v10:RunwayPoint(v3, -v1, v2 - v4))))
        _gateCorners[3] = (v7:WorldToScreenPoint((v10:RunwayPoint(v3, -v1, v2 + v4))))
        _gateCorners[4] = (v7:WorldToScreenPoint((v10:RunwayPoint(-v3, -v1, v2 + v4))))

        for j = 1, 4 do
            v8 = v8 + 1
            v5 = _gateCorners[j]
            v6 = _gateCorners[j % 4 + 1]

            if not (0 < v5.Z) or not (0 < v6.Z) then
                v11.gates[v8]:SetVisible(false)
            else
                v11:_seg(v11.gates[v8], Vector2.new(v5.X, v5.Y), (Vector2.new(v6.X, v6.Y)))
            end
        end
    end

    return v8
end

function u311:_drawClipped(a2, a3, a4, a5, a6, a7) -- Line: 274
    local v1 = (a6 - a4):Dot(a5)
    local v2 = (a7 - a4):Dot(a5)

    if v1 < 0.5 and v2 < 0.5 then
        a2:SetVisible(false)
        return
    end

    local v3 = a6
    local v4 = a7

    if v1 < 0.5 then
        v3 = a6 + (a7 - a6) * ((0.5 - v1) / (v2 - v1))
    end

    if v2 < 0.5 then
        v4 = a7 + (a6 - a7) * ((0.5 - v2) / (v1 - v2))
    end

    local v5 = a3:WorldToScreenPoint(v3)
    local v6 = a3:WorldToScreenPoint(v4)

    self:_seg(a2, Vector2.new(v5.X, v5.Y), (Vector2.new(v6.X, v6.Y)))
end

function u311:_drawPattern(a2, a3) -- Line: 287
    local CFrame = a2.CFrame
    local Position = CFrame.Position
    local LookVector = CFrame.LookVector
    local path = a3.path
    local posts = a3.posts
    local v1 = math.min(#path - 1, 32)

    for i = 1, 32 do
        if not (i <= v1) then
            self.route[i]:SetVisible(false)
        else
            self:_drawClipped(self.route[i], a2, Position, LookVector, path[i], path[i + 1])
        end
    end

    for j = 1, 6 do
        v1 = posts[j]

        if not v1 then
            self.posts[j]:SetVisible(false)
        else
            self:_drawClipped(self.posts[j], a2, Position, LookVector, v1[1], v1[2])
        end
    end

    local v2 = a2:WorldToScreenPoint(path[1])

    if not (0 < v2.Z) then
        self.patternCall.Visible = false
        return
    end

    local v3 = ("ENTER %d M"):format(a3.altM)

    if self.patternCall.Text ~= v3 then
        self.patternCall.Text = v3
    end

    self.patternCall.Position = UDim2.fromOffset(v2.X, v2.Y - 4)
    self.patternCall.Visible = true
end

function u311:Update(a2) -- Line: 319; upvalues: u313 (val), u312 (val)
    local v1

    if not self.root then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    if not a2:IsActive() then
        self.root.Visible = false
        return
    end

    self.root.Visible = true
    local Dev = a2:GetDev()
    local ViewportSize = CurrentCamera.ViewportSize
    local v2 = ViewportSize.X * 0.5
    local v3 = ViewportSize.Y * 0.5
    local X = ViewportSize.X
    local Y = ViewportSize.Y
    self._vw = X
    self._vh = Y

    if ViewportSize ~= self._vp then
        self._vp = ViewportSize
        self:_layout(v2, v3)
    end

    local v4 = a2:GetOutline()
    local _pts = self._pts

    if not _pts then
        self._pts = (table.create(4))
    end

    local v5 = true

    for i = 1, 4 do
        v1 = CurrentCamera:WorldToScreenPoint(v4[i])

        if v1.Z <= 0 then
            v5 = false
            break
        end

        _pts[i] = (Vector2.new(v1.X, v1.Y))
    end

    v4 = 0

    if not v5 then
        self.outline[1]:SetVisible(false)
        self.outline[2]:SetVisible(false)
        self.outline[3]:SetVisible(false)
        self.outline[4]:SetVisible(false)
        self.centreline:SetVisible(false)
    else
        self:_seg(self.outline[1], _pts[1], _pts[2])
        self:_seg(self.outline[2], _pts[2], _pts[3])
        self:_seg(self.outline[3], _pts[3], _pts[4])
        self:_seg(self.outline[4], _pts[4], _pts[1])
        self:_seg(self.centreline, (_pts[1] + _pts[2]) * 0.5, (_pts[3] + _pts[4]) * 0.5)

        v4 = self:_paintDesignator(a2, CurrentCamera, Dev)
    end

    for j = v4 + 1, 16 do
        self.paint[j]:SetVisible(false)
    end

    v5 = Dev.gates and self:_drawGates(a2, CurrentCamera, Dev.distance) or 0

    for k = v5 + 1, 20 do
        self.gates[k]:SetVisible(false)
    end

    local Pattern = a2:GetPattern()

    if not Pattern then
        for i2, v in ipairs(self.route) do
            v:SetVisible(false)
        end

        for i3, n in ipairs(self.posts) do
            n:SetVisible(false)
        end

        self.patternCall.Visible = false
    else
        self:_drawPattern(CurrentCamera, Pattern)
    end

    local v6 = v3 + 168
    self.locNeedle:UpdateBar(Vector2.new(v2 + Dev.locDots * 0.5 * 96, v6), 54, 90)
    self.locNeedle:SetColor(Dev.locPegged and u313 or u312)

    if not Dev.gsUsable then
        self.gsNeedle:SetVisible(false)
        return
    end

    self.gsNeedle:UpdateBar(Vector2.new(v2 + 250, v3 + Dev.gsDots * 0.5 * 96), 54, 0)
    self.gsNeedle:SetColor(Dev.gsPegged and u313 or u312)
end

function u311:Destroy() -- Line: 403
    if self.root then
        self.root:Destroy()

        self.root = nil
    end
end

return u311