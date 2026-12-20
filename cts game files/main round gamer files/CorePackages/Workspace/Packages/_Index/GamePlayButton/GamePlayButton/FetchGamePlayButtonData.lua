-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.FetchGamePlayButtonData
-- Decompile time: 14.43 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local PromiseUtilities = require(Parent.AppCommonLib).Utils.PromiseUtilities
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local GameDetailRodux = require(Parent.GameDetailRodux)
local ApiFetchGameDetails = GameDetailRodux.GameDetails.ApiFetchGameDetails
local FetchGamePlayabilityAndProductInfo = GameDetailRodux.FetchGamePlayabilityAndProductInfo
local ApiFetchAgeRecommendations = GameDetailRodux.AgeRecommendations.ApiFetchAgeRecommendations
local FetchUserGameVotes = require(Parent.GameVotesRodux).UserGameVotes.FetchUserGameVotes
local DataHydration = require(Parent.DataHydration)
local NextDataExpirationTimeRodux = require(Parent.NextDataExpirationTimeRodux)
local SetNextDataExpirationTime = NextDataExpirationTimeRodux.SetNextDataExpirationTime
local NextDataExpirationTimeReducer = NextDataExpirationTimeRodux.NextDataExpirationTimeReducer
local ExpirationTimeNamespace = NextDataExpirationTimeRodux.ExpirationTimeNamespace
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local ApiFetchShowAgeVerificationOverlay = require(Parent.VoiceChat).AgeVerificationOverlay.ApiFetchShowAgeVerificationOverlay
local Promise = require(Parent.Promise)
local FFlagLuaAppPlayButtonCoalescePlayabilityFetch = require(Parent.SharedFlags).FFlagLuaAppPlayButtonCoalescePlayabilityFetch
local GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds = require(Parent.SharedFlags).GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds
local RunService = game:GetService("RunService")
local v1 = {}
local u67 = setmetatable(
    {},
    {__mode = "k"}
)

