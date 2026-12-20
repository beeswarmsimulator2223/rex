-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.FeatureRow
-- Decompile time: 2.16 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local FFlagRobloxPlusBenefitTextWrap = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusBenefitTextWrap)
local FFlagRobloxPlusSheetLayoutOptions = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusSheetLayoutOptions)

return function(a1)
    -- Line: 28
    -- upvalues: FFlagRobloxPlusSheetLayoutOptions (val), FFlagRobloxPlusBenefitTextWrap (val), React (val), Text (val)
    -- upvalues: View (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = FFlagRobloxPlusSheetLayoutOptions and a1.compact == true
    local v2 = FFlagRobloxPlusBenefitTextWrap or v1
    local v3 = React.createElement(
        Text,
        {
            Text = a1.text,
            tag = if not v2 then
                "size-full-0 auto-y text-body-medium text-align-x-left content-default"
            else
                "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
        }
    )

    return React.createElement(
        View,
        {
            tag = if not v1 then
                "row align-x-left align-y-center gap-medium size-full-0 auto-y"
            else
                "row align-x-left align-y-center gap-small size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Icon = React.createElement(
                Icon,
                {name = a1.iconName, size = IconSize.Medium}
            ),
            FeatureText = if not v2 then
                v3
            else
                React.createElement(
                    View,
                    {tag = "fill auto-y", LayoutOrder = 2},
                    {Text = v3}
                ),
        }
    )
end