-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AdCampaigns.createAdCampaignsStore
-- Decompile time: 2.51 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchAdCampaigns = require(script.Parent.fetchAdCampaigns)
require(script.Parent.AdCampaignsTypes)

return function(a1)
    -- Line: 33
    -- upvalues: createDataCache (val), createDataResolver (val), fetchAdCampaigns (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u10 = createDataCache(v1.ttlSeconds or 300)
    local u14 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u10,
        fetchFn = function(a1, a2) -- Line: 47; upvalues: fetchAdCampaigns (upval), u3 (val); types: a1: string
            return fetchAdCampaigns.fetchAdCampaigns(u3)
        end,
    })

    return {
        getAdCampaigns = function() -- Line: 53; upvalues: u14 (val)
            return u14.getCachedItem("0")
        end,
        fetchAdCampaigns = function() -- Line: 56; upvalues: u14 (val)
            return u14.fetchItem("0")
        end,
        getAndFetchAdCampaigns = function() -- Line: 59; upvalues: u14 (val)
            return u14.getAndFetchItem("0")
        end,
        isAdCampaignsRequestInQueueOrInFlight = function() -- Line: 62; upvalues: u14 (val)
            return u14.isRequestInQueueOrInFlight("0")
        end,
        updateAdCampaigns = function(a1) -- Line: 65; upvalues: u10 (val); types: a1: table
            u10.replaceItem("0", a1)
        end,
        clear = u14.clear,
        dispose = u14.dispose,
    }
end