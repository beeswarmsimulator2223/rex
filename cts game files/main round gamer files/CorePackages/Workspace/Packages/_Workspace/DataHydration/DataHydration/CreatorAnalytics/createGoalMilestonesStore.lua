-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAnalytics.createGoalMilestonesStore
-- Decompile time: 1.81 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchGoalMilestones = require(script.Parent.fetchGoalMilestones)
require(script.Parent.GoalMilestonesTypes)

return function(a1)
    -- Line: 24
    -- upvalues: createDataCache (val), createDataResolver (val), fetchGoalMilestones (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u13 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(v1.ttlSeconds),
        fetchFn = function(a1, a2) -- Line: 36; upvalues: fetchGoalMilestones (upval), u3 (val); types: a1: string
            return fetchGoalMilestones(tonumber(a1), u3)
        end,
    })

    return {
        getAndFetchGoalMilestones = function(a1) -- Line: 41; upvalues: u13 (val); types: a1: number
            return (u13.getAndFetchItem((tostring(a1))))
        end,
        clear = u13.clear,
        dispose = u13.dispose,
    }
end