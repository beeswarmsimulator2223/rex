-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.AgeRecommendations.createAgeRecommendationStore
-- Decompile time: 5.56 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchAgeRecommendation = require(script.Parent.fetchAgeRecommendation)
local AgeRecommendationStoreTypes = require(script.Parent.AgeRecommendationStoreTypes)

return function()
    -- Line: 16
    -- upvalues: createDataCache (val), createDataResolver (val), logResponseError (val)
    -- upvalues: DiscoveryEventErrorLogger (val), fetchAgeRecommendation (val), AgeRecommendationStoreTypes (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        requestBatchSize = 1,
        cache = v1,
        logError = function(a1) -- Line: 23; upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
            if type(a1) ~= "table" then
                DiscoveryEventErrorLogger.reportError("FetchAgeRecommendationError", (tostring(a1)))
                return
            end

            if a1.responseCode then
                logResponseError(
                    "experience-guidelines-api/get-age-recommendation",
                    {StatusCode = tonumber(a1.responseCode)}
                )
            end

            if a1.errorType and a1.errorMessage then
                DiscoveryEventErrorLogger.reportError(a1.errorType, a1.errorMessage, a1.customFields)
            end
        end,
        fetchFn = function(a1)
            -- Line: 43
            -- upvalues: fetchAgeRecommendation (upval), AgeRecommendationStoreTypes (upval)
            -- types: a1: table
            local u3 = next(a1)

            if not u3 then
                error({
                    errorType = "CreateAgeRecommendationStoreMissingUniverseId",
                    errorMessage = "CreateAgeRecommendationStore requires universeId",
                    customFields = {universeId = u3},
                })
            end

            return ((fetchAgeRecommendation(u3)):andThen(function(a1)
                -- Line: 55
                -- upvalues: u3 (val), AgeRecommendationStoreTypes (upval)
                if not a1 or not a1.responseBody then
                    error({
                        errorType = "FetchAgeRecommendationResponseError",
                        responseCode = a1 and a1.responseCode,
                        errorMessage = if not a1 then "No response" else "Missing response body",
                        customFields = {universeId = u3},
                    })
                end

                local v1, v2 = AgeRecommendationStoreTypes.ageRecommendationResponseValidator(a1.responseBody)

                if not v1 then
                    error({
                        errorType = "FetchAgeRecommendationResponseInvalidInterface",
                        responseCode = a1.responseCode,
                        errorMessage = v2,
                        customFields = {universeId = u3},
                    })
                end

                local v3 = {}
                local ageRecommendation = a1.responseBody.ageRecommendationDetails.summary.ageRecommendation

                if not ageRecommendation then
                    v3[u3] = {}
                    return v3
                end

                v3[u3] = {
                    displayName = ageRecommendation.displayName,
                    displayNameWithHeaderShort = ageRecommendation.displayNameWithHeaderShort,
                    minimumAgeDisplay = ageRecommendation.minimumAgeDisplay,
                    igrsRating = ageRecommendation.igrsRating,
                    igrsRatingDisplayMessage = ageRecommendation.igrsRatingDisplayMessage,
                }

                return v3
            end)):catch(function(a1) -- Line: 94
                error(a1)
            end)
        end,
    })

    return {
        fetchAgeRecommendation = v2.fetchItem,
        getAgeRecommendation = v2.getCachedItem,
        getAndFetchAgeRecommendation = v2.getAndFetchItem,
        updateAgeRecommendations = v1.updateItems,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end