local function hasInFlightBatch(a1, a2) -- Line: 36; upvalues: u67 (val); types: a2: string
    local v1 = u67[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = v1[a2] ~= nil
    end

    return v2
end

local function startInFlightBatch(a1, a2) -- Line: 41; upvalues: u67 (val); types: a2: string
    local v1 = u67[a1]

    if v1 == nil then
        u67[a1] = {}
    end

    local v2 = v1[a2]

    if v2 == nil then
        v1[a2] = {count = 0, hadFailure = false}
    end

    v2.count = v2.count + 1
end

local function finishInFlightBatch(a1, a2, a3) -- Line: 56; upvalues: u67 (val); types: a2: string, a3: boolean
    local v1 = u67[a1]
    local v2 = if not v1 then nil else v1[a2]

    if v1 ~= nil and v2 ~= nil then
        v2.count = v2.count - 1

        if not a3 then
            v2.hadFailure = true
        end

        if 0 < v2.count then
            return false
        end

        v1[a2] = nil

        return not v2.hadFailure
    end

    return a3
end

local function hasContentMaturity(a1, a2) -- Line: 73; upvalues: DataHydration (val)
    local AgeRecommendations = a1.AgeRecommendations and a1.AgeRecommendations[a2]

    if AgeRecommendations
        and AgeRecommendations.summary
        and AgeRecommendations.summary.ageRecommendation
        and AgeRecommendations.summary.ageRecommendation.contentMaturity then
        return true
    end

    local v1 = DataHydration.Game.getGameInfoStore(false).getGameInfo(a2).data(false)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.contentMaturity ~= nil
    end

    return v2
end

local function shouldFetchAgeRecommendations(a1, a2, a3)
    -- Line: 87
    -- upvalues: PlayabilityStatusEnum (val), hasContentMaturity (val)
    local v1 = false

    if a3 == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
        v1 = not hasContentMaturity(a1, a2)
    end

    return v1
end

local function playButtonDataFetchPromises(a1, a2, a3, a4, a5)
    -- Line: 92
    -- upvalues: ApiFetchGameDetails (val), RetrievalStatus (val), FetchGamePlayabilityAndProductInfo (val)
    -- upvalues: PlayabilityStatusEnum (val), hasContentMaturity (val), ApiFetchAgeRecommendations (val), Promise (val)
    -- upvalues: ApiFetchShowAgeVerificationOverlay (val), FetchUserGameVotes (val)
    -- types: a5: boolean?
    local v1 = {}

    if (ApiFetchGameDetails.GetFetchingStatus(a2:getState(), a3)) ~= RetrievalStatus.Fetching then
        if a4 or a2:getState().GameDetails[a3] == nil then
            table.insert(
                v1,
                (a2:dispatch(
                    (ApiFetchGameDetails.Fetch(
                        a1,
                        {a3}
                    ))
                ))
            )
        end
    end

    local v2 = FetchGamePlayabilityAndProductInfo.GetFetchingStatus(a2:getState(), a3)

    if a4 or a5 or v2 == RetrievalStatus.NotStarted or v2 == RetrievalStatus.Failed then
        table.insert(
            v1,
            ((a2:dispatch((FetchGamePlayabilityAndProductInfo.Fetch(a1, a3)))):andThen(function(a1_2)
                -- Line: 119
                -- upvalues: a2 (val), a3 (val), PlayabilityStatusEnum (upval), hasContentMaturity (upval)
                -- upvalues: ApiFetchAgeRecommendations (upval), a1 (val), Promise (upval)
                local v1 = a2:getState()
                local v2 = false

                if a1_2 == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                    v2 = not hasContentMaturity(v1, a3)
                end

                if v2 then
                    return a2:dispatch((ApiFetchAgeRecommendations.Fetch(a1, a3)))
                end

                return Promise.resolve(a1_2)
            end))
        )
    end

    if game:GetEngineFeature("VoiceChatSupported")
        and (ApiFetchShowAgeVerificationOverlay.GetFetchingStatus(a2:getState(), a3))
            ~= RetrievalStatus.Fetching then
        if a4 or a2:getState().ShowAgeVerificationOverlay[a3] == nil then
            table.insert(v1, (a2:dispatch((ApiFetchShowAgeVerificationOverlay.Fetch(a1, a3)))))
        end
    end

    if (FetchUserGameVotes.GetFetchingStatus(a2:getState(), a3)) ~= RetrievalStatus.Fetching then
        if a4 or a2:getState().UserGameVotes[a3] == nil then
            a2:dispatch((FetchUserGameVotes.Fetch(a1, a3)))
        end
    end

    return v1
end

function v1.IsLoading(a1, a2)
    -- Line: 153
    -- upvalues: ApiFetchGameDetails (val), RetrievalStatus (val), FetchGamePlayabilityAndProductInfo (val)
    -- upvalues: PlayabilityStatusEnum (val), hasContentMaturity (val), ApiFetchAgeRecommendations (val)
    -- upvalues: ApiFetchShowAgeVerificationOverlay (val)
    local v1 = ApiFetchGameDetails.GetFetchingStatus(a1, a2)

    if v1 ~= RetrievalStatus.NotStarted and v1 ~= RetrievalStatus.Fetching then
        local v2 = FetchGamePlayabilityAndProductInfo.GetFetchingStatus(a1, a2)

        if v2 ~= RetrievalStatus.NotStarted and v2 ~= RetrievalStatus.Fetching then
            local v3
            local PlayabilityStatus = a1.PlayabilityStatus and a1.PlayabilityStatus[a2]

            if PlayabilityStatus then
                v3 = false

                if PlayabilityStatus.playabilityStatus
                    == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                    v3 = not hasContentMaturity(a1, a2)
                end

                if v3 then
                    v3 = ApiFetchAgeRecommendations.GetFetchingStatus(a1, a2)

                    if v3 ~= RetrievalStatus.NotStarted and v3 ~= RetrievalStatus.Fetching then
                        if not game:GetEngineFeature("VoiceChatSupported") then
                            return false
                        end

                        v3 = ApiFetchShowAgeVerificationOverlay.GetFetchingStatus(a1, a2)

                        if v3 ~= RetrievalStatus.NotStarted and v3 ~= RetrievalStatus.Fetching then
                            return false
                        end

                        return true
                    end

                    return true
                end
            end

            if not game:GetEngineFeature("VoiceChatSupported") then
                return false
            end

            v3 = ApiFetchShowAgeVerificationOverlay.GetFetchingStatus(a1, a2)

            if v3 ~= RetrievalStatus.NotStarted and v3 ~= RetrievalStatus.Fetching then
                return false
            end

            return true
        end

        return true
    end

    return true
end

function v1.Fetch(a1, a2, a3)
    -- Line: 198
    -- upvalues: NextDataExpirationTimeReducer (val), ExpirationTimeNamespace (val)
    -- upvalues: FFlagLuaAppPlayButtonCoalescePlayabilityFetch (val), u67 (val), playButtonDataFetchPromises (val)
    -- upvalues: RunService (val), startInFlightBatch (val), PromiseUtilities (val)
    -- upvalues: GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds (val), SetNextDataExpirationTime (val)
    -- types: a2: string, a3: boolean?
    return function(a1_2)
        -- Line: 199
        -- upvalues: NextDataExpirationTimeReducer (upval), ExpirationTimeNamespace (upval), a2 (val)
        -- upvalues: FFlagLuaAppPlayButtonCoalescePlayabilityFetch (upval), u67 (upval), a3 (val)
        -- upvalues: playButtonDataFetchPromises (upval), a1 (val), RunService (upval), startInFlightBatch (upval)
        -- upvalues: PromiseUtilities (upval), GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds (upval)
        -- upvalues: SetNextDataExpirationTime (upval)
        local v1
        local u2 = tick()
        local u15 = nil
        local v2 = a1_2:getState().Personalization[NextDataExpirationTimeReducer.key][ExpirationTimeNamespace.GameDetailPlayability]

        if v2 then
            u15 = v2[a2]
        end

        local v3 = false

        if u15 == nil or u15 < u2 then
            v3 = true
        end

        if FFlagLuaAppPlayButtonCoalescePlayabilityFetch then
            local v4 = a2
            local v5 = u67[a1_2]
            v1 = false

            if v5 ~= nil then
                v1 = v5[v4] ~= nil
            end

            if v1 and not a3 then
                v3 = false
            end
        end

        v1 = playButtonDataFetchPromises(a1, a1_2, a2, v3, a3)

        if not (#v1 > 0) then
            return nil
        end

        local _warn = nil

        if _G.__TESTEZ_RUNNING_TEST__ or RunService:IsStudio() then
            _warn = warn
        end

        if FFlagLuaAppPlayButtonCoalescePlayabilityFetch then
            startInFlightBatch(a1_2, a2)
        end

        return ((PromiseUtilities.Batch(v1, _warn)):andThen(function(a1)
            -- Line: 233
            -- upvalues: PromiseUtilities (upval), FFlagLuaAppPlayButtonCoalescePlayabilityFetch (upval), a1_2 (val)
            -- upvalues: a2 (upval), u67 (upval), u2 (ref), u15 (ref)
            -- upvalues: GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds (upval)
            -- upvalues: SetNextDataExpirationTime (upval), ExpirationTimeNamespace (upval)
            local failureCount = PromiseUtilities.CountResults(a1).failureCount
            local v1 = failureCount == 0

            if FFlagLuaAppPlayButtonCoalescePlayabilityFetch then
                local v2 = a2
                local v3 = failureCount == 0
                local v4 = u67[a1_2]
                local v5 = if not v4 then nil else v4[v2]

                if v4 == nil then
                    v1 = v3
                elseif v5 ~= nil then
                    v5.count = v5.count - 1

                    if not v3 then
                        v5.hadFailure = true
                    end

                    if not (0 < v5.count) then
                        v4[v2] = nil
                        v1 = not v5.hadFailure
                    else
                        v1 = false
                    end
                else
                    v1 = v3
                end
            end

            if v1 then
                u2 = tick()
                u15 = math.floor(u2 + (GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds()))

                a1_2:dispatch((SetNextDataExpirationTime(a2, u15, ExpirationTimeNamespace.GameDetailPlayability)))
            end
        end))
    end
end

return v1