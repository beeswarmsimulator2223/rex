-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.getTrialUnlockDays
-- Decompile time: 3.17 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local FIntRobloxPlusTrialDiscountBaseDays = require(RobloxSubscriptionPurchaseApp.Flags.FIntRobloxPlusTrialDiscountBaseDays)
local u13 = {week = 7, month = 30, year = 365}

local function periodToDays(a1, a2) -- Line: 13; upvalues: u13 (val); types: a1: number, a2: string?
    return a1 * (u13[string.lower(a2 or "")] or 30)
end

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: u13 (val), FIntRobloxPlusTrialDiscountBaseDays (val)
    -- types: a2: number?, a3: string?
    local v1, v2

    if a2 == nil then
        v1 = FIntRobloxPlusTrialDiscountBaseDays
    else
        local month = u13[string.lower(a3 or "")] or u13.month
        v1 = a2 * month
    end

    if a1 == nil then
        v2 = 0
    else
        local Duration = a1.Duration
        local month_2 = u13[string.lower(a1.PeriodType or "")] or u13.month
        v2 = Duration * month_2
    end

    return v1 + v2
end