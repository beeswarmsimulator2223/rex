-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.isRobloxPlusFreeTrialEligible
-- Decompile time: 0.75 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts)

local isRobloxSubscriptionProductFreeTrial = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxSubscriptionProductFreeTrial)

return function(a1) -- Line: 8; upvalues: isRobloxSubscriptionProductFreeTrial (val)
    if type(a1) == "table" and a1[1] ~= nil then
        return isRobloxSubscriptionProductFreeTrial(a1[1])
    end

    return false
end