-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorCredit.responseDecoders
-- Decompile time: 8.96 ms

require(script.Parent.types)

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset
local u15 = {
    BLOCK_REASON_FREE_TRIAL_EXHAUSTED = "FreeTrialExhausted",
    BLOCK_REASON_DAILY_LIMIT_REACHED = "DailyLimitReached",
    BLOCK_REASON_INSUFFICIENT_ROBUX_BALANCE = "InsufficientRobuxBalance",
    "InsufficientRobuxBalance",
    "DailyLimitReached",
    "FreeTrialExhausted",
}
local u22 = {MODEL_TIER_DEFAULT = "default", MODEL_TIER_ADVANCED = "advanced", "default", "advanced"}
local u27 = {
    FREE_TRIAL_RESET_PERIOD_DAILY = "Daily",
    FREE_TRIAL_RESET_PERIOD_WEEKLY = "Weekly",
    FREE_TRIAL_RESET_PERIOD_MONTHLY = "Monthly",
}

local function decodeNumber(a1) -- Line: 33
    if typeof(a1) == "number" then
        return a1
    end

    if typeof(a1) == "string" then
        return tonumber(a1) or 0
    end

    return 0
end

local function decodeDailyLimitSettings(a1) -- Line: 43
    local v1
    local limitSettings_2 = if typeof(
        (if typeof(a1) ~= "table" then {} else a1).limitSettings
    )
        ~= "table" then
        v1
    else
        v1.limitSettings
    local v2 = {
        additionalUsageEnabled = limitSettings_2.additionalUsageEnabled == true,
        dailyLimitSet = limitSettings_2.dailyLimitSet == true,
    }
    local dailyLimit = limitSettings_2.dailyLimit
    v2.dailyLimit = if typeof(dailyLimit) ~= "number" then
        not (typeof(dailyLimit) ~= "string") and tonumber(dailyLimit) or 0
    else
        dailyLimit

    return v2
end

local function decodeQuotaBlockReason(a1) -- Line: 53; upvalues: u15 (val)
    if typeof(a1) ~= "string" then
        return nil
    end

    return u15[a1]
end

local function decodeFreeTrialResetPeriod(a1) -- Line: 63; upvalues: u27 (val)
    if typeof(a1) ~= "string" then
        return "Daily"
    end

    return u27[a1] or "Daily"
end

local function decodeModelTier(a1) -- Line: 70; upvalues: u22 (val)
    if typeof(a1) ~= "string" and typeof(a1) ~= "number" then
        return nil
    end

    return u22[a1]
end

local function decodeOptionalRobux(a1) -- Line: 77
    if typeof(a1) ~= "number" and typeof(a1) ~= "string" then
        return nil
    end

    local v1 = tonumber(a1)

    if v1 ~= nil and not (v1 < 0) and not (v1 > 9007199254740991) and v1 % 1 == 0 then
        return v1
    end

    return nil
end

local function decodeQuotaSummary(a1)
    -- Line: 88
    -- upvalues: decodeDailyLimitSettings (val), u15 (val), u27 (val), FFlagDataHydrationAccountReset (val), u22 (val)
    local v1
    local summary_2 = if typeof(
        (if typeof(a1) ~= "table" then {} else a1).summary
    ) ~= "table" then
        v1
    else
        v1.summary
    local v2 = {}
    local freeTrialDailyAllowance = summary_2.freeTrialDailyAllowance
    v2.freeTrialDailyAllowance = if typeof(freeTrialDailyAllowance) ~= "number" then
        not (typeof(freeTrialDailyAllowance) ~= "string") and tonumber(freeTrialDailyAllowance) or 0
    else
        freeTrialDailyAllowance
    local freeTrialRemaining = summary_2.freeTrialRemaining
    v2.freeTrialRemaining = if typeof(freeTrialRemaining) ~= "number" then
        not (typeof(freeTrialRemaining) ~= "string") and tonumber(freeTrialRemaining) or 0
    else
        freeTrialRemaining
    local freeTrialPctUsed = summary_2.freeTrialPctUsed
    v2.freeTrialPctUsed = if typeof(freeTrialPctUsed) ~= "number" then
        not (typeof(freeTrialPctUsed) ~= "string") and tonumber(freeTrialPctUsed) or 0
    else
        freeTrialPctUsed
    v2.nextResetEligibleTime = summary_2.nextResetEligibleTime or ""
    local robuxBalance = summary_2.robuxBalance
    v2.robuxBalance = if typeof(robuxBalance) ~= "number" then
        not (typeof(robuxBalance) ~= "string") and tonumber(robuxBalance) or 0
    else
        robuxBalance
    v2.limitSettings = decodeDailyLimitSettings(summary_2.limitSettings)
    local robuxSpentToday = summary_2.robuxSpentToday
    v2.robuxSpentToday = if typeof(robuxSpentToday) ~= "number" then
        not (typeof(robuxSpentToday) ~= "string") and tonumber(robuxSpentToday) or 0
    else
        robuxSpentToday
    local limitRemaining = summary_2.limitRemaining
    v2.limitRemaining = if typeof(limitRemaining) ~= "number" then
        not (typeof(limitRemaining) ~= "string") and tonumber(limitRemaining) or 0
    else
        limitRemaining
    v2.allowed = if typeof(summary_2.allowed) ~= "boolean" then nil else summary_2.allowed
    local reason = summary_2.reason
    v2.reason = if typeof(reason) == "string" then u15[reason] else nil
    local freeTrialResetPeriod = summary_2.freeTrialResetPeriod
    v2.freeTrialResetPeriod = typeof(freeTrialResetPeriod) == "string" and u27[freeTrialResetPeriod]
        or "Daily"

    if FFlagDataHydrationAccountReset then
        local blockDetails = summary_2.blockDetails

        if typeof(blockDetails) == "table" then
            local v3, v4
            local v5 = {}
            local modelTier = blockDetails.modelTier
            v5.modelTier = if typeof(modelTier) == "string" then
                u22[modelTier]
            else
                if typeof(modelTier) == "number" then u22[modelTier] else nil
            local requiredRobux = blockDetails.requiredRobux

            if typeof(requiredRobux) == "number" or typeof(requiredRobux) == "string" then
                v4 = tonumber(requiredRobux)
                v3 = if v4 == nil then
                    nil
                else
                    if v4 < 0 then
                        nil
                    else
                        if v4 > 9007199254740991 then nil else if v4 % 1 == 0 then v4 else nil
            else
                v3 = nil
            end

            v5.requiredRobux = v3
            local availableRobux = blockDetails.availableRobux

            if typeof(availableRobux) == "number" or typeof(availableRobux) == "string" then
                v4 = tonumber(availableRobux)
                v3 = if v4 == nil then
                    nil
                else
                    if v4 < 0 then
                        nil
                    else
                        if v4 > 9007199254740991 then nil else if v4 % 1 == 0 then v4 else nil
            else
                v3 = nil
            end

            v5.availableRobux = v3
            v2.blockDetails = v5
        end
    end

    return v2
end

return {
    decodeDailyLimitSettings = decodeDailyLimitSettings,
    decodeQuotaSummary = decodeQuotaSummary,
    decodeTierQuotaSummary = function(a1) -- Line: 117; upvalues: decodeQuotaSummary (val), u15 (val)
        local v1 = decodeQuotaSummary(a1)
        local summary = if typeof(a1) ~= "table" then nil else a1.summary

        if typeof(summary) == "table" then
            if summary.allowed == nil then
                v1.allowed = false
            end

            if typeof(summary.reason) == "number" then
                v1.reason = u15[summary.reason]
            end
        end

        return v1
    end,
}