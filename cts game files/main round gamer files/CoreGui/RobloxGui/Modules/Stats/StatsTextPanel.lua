-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsTextPanel
-- Decompile time: 8.24 ms

local CoreGui = game:GetService("CoreGui")
game:GetService("CorePackages")

local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)

local DecoratedValueLabel = require(CoreGui.RobloxGui.Modules.Stats.DecoratedValueLabel)
local TextPanelTopMarginPix = StatsUtils.TextPanelTopMarginPix
local u34 = UDim2.new(0, StatsUtils.TextPanelLeftMarginPix, 0, TextPanelTopMarginPix)
local v1 = TextPanelTopMarginPix + StatsUtils.TextPanelTitleHeightY
local u42 = UDim2.new(0, StatsUtils.TextPanelLeftMarginPix, 0, v1)
v1 = v1 + StatsUtils.TextPanelLegendItemHeightY
local u50 = UDim2.new(0, StatsUtils.TextPanelLeftMarginPix, 0, v1)
v1 = v1 + StatsUtils.TextPanelLegendItemHeightY
local u58 = UDim2.new(0, StatsUtils.TextPanelLeftMarginPix, 0, v1)
local u66 = UDim2.new(1, -StatsUtils.TextPanelLeftMarginPix * 2, 0, StatsUtils.TextPanelTitleHeightY)
local u74 = UDim2.new(1, -StatsUtils.TextPanelLeftMarginPix * 2, 0, StatsUtils.TextPanelLegendItemHeightY)
local u75 = {}
u75.__index = u75

function u75.new(a1) -- Line: 59; upvalues: u75 (val), StatsUtils (val), u66 (val), u34 (val)
    local v1 = {}
    setmetatable(v1, u75)

    v1._statType = a1
    v1._frame = Instance.new("Frame")
    v1._frame.BackgroundTransparency = 1
    v1._frame.ZIndex = StatsUtils.TextZIndex
    v1._titleLabel = Instance.new("TextLabel")

    StatsUtils.StyleTextWidget(v1._titleLabel)

    v1._titleLabel.FontSize = StatsUtils.PanelTitleFontSize
    v1._titleLabel.Text = v1:_getTitle()
    v1._titleLabel.Parent = v1._frame
    v1._titleLabel.Size = u66
    v1._titleLabel.Position = u34
    v1._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    v1._titleLabel.TextYAlignment = Enum.TextYAlignment.Top

    v1:_addCurrentValueWidget()
    v1:_addTargetValueWidget()
    v1:_addAverageValueWidget()

    return v1
end

function u75._getTarget(a1) -- Line: 92
    if a1._performanceStats == nil then
        return 0
    end

    local v1 = a1._performanceStats:FindFirstChild(a1._statMaxName)

    if v1 == nil then
        return 0
    end

    return v1:GetValue()
end

function u75:_addCurrentValueWidget()
    -- Line: 108
    -- upvalues: DecoratedValueLabel (val), u74 (val), u42 (val), StatsUtils (val)
    self._currentValueWidget = DecoratedValueLabel.new(self._statType, "Current")
    self._currentValueWidget:PlaceInParent(self._frame, u74, u42)

    local DecorationFrame = self._currentValueWidget:GetDecorationFrame()
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Position = UDim2.new(0.5, -StatsUtils.OvalKeySize / 2, 0.5, -StatsUtils.OvalKeySize / 2)
    ImageLabel.Size = UDim2.new(0, StatsUtils.OvalKeySize, 0, StatsUtils.OvalKeySize)
    ImageLabel.Parent = DecorationFrame
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxasset://textures/ui/PerformanceStats/OvalKey.png"
    ImageLabel.BorderSizePixel = 0
    self._currentValueDecoration = ImageLabel
end

