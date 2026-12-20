-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ShareLinkMetadata.createShareLinkMetadataStore
-- Decompile time: 2.48 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchShareLinkMetadata = require(script.Parent.fetchShareLinkMetadata)
require(script.Parent.ShareLinkMetadataStoreTypes)

return function(a1)
    -- Line: 22
    -- upvalues: createDataCache (val), createDataResolver (val), fetchShareLinkMetadata (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u3 = {}
    local u13 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(u2.ttlSeconds, u2.failedTtlSeconds),
        logError = u2.logError,
        fetchFn = function(a1, a2)
            -- Line: 32
            -- upvalues: u3 (ref), fetchShareLinkMetadata (upval), u2 (val)
            -- types: a1: string
            local v1 = u3[a1]

            if v1 == nil then
                error((("Missing link type for %*"):format(a1)))
            end

            return fetchShareLinkMetadata(
                a1,
                v1,
                {network = u2.network, baseUrl = u2.baseUrl}
            )
        end,
    })

    local function setLinkType(a1, a2) -- Line: 47; upvalues: u3 (ref); types: a1: string, a2: string
        u3[a1] = a2
        return a1
    end

    return {
        getShareLinkMetadata = u13.getCachedItem,
        fetchShareLinkMetadata = function(a1, a2) -- Line: 64; upvalues: u13 (val), u3 (ref)
            local fetchItem = u13.fetchItem
            u3[a1] = a2

            return fetchItem(a1)
        end,
        getAndFetchShareLinkMetadata = function(a1, a2) -- Line: 67; upvalues: u13 (val), u3 (ref)
            local getAndFetchItem = u13.getAndFetchItem
            u3[a1] = a2

            return getAndFetchItem(a1)
        end,
        clear = function() -- Line: 52; upvalues: u3 (ref), u13 (val)
            u3 = {}
            u13.clear()
        end,
        dispose = function() -- Line: 57; upvalues: u3 (ref), u13 (val)
            u3 = {}
            u13.dispose()
        end,
    }
end