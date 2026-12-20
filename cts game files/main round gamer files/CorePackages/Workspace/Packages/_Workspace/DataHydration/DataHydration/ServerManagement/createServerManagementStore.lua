-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ServerManagement.createServerManagementStore
-- Decompile time: 2.18 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local createSingleEntityResolver = require(DataHydration.createSingleEntityResolver)
local fetchServerManagement = require(script.Parent.fetchServerManagement)

require(script.Parent.ServerManagementStoreTypes)

return function(a1)
    -- Line: 21
    -- upvalues: createSingleEntityResolver (val), fetchServerManagement (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local u3 = {network = v1.network, baseUrl = v1.baseUrl}
    local u9 = createSingleEntityResolver(function(a1)
        -- Line: 25
        -- upvalues: fetchServerManagement (upval), u3 (val)
        -- types: a1: number
        return fetchServerManagement.fetchListRestartStatuses(a1, u3)
    end)
    local u12 = createSingleEntityResolver(function(a1)
        -- Line: 28
        -- upvalues: fetchServerManagement (upval), u3 (val)
        -- types: a1: number
        return fetchServerManagement.fetchForecastRestart(a1, u3)
    end)

    return {
        getRestartStatuses = u9.get,
        fetchRestartStatuses = u9.fetch,
        getAndFetchRestartStatuses = u9.getAndFetch,
        getForecast = u12.get,
        fetchForecast = u12.fetch,
        getAndFetchForecast = u12.getAndFetch,
        launchRestart = function(a1, a2) -- Line: 32; upvalues: fetchServerManagement (upval), u3 (val), u9 (val); types: a1: number
            return (fetchServerManagement.launchRestart(a1, a2, u3)):andThen(function(a1_2)
                -- Line: 33
                -- upvalues: u9 (upval), a1 (val)
                u9.fetch(a1)
                return a1_2
            end)
        end,
        clear = function() -- Line: 40; upvalues: u9 (val), u12 (val)
            u9.clear()
            u12.clear()
        end,
        dispose = function() -- Line: 45; upvalues: u9 (val), u12 (val)
            u9.dispose()
            u12.dispose()
        end,
    }
end