function u75:_addTargetValueWidget()
    -- Line: 129
    -- upvalues: DecoratedValueLabel (val), u74 (val), u50 (val), StatsUtils (val)
    self._targetValueWidget = DecoratedValueLabel.new(self._statType, "Target")
    self._targetValueWidget:PlaceInParent(self._frame, u74, u50)

    local DecorationFrame = self._targetValueWidget:GetDecorationFrame()
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Position = UDim2.new(0.5, -StatsUtils.TargetKeyWidth / 2, 0.5, -StatsUtils.TargetKeyHeight / 2)
    ImageLabel.Size = UDim2.new(0, StatsUtils.TargetKeyWidth, 0, StatsUtils.TargetKeyHeight)
    ImageLabel.Parent = DecorationFrame
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxasset://textures/ui/PerformanceStats/TargetKey.png"
end

function u75:_addAverageValueWidget()
    -- Line: 148
    -- upvalues: DecoratedValueLabel (val), u74 (val), u58 (val), StatsUtils (val)
    self._averageValueWidget = DecoratedValueLabel.new(self._statType, "Average")
    self._averageValueWidget:PlaceInParent(self._frame, u74, u58)

    local DecorationFrame = self._averageValueWidget:GetDecorationFrame()
    local Frame = Instance.new("Frame")
    Frame.Position = UDim2.new(0, 0, 0.5, -StatsUtils.GraphAverageLineTotalThickness / 2)
    Frame.Size = UDim2.new(1, 0, 0, StatsUtils.GraphAverageLineInnerThickness)
    Frame.Parent = DecorationFrame

    StatsUtils.StyleAverageLine(Frame)
end

function u75:_getTitle() -- Line: 165; upvalues: StatsUtils (val)
    return StatsUtils.TypeToName[self._statType]
end

function u75:PlaceInParent(a2, a3, a4) -- Line: 169
    self._frame.Position = a4
    self._frame.Size = a3
    self._frame.Parent = a2
end

function u75.SetStatsAggregator(a1, a2) -- Line: 176
    if a1._aggregator then
        a1._aggregator:RemoveListener(a1._listenerId)

        a1._listenerId = nil
        a1._aggregator = nil
    end

    a1._aggregator = a2
    a1:_refreshVisibility()
end

function u75.SetVisible(a1, a2) -- Line: 188
    a1._frame.Visible = a2
    a1:_refreshVisibility()
end

function u75:_shouldBeVisible() -- Line: 193; upvalues: StatsUtils (val)
    if StatsUtils.PerformanceStatsShouldBeVisible() then
        return self._frame.Visible
    end

    return false
end

function u75:_refreshVisibility() -- Line: 201
    if not self:_shouldBeVisible() then
        self:_stopListening()
        return
    end

    self:_startListening()
    self:_updateFromAggregator()
end

function u75.OnPerformanceStatsShouldBeVisibleChanged(a1) -- Line: 210
    a1:_refreshVisibility()
end

function u75:_stopListening() -- Line: 214
    if self._aggregator == nil or self._listenerId == nil then
        return
    end

    self._aggregator:RemoveListener(self._listenerId)

    self._listenerId = nil
end

function u75:_startListening() -- Line: 227
    if self._aggregator == nil or self._listenerId ~= nil then
        return
    end

    self._listenerId = self._aggregator:AddListener(function() -- Line: 236; upvalues: self (val)
        self:_updateFromAggregator()
    end)
end

function u75:_updateFromAggregator() -- Line: 241; upvalues: StatsUtils (val)
    local v1 = 0
    local v2 = 0
    local v3 = 0

    if self._aggregator ~= nil then
        v1 = self._aggregator:GetLatestValue()
        v2 = self._aggregator:GetAverage()
        v3 = self._aggregator:GetTarget()
    end

    self._currentValueWidget:SetValue(v1)
    self._targetValueWidget:SetValue(v3)
    self._averageValueWidget:SetValue(v2)

    self._currentValueDecoration.ImageColor3 = StatsUtils.GetColorForValue(v1, v3)
end

function u75:SetZIndex(a2) -- Line: 260
    self._frame.ZIndex = a2
    self._titleLabel.ZIndex = a2

    self._currentValueWidget:SetZIndex(a2)
    self._averageValueWidget:SetZIndex(a2)
end

return u75