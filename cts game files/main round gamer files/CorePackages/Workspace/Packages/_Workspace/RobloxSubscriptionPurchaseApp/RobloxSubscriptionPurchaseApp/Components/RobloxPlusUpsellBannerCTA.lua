-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxPlusUpsellBannerCTA
-- Decompile time: 2.79 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagRobloxPlusUpsellBannerUseTryItForFree = require(RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusUpsellBannerUseTryItForFree)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), FFlagRobloxPlusUpsellBannerUseTryItForFree (val), React (val)
    -- upvalues: FFlagTTOnboardingSheet (val), View (val), Badge (val), BadgeVariant (val), Text (val)
    -- types: a1: table
    local u9 = useLocalization({
        subscribe = "Feature.RobloxSubscription.Action.Subscribe",
        newBadge = "Feature.Catalog.Label.New",
        getFreeTrialText = if not FFlagRobloxPlusUpsellBannerUseTryItForFree then
            "Feature.RobloxSubscription.Label.FreeTrialText"
        else
            "Feature.RobloxSubscription.Action.TryItForFree",
    })
    local useCallback = React.useCallback
    local v1 = {
        a1.productInfo.isFreeTrial,
        u9.getFreeTrialText,
        u9.subscribe,
        a1.ctaText,
    }
    local v2 = useCallback(
        function() -- Line: 39; upvalues: FFlagTTOnboardingSheet (upval), a1 (val), u9 (val)
            if FFlagTTOnboardingSheet and a1.ctaText then
                return a1.ctaText
            end

            if a1.productInfo.isFreeTrial then
                return u9.getFreeTrialText
            end

            return u9.subscribe
        end,
        v1
    )

    if a1.shouldShowNewBadge then
        return React.createElement(
            View,
            {
                tag = "row align-y-center gap-xsmall auto-xy",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
            },
            {
                NewBadge = React.createElement(
                    Badge,
                    {LayoutOrder = 1, text = u9.newBadge, variant = BadgeVariant.Contrast}
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "auto-xy",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
        },
        {
            SubscribeText = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-small content-default",
                    RichText = true,
                    Text = "<u>" .. v2() .. "</u>",
                }
            ),
        }
    )
end