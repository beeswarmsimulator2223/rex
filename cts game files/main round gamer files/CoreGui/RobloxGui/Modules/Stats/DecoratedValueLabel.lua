-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.DecoratedValueLabel
-- Decompile time: 3.46 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)

require(CorePackages.Workspace.Packages.RobloxTranslator)

local u21 = {}
u21.__index = u21

function u21.new(a1, a2) -- Line: 19; upvalues: u21 (val), StatsUtils (val)
    local v1 = {}
    setmetatable(v1, u21)

    v1._frame = Instance.new("Frame")
    v1._frame.Name = "PS_DecoratedValueLabel"
    v1._frame.BackgroundTransparency = 1
    v1._valueName = a2
    v1._statType = a1
    v1._decorationFrame = Instance.new("Frame")
    v1._decorationFrame.Name = "PS_Decoration"
    v1._decorationFrame.Parent = v1._frame
    v1._decorationFrame.Position = UDim2.new(0, 0, 0.5, -StatsUtils.DecorationSize / 2)
    v1._decorationFrame.Size = UDim2.new(0, StatsUtils.DecorationSize, 0, StatsUtils.DecorationSize)
    v1._decorationFrame.BackgroundTransparency = 1
    v1._label = Instance.new("TextLabel")
    v1._label.Name = "Label"
    v1._label.Parent = v1._frame
    v1._label.Position = UDim2.new(0, StatsUtils.DecorationSize + StatsUtils.DecorationMargin, 0, 0)
    v1._label.Size = UDim2.new(1, -(StatsUtils.DecorationSize + StatsUtils.DecorationMargin), 1, 0)
    v1._label.FontSize = StatsUtils.PanelValueFontSize
    v1._label.TextXAlignment = Enum.TextXAlignment.Left
    v1._label.TextYAlignment = Enum.TextYAlignment.Center

    StatsUtils.StyleTextWidget(v1._label)

    return v1
end

function u21.SetZIndex(a1, a2) -- Line: 53
    a1._frame.ZIndex = a2
    a1._decorationFrame.ZIndex = a2
    a1._label.ZIndex = a2
end

function u21.PlaceInParent(a1, a2, a3, a4) -- Line: 60
    a1._frame.Parent = a2
    a1._frame.Size = a3
    a1._frame.Position = a4
end

function u21.GetDecorationFrame(a1) -- Line: 67
    return a1._decorationFrame
end

function u21.SetValue(a1, a2) -- Line: 71; upvalues: StatsUtils (val)
    local v1 = StatsUtils.FormatTypedValue(a2, a1._statType)
    a1._label.Text = string.format("%s: %s", a1._valueName, v1)
end

return u21