-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HeliUI.ClimbIndicator
-- Decompile time: 10.15 ms

local u0 = {}
u0.__index = u0
local u3 = utf8.char(9654)
local u6 = utf8.char(9664)

function u0.new(a1, a2) -- Line: 27; upvalues: u0 (val), u3 (val); types: a1: userdata, a2: table?
    local v1
    local v2 = setmetatable(
        {},
        u0
    )
    local v3 = a2 or {}
    v2._range = v3.range or 20
    v2._minorStep = v3.minorStep or 5
    v2._majorStep = v3.majorStep or 10
    v2._heightFraction = v3.heightFraction or 0.5
    v2._rightFraction = v3.rightFraction or 0.07
    v2._accelRange = v3.accelRange or 10
    v2._accelHeightFraction = v3.accelHeightFraction or 0.25
    v2._zeroThreshold = v3.zeroThreshold or 0.05
    local color = v3.color or Color3.fromRGB(255, 255, 255)
    v2._color = color
    local accelUpColor = v3.accelUpColor or Color3.fromRGB(0, 255, 0)
    v2._accelUpColor = accelUpColor
    local accelDownColor = v3.accelDownColor or Color3.fromRGB(255, 60, 60)
    v2._accelDownColor = accelDownColor
    v2._mirror = v3.mirror == true
    v2._scale = v3.scale or 1
    v2._textScale = v3.textScale or 1
    v2._trendThicknessScale = v3.trendThicknessScale or 1
    local Frame = Instance.new("Frame")
    Frame.Name = "ClimbIndicator"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Parent = a1
    v2._root = Frame
    v2._spine = v2:_mkFrame("Spine")
    v2._ticks = {}
    v3 = math.floor(v2._range / v2._minorStep + 0.0001)

    for i = -v3, v3 do
        v1 = i * v2._minorStep
        table.insert(
            v2._ticks,
            {
                value = v1,
                frame = v2:_mkFrame("Tick"),
                major = (math.abs(v1)) % v2._majorStep < 0.0001,
            }
        )
    end

    v2._arrow = v2:_mkLabel(u3)
    v2._readout = v2:_mkLabel("0.0")
    v2._readout.TextXAlignment = Enum.TextXAlignment.Right
    v2._accelBar = v2:_mkFrame("AccelBar")

    return v2
end

function u0:_mkFrame(a2) -- Line: 75; types: self: table, a2: string
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = self._color
    Frame.Parent = self._root

    return Frame
end

function u0:_mkLabel(a2) -- Line: 85; types: self: table, a2: string
    local TextLabel = Instance.new("TextLabel")
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = Enum.Font.GothamMedium
    TextLabel.Text = a2
    TextLabel.TextColor3 = self._color
    TextLabel.Parent = self._root

    return TextLabel
end

function u0.Update(a1, a2, a3, a4)
    -- Line: 96
    -- upvalues: u6 (val), u3 (val)
    -- types: a1: table, a2: number, a3: number?, a4: number?
    local AbsoluteSize = a1._root.AbsoluteSize

    if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
        local v1
        a1._root.Visible = true
        local Y = AbsoluteSize.Y
        local _scale = a1._scale
        local v2 = if not a1._mirror then -1 else 1
        local v3 = Y * 0.5 + 540
        local v4 = v3 * 0.004 * _scale
        local u278 = v3 * a1._heightFraction * 0.5 * _scale
        local u281 = Y * 0.5
        local v5 = a4 or AbsoluteSize.X - Y * a1._rightFraction
        local v6 = math.max(1, (math.round(v3 * 0.0025 * _scale)))

        local function yFor(a1_2) -- Line: 113; upvalues: u281 (val), a1 (val), u278 (val); types: a1_2: number
            return u281 - a1_2 / a1._range * u278
        end

        a1._spine.Size = UDim2.fromOffset(v6, u278 * 2)
        a1._spine.Position = UDim2.fromOffset(v5, u281)
        local v7 = v3 * 0.015 * _scale
        local v8 = v3 * 0.03 * _scale
        local _ticks = a1._ticks
        local v9 = nil
        local v10 = nil
        local v11, v12 = a2, a3

        for i, j in _ticks, v9, v10 do
            v1 = j.major and v8 or v7
            j.frame.Size = UDim2.fromOffset(v1, v6)
            j.frame.Position = UDim2.fromOffset(v5 + v2 * v1 * 0.5, u281 - j.value / a1._range * u278)
        end

        local v13 = u281
            - math.clamp(v11, -a1._range, a1._range) / a1._range * u278
        v7 = v3 * 0.035 * _scale * a1._textScale
        local v14 = v5 + v2 * (v8 + v7 * 0.5 + v4)
        a1._arrow.Text = if not (v2 > 0) then u3 else u6
        a1._arrow.TextSize = v7
        a1._arrow.Size = UDim2.fromOffset(v7, v7)
        a1._arrow.Position = UDim2.fromOffset(v14, v13)
        v8 = v3 * 0.03 * _scale * a1._textScale
        v9 = v8 * 4
        a1._readout.TextSize = v8
        a1._readout.Size = UDim2.fromOffset(v9, v8 * 1.2)
        a1._readout.Position = UDim2.fromOffset(v14 + v2 * (v7 * 0.5 + v4 + v9 * 0.5), v13)
        a1._readout.TextXAlignment = if not (v2 > 0) then
            Enum.TextXAlignment.Right
        else
            Enum.TextXAlignment.Left

        if not ((math.abs(v11)) <= a1._zeroThreshold) then
            a1._readout.Text = string.format("%+.1f", v11)
        else
            a1._readout.Text = "0.0"
        end

        v13 = (math.clamp((v12 or 0) / a1._accelRange, -1, 1))
            * (v3 * a1._accelHeightFraction * _scale)
        v9 = math.max(1, (math.round(v6 * a1._trendThicknessScale)))
        v8 = v5 - v2 * (v6 * 0.5 + v4 + v9 * 0.5)
        a1._accelBar.Size = UDim2.fromOffset(v9, (math.abs(v13)))
        a1._accelBar.Position = UDim2.fromOffset(v8, u281 - v13 * 0.5)
        local _accelBar_3 = a1._accelBar
        local _accelUpColor = if not (v13 >= 0) then a1._accelDownColor else a1._accelUpColor
        _accelBar_3.BackgroundColor3 = _accelUpColor
        a1._accelBar.Visible = 1 <= (math.abs(v13))
    end
end

function u0.SetVisible(a1, a2) -- Line: 160; types: a1: table, a2: boolean
    a1._root.Visible = a2
end

function u0:Destroy() -- Line: 164
    if self._root then
        self._root:Destroy()

        self._root = nil
    end
end

return u0