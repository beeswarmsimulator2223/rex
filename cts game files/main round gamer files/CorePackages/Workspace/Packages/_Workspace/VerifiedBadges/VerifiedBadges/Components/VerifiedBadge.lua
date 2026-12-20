-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Components.VerifiedBadge
-- Decompile time: 10.53 ms

local Parent = script:FindFirstAncestor("VerifiedBadges").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant

return function(a1)
    -- Line: 51
    -- upvalues: useTokens (val), IconSize (val), React (val), View (val), Icon (val), IconName (val), IconVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local size = a1.size or IconSize.Small

    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        {
            Backplate = React.createElement(
                Icon,
                {
                    ZIndex = 1,
                    name = IconName.VerifiedBackplate,
                    variant = IconVariant.Filled,
                    size = size,
                    style = a1.backplateStyle or v1.Color.System.Emphasis,
                }
            ),
            Check = React.createElement(
                Icon,
                {
                    ZIndex = 2,
                    name = IconName.VerifiedCheck,
                    variant = IconVariant.Filled,
                    size = size,
                    style = a1.checkStyle or v1.Color.Extended.White.White_100,
                }
            ),
        }
    )
end