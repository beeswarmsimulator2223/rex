-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.getPeriodTypeDisplayLabel
-- Decompile time: 1.87 ms

local u0 = {
    month = {
        singular = "Feature.RobloxSubscription.Label.month",
        plural = "Feature.RobloxSubscription.Label.months",
    },
    year = {
        singular = "Feature.RobloxSubscription.Label.year",
        plural = "Feature.RobloxSubscription.Label.years",
    },
    week = {
        singular = "Feature.RobloxSubscription.label.week",
        plural = "Feature.RobloxSubscription.label.weeks",
    },
}
local u4 = {
    singular = "Feature.RobloxSubscription.Label.month",
    plural = "Feature.RobloxSubscription.Label.months",
}

return function(a1, a2) -- Line: 37; upvalues: u0 (val), u4 (val); types: a1: string, a2: boolean
    local v1 = u0[string.lower(a1)] or u4

    if a2 then
        return v1.plural
    end

    return v1.singular
end