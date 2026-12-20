-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.createOutfitLookStore
-- Decompile time: 1.12 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)

require(DataHydration.DataHydrationTypes)

local fetchLookByOutfit = require(script.Parent.Requests.fetchLookByOutfit)

return function(a1) -- Line: 25; upvalues: createSingleEntityResolver (val), fetchLookByOutfit (val)
    local v1 = createSingleEntityResolver(
        function(a1_2) -- Line: 26; upvalues: fetchLookByOutfit (upval), a1 (val); types: a1_2: number
            return fetchLookByOutfit(a1_2, a1)
        end,
        {resolver = {replaceItems = true}}
    )
    return {
        getCachedLookByOutfit = v1.get,
        getAndFetchLookByOutfit = v1.getAndFetch,
        clear = v1.clear,
        dispose = v1.dispose,
    }
end