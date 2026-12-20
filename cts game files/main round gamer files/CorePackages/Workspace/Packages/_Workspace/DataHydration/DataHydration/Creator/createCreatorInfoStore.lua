-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Creator.createCreatorInfoStore
-- Decompile time: 1.37 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.CreatorInfoStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

return function() -- Line: 10; upvalues: createDataCache (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 14; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getCreatorInfo = v2.getCachedItem,
        getCreatorInfos = v2.getCachedItems,
        updateCreatorInfo = v1.updateItem,
        updateCreatorInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end