-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsViewer
-- Decompile time: 4.29 ms

local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local StatsTextPanel = require(CoreGui.RobloxGui.Modules.Stats.StatsTextPanel)
local StatsAnnotatedGraph = require(CoreGui.RobloxGui.Modules.Stats.StatsAnnotatedGraph)
local u28 = UDim2.new(0, 0, 0, 0)
local u34 = UDim2.new(0.4, 0, 1, 0)
local u40 = UDim2.new(0.4, 0, 0, 0)
local u46 = UDim2.new(0.6, 0, 1, 0)
local u47 = {}
u47.__index = u47

function u47.new() -- Line: 31; upvalues: u47 (val), StatsUtils (val)
    local v1 = {}
    setmetatable(v1, u47)

    v1._frameImageLabel = Instance.new("ImageLabel")
    v1._frameImageLabel.Name = "PS_Viewer"
    v1._frameImageLabel.Image = "rbxasset://textures/ui/PerformanceStats/BackgroundRounded.png"
    v1._frameImageLabel.ScaleType = Enum.ScaleType.Slice
    v1._frameImageLabel.SliceCenter = Rect.new(10, 10, 22, 22)
    v1._frameImageLabel.BackgroundTransparency = 1
    v1._frameImageLabel.ImageColor3 = StatsUtils.NormalColor
    v1._frameImageLabel.ImageTransparency = StatsUtils.Transparency
    v1._textPanel = nil
    v1._statType = nil
    v1._graph = nil

    return v1
end

function u47:OnPerformanceStatsShouldBeVisibleChanged() -- Line: 51
    if self._graph then
        self._graph:OnPerformanceStatsShouldBeVisibleChanged()
    end

    if self._textPanel then
        self._textPanel:OnPerformanceStatsShouldBeVisibleChanged()
    end
end

function u47.GetIsVisible(a1) -- Line: 60
    return a1._frameImageLabel.Visible
end

function u47.GetStatType(a1) -- Line: 64
    return a1._statType
end

function u47.SetSizeAndPosition(a1, a2, a3) -- Line: 68
    a1._frameImageLabel.Size = a2
    a1._frameImageLabel.Position = a3
end

function u47.SetParent(a1, a2) -- Line: 73
    a1._frameImageLabel.Parent = a2
end

function u47:SetVisible(a2) -- Line: 77
    self._frameImageLabel.Visible = a2

    if self._graph then
        self._graph:SetVisible(a2)
    end

    if self._textPanel then
        self._textPanel:SetVisible(a2)
    end
end

function u47.SetStatType(a1, a2)
    -- Line: 89
    -- upvalues: StatsTextPanel (val), u34 (val), u28 (val), StatsAnnotatedGraph (val), u46 (val), u40 (val)
    -- upvalues: StatsUtils (val)
    a1._statType = a2
    a1._frameImageLabel:ClearAllChildren()

    if a1._textPanel then
        a1._textPanel:SetVisible(false)

        a1._textPanel = nil
    end

    a1._textPanel = StatsTextPanel.new(a2)
    a1._textPanel:PlaceInParent(a1._frameImageLabel, u34, u28)

    a1._graph = StatsAnnotatedGraph.new(a2, true)
    a1._graph:PlaceInParent(a1._frameImageLabel, u46, u40)
    a1._textPanel:SetZIndex(StatsUtils.TextZIndex)
    a1._graph:SetZIndex(StatsUtils.GraphZIndex)
    a1._graph:SetVisible(a1._frameImageLabel.Visible)
    a1._textPanel:SetVisible(a1._frameImageLabel.Visible)
    a1:_applyStatsAggregator()
end

function u47:_applyStatsAggregator() -- Line: 118
    if self._aggregator == nil then
        return
    end

    if self._textPanel then
        self._textPanel:SetStatsAggregator(self._aggregator)
    end

    if self._graph then
        self._graph:SetStatsAggregator(self._aggregator)
    end
end

function u47:SetStatsAggregator(a2) -- Line: 132
    self._aggregator = a2
    self:_applyStatsAggregator()
end

return u47