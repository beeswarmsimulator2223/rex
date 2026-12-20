-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.ItemHeader
-- Decompile time: 5.81 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local BackButton = require(AvatarExperienceInspectAndBuy.Components.Common.BackButton)

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)
require(AvatarExperienceInspectAndBuy.Types)

local FFlagAXIaBPlusExclusiveUpsell = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBPlusExclusiveUpsell

return function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), React (val), Foundation (val), BackButton (val), FFlagAXIaBPlusExclusiveUpsell (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {tag = "auto-xy size-full-0", LayoutOrder = a1.LayoutOrder}
    local v4 = {
        UIPadding = if not a1.padding then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = a1.padding.left,
                    PaddingRight = a1.padding.right,
                    PaddingTop = a1.padding.top,
                    PaddingBottom = a1.padding.bottom,
                }
            ),
    }
    v4.UIListLayout = if not a1.purchaseButtonProps then
        nil
    else
        React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            }
        )
    local createElement_4 = React.createElement
    local View_2 = Foundation.View
    local v5 = {tag = "auto-xy col align-y-center", Size = UDim2.new(1, 0, 0, 0)}
    v4.InnerFrame = createElement_4(
        View_2,
        v5,
        {
            BackButton = if not a1.onBackButtonClick then
                nil
            else
                React.createElement(
                    BackButton,
                    {LayoutOrder = 1, onBackButtonClick = a1.onBackButtonClick}
                ),
            HeaderAndSubheader = React.createElement(
                Foundation.View,
                {tag = "auto-xy col", LayoutOrder = 2},
                {
                    UIPadding = if not a1.onBackButtonClick then
                        nil
                    else
                        React.createElement(
                            "UIPadding",
                            {PaddingLeft = UDim.new(0, v2.Padding.Large)}
                        ),
                    Header = if not a1.header then nil else a1.header,
                    Subheader = if not a1.subheader then nil else a1.subheader,
                }
            ),
        }
    )

    if not a1.purchaseButtonProps then
        v1 = nil
    else
        local createElement_8 = React.createElement
        local Button = Foundation.Button
        v5 = {LayoutOrder = 2, size = Foundation.Enums.InputSize.Medium}
        v5.width = if not FFlagAXIaBPlusExclusiveUpsell then
            UDim.new(0, v2.Size.Size_3000)
        else
            if not a1.purchaseButtonProps.fitText then
                UDim.new(0, v2.Size.Size_3000)
            else
                nil
        v5.text = a1.purchaseButtonProps.purchaseButtonText
        v5.variant = a1.purchaseButtonProps.variant
        v5.isDisabled = a1.purchaseButtonProps.isDisabled
        v5.onActivated = a1.purchaseButtonProps.onPurchase
        v5.testId = if not FFlagAXIaBPlusExclusiveUpsell then nil else a1.purchaseButtonProps.testId
        v1 = createElement_8(Button, v5)
    end

    v4.BuyButton = v1

    return createElement(View, v3, v4)
end