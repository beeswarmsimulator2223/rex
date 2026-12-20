-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters
-- Decompile time: 1.81 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)

local function getRobuxBalanceBucket(a1) -- Line: 9; types: a1: number
    if a1 <= 0 then
        return "0"
    end

    if a1 < 100 then
        return "1-99"
    end

    if a1 < 500 then
        return "100-499"
    end

    return "500+"
end

local function toFlag(a1) -- Line: 20; types: a1: boolean
    if a1 then
        return "true"
    end

    return "false"
end

return function(a1) -- Line: 26; upvalues: CreatorCredit (val); types: a1: string?
    local v1 = {}

    if a1 ~= nil then
        v1.context = a1
    end

    local v2 = CreatorCredit.getCreatorCreditStore(false).getQuotaSummarySignals().data(false)

    if v2 == nil then
        return v1
    end

    local limitSettings = v2.limitSettings

    if limitSettings ~= nil then
        v1.additionalUsageEnabled = if not (limitSettings.additionalUsageEnabled == true) then
            "false"
        else
            "true"
        v1.dailyLimitSet = if not (limitSettings.dailyLimitSet == true) then "false" else "true"
    end

    if type(v2.freeTrialRemaining) == "number" then
        v1.freeTrialRemainingZero = if not (v2.freeTrialRemaining <= 0) then "false" else "true"
    end

    if type(v2.robuxBalance) == "number" then
        local robuxBalance_2 = v2.robuxBalance
        v1.robuxBalanceBucket = if not (robuxBalance_2 <= 0) then
            if not (robuxBalance_2 < 100) then
                if not (robuxBalance_2 < 500) then "500+" else "100-499"
            else
                "1-99"
        else
            "0"
    end

    return v1
end