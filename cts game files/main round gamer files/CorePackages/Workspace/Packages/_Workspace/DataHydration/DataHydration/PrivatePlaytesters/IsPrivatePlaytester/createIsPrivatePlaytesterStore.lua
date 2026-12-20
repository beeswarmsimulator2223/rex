-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.IsPrivatePlaytester.createIsPrivatePlaytesterStore
-- Decompile time: 1.62 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchIsPrivatePlaytester = require(script.Parent.fetchIsPrivatePlaytester)

require(script.Parent.IsPrivatePlaytesterStoreTypes)

return function(a1)
    -- Line: 18
    -- upvalues: createSingleEntityResolver (val), fetchIsPrivatePlaytester (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local v2 = createSingleEntityResolver(function(a1)
        -- Line: 22
        -- upvalues: fetchIsPrivatePlaytester (upval), u3 (val)
        -- types: a1: number
        return fetchIsPrivatePlaytester(a1, u3)
    end)

    return {
        get = v2.get,
        fetch = v2.fetch,
        getAndFetch = v2.getAndFetch,
        update = v2.update,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end