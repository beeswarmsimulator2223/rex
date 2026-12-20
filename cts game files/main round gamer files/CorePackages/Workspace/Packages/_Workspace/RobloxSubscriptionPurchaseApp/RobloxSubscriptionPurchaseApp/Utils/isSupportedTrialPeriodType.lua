-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.isSupportedTrialPeriodType
-- Decompile time: 6.75 ms

local u0 = {week = true}
return function(a1) -- Line: 7; upvalues: u0 (val); types: a1: string?
    if a1 == nil then
        return false
    end

    return u0[string.lower(a1)] == true
end