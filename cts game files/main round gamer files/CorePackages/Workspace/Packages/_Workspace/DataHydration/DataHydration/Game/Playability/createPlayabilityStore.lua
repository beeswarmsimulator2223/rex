-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Playability.createPlayabilityStore
-- Decompile time: 4.85 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Dash = require(Parent.Dash)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchPlayability = require(script.Parent.fetchPlayability)
local PlayabilityStoreTypes = require(script.Parent.PlayabilityStoreTypes)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local u38 = (require(Parent.SharedFlags)).GetFIntLuaAppThrottleRefreshPlayabilityIntervalSeconds()

return function()
    -- Line: 23
    -- upvalues: createDataCache (val), u38 (val), createDataResolver (val), logResponseError (val)
    -- upvalues: DiscoveryEventErrorLogger (val), Dash (val), fetchPlayability (val), PlayabilityStoreTypes (val)
    local v1 = createDataCache(u38)
    local v2 = createDataResolver({
        cache = v1,
        logError = function(a1) -- Line: 28; upvalues: logResponseError (upval), DiscoveryEventErrorLogger (upval)
            if type(a1) ~= "table" then
                DiscoveryEventErrorLogger.reportError("FetchPlayabilityError", (tostring(a1)))
                return
            end

            if a1.responseCode then
                logResponseError(
                    "v1/games/multiget-playability-status",
                    {StatusCode = tonumber(a1.responseCode)}
                )
            end

            if a1.errorType and a1.errorMessage then
                DiscoveryEventErrorLogger.reportError(a1.errorType, a1.errorMessage, a1.customFields)
            end
        end,
        fetchFn = function(a1)
            -- Line: 48
            -- upvalues: Dash (upval), fetchPlayability (upval), PlayabilityStoreTypes (upval)
            -- types: a1: table
            local u4 = Dash.keys(a1)
            return ((fetchPlayability(u4)):andThen(function(a1)
                -- Line: 53
                -- upvalues: u4 (val), PlayabilityStoreTypes (upval)
                local v1

                if not a1 or not a1.responseBody then
                    error({
                        errorType = "FetchPlayabilityResponseError",
                        responseCode = a1 and a1.responseCode,
                        errorMessage = if not a1 then "No response" else "Missing response body",
                        customFields = {universeIds = u4},
                    })
                end

                local v2, v3 = PlayabilityStoreTypes.playabilityResponseValidator(a1.responseBody)

                if not v2 then
                    error({
                        errorType = "FetchPlayabilityResponseInvalidInterface",
                        responseCode = a1.responseCode,
                        errorMessage = v3,
                        customFields = {universeIds = u4},
                    })
                end

                local v4 = {}

                for i, j in a1.responseBody do
                    v1 = tostring(j.universeId)
                    v4[v1] = {isPlayable = j.isPlayable, playabilityStatus = j.playabilityStatus}
                end

                return v4
            end)):catch(function(a1) -- Line: 85
                error(a1)
            end)
        end,
    })

    return {
        fetchPlayability = v2.fetchItem,
        getPlayability = v2.getCachedItem,
        getAndFetchPlayability = v2.getAndFetchItem,
        updatePlayability = v1.updateItem,
        updatePlayabilities = v1.updateItems,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end