-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceMedia.createPlaceMediaStore
-- Decompile time: 1.87 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchPlaceMedia = require(script.Parent.fetchPlaceMedia)

require(script.Parent.PlaceMediaStoreTypes)

return function(a1)
    -- Line: 18
    -- upvalues: createSingleEntityResolver (val), fetchPlaceMedia (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local v2 = createSingleEntityResolver(function(a1)
        -- Line: 22
        -- upvalues: fetchPlaceMedia (upval), u3 (val)
        -- types: a1: number
        return fetchPlaceMedia.fetchMedia(a1, u3)
    end)

    return {
        getMedia = v2.get,
        fetchMedia = v2.fetch,
        getAndFetchMedia = v2.getAndFetch,
        updateMedia = v2.update,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end