-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentEngagementCount
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useAbbreviatedNumberLocalization = (require(Parent.Localization)).Hooks.useAbbreviatedNumberLocalization
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 23
    -- upvalues: useAbbreviatedNumberLocalization (val), useTokens (val), React (val), View (val), Icon (val)
    -- upvalues: IconSize (val), IconVariant (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useAbbreviatedNumberLocalization(a1.count or 0)
    local v3 = useTokens()
    local White_100 = if not (a1.onMedia == true) then
        nil
    else
        v3.Color.Extended.White.White_100

    return React.createElement(
        View,
        {
            tag = "row align-x-left align-y-center gap-xxsmall auto-xy",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Glyph = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = a1.icon,
                    size = IconSize.XSmall,
                    variant = if not v1 then nil else IconVariant.Filled,
                    style = White_100,
                }
            ),
            Count = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = {["auto-xy text-body-small"] = true, ["content-default"] = not v1},
                    textStyle = White_100,
                    Text = v2 or "",
                }
            ),
        }
    )
end