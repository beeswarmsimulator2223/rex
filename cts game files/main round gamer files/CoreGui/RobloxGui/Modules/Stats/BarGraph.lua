-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.BarGraph
-- Decompile time: 7.26 ms

local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 23; upvalues: u11 (val)
    local v1 = {}
    setmetatable(v1, u11)

    v1._barFrame = Instance.new("Frame")
    v1._barFrame.Name = "PS_BarFrame"
    v1._barFrame.BackgroundTransparency = 1
    v1._lineFrame = Instance.new("Frame")
    v1._lineFrame.Name = "PS_LineFrame"
    v1._lineFrame.BackgroundTransparency = 1
    v1._showExtras = a1
    v1._values = {}
    v1._bars = {}
    v1._average = 0
    v1._target = 0

    if v1._showExtras then
        v1:_addGraphTarget()
        v1:_addGraphAverage()
    end

    return v1
end

function u11.SetZIndex(a1, a2) -- Line: 53
    a1._barFrame.ZIndex = a2
    a1._lineFrame.ZIndex = a2 + 1

    if a1._showExtras then
        a1._targetLine.ZIndex = a1._lineFrame.ZIndex
        a1._averageLine.ZIndex = a1._lineFrame.ZIndex
    end
end

function u11.PlaceInParent(a1, a2, a3, a4) -- Line: 62
    a1._barFrame.Position = a4
    a1._barFrame.Size = a3
    a1._barFrame.Parent = a2
    a1._lineFrame.Position = a4
    a1._lineFrame.Size = a3
    a1._lineFrame.Parent = a2
end

function u11.SetAxisMax(a1, a2) -- Line: 71
    a1._axisMax = a2
end

function u11.SetValues(a1, a2) -- Line: 75
    a1._values = a2
end

function u11.SetAverage(a1, a2) -- Line: 79
    a1._average = a2
end

function u11.SetTarget(a1, a2) -- Line: 83
    a1._target = a2
    a1:_moveGraphTarget()
end

function u11:_updateBarCount(a2) -- Line: 90
    local v1 = {}
    local v2 = #self._bars

    for i = 1, v2 do
        if not (i <= v2) then
            self._bars[i].Destroy()
        else
            table.insert(v1, self._bars[i])
        end
    end

    for j = v2 + 1, a2 do
        table.insert(v1, (self:_makeNthBar(j)))
    end

    self._bars = v1
end

function u11.Render(a1) -- Line: 113
    local v1 = #a1._values
    a1:_updateBarCount(v1)

    for i, v in ipairs(a1._values) do
        a1:_updateBar(i, v, v1)
    end

    if a1._showExtras then
        a1:_moveGraphAverage()
    end
end

function u11:_addGraphTarget() -- Line: 128; upvalues: StatsUtils (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "TargetLine"
    ImageLabel.Size = UDim2.new(1, 0, 0, StatsUtils.GraphTargetLineInnerThickness)
    ImageLabel.Image = "rbxasset://textures/ui/PerformanceStats/TargetLine.png"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Parent = self._lineFrame
    ImageLabel.ZIndex = self._lineFrame.ZIndex
    ImageLabel.BorderSizePixel = 0

    ImageLabel.Changed:connect(function() -- Line: 140; upvalues: self (val)
        self:_updateTargetLineImageSize()
    end)

    self._targetLine = ImageLabel
    self:_updateTargetLineImageSize()
end

function u11:_updateTargetLineImageSize() -- Line: 148
    self._targetLine.ImageRectSize = self._targetLine.AbsoluteSize
end

function u11:_addGraphAverage() -- Line: 152; upvalues: StatsUtils (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "AverageLine"
    Frame.Size = UDim2.new(1, 0, 0, StatsUtils.GraphAverageLineInnerThickness)
    Frame.Parent = self._lineFrame
    Frame.ZIndex = self._lineFrame.ZIndex

    StatsUtils.StyleAverageLine(Frame)

    self._averageLine = Frame
end

function u11:_moveGraphTarget() -- Line: 166; upvalues: StatsUtils (val)
    if self._targetLine == nil then
        return
    end

    self._targetLine.Position = UDim2.new(0, 0, (self._axisMax - self._target) / self._axisMax, -StatsUtils.GraphTargetLineInnerThickness / 2)
end

function u11:_moveGraphAverage() -- Line: 177; upvalues: StatsUtils (val)
    if self._averageLine == nil then
        return
    end

    local v1 = math.min(self._average, self._axisMax)
    self._averageLine.Position = UDim2.new(0, 0, (self._axisMax - v1) / self._axisMax, -StatsUtils.GraphAverageLineTotalThickness / 2)
end

function u11:_makeNthBar(a2) -- Line: 192
    local v1 = a2 - 1
    local Frame = Instance.new("Frame")
    Frame.Name = string.format("Bar_%d", v1)
    Frame.Parent = self._barFrame
    Frame.ZIndex = self._barFrame.ZIndex
    Frame.BorderSizePixel = 0

    return Frame
end

function u11:_updateBar(a2, a3, a4) -- Line: 203; upvalues: StatsUtils (val)
    local v1 = self._bars[a2]
    local v2 = a2 - 1
    local v3 = math.max(0, (math.min(a3, self._axisMax)))
    v1.Position = UDim2.new(v2 / a4, 0, (self._axisMax - v3) / self._axisMax, 0)
    v1.Size = UDim2.new(1 / a4, 0, v3 / self._axisMax, 0)
    v1.BackgroundColor3 = StatsUtils.GetColorForValue(a3, self._target)
end

return u11