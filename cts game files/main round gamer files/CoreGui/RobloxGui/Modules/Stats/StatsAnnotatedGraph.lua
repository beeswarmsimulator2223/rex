-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsAnnotatedGraph
-- Decompile time: 5.42 ms

local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local BarGraph = require(CoreGui.RobloxGui.Modules.Stats.BarGraph)
local u17 = {}
u17.__index = u17

function u17.new(a1, a2) -- Line: 24; upvalues: u17 (val), StatsUtils (val), BarGraph (val)
    local v1 = {}
    setmetatable(v1, u17)

    v1._statType = a1
    v1._statMaxName = StatsUtils.StatMaxNames[a1]
    v1._isMaximized = a2
    v1._values = {}
    v1._average = 0
    v1._target = 0
    v1._axisMax = 0
    v1._frame = Instance.new("Frame")
    v1._frame.Name = "PS_AnnotatedGraph"
    v1._frame.BackgroundTransparency = 1
    v1._frame.ZIndex = StatsUtils.GraphZIndex
    v1._topLabel = Instance.new("TextLabel")
    v1._topLabel.Name = "PS_TopAxisLabel"
    v1._topLabel.Parent = v1._frame
    v1._topLabel.TextXAlignment = Enum.TextXAlignment.Left
    v1._topLabel.TextYAlignment = Enum.TextYAlignment.Top
    v1._topLabel.FontSize = StatsUtils.PanelGraphFontSize
    v1._bottomLabel = Instance.new("TextLabel")
    v1._bottomLabel.Name = "PS_BottomAxisLabel"
    v1._bottomLabel.Parent = v1._frame
    v1._bottomLabel.TextXAlignment = Enum.TextXAlignment.Left
    v1._bottomLabel.TextYAlignment = Enum.TextYAlignment.Bottom
    v1._bottomLabel.FontSize = StatsUtils.PanelGraphFontSize
    v1._graph = BarGraph.new(a2)

    StatsUtils.StyleTextWidget(v1._topLabel)
    StatsUtils.StyleTextWidget(v1._bottomLabel)
    v1:_layoutElements()

    return v1
end

function u17:SetZIndex(a2) -- Line: 71
    self._frame.ZIndex = a2
    self._topLabel.ZIndex = a2
    self._bottomLabel.ZIndex = a2

    self._graph:SetZIndex(a2)
end

function u17:_layoutElements() -- Line: 78
    local v1

    if not self._isMaximized then
        v1 = 0
        self._topLabel.Visible = false
        self._bottomLabel.Visible = false
    else
        v1 = 30
        self._topLabel.Visible = true
        self._bottomLabel.Visible = true
    end

    local v2 = UDim2.new(0, 10, 0, 10)
    local v3 = UDim2.new(1, -(20 + v1), 1, -20)
    local v4 = UDim2.new(1, -(10 + v1), 0, 10)
    local v5 = UDim2.new(0, v1, 0.333, -20)
    local v6 = UDim2.new(1, -(10 + v1), 0.666, 10)
    local v7 = UDim2.new(0, v1, 0.333, -20)
    self._topLabel.Size = v5
    self._topLabel.Position = v4
    self._bottomLabel.Size = v7
    self._bottomLabel.Position = v6

    self._graph:PlaceInParent(self._frame, v3, v2)
end

function u17:PlaceInParent(a2, a3, a4) -- Line: 108
    self._frame.Position = a4
    self._frame.Size = a3
    self._frame.Parent = a2
end

function u17._getTarget(a1) -- Line: 114
    if a1._performanceStats == nil then
        return 0
    end

    local v1 = a1._performanceStats:FindFirstChild(a1._statMaxName)

    if v1 == nil then
        return 0
    end

    return v1:GetValue()
end

function u17:_render() -- Line: 128
    self._graph:SetAxisMax(self._axisMax)
    self._graph:SetValues(self._values)
    self._graph:SetAverage(self._average)
    self._graph:SetTarget(self._target)
    self._graph:Render()

    self._topLabel.Text = string.format("%.2f", self._axisMax)
    self._bottomLabel.Text = string.format("%.2f", 0)
end

function u17:_calculateAxisMax() -- Line: 140
    local v1 = self._target * 2
    local v2 = self:_recursiveGetOrderOfMagnitude(1, v1)
    self._axisMax = math.floor(0.5 + v1 / v2) * v2
end

function u17.SetStatsAggregator(a1, a2) -- Line: 150
    if a1._aggregator then
        a1._aggregator:RemoveListener(a1._listenerId)

        a1._listenerId = nil
        a1._aggregator = nil
    end

    a1._aggregator = a2
    a1:_refreshVisibility()
end

function u17:_stopListening() -- Line: 162
    if self._aggregator == nil or self._listenerId == nil then
        return
    end

    self._aggregator:RemoveListener(self._listenerId)

    self._listenerId = nil
end

function u17:_startListening() -- Line: 175
    if self._aggregator == nil or self._listenerId ~= nil then
        return
    end

    self._listenerId = self._aggregator:AddListener(function() -- Line: 184; upvalues: self (val)
        self:_updateValuesAndRender()
    end)
end

function u17:_shouldBeVisible() -- Line: 189; upvalues: StatsUtils (val)
    if StatsUtils.PerformanceStatsShouldBeVisible() then
        return self._frame.Visible
    end

    return false
end

function u17.SetVisible(a1, a2) -- Line: 197
    a1._frame.Visible = a2
    a1:_refreshVisibility()
end

function u17:_refreshVisibility() -- Line: 202
    if not self:_shouldBeVisible() then
        self:_stopListening()
        return
    end

    self:_startListening()
    self:_updateValuesAndRender()
end

function u17.OnPerformanceStatsShouldBeVisibleChanged(a1) -- Line: 211
    a1:_refreshVisibility()
end

function u17:_recursiveGetOrderOfMagnitude(a2, a3) -- Line: 215
    if a3 < a2 then
        return self:_recursiveGetOrderOfMagnitude(a2 / 10, a3)
    end

    if a3 <= a2 * 10 then
        return a2
    end

    return self:_recursiveGetOrderOfMagnitude(a2 * 10, a3)
end

function u17:_updateValuesAndRender() -- Line: 227
    self._values = {}
    self._average = 0
    self._target = 0

    if self._aggregator ~= nil then
        self._values = self._aggregator:GetValues()
        self._average = self._aggregator:GetAverage()
        self._target = self._aggregator:GetTarget()
    end

    self:_calculateAxisMax()
    self:_render()
end

return u17