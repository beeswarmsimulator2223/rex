-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceDetails.createPlaceDetailsStore
-- Decompile time: 2.88 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Dash = require(Parent.Dash)

require(Parent.HttpClient)

local FFlagLoadingScreenSharedUniverseId = require(Parent.SharedFlags).FFlagLoadingScreenSharedUniverseId
local FFlagBuildExperienceMonetizationMultiKind = require(DataHydration.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagDataHydrationAccountResetGeneration_2 = require(DataHydration.Flags.FFlagDataHydrationAccountResetGeneration)
local u24 = FFlagBuildExperienceMonetizationMultiKind or FFlagDataHydrationAccountResetGeneration_2
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchPlaceDetails = require(script.Parent.fetchPlaceDetails)
require(script.Parent.PlaceDetailsStoreTypes)

return function(a1)
    -- Line: 34
    -- upvalues: createDataCache (val), createDataResolver (val), fetchPlaceDetails (val), Dash (val)
    -- upvalues: FFlagLoadingScreenSharedUniverseId (val), u24 (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u8 = createDataCache()
    local u14 = createDataResolver({
        replaceItems = true,
        requestBatchSize = 50,
        cache = u8,
        queueProcessDelaySec = v1.queueProcessDelaySec or 0.05,
        fetchFn = function(a1) -- Line: 45; upvalues: fetchPlaceDetails (upval), Dash (upval), u3 (val); types: a1: table
            return (fetchPlaceDetails(Dash.keys(a1), u3)):andThen(function(a1) -- Line: 49; types: a1: table?
                local v1
                local v2 = {}
                local v3 = a1 or {}
                local v4 = nil
                local v5 = nil

                for i, j in v3, v4, v5 do
                    if j and j.placeId then
                        v1 = tostring(j.placeId)
                        v2[v1] = {
                            universeId = if not j.universeId then nil else tostring(j.universeId),
                            name = j.name,
                        }
                    end
                end

                return v2
            end)
        end,
    })
    local v2 = {
        getPlaceDetails = u14.getCachedItem,
        getAndFetchPlaceDetails = function(a1) -- Line: 68; upvalues: u14 (val); types: a1: string
            return (u14.getAndFetchItem(a1))
        end,
        updatePlaceDetails = function(a1, a2) -- Line: 71; upvalues: u8 (val); types: a1: string
            u8.replaceItems({[a1] = a2})
        end,
        clear = u14.clear,
        dispose = u14.dispose,
    }
    v2.getAccountResetGeneration = if not FFlagLoadingScreenSharedUniverseId then
        nil
    else
        if not u24 then nil else u14.getAccountResetGeneration

    return v2
end