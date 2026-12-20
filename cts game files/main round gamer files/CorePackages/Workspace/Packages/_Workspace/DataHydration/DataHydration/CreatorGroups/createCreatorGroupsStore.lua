-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorGroups.createCreatorGroupsStore
-- Decompile time: 1.77 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchCreatorGroups = require(script.Parent.fetchCreatorGroups)
require(script.Parent.CreatorGroupsStoreTypes)

return function(a1)
    -- Line: 22
    -- upvalues: createDataCache (val), createDataResolver (val), fetchCreatorGroups (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u9 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2) -- Line: 30; upvalues: fetchCreatorGroups (upval), u2 (val); types: a1: string
            return fetchCreatorGroups(
                a1,
                {network = u2.network, baseUrl = u2.baseUrl}
            )
        end,
    })

    return {
        getGroups = function(a1) -- Line: 39; upvalues: u9 (val)
            return u9.getCachedItem(a1)
        end,
        fetchGroups = function(a1) -- Line: 42; upvalues: u9 (val)
            return u9.fetchItem(a1)
        end,
        getAndFetchGroups = function(a1) -- Line: 45; upvalues: u9 (val)
            return u9.getAndFetchItem(a1)
        end,
        clear = u9.clear,
        dispose = u9.dispose,
    }
end