-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.LeaderboardStats.createLeaderboardStatsStore
-- Decompile time: 1.06 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.LeaderboardStatsStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

return function() -- Line: 20; upvalues: createDataCache (val), createDataResolver (val), Promise (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 24; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })

    return {
        getLeaderboardStats = v2.getCachedItem,
        getLeaderboardStatsBatch = v2.getCachedItems,
        updateLeaderboardStats = v1.replaceItem,
        updateLeaderboardStatsBatch = v1.replaceItems,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end