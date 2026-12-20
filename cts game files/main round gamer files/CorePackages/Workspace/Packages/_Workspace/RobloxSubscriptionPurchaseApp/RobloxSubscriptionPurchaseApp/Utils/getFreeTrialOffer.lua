-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer
-- Decompile time: 0.97 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

return function(a1) -- Line: 8
    if not a1 then
        return nil
    end

    local EligibleOffers = a1.EligibleOffers
    local v1 = EligibleOffers and EligibleOffers[1]

    if v1 ~= nil and v1.OfferType == "FreeTrial" then
        return v1
    end

    return nil
end