-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePermissions.createGamePermissionsStore
-- Decompile time: 1.96 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)

require(DataHydration.DataHydrationTypes)

local fetchGamePermissions = require(script.Parent.fetchGamePermissions)
require(script.Parent.GamePermissionsStoreTypes)

return function(a1)
    -- Line: 22
    -- upvalues: createDataCache (val), createDataResolver (val), fetchGamePermissions (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local u9 = createDataResolver({
        supportsMultiGet = false,
        replaceItems = true,
        cache = createDataCache(),
        fetchFn = function(a1, a2) -- Line: 30; upvalues: fetchGamePermissions (upval), u2 (val); types: a1: string
            return fetchGamePermissions.fetchUniversePermissions(
                tonumber(a1),
                {network = u2.network, baseUrl = u2.baseUrl}
            )
        end,
    })

    return {
        fetchUniversePermissions = function(a1) -- Line: 42; upvalues: u9 (val); types: a1: number
            return u9.fetchItem((tostring(a1)))
        end,
        getAndFetchUniversePermissions = function(a1) -- Line: 45; upvalues: u9 (val); types: a1: number
            return u9.getAndFetchItem((tostring(a1)))
        end,
        clear = u9.clear,
        dispose = u9.dispose,
    }
end