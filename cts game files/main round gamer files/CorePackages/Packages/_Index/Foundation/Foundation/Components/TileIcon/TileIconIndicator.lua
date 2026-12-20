-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.TileIcon.TileIconIndicator
-- Decompile time: 3.25 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local StatusIndicator = require(Foundation.Components.StatusIndicator)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getStatusIndicatorSize = require(Foundation.Components.StatusIndicator.getStatusIndicatorSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u51 = if not Flags.FoundationTileIconMatchHandoff then
    Vector2.new(0.8885729807284855, 0.1853398044750813)
else
    Vector2.new(0.8958333333333334, 0.16666666666666666)

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: useTokens (val), StatusIndicatorSize (val), getStatusIndicatorSize (val), React (val), View (val)
    -- upvalues: u51 (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- types: a1: table
    local Small, v1, v2, v3, value
    local v4 = useTokens()
    local indicator = a1.indicator
    local v5 = getStatusIndicatorSize(v4, if (if not a1.isDotOnly then indicator.value else nil) ~= nil then if not a1.isCompact then StatusIndicatorSize.Large else StatusIndicatorSize.Medium else StatusIndicatorSize.Small, v3)
    local mask = indicator.mask or v4.Color.Surface.Surface_0
    local v6 = ("%*--status-indicator"):format(a1.testId)
    local createElement = React.createElement
    local v7 = {
        tag = "auto-x",
        ZIndex = 3,
        Size = UDim2.fromOffset(0, v5),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(u51.X, v5 / 2, u51.Y, 0),
    }
    local v8 = {}

    if value == nil then
        local createElement_3 = React.createElement
        v2 = {}
        local variant_2 = indicator.variant or StatusIndicatorVariant.Emphasis
        v2.variant = variant_2
        v2.size = Small
        v2.mask = mask
        v2.testId = v6
        v1 = createElement_3(StatusIndicator, v2)
    else
        local createElement_2 = React.createElement
        v2 = {value = value, max = indicator.max}
        local variant = indicator.variant or StatusIndicatorVariant.Emphasis
        v2.variant = variant
        v2.size = Small
        v2.mask = mask
        v2.testId = v6
        v1 = createElement_2(StatusIndicator, v2)
    end

    v8.Indicator = v1

    return createElement(View, v7, v8)
end)