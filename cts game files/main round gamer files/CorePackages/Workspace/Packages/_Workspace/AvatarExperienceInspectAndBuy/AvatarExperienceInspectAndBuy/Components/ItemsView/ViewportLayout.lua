-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.ViewportLayout
-- Decompile time: 10.61 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local BackButton = require(AvatarExperienceInspectAndBuy.Components.Common.BackButton)
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local BuyActionBarLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.BuyActionBarLayout)

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)
require(AvatarExperienceInspectAndBuy.Types)

local getTryOnBackgroundImage = require(AvatarExperienceInspectAndBuy.Utils.getTryOnBackgroundImage)
local FFlagAXInspectAndBuyAvatarBackground = (require(Parent.AvatarExperienceFlags)).FFlagAXInspectAndBuyAvatarBackground

return function(a1)
    -- Line: 68
    -- upvalues: ViewType (val), useTokens (val), FFlagAXInspectAndBuyAvatarBackground (val), React (val)
    -- upvalues: BackButton (val), Foundation (val), getTryOnBackgroundImage (val), BuyActionBarLayout (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = a1.view == ViewType.WideLandscape
    local backButtonProps = a1.backButtonProps and a1.backButtonProps.onBackButtonClick
    local v7 = useTokens()
    local backgroundImageUrl = if not FFlagAXInspectAndBuyAvatarBackground then
        nil
    else
        a1.backgroundImageUrl
    local createElement = React.createElement
    local v8 = {BackgroundTransparency = 1, Size = a1.Size, AutomaticSize = a1.AutomaticSize}
    local v9 = {}

    if v6 or not a1.backButtonProps then
        v5 = nil
    else
        local createElement_2 = React.createElement
        v1 = {onBackButtonClick = backButtonProps}
        local Position = a1.backButtonProps and a1.backButtonProps.Position
            or UDim2.new(0, v7.Padding.Small, 0, v7.Padding.Small)
        v1.Position = Position
        v5 = createElement_2(BackButton, v1)
    end

    v9.BackButton = v5
    local createElement_3 = React.createElement
    local View = Foundation.View
    v1 = {}
    v1.Size = UDim2.new(1, 0, 1, 0)
    local v10 = {}
    local createElement_4 = React.createElement
    local v11 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalFlex = if not v6 then nil else Enum.UIFlexAlignment.SpaceBetween,
    }
    v10.UIListLayout = createElement_4("UIListLayout", v11)

    if a1.tryOnState.isTryOnEnabled then
        v2 = nil
    else
        local createElement_5 = React.createElement
        local View_2 = Foundation.View
        v11 = {LayoutOrder = 1}
        local Size = a1.viewportProps and a1.viewportProps.Size
            or UDim2.new(0, 200, 0, 200)
        v11.Size = Size
        v3 = {
            Background = if not backgroundImageUrl then
                nil
            else
                React.createElement(
                    Foundation.Image,
                    {
                        tag = "size-full radius-medium",
                        ZIndex = 1,
                        testId = "inspect-and-buy-viewport-background",
                        Image = backgroundImageUrl,
                        ScaleType = Enum.ScaleType.Crop,
                    }
                ),
        }
        local createElement_7 = React.createElement
        v4 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Image = a1.thumbnailUrl,
        }
        v4.ScaleType = a1.viewportProps and a1.viewportProps.ScaleType
            or Enum.ScaleType.Fit
        v4.ZIndex = if not backgroundImageUrl then nil else 2
        v3.ImageLabel = createElement_7("ImageLabel", v4)
        v3.UIFlexItem = if not v6 then
            nil
        else
            React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            )
        v3.UIAspectRatioConstraint = React.createElement(
            "UIAspectRatioConstraint",
            {
                AspectRatio = a1.viewportProps and a1.viewportProps.AspectRatio or 1,
            }
        )
        v3.UIPadding = if not a1.thumbnailPadding then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = a1.thumbnailPadding.left,
                    PaddingRight = a1.thumbnailPadding.right,
                    PaddingTop = a1.thumbnailPadding.top,
                    PaddingBottom = a1.thumbnailPadding.bottom,
                }
            )
        v2 = createElement_5(View_2, v11, v3)
    end

    v10.Thumbnail = v2
    local createElement_11 = React.createElement
    local View_3 = Foundation.View
    v11 = {tag = "padding-top-medium", LayoutOrder = 1}
    local Size_2 = a1.viewportProps and a1.viewportProps.Size
        or UDim2.new(0, 200, 0, 200)
    v11.Size = Size_2
    v11.Visible = a1.tryOnState.isTryOnEnabled
    v3 = {}
    v3.UIFlexItem = if not v6 then
        nil
    else
        React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        )
    local createElement_13 = React.createElement
    v4 = {}
    v4.AspectRatio = a1.viewportProps and a1.viewportProps.AspectRatio or 1
    v3.UIAspectRatioConstraint = createElement_13("UIAspectRatioConstraint", v4)
    v3.TryOnBackground = if not FFlagAXInspectAndBuyAvatarBackground
        or not a1.tryOnState.isTryOnEnabled then
        nil
    else
        React.createElement(
            Foundation.Image,
            {
                tag = "size-full radius-medium",
                ZIndex = 0,
                testId = "inspect-and-buy-try-on-background",
                Image = getTryOnBackgroundImage(a1.tryOnState.tryOnItem),
                ScaleType = Enum.ScaleType.Crop,
            }
        )
    v3.Viewport = a1.renderTryOnViewport(a1.tryOnState.tryOnItem)
    v10.ViewportContainer = createElement_11(View_3, v11, v3)
    v10.BuyActionBarLayout = if not v6 or not a1.buyActionBarProps then
        nil
    else
        React.createElement(
            BuyActionBarLayout,
            {
                enableTopBorder = true,
                Size = UDim2.new(1, 0, 0, v7.Size.Size_1900),
                buyActionBarProps = a1.buyActionBarProps,
                purchaseButtonProps = a1.buyActionBarProps.purchaseButtonProps,
            }
        )
    v9.InnerView = createElement_3(View, v1, v10)

    return createElement("Frame", v8, v9)
end