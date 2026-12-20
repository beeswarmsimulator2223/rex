-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.createRatingDisplayResolver
-- Decompile time: 2.73 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchRatingDisplay = require(script.Parent.fetchRatingDisplay)
require(script.Parent.ExperienceGuidelinesStoreTypes)

local function toIds(a1) -- Line: 18; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = (tostring(j))
    end

    return v1
end

return function(a1)
    -- Line: 26
    -- upvalues: createDataResolver (val), createDataCache (val), fetchRatingDisplay (val)
    -- types: a1: table
    local u6 = createDataResolver({
        queueProcessDelaySec = 0,
        replaceItems = true,
        ignoreResponsesAfterTimeout = true,
        cache = createDataCache(),
        fetchFn = function(a1_2) -- Line: 36; upvalues: fetchRatingDisplay (upval), a1 (val); types: a1_2: table
            local v1 = {}

            for i in a1_2 do
                table.insert(v1, (tonumber(i)))
            end

            return fetchRatingDisplay.fetchBatchRatingDisplay(v1, a1)
        end,
    })
    return {
        getRatingDisplay = function(a1) -- Line: 46; upvalues: u6 (val); types: a1: number
            return (u6.getCachedItem((tostring(a1))))
        end,
        getAndFetchRatingDisplay = function(a1) -- Line: 49; upvalues: u6 (val); types: a1: number
            return (u6.getAndFetchItem((tostring(a1))))
        end,
        getAndFetchRatingDisplays = function(a1) -- Line: 52; upvalues: u6 (val); types: a1: table
            local getAndFetchItems = u6.getAndFetchItems
            local v1 = table.create(#a1)

            for i, j in a1 do
                v1[i] = (tostring(j))
            end

            return getAndFetchItems(v1)
        end,
        fetchRatingDisplay = function(a1) -- Line: 55; upvalues: u6 (val); types: a1: number
            return (u6.fetchItem((tostring(a1))))
        end,
        getAccountResetGeneration = u6.getAccountResetGeneration,
        clear = u6.clear,
        dispose = u6.dispose,
    }
end