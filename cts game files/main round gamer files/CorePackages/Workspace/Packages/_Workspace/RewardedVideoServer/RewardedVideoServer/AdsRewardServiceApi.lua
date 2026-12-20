-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RewardedVideoServer.RewardedVideoServer.AdsRewardServiceApi
-- Decompile time: 16.33 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local Parent_2 = script.Parent.Parent
local Url = require(Parent_2.CoreScriptsCommon).Url
local u31 = ("%*ads-reward-service/v1/validateRewardAndPlacement"):format(Url.APIS_URL)
local u36 = ("%*ads-reward-service/v1/validateRewardAndPlacementStudio"):format(Url.APIS_URL)
local u41 = ("%*ads-reward-service/v1/grantAdReward"):format(Url.APIS_URL)
local u43 = {
    eventName = "AdsRewardServiceHttpValidateCounter",
    description = "Counter for ValidateReward http calls",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 10, 27},
}
local u50 = {
    eventName = "AdsRewardServiceHttpGrantAdCounter",
    description = "Counter for GrantAd http calls",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 10, 27},
}
local u57 = {
    eventName = "AdsRewardServiceHttpError",
    description = "This event is sent whenever a ads-reward-service error occurs",
    backends = {"Points"},
}
u57.throttlingPercentage = game:DefineFastInt("AdsRewardServiceHttpErrorThrottleHundredthsPercent", 0)
u57.lastUpdated = {2026, 10, 27}

local function reportHttpError(a1, a2, a3)
    -- Line: 53
    -- upvalues: TelemetryService (val), u57 (val)
    -- types: a1: string, a2: number, a3: string
    local v1 = DateTime.now().UnixTimestampMillis - a2
    TelemetryService:LogEvent(
        u57,
        {
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddUniverseId,
                Enum.TelemetryStandardizedField.AddPlaceId,
            },
            customFields = {endpoint = a1, latency = v1, errorMessage = a3},
        }
    )
end

local function reportHttpStatusCounter(a1, a2) -- Line: 68; upvalues: TelemetryService (val); types: a2: string
    TelemetryService:LogCounter(
        a1,
        {customFields = {status = a2}},
        1
    )
end

return {
    validateRewardAndPlacement = function(a1, a2)
        -- Line: 78
        -- upvalues: RunService (val), u36 (val), u31 (val), reportHttpStatusCounter (val), u43 (val), HttpService (val)
        -- upvalues: HttpRbxApiService (val), reportHttpError (val)
        -- types: a1: number, a2: number?
        local u7 = if not RunService:IsStudio() then u31 else u36
        local UnixTimestampMillis = DateTime.now().UnixTimestampMillis

        reportHttpStatusCounter(u43, "called")

        local success, err = pcall(function()
            -- Line: 86
            -- upvalues: HttpService (upval), a1 (val), a2 (val), HttpRbxApiService (upval), u7 (val)
            local v1 = HttpService:JSONEncode({universeId = game.GameId, productId = a1, placementId = a2})
            return HttpRbxApiService:PostAsyncFullUrl(u7, v1, Enum.ThrottlingPriority.Extreme, Enum.HttpContentType.ApplicationJson)
        end)

        if not success then
            reportHttpStatusCounter(u43, "failed")
            reportHttpError(u7, UnixTimestampMillis, (("Validate Ad Reward failed: %*"):format(err)))

            return nil, (("Validate Ad Reward failed: %*"):format(err))
        end

        local success_2, err_2 = pcall(function() -- Line: 103; upvalues: HttpService (upval), err (val)
            local v1 = HttpService:JSONDecode(err)

            if type(v1) == "table" and type(v1.rewardDetails) == "table" then
                return v1
            end

            error("Failed to parse rewardDetails")
        end)

        if success_2 and type(err_2) == "table" then
            reportHttpStatusCounter(u43, "success")

            local rewardDetails = err_2.rewardDetails

            return {
                isValidReward = err_2.isValidReward == true,
                isValidPlacement = err_2.isValidPlacement == true,
                defaultPlacementId = err_2.defaultPlacement,
                productName = if type(rewardDetails.productName) ~= "string" then
                    ""
                else
                    rewardDetails.productName,
                imageAssetIdString = rewardDetails.imageAssetIdString,
            }, nil
        end

        reportHttpStatusCounter(u43, "failed")
        reportHttpError(u7, UnixTimestampMillis, (("Validate Ad Reward failed to parse response: %*"):format(err)))

        return nil, (("Validate Ad Reward failed to parse response: %*"):format(err))
    end,
    grantAdReward = function(a1, a2, a3, a4)
        -- Line: 130
        -- upvalues: reportHttpStatusCounter (val), u50 (val), HttpService (val), HttpRbxApiService (val), u41 (val)
        -- upvalues: reportHttpError (val)
        -- types: a1: number, a2: number, a3: string, a4: string
        local UnixTimestampMillis = (DateTime.now()).UnixTimestampMillis
        reportHttpStatusCounter(u50, "called")

        local success, err = pcall(function()
            -- Line: 138
            -- upvalues: HttpService (upval), a4 (val), a3 (val), a2 (val), a1 (val), HttpRbxApiService (upval)
            -- upvalues: u41 (upval)
            local v1 = HttpService:JSONEncode({encryptionMetadata = a4, encryptedAdTrackingData = a3, productId = a2, userId = a1})
            return HttpRbxApiService:PostAsyncFullUrl(u41, v1, Enum.ThrottlingPriority.Extreme, Enum.HttpContentType.ApplicationJson)
        end)

        if success then
            reportHttpStatusCounter(u50, "success")
            return true, nil
        end

        reportHttpStatusCounter(u50, "failed")
        reportHttpError(u41, UnixTimestampMillis, (("Grant Ad Reward failed: %*"):format(err)))

        return false, (("Grant Ad Reward failed: %*"):format(err))
    end,
}