-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsButton
-- Decompile time: 3.20 ms

local CoreGui = game:GetService("CoreGui")
local StyleWidgets = require(CoreGui.RobloxGui.Modules.StyleWidgets)
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local StatsMiniTextPanel = require(CoreGui.RobloxGui.Modules.Stats.StatsMiniTextPanel)
local StatsAnnotatedGraph = require(CoreGui.RobloxGui.Modules.Stats.StatsAnnotatedGraph)
local u33 = UDim2.new(0, 0, 0, 0)
local u40 = UDim2.new(0.5, 0, 1, -StyleWidgets.TabSelectionHeight)
local u46 = UDim2.new(0.5, 0, 0, 0)
local u53 = UDim2.new(0.5, 0, 1, -StyleWidgets.TabSelectionHeight)
local u54 = {}
u54.__index = u54

function u54.new(a1)
    -- Line: 30
    -- upvalues: u54 (val), StatsUtils (val), StatsMiniTextPanel (val), u40 (val), u33 (val), StatsAnnotatedGraph (val)
    -- upvalues: u53 (val), u46 (val), StyleWidgets (val)
    local v1 = {}
    setmetatable(v1, u54)

    v1._statType = a1
    v1._button = Instance.new("TextButton")
    v1._button.Name = "PS_Button"
    v1._button.Text = ""

    StatsUtils.StyleButton(v1._button)

    v1._textPanel = StatsMiniTextPanel.new(a1)
    v1._textPanel:PlaceInParent(v1._button, u40, u33)

    v1._graph = StatsAnnotatedGraph.new(a1, false)
    v1._graph:PlaceInParent(v1._button, u53, u46)
    v1._textPanel:SetZIndex(StatsUtils.TextZIndex)
    v1._graph:SetZIndex(StatsUtils.GraphZIndex)

    v1._tabSelection = StyleWidgets.MakeTabSelectionWidget(v1._button)
    v1._isSelected = false

    v1:_updateTabSelectionState()

    return v1
end

function u54:OnPerformanceStatsShouldBeVisibleChanged() -- Line: 63
    if self._graph then
        self._graph:OnPerformanceStatsShouldBeVisibleChanged()
    end

    if self._textPanel then
        self._textPanel:OnPerformanceStatsShouldBeVisibleChanged()
    end
end

function u54.SetToggleCallbackFunction(a1, a2) -- Line: 73
    a1._button.MouseButton1Click:connect(function() -- Line: 74; upvalues: a2 (val), a1 (val)
        a2(a1._statType)
    end)
end

function u54.SetSizeAndPosition(a1, a2, a3) -- Line: 79
    a1._button.Size = a2
    a1._button.Position = a3
end

function u54.SetIsSelected(a1, a2) -- Line: 84
    a1._isSelected = a2
    a1:_updateTabSelectionState()
end

function u54:_updateTabSelectionState() -- Line: 89
    self._tabSelection.Visible = self._isSelected
end

function u54.SetParent(a1, a2) -- Line: 93
    a1._button.Parent = a2
end

function u54:SetStatsAggregator(a2) -- Line: 97
    self._textPanel:SetStatsAggregator(a2)
    self._graph:SetStatsAggregator(a2)
end

return u54