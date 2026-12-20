-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameMedia.createGameMediaStore
-- Decompile time: 3.16 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local DiscoveryEventErrorLogger = (require(Parent.DiscoveryUtils)).DiscoveryEventErrorLogger
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchGameMedia = require(script.Parent.fetchGameMedia)
local GameMediaStoreTypes = require(script.Parent.GameMediaStoreTypes)
local FFlagMyStatsMediaSelector = (require(Parent.SharedFlags)).FFlagMyStatsMediaSelector

return function()
    -- Line: 17
    -- upvalues: createDataCache (val), createDataResolver (val), FFlagMyStatsMediaSelector (val)
    -- upvalues: DiscoveryEventErrorLogger (val), fetchGameMedia (val), GameMediaStoreTypes (val)
    local v1 = createDataResolver({
        supportsMultiGet = false,
        cache = createDataCache(),
        replaceItems = FFlagMyStatsMediaSelector,
        logError = function(a1) -- Line: 23; upvalues: DiscoveryEventErrorLogger (upval)
            if type(a1) == "table" and a1.errorType then
                DiscoveryEventErrorLogger.reportError(a1.errorType, a1.errorMessage)
                return
            end

            DiscoveryEventErrorLogger.reportError("FetchGameMediaError", (tostring(a1)))
        end,
        fetchFn = function(a1, a2)
            -- Line: 30
            -- upvalues: fetchGameMedia (upval), GameMediaStoreTypes (upval)
            -- types: a1: string
            return (fetchGameMedia(a1)):andThen(function(a1) -- Line: 31; upvalues: GameMediaStoreTypes (upval)
                if not a1 or not a1.responseBody then
                    error({
                        errorType = "FetchGameMediaResponseError",
                        errorMessage = if not a1 then "No response" else "Missing response body",
                    })
                end

                local v1, v2 = GameMediaStoreTypes.gameMediaResponseValidator(a1.responseBody)

                if not v1 then
                    error({errorType = "FetchGameMediaResponseInvalidInterface", errorMessage = v2})
                end

                local v3 = {}
                local data = a1.responseBody.data

                if data then
                    for i, j in data do
                        if j.imageId then
                            table.insert(
                                v3,
                                {
                                    imageId = j.imageId,
                                    assetTypeId = j.assetTypeId,
                                    videoId = j.videoId,
                                    videoHash = j.videoHash,
                                    videoTitle = j.videoTitle,
                                }
                            )
                        end
                    end
                end

                return v3
            end)
        end,
    })
    return {
        getAndFetchGameMedia = v1.getAndFetchItem,
        getGameMedia = v1.getCachedItem,
        fetchGameMedia = v1.fetchItem,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end