-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.MorphingRowIndicator
-- Decompile time: 2.21 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local StatusIndicator = require(Foundation.Components.StatusIndicator)

require(Foundation.Enums.StatusIndicatorSize)

local StatusIndicatorVariant = require(Foundation.Enums.StatusIndicatorVariant)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), StatusIndicator (val), StatusIndicatorVariant (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local indicator = a1.indicator and a1.indicator.value
    local v2 = if indicator ~= nil then
        React.createElement(
            StatusIndicator,
            {
                max = 99,
                value = indicator,
                variant = StatusIndicatorVariant.Emphasis,
                size = a1.size,
                mask = a1.mask,
                testId = a1.testId,
            }
        )
    else
        if a1.indicator == nil then
            nil
        else
            React.createElement(
                StatusIndicator,
                {
                    variant = StatusIndicatorVariant.Emphasis,
                    mask = a1.mask,
                    testId = a1.testId,
                }
            )

    if v2 ~= nil then
        return (React.createElement(
            View,
            {
                tag = "auto-xy",
                GroupTransparency = a1.transparency,
                padding = if a1.mask == nil then nil else v1.Stroke.Thicker,
            },
            {Badge = v2}
        ))
    end

    return nil
end