-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flags.FFlagRobloxPlusTrialDiscountTiming
-- Decompile time: 1.15 ms

local FFlagRobloxSubscriptionProductsDirectFetch = require(script.Parent.FFlagRobloxSubscriptionProductsDirectFetch)
local EngineFeature = game:GetEngineFeature("EnableSubscriptionFreeTrialOfferDetails")

return game:DefineFastFlag("RobloxPlusTrialDiscountTiming", false)
    and (EngineFeature or FFlagRobloxSubscriptionProductsDirectFetch)