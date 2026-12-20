-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaignToolCallStatus.createAdCampaignToolCallStatusStore
-- Decompile time: 3.44 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchAdCampaignToolCallStatus = require(script.Parent.fetchAdCampaignToolCallStatus)
require(script.Parent.AdCampaignToolCallStatusStoreTypes)

local function cacheKey(a1, a2) -- Line: 21; types: a1: number, a2: string
    return (tostring(a1)) .. ":" .. a2
end

local function parseCacheKey(a1) -- Line: 25; types: a1: string
    local v1 = string.find(a1, ":", 1, true)
    assert(v1 ~= nil, "Invalid ad campaign tool-call status cache key")

    local v2 = tonumber((string.sub(a1, 1, v1 - 1)))
    local v3 = string.sub(a1, v1 + 1)
    local v4 = false

    if v2 ~= nil then
        v4 = false

        if v2 > 0 then
            v4 = v3 ~= ""
        end
    end

    assert(v4, "Invalid ad campaign tool-call status cache key")

    return v2, v3
end

return function(a1)
    -- Line: 34
    -- upvalues: fetchAdCampaignToolCallStatus (val), createDataCache (val), createDataResolver (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local fetchToolCallStatus = v1.fetchToolCallStatus

    if not fetchToolCallStatus then
        fetchToolCallStatus = fetchAdCampaignToolCallStatus
    end

    local u15 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(v1.ttlSeconds or 300),
        fetchFn = function(a1, a2) -- Line: 43; upvalues: fetchToolCallStatus (val); types: a1: string
            local v1 = string.find(a1, ":", 1, true)
            assert(v1 ~= nil, "Invalid ad campaign tool-call status cache key")

            local v2 = tonumber((string.sub(a1, 1, v1 - 1)))
            local v3 = string.sub(a1, v1 + 1)
            local v4 = false

            if v2 ~= nil then
                v4 = false

                if v2 > 0 then
                    v4 = v3 ~= ""
                end
            end

            assert(v4, "Invalid ad campaign tool-call status cache key")

            return fetchToolCallStatus(v3, v2)
        end,
    })

    return {
        getToolCallStatus = function(a1, a2) -- Line: 53; upvalues: u15 (val)
            return u15.getCachedItem((tostring(a1)) .. ":" .. a2)
        end,
        fetchToolCallStatus = function(a1, a2) -- Line: 56; upvalues: u15 (val)
            return u15.fetchItem((tostring(a1)) .. ":" .. a2)
        end,
        getAndFetchToolCallStatus = function(a1, a2) -- Line: 59; upvalues: u15 (val)
            return u15.getAndFetchItem((tostring(a1)) .. ":" .. a2)
        end,
        clear = u15.clear,
        dispose = u15.dispose,
    }
end