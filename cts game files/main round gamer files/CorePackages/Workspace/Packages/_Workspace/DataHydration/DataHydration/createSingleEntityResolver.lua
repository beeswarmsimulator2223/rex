-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.createSingleEntityResolver
-- Decompile time: 2.76 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local u14 = {}
local u15 = {}

return function(a1, a2)
    -- Line: 50
    -- upvalues: u14 (val), u15 (val), createDataCache (val), createDataResolver (val)
    -- types: a1: function, a2: table?
    local cache = a2 and a2.cache or u14
    local resolver = a2 and a2.resolver or u15
    local u16 = createDataCache(
        cache.ttlSeconds,
        cache.failedTtlSeconds,
        {ttlSecondsForItem = cache.ttlSecondsForItem}
    )
    local u30 = createDataResolver({
        supportsMultiGet = false,
        cache = u16,
        fetchFn = function(a1_2, a2) -- Line: 62; upvalues: a1 (val); types: a1_2: string
            return a1((tonumber(a1_2)))
        end,
        queueProcessDelaySec = resolver.queueProcessDelaySec,
        requestTimeoutSec = resolver.requestTimeoutSec,
        replaceItems = resolver.replaceItems,
        logError = resolver.logError,
        onClear = resolver.onClear,
    })

    return {
        cache = u16,
        get = function(a1) -- Line: 74; upvalues: u30 (val)
            return u30.getCachedItem((tostring(a1)))
        end,
        fetch = function(a1) -- Line: 77; upvalues: u30 (val)
            return u30.fetchItem((tostring(a1)))
        end,
        refetch = function(a1) -- Line: 80; upvalues: u30 (val)
            return u30.refetchItem((tostring(a1)))
        end,
        getAndFetch = function(a1) -- Line: 83; upvalues: u30 (val)
            return u30.getAndFetchItem((tostring(a1)))
        end,
        update = function(a1, a2) -- Line: 86; upvalues: u16 (val)
            u16.updateItem(tostring(a1), a2)
        end,
        getAccountResetGeneration = u30.getAccountResetGeneration,
        clear = u30.clear,
        dispose = u30.dispose,
    }
end