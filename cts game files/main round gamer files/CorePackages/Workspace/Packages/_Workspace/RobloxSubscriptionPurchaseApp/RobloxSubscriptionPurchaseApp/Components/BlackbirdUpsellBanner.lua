-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.BlackbirdUpsellBanner
-- Decompile time: 9.16 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagSupportNewBadgeRobloxPlus = require(RobloxSubscriptionPurchaseApp.Flags.FFlagSupportNewBadgeRobloxPlus)
local useRobloxPlusUpsellBannerNewBadgeInteraction = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerNewBadgeInteraction)
local RobloxPlusUpsellBannerCTA = require(script.Parent.RobloxPlusUpsellBannerCTA)
local FFlagRobloxPlusUpsellBannerUseTryItForFree = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusUpsellBannerUseTryItForFree)
local u48 = game:DefineFastFlag("BoldBlackbirdUpsellBannerStroke", false)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagAXPlusBannerItemDetailsPolish = (require(Parent.AvatarExperienceFlags)).FFlagAXPlusBannerItemDetailsPolish

return function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), useLocalization (val), FFlagRobloxPlusUpsellBannerUseTryItForFree (val), React (val)
    -- upvalues: FFlagSupportNewBadgeRobloxPlus (val), useRobloxPlusUpsellBannerNewBadgeInteraction (val)
    -- upvalues: FFlagAXPlusBannerItemDetailsPolish (val), View (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: Text (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val), FFlagTTOnboardingSheet (val)
    -- upvalues: RobloxPlusUpsellBannerCTA (val), u48 (val)
    -- types: a1: table
    local v1 = useTokens()
    local u16 = useLocalization({
        subscribe = "Feature.RobloxSubscription.Action.Subscribe",
        bannerText = {
            "Feature.RobloxSubscription.Label.BlackbirdUpsellBanner",
            discountPercentage = a1.productInfo.initialDiscountPercentage or 10,
        },
        getFreeTrialText = if not FFlagRobloxPlusUpsellBannerUseTryItForFree then
            "Feature.RobloxSubscription.Label.FreeTrialText"
        else
            "Feature.RobloxSubscription.Action.TryItForFree",
    })
    local useCallback = React.useCallback
    local v2 = {a1.productInfo.isFreeTrial, u16.getFreeTrialText, u16.subscribe}
    local v3 = useCallback(
        function() -- Line: 57; upvalues: a1 (val), u16 (val)
            if a1.productInfo.isFreeTrial then
                return u16.getFreeTrialText
            end

            return u16.subscribe
        end,
        v2
    )
    local v4 = nil

    if FFlagSupportNewBadgeRobloxPlus then
        v4 = useRobloxPlusUpsellBannerNewBadgeInteraction(a1.onActivated)
    end

    if FFlagSupportNewBadgeRobloxPlus and FFlagAXPlusBannerItemDetailsPolish and a1.hideNewBadge then
        v4 = {shouldShowNewBadge = false, onActivated = a1.onActivated}
    end

    local createElement = React.createElement
    local v5 = {tag = "size-full-0 auto-y padding-medium"}
    local onActivated = if not FFlagSupportNewBadgeRobloxPlus then a1.onActivated else v4.onActivated
    v5.onActivated = onActivated
    v5.LayoutOrder = a1.LayoutOrder
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {
        BlackbirdIcon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                style = v1.Color.Content.Emphasis,
                name = IconName.RobloxPlus,
                size = IconSize.Medium,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v8 = {
        TextWrapped = true,
        tag = "text-body-small text-align-x-left content-emphasis",
        LayoutOrder = 2,
        Size = UDim2.new(0.7, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local bannerText = if FFlagLuaAppsEnablePromptVIPServerPurchase then
        if not a1.bannerText then u16.bannerText else a1.bannerText
    else
        if not FFlagTTOnboardingSheet then
            u16.bannerText
        else
            if not a1.bannerText then u16.bannerText else a1.bannerText
    v8.Text = bannerText
    v7.BannerText = createElement_4(Text, v8)
    v6.ContentContainer = createElement_2(
        View,
        {tag = "row align-y-center gap-small size-full-0 auto-y"},
        v7
    )
    v6.SubscribeText = if FFlagSupportNewBadgeRobloxPlus then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-body-small content-default",
                RichText = true,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Text = "<u>" .. v3() .. "</u>",
            }
        )
    v6.SubscribeCTA = if not FFlagSupportNewBadgeRobloxPlus then
        nil
    else
        React.createElement(
            RobloxPlusUpsellBannerCTA,
            {
                productInfo = a1.productInfo,
                shouldShowNewBadge = v4.shouldShowNewBadge,
                ctaText = if not FFlagTTOnboardingSheet then nil else a1.ctaText,
            }
        )
    local createElement_7 = React.createElement
    local v9 = {
        Color = v1.Color.Stroke.Default.Color3,
        Transparency = v1.Color.Stroke.Default.Transparency,
    }
    local Thick = if not u48 then v1.Stroke.Standard else v1.Stroke.Thick
    v9.Thickness = Thick
    v6.UIStroke = createElement_7("UIStroke", v9)
    v6.UICorner = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0, v1.Radius.Medium)}
    )

    return createElement(View, v5, v6)
end