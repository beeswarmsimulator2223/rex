-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseCreate.createUniverseCreateStore
-- Decompile time: 1.80 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local fetchUniverseCreate = require(script.Parent.fetchUniverseCreate)
require(script.Parent.UniverseCreateStoreTypes)

local UniverseSearch = require(DataHydration.UniverseSearch)

return function(a1) -- Line: 20; upvalues: UniverseSearch (val), fetchUniverseCreate (val); types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local getSearchStore = u2.getSearchStore

    if not getSearchStore then
        function getSearchStore() -- Line: 22; upvalues: UniverseSearch (upval)
            return UniverseSearch.getUniverseSearchStore()
        end
    end

    return {
        createUniverse = function(a1) -- Line: 26; upvalues: fetchUniverseCreate (upval), u2 (val), getSearchStore (val)
            return (fetchUniverseCreate(
                a1,
                {network = u2.network, baseUrl = u2.baseUrl}
            )):andThen(function(a1) -- Line: 30; upvalues: getSearchStore (upval)
                getSearchStore().invalidateAll()
                return a1
            end)
        end,
    }
end