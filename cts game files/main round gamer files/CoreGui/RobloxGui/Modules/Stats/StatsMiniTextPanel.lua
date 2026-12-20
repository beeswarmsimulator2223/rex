-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsMiniTextPanel
-- Decompile time: 4.22 ms

local u5 = UDim2.new(0, 10, 0.15, 0)
local u11 = UDim2.new(1, -20, 0.4, 0)
local u17 = UDim2.new(0, 10, 0.55, 0)
local u23 = UDim2.new(1, -20, 0.3, 0)
local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)

require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)

local u41 = {}
u41.__index = u41

function u41.new(a1) -- Line: 43; upvalues: u41 (val), StatsUtils (val), u11 (val), u5 (val), u23 (val), u17 (val)
    local v1 = {}
    setmetatable(v1, u41)

    v1._statType = a1
    v1._frame = Instance.new("Frame")
    v1._frame.Name = "StatsMiniTextPanelClass"
    v1._frame.BackgroundTransparency = 1
    v1._frame.ZIndex = StatsUtils.TextZIndex
    v1._titleLabel = Instance.new("TextLabel")
    v1._titleLabel.Name = "TitleLabel"
    v1._valueLabel = Instance.new("TextLabel")
    v1._valueLabel.Name = "ValueLabel"

    StatsUtils.StyleTextWidget(v1._titleLabel)
    StatsUtils.StyleTextWidget(v1._valueLabel)

    v1._titleLabel.FontSize = StatsUtils.MiniPanelTitleFontSize
    v1._titleLabel.Text = v1:_getTitle()
    v1._titleLabel.Parent = v1._frame
    v1._titleLabel.Size = u11
    v1._titleLabel.Position = u5
    v1._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    v1._valueLabel.FontSize = StatsUtils.MiniPanelValueFontSize
    v1._valueLabel.Text = "0"
    v1._valueLabel.Parent = v1._frame
    v1._valueLabel.Size = u23
    v1._valueLabel.Position = u17
    v1._valueLabel.TextXAlignment = Enum.TextXAlignment.Left

    return v1
end

function u41.SetZIndex(a1, a2) -- Line: 80
    a1._frame.ZIndex = a2
    a1._titleLabel.ZIndex = a2
    a1.ZIndex = a2
end

function u41:_getTitle() -- Line: 86; upvalues: StatsUtils (val)
    return StatsUtils.TypeToShortName[self._statType]
end

function u41.PlaceInParent(a1, a2, a3, a4) -- Line: 90
    a1._frame.Position = a4
    a1._frame.Size = a3
    a1._frame.Parent = a2
end

function u41.SetStatsAggregator(a1, a2) -- Line: 96
    if a1._aggregator then
        a1._aggregator:RemoveListener(a1._listenerId)

        a1._listenerId = nil
        a1._aggregator = nil
    end

    a1._aggregator = a2
    a1:_refreshVisibility()
end

function u41.SetVisible(a1, a2) -- Line: 108
    a1.frame.Visible = a2
    a1:_refreshVisibility()
end

function u41:_shouldBeVisible() -- Line: 113; upvalues: StatsUtils (val)
    if StatsUtils.PerformanceStatsShouldBeVisible() then
        return self._frame.Visible
    end

    return false
end

function u41:_refreshVisibility() -- Line: 122
    if not self:_shouldBeVisible() then
        self:_stopListening()
        return
    end

    self:_startListening()
    self:_updateFromAggregator()
end

function u41:_stopListening() -- Line: 131
    if self._aggregator == nil or self._listenerId == nil then
        return
    end

    self._aggregator:RemoveListener(self._listenerId)

    self._listenerId = nil
end

function u41:_startListening() -- Line: 144
    if self._aggregator == nil or self._listenerId ~= nil then
        return
    end

    self._listenerId = self._aggregator:AddListener(function() -- Line: 153; upvalues: self (val)
        self:_updateFromAggregator()
    end)
end

function u41.OnPerformanceStatsShouldBeVisibleChanged(a1) -- Line: 158
    a1:_refreshVisibility()
end

function u41:_updateFromAggregator() -- Line: 162; upvalues: StatsUtils (val)
    local v1 = if self._aggregator == nil then 0 else self._aggregator:GetLatestValue()
    self._valueLabel.Text = StatsUtils.FormatTypedValue(v1, self._statType)
end

return u41