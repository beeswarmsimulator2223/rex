-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MediaAsset.createMediaAssetStore
-- Decompile time: 1.46 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MediaAssetStoreTypes)

return function() -- Line: 17; upvalues: createDataCache (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 21; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getMediaAsset = v2.getCachedItem,
        getMediaAssets = v2.getCachedItems,
        updateMediaAssets = v1.updateItems,
        updateMediaAsset = v1.updateItem,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end