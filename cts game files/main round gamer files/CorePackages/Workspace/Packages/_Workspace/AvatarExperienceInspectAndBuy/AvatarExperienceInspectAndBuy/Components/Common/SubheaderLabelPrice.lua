-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.SubheaderLabelPrice
-- Decompile time: 6.76 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local shouldShowPriceLabel = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).shouldShowPriceLabel

require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)

return function(a1)
    -- Line: 35
    -- upvalues: React (val), shouldShowPriceLabel (val), Foundation (val), Text (val), Icon (val), IconSize (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.priceStatus}
    local v2 = useMemo(
        function() -- Line: 36; upvalues: shouldShowPriceLabel (upval), a1 (val)
            return shouldShowPriceLabel(a1.priceStatus)
        end,
        v1
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {tag = "auto-xy row align-y-center align-x-left gap-xxsmall", LayoutOrder = a1.LayoutOrder}
    local v4 = {
        LeftSlotLabel = if not a1.subheaderText.leftSlotLabel then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-xy text-align-x-left text-body-large content-default text-truncate-split",
                    LayoutOrder = 1,
                    Text = a1.subheaderText.leftSlotLabel,
                }
            ),
    }
    v4.Spacer = if not v2
        or not a1.subheaderText.leftSlotLabel or a1.subheaderText.leftSlotLabel == "" then
        nil
    else
        React.createElement(
            Icon,
            {name = "icons/controls/keys/period", LayoutOrder = 2, size = IconSize.Small}
        )
    v4.RightSlotLabel = if not v2 or not a1.subheaderText.rightSlotPrice then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                tag = "auto-xy row align-y-center align-x-left gap-xxsmall",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 3,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {name = "icons/common/robux", LayoutOrder = 1, size = IconSize.Small}
                ),
                RightSlotLabel = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-align-x-left text-body-large content-default text-truncate-split",
                        LayoutOrder = 2,
                        Text = a1.subheaderText.rightSlotPrice,
                    }
                ),
            }
        )

    return createElement(View, v3, v4)
end