-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogOffersBanner.CatalogOffersBannerView
-- Decompile time: 5.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getFoundationIconName = require(script.Parent.getFoundationIconName)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local OfferExpiryBadge = (require(Parent.AvatarExperienceCommon)).Components.OfferExpiryBadge
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlags.FFlagAXUpdateOffersEndsUIWithBadge

return function(a1)
    -- Line: 42
    -- upvalues: FFlagAXUpdateOffersEndsUIWithBadge (val), useTokens (val), React (val), Foundation (val)
    -- upvalues: getFoundationIconName (val), IconVariant (val), IconSize (val), OfferExpiryBadge (val), IconName (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = if not FFlagAXUpdateOffersEndsUIWithBadge then nil else useTokens()
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {testId = "CatalogOffersBanner", tag = a1.rootTags}
    v5.backgroundStyle = if not FFlagAXUpdateOffersEndsUIWithBadge then nil else a1.backgroundStyle
    v5.Size = a1.Size
    v5.Position = a1.Position
    local v6 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v7 = {}

    if not a1.offerModalTapAreaEnabled or not a1.onOfferBannerActivated then
        local v8
        local createElement_9 = React.createElement
        local View_5 = Foundation.View
        v2 = {}

        if not getFoundationIconName(a1.iconName) then
            v8 = nil
        else
            local createElement_10 = React.createElement
            local Icon_2 = Foundation.Icon
            v3 = {
                LayoutOrder = 1,
                name = getFoundationIconName(a1.iconName),
                variant = IconVariant.Regular,
                size = IconSize.Large,
            }
            local Contrast_2 = if not FFlagAXUpdateOffersEndsUIWithBadge then
                a1.iconEmphasisStyle
            else
                v4.Color.System.Contrast
            v3.style = Contrast_2
            v3.AnchorPoint = Vector2.new(0.5, 0.5)
            v8 = createElement_10(Icon_2, v3)
        end

        v2.Icon = v8
        v2.Title = React.createElement(
            Foundation.Text,
            {
                RichText = true,
                tag = "align-y-center grow auto-xy text-title-medium text-wrap text-align-x-left",
                LayoutOrder = 2,
                Text = a1.titleText,
                textStyle = a1.titleContentEmphasisStyle,
            }
        )
        v1 = createElement_9(
            View_5,
            {tag = "row items-center grow gap-medium auto-y", LayoutOrder = 1},
            v2
        )
    else
        local v9
        local createElement_3 = React.createElement
        local View_3 = Foundation.View
        v2 = {}
        local createElement_4 = React.createElement
        v3 = {
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Selectable = false,
        }
        v3[React.Event.Activated] = a1.onOfferBannerActivated
        local v10 = {}
        local createElement_5 = React.createElement
        local View_4 = Foundation.View
        local v11 = {}

        if not getFoundationIconName(a1.iconName) then
            v9 = nil
        else
            local createElement_6 = React.createElement
            local Icon = Foundation.Icon
            local v12 = {
                LayoutOrder = 1,
                name = getFoundationIconName(a1.iconName),
                variant = IconVariant.Filled,
                size = IconSize.Large,
            }
            local Contrast = if not FFlagAXUpdateOffersEndsUIWithBadge then
                a1.iconEmphasisStyle
            else
                v4.Color.System.Contrast
            v12.style = Contrast
            v12.AnchorPoint = Vector2.new(0.5, 0.5)
            v9 = createElement_6(Icon, v12)
        end

        v11.Icon = v9
        v11.Title = React.createElement(
            Foundation.Text,
            {
                RichText = true,
                tag = "align-y-center grow auto-xy text-title-medium text-wrap text-align-x-left",
                LayoutOrder = 2,
                Text = a1.titleText,
                textStyle = a1.titleContentEmphasisStyle,
            }
        )
        v11.ExpiryBadge = if not FFlagAXUpdateOffersEndsUIWithBadge or not a1.expirationTimeInUTC then
            nil
        else
            React.createElement(
                OfferExpiryBadge,
                {layoutOrder = 3, expirationTimeInUTC = a1.expirationTimeInUTC}
            )
        v10.TapInner = createElement_5(
            View_4,
            {tag = "row items-center gap-medium size-full-0 auto-y"},
            v11
        )
        v2.HitTarget = createElement_4("TextButton", v3, v10)
        v1 = createElement_3(
            View_3,
            {tag = "grow auto-y", LayoutOrder = 1, testId = "CatalogOffersBannerDirectApiTapArea"},
            v2
        )
    end

    v7.Leading = v1
    v7.Close = React.createElement(
        Foundation.View,
        {tag = "row items-center auto-xy", LayoutOrder = 2, ZIndex = 2},
        {
            CloseButton = React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    testId = "CatalogOffersBannerClose",
                    icon = IconName.XSmall,
                    variant = ButtonVariant.Utility,
                    size = InputSize.Small,
                    onActivated = a1.onCloseActivated,
                }
            ),
        }
    )
    v6.BannerRow = createElement_2(
        View_2,
        {
            LayoutOrder = 1,
            tag = if not FFlagAXUpdateOffersEndsUIWithBadge then
                "row items-center gap-medium size-full-0 auto-y padding-x-medium padding-bottom-small padding-top-xsmall"
            else
                "row items-center gap-xsmall size-full-0 auto-y padding-x-medium padding-bottom-small padding-top-xsmall",
        },
        v7
    )

    return createElement(View, v5, v6)
end