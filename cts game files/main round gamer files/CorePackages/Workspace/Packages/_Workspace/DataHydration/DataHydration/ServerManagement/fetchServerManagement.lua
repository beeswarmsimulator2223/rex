-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ServerManagement.fetchServerManagement
-- Decompile time: 3.24 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.ServerManagementStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function resolveBase(a1) -- Line: 20; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.APIS

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 25
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

return {
    fetchListRestartStatuses = function(a1, a2)
        -- Line: 32
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "server-management.list-restart-statuses",
                network = v1.network,
                url = ("%s%s/universes/%d/restarts"):format(v1.baseUrl or UrlBase.APIS, "/server-management/v1", a1),
                decode = function(a1) -- Line: 42
                    return a1
                end,
            }))
        )
    end,
    fetchForecastRestart = function(a1, a2)
        -- Line: 49
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "server-management.forecast-restart",
                network = v1.network,
                url = ("%s%s/universes/%d/restarts:forecast"):format(v1.baseUrl or UrlBase.APIS, "/server-management/v1", a1),
                decode = function(a1) -- Line: 59
                    return a1
                end,
            }))
        )
    end,
    launchRestart = function(a1, a2, a3)
        -- Line: 66
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.APIS
        local v2 = {method = "POST", analyticsKey = "server-management.launch-restart"}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s%s/universes/%d/restarts"):format(baseUrl, "/server-management/v1", a1)
        v2.body = a2 or {}

        function v2.decode(a1) -- Line: 78
            return a1
        end

        return asPromise((fetch(v2)))
    end,
}