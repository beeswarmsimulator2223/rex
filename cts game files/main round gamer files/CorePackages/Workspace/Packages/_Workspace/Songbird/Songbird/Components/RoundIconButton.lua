-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.RoundIconButton
-- Decompile time: 1.26 ms

local Songbird = script:FindFirstAncestor("Songbird")
local React = require(Songbird.Parent.React)
local Foundation = require(Songbird.Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 17; upvalues: useTokens (val), React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy bg-action-emphasis radius-circle padding-small",
            aspectRatio = 1,
            onActivated = a1.onActivated,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Icon = React.createElement(
                Foundation.Icon,
                {
                    Position = a1.iconOffset,
                    name = a1.icon,
                    size = Foundation.Enums.IconSize.Medium,
                    style = (useTokens()).Color.ActionEmphasis.Foreground,
                }
            ),
        }
    )
end