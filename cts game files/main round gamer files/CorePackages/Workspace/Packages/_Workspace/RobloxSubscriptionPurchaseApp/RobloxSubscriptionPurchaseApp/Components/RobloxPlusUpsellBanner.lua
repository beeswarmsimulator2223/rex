-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Components.RobloxPlusUpsellBanner
-- Decompile time: 1.41 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local useRobloxPlusUpsellBannerViewModel = require(RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerViewModel)

return React.memo(function(a1) -- Line: 28; upvalues: useRobloxPlusUpsellBannerViewModel (val); types: a1: table
    return a1.renderBanner({
        message = a1.message,
        actionText = (useRobloxPlusUpsellBannerViewModel({subscribeText = a1.subscribeText, freeTrialText = a1.freeTrialText})).actionText,
        onActivated = a1.onActivated,
        showPlusIcon = a1.showPlusIcon,
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId,
    })
end)