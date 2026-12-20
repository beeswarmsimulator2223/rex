-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerNewBadgeInteraction
-- Decompile time: 1.97 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local RobloxPlusUnifiedBuyModalBannerImpression = require(RobloxSubscriptionPurchaseApp.Storage.RobloxPlusUnifiedBuyModalBannerImpression)
local FIntNewBadgeMaximumImpressionCount = require(RobloxSubscriptionPurchaseApp.Flags.FIntNewBadgeMaximumImpressionCount)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), RobloxPlusUnifiedBuyModalBannerImpression (val), FIntNewBadgeMaximumImpressionCount (val)
    -- types: a1: function
    local u7 = React.useState(function() -- Line: 27; upvalues: RobloxPlusUnifiedBuyModalBannerImpression (upval)
        return RobloxPlusUnifiedBuyModalBannerImpression.getImpressionCount()
    end)
        < FIntNewBadgeMaximumImpressionCount
    local v1 = {u7, a1}

    return {
        shouldShowNewBadge = u7,
        onActivated = React.useCallback(
            function() -- Line: 33; upvalues: u7 (val), RobloxPlusUnifiedBuyModalBannerImpression (upval), a1 (val)
                if u7 then
                    RobloxPlusUnifiedBuyModalBannerImpression.incrementImpressionCount()
                end

                a1()
            end,
            v1
        ),
    }
end