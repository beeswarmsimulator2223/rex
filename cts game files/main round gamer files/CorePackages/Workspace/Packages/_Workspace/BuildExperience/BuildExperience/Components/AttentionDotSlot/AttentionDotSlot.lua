-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AttentionDotSlot.AttentionDotSlot
-- Decompile time: 2.40 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local StatusIndicator = Foundation.StatusIndicator
local View = Foundation.View
local StatusIndicatorShape = Foundation.Enums.StatusIndicatorShape
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), View (val), StatusIndicator (val), StatusIndicatorVariant (val)
    -- upvalues: StatusIndicatorShape (val)
    -- types: a1: table
    local Size_800 = useTokens().Size.Size_800
    return React.createElement(
        View,
        {
            tag = "align-x-center align-y-center",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromOffset(Size_800, Size_800),
        },
        {
            AttentionDot = React.createElement(
                StatusIndicator,
                {
                    variant = StatusIndicatorVariant.Emphasis,
                    shape = StatusIndicatorShape.Circle,
                    testId = a1.testId,
                }
            ),
        }
    )
end