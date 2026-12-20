-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial
-- Decompile time: 0.64 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local getFreeTrialOffer = require(RobloxSubscriptionPurchaseApp.Utils.getFreeTrialOffer)

return function(a1) -- Line: 5; upvalues: getFreeTrialOffer (val)
    return getFreeTrialOffer(a1) ~= nil
end