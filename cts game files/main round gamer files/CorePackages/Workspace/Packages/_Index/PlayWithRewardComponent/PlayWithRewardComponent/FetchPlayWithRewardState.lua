-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.FetchPlayWithRewardState
-- Decompile time: 6.53 ms

local HttpService = game:GetService("HttpService")
local PlayWithRewardComponent = script:FindFirstAncestor("PlayWithRewardComponent")
local PlayWithRewardTelemetry = require(PlayWithRewardComponent.PlayWithRewardTelemetry)
local Parent = PlayWithRewardComponent.Parent
local Promise = require(Parent.Promise)
local Logger = require(Parent.Loggers).Logger
local mutedError = require(Parent.Loggers).mutedError
local t = require(Parent.t)
local PlayWithRewardState = require(Parent.PlayWithRewardState)
local PlayWithRewardAdData = PlayWithRewardState.PlayWithRewardAdData
local SetPlayWithRewardState = PlayWithRewardState.SetPlayWithRewardState
local u48 = t.interface({
    AdAvailabilityResult = t.userdata,
    ProductId = t.optional(t.string),
    ProductName = t.optional(t.string),
    ProductImageAssetId = t.optional(t.string),
    ExperimentVariantData = t.optional(t.string),
})
local u52 = t.interface({IsEligible = t.boolean})

local function getDurationSinceStartFetchMs(a1) -- Line: 28; types: a1: number
    return (os.clock() - a1) * 1000
end

local function fetchAd(a1, a2, a3) -- Line: 32
    local AdAvailabilityNowForUniverseAsync = a1:GetAdAvailabilityNowForUniverseAsync(Enum.AdFormat.RewardedVideo, tonumber(a2), true)

    if AdAvailabilityNowForUniverseAsync then
        return AdAvailabilityNowForUniverseAsync
    end

    return nil
end

local function fetchPlayWithRewardStateAsync(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: Logger (val), PlayWithRewardTelemetry (val), u48 (val), mutedError (val), PlayWithRewardAdData (val)
    -- types: a2: string, a3: number, a4: string
    local v1

    if not a1 then
        Logger:warning((("AdService is not available. Cannot fetch Play with Reward data for universe ID %*."):format(a2)))
        return nil
    end

    local v2 = os.clock()
    PlayWithRewardTelemetry.logPlayWithRewardAdRequested(a4, a2)

    local AdAvailabilityNowForUniverseAsync = a1:GetAdAvailabilityNowForUniverseAsync(Enum.AdFormat.RewardedVideo, tonumber(a2), true)

    if (if not AdAvailabilityNowForUniverseAsync then nil else AdAvailabilityNowForUniverseAsync) == nil then
        Logger:warning((("Could not fetch Play with Reward ad for universe ID %*."):format(a2)))
        PlayWithRewardTelemetry.logPlayWithRewardAdReceived(a4, a2, false, nil, (os.clock() - v2) * 1000, nil)

        return nil
    end

    local v3, v4 = u48(v1)

    if not v3 then
        mutedError((("PlayWithRewardAdData invalid: %*"):format((tostring(v4)))))
        PlayWithRewardTelemetry.logPlayWithRewardAdReceived(a4, a2, false, nil, (os.clock() - v2) * 1000, nil)

        return nil
    end

    local AdAvailabilityResult = v1.AdAvailabilityResult
    local ProductId = v1.ProductId
    local ProductName = v1.ProductName
    local ProductImageAssetId = v1.ProductImageAssetId
    local ExperimentVariantData = v1.ExperimentVariantData

    PlayWithRewardTelemetry.logPlayWithRewardAdReceived(a4, a2, true, tostring(AdAvailabilityResult), (os.clock() - v2) * 1000, ProductId)

    return PlayWithRewardAdData.new(AdAvailabilityResult, ProductId, ProductName, ProductImageAssetId, ExperimentVariantData)
end

local function shouldShowShimmer(a1, a2) -- Line: 108; upvalues: Logger (val), u52 (val); types: a2: string
    if not a1 then
        Logger:warning((("AdService is not available. Cannot determine whether to show shimmer for universe ID %*."):format(a2)))
        return false
    end

    local success, err = pcall(function() -- Line: 115; upvalues: a1 (val)
        return a1:GetUniversalAppAdsEligibility()
    end)

    if success and err then
        if (u52(err)) and err.IsEligible then
            return true
        end

        return false
    end

    return false
end

return function(a1, a2, a3)
    -- Line: 128
    -- upvalues: HttpService (val), shouldShowShimmer (val), PlayWithRewardTelemetry (val), SetPlayWithRewardState (val)
    -- upvalues: Promise (val), fetchPlayWithRewardStateAsync (val), Logger (val)
    -- types: a2: string, a3: number
    return function(a1_2)
        -- Line: 129
        -- upvalues: HttpService (upval), shouldShowShimmer (upval), a1 (val), a2 (val), PlayWithRewardTelemetry (upval)
        -- upvalues: SetPlayWithRewardState (upval), Promise (upval), fetchPlayWithRewardStateAsync (upval), a3 (val)
        -- upvalues: Logger (upval)
        local u5 = HttpService:GenerateGUID(false)

        if shouldShowShimmer(a1, a2) then
            PlayWithRewardTelemetry.logPlayWithRewardShimmerShown(u5, a2)
            a1_2:dispatch((SetPlayWithRewardState(u5, a2, true, nil)))
        end

        return (Promise.new(function(a1_3, a2_2)
            -- Line: 136
            -- upvalues: fetchPlayWithRewardStateAsync (upval), a1 (upval), a2 (upval), a3 (upval), u5 (val), a1_2 (val)
            -- upvalues: SetPlayWithRewardState (upval)
            local success, err = pcall(function()
                -- Line: 137
                -- upvalues: fetchPlayWithRewardStateAsync (upval), a1 (upval), a2 (upval), a3 (upval), u5 (upval)
                return fetchPlayWithRewardStateAsync(a1, a2, a3, u5)
            end)

            if success and err then
                a1_2:dispatch((SetPlayWithRewardState(u5, a2, false, err)))
                a1_3()

                return
            end

            a1_2:dispatch((SetPlayWithRewardState(u5, a2, false, nil)))
            a2_2(err)
        end)):catch(function(a1) -- Line: 147; upvalues: Logger (upval), a2 (upval)
            Logger:warning((("Promise for fetching Play With Reward data rejected for universe ID %*: %*"):format(a2, (tostring(a1)))))
        end)
    end
end