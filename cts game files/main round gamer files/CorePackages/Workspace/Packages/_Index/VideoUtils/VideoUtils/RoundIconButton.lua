-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.RoundIconButton
-- Decompile time: 2.23 ms

local Parent = script:FindFirstAncestor("VideoUtils").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "auto-xy bg-over-media-100 radius-circle padding-medium",
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            ZIndex = a1.ZIndex,
            onActivated = a1.onActivated,
            selection = if a1.Selectable == nil then nil else {Selectable = a1.Selectable},
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    name = a1.icon,
                    size = IconSize.Medium,
                    style = (useTokens()).Color.Content.Emphasis,
                }
            ),
        }
    )
end