-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CampaignStats.createCampaignStatsStore
-- Decompile time: 2.21 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchCampaignStats = require(script.Parent.fetchCampaignStats)
require(script.Parent.CampaignStatsTypes)

return function(a1)
    -- Line: 32
    -- upvalues: createDataCache (val), createDataResolver (val), fetchCampaignStats (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl, nowMs = v1.nowMs}
    local u11 = createDataCache(v1.ttlSeconds or 300)
    local u15 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = u11,
        fetchFn = function(a1, a2) -- Line: 46; upvalues: fetchCampaignStats (upval), u3 (val); types: a1: string
            return fetchCampaignStats.fetchCampaignStats(tonumber(a1), u3)
        end,
    })

    return {
        getCampaignStats = function(a1) -- Line: 56; upvalues: u15 (val); types: a1: number
            return u15.getCachedItem((tostring(a1)))
        end,
        fetchCampaignStats = function(a1) -- Line: 59; upvalues: u15 (val); types: a1: number
            return u15.fetchItem((tostring(a1)))
        end,
        getAndFetchCampaignStats = function(a1, a2) -- Line: 62; upvalues: u15 (val); types: a1: number, a2: function?
            return u15.getAndFetchItem(tostring(a1), a2)
        end,
        isCampaignStatsRequestInQueueOrInFlight = function(a1) -- Line: 65; upvalues: u15 (val); types: a1: number
            return u15.isRequestInQueueOrInFlight((tostring(a1)))
        end,
        updateCampaignStats = function(a1, a2) -- Line: 68; upvalues: u11 (val); types: a1: number
            u11.replaceItem(
                tostring(a1),
                {
                    byCampaign = a2,
                    failedMetrics = {plays = false, adClicks = false, adViews = false, playtimeSeconds = false},
                }
            )
        end,
        clear = u15.clear,
        dispose = u15.dispose,
    }
end