-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseActivation.createUniverseActivationStore
-- Decompile time: 3.68 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchUniverseActivation = require(script.Parent.fetchUniverseActivation)

require(script.Parent.UniverseActivationStoreTypes)

return function(a1)
    -- Line: 19
    -- upvalues: createSingleEntityResolver (val), fetchUniverseActivation (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u9 = createSingleEntityResolver(function(a1)
        -- Line: 23
        -- upvalues: fetchUniverseActivation (upval), u3 (val)
        -- types: a1: number
        return fetchUniverseActivation.fetchEligibility(a1, u3)
    end)
    local u12 = createSingleEntityResolver(function(a1)
        -- Line: 26
        -- upvalues: fetchUniverseActivation (upval), u3 (val)
        -- types: a1: number
        return fetchUniverseActivation.fetchAudiences(a1, u3)
    end)

    return {
        getEligibility = u9.get,
        fetchEligibility = u9.fetch,
        getAndFetchEligibility = u9.getAndFetch,
        refreshEligibility = function(a1) -- Line: 32; upvalues: fetchUniverseActivation (upval), u3 (val), u9 (val); types: a1: number
            return (fetchUniverseActivation.fetchEligibility(a1, u3)):andThen(function(a1_2)
                -- Line: 35
                -- upvalues: u9 (upval), a1 (val)
                u9.cache.replaceItem(tostring(a1), a1_2)
                return a1_2
            end)
        end,
        updateEligibility = u9.update,
        activate = function(a1, a2)
            -- Line: 41
            -- upvalues: fetchUniverseActivation (upval), u3 (val), u9 (val)
            -- types: a1: number
            return (fetchUniverseActivation.activate(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 42
                -- upvalues: u9 (upval), a1 (val)
                u9.fetch(a1)
                return a1_2
            end)
        end,
        deactivate = function(a1) -- Line: 48; upvalues: fetchUniverseActivation (upval), u3 (val), u9 (val); types: a1: number
            return (fetchUniverseActivation.deactivate(a1, u3)):andThen(function(a1_2)
                -- Line: 49
                -- upvalues: u9 (upval), a1 (val)
                u9.fetch(a1)
                return a1_2
            end)
        end,
        setAudiences = function(a1, a2)
            -- Line: 55
            -- upvalues: fetchUniverseActivation (upval), u3 (val), u12 (val)
            -- types: a1: number, a2: table
            return (fetchUniverseActivation.setAudiences(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 58
                -- upvalues: u12 (upval), a1 (val)
                u12.update(a1, a1_2)
                return a1_2
            end)
        end,
        getAudiences = u12.get,
        fetchAudiences = u12.fetch,
        getAndFetchAudiences = u12.getAndFetch,
        clear = function() -- Line: 64; upvalues: u9 (val), u12 (val)
            u9.clear()
            u12.clear()
        end,
        dispose = function() -- Line: 69; upvalues: u9 (val), u12 (val)
            u9.dispose()
            u12.dispose()
        end,
    }
end