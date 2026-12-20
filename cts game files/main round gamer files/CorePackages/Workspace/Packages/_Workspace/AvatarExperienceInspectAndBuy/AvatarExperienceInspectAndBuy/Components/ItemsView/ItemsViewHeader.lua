-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.ItemsViewHeader
-- Decompile time: 8.24 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local BackButton = require(AvatarExperienceInspectAndBuy.Components.Common.BackButton)

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)

local SubheaderLabelPrice = require(AvatarExperienceInspectAndBuy.Components.Common.SubheaderLabelPrice)
require(AvatarExperienceInspectAndBuy.Types)

return function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), ViewType (val), React (val), Foundation (val), BackButton (val)
    -- upvalues: SubheaderLabelPrice (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = a1.view == ViewType.WideLandscape
    local v4 = a1.view == ViewType.Compact
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {Size = UDim2.new(1, 0, 0, a1.headerHeight)}
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    v7.Padding = UDim.new(0, if v3 then v2.Padding.Medium else if not v4 then v2.Margin.Large * 2 else v2.Padding.Medium)
    v7.HorizontalFlex = if v3 then nil else Enum.UIFlexAlignment.SpaceBetween
    v6.UIListLayout = createElement_2("UIListLayout", v7)
    v6.UIPadding = if not a1.padding then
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
        )
    v6.BackButton = if not v3 then
        nil
    else
        React.createElement(
            BackButton,
            {
                onBackButtonClick = a1.onBackButtonClick,
                Position = UDim2.new(0, v2.Padding.Small, 0, v2.Padding.Small),
            }
        )
    local createElement_5 = React.createElement
    local View_2 = Foundation.View
    v7 = {BackgroundTransparency = 1, tag = "size-0-full auto-x col align-y-center", LayoutOrder = 2}
    local v8 = {
        HeaderText = React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-heading-small content-emphasis text-truncate-end",
                Text = a1.headerText,
            }
        ),
    }
    v8.SubheaderText = if not a1.subheaderText or v3 or v4 then
        nil
    else
        React.createElement(
            SubheaderLabelPrice,
            {LayoutOrder = 2, subheaderText = a1.subheaderText}
        )
    v6.HeaderTextAndSubheader = createElement_5(View_2, v7, v8)

    if v3 or v4 then
        v1 = nil
    else
        local createElement_8 = React.createElement
        local Button = Foundation.Button
        v7 = {LayoutOrder = 3, size = Foundation.Enums.InputSize.Medium}
        v8 = if not v4 then
            UDim.new(0, v2.Size.Size_3000)
        else
            UDim.new(0, v2.Size.Size_2100)
        v7.width = v8
        v7.text = a1.purchaseButtonProps.purchaseButtonText
        v7.variant = Foundation.Enums.ButtonVariant.Emphasis
        v7.isDisabled = a1.purchaseButtonProps.isDisabled
        v7.onActivated = a1.purchaseButtonProps.onPurchase
        v1 = createElement_8(Button, v7)
    end

    v6.BuyButton = v1

    return createElement(View, v5, v6)
end