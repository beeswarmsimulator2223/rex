-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorEligibility.createCreatorEligibilityStore
-- Decompile time: 1.55 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchCreatorEligibility = require(script.Parent.fetchCreatorEligibility)

require(script.Parent.CreatorEligibilityStoreTypes)

return function(a1)
    -- Line: 18
    -- upvalues: createSingleEntityResolver (val), fetchCreatorEligibility (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local v2 = createSingleEntityResolver(function(a1)
        -- Line: 22
        -- upvalues: fetchCreatorEligibility (upval), u3 (val)
        -- types: a1: number
        return fetchCreatorEligibility.fetchEligibility(a1, u3)
    end)

    return {
        getEligibility = v2.get,
        fetchEligibility = v2.fetch,
        getAndFetchEligibility = v2.getAndFetch,
        updateEligibility = v2.update,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end