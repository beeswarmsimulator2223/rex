-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceLook.createMarketplaceLookStore
-- Decompile time: 1.81 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.MarketplaceLookStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)
local FFlagDataHydrationAccountReset = (require(Parent.SharedFlags)).FFlagDataHydrationAccountReset

return function()
    -- Line: 11
    -- upvalues: createDataCache (val), FFlagDataHydrationAccountReset (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache(
        nil,
        nil,
        if not FFlagDataHydrationAccountReset then nil else {observeLocalUser = false}
    )
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 17; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
        keepCacheOnAccountReset = if not FFlagDataHydrationAccountReset then nil else true,
    })

    return {
        getMarketplaceLookInfo = v2.getCachedItem,
        getMarketplaceLookInfos = v2.getCachedItems,
        updateMarketplaceLookInfo = v1.updateItem,
        updateMarketplaceLookInfos = v1.updateItems,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end