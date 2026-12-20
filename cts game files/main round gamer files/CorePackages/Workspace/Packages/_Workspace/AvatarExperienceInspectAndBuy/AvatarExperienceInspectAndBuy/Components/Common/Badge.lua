-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.Badge
-- Decompile time: 2.76 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), React (val), Foundation (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy row align-x-center align-y-center bg-surface-300 radius-circle padding-small gap-xsmall",
            BorderSizePixel = 0,
            Text = "",
            LayoutOrder = a1.LayoutOrder,
            onActivated = a1.onActivated,
        },
        {
            Icon = React.createElement(
                Foundation.Icon,
                {
                    LayoutOrder = 1,
                    name = a1.icon,
                    variant = a1.iconVariant,
                    size = IconSize.Medium,
                    style = v1.Color.Content.Default,
                }
            ),
            Text = if not a1.text then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        tag = "text-caption-large content-emphasis text-align-x-left auto-xy text-truncate-none",
                        LayoutOrder = 2,
                        Text = a1.text,
                        textStyle = v1.Color.Content.Default,
                    }
                ),
        }
    )
end