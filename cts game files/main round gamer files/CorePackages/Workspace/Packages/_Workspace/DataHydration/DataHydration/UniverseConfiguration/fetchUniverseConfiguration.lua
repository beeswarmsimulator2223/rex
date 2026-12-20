-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseConfiguration.fetchUniverseConfiguration
-- Decompile time: 6.18 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.UniverseConfigurationStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function summaryUrl(a1, a2) -- Line: 16; types: a1: string, a2: number
    return ("%s/v1/universes/%d"):format(a1, a2)
end

local function configurationUrl(a1, a2) -- Line: 20; types: a1: string, a2: number
    return ("%s/v1/universes/%d/configuration"):format(a1, a2)
end

local function patchConfigurationUrl(a1, a2) -- Line: 24; types: a1: string, a2: number
    return ("%s/v2/universes/%d/configuration"):format(a1, a2)
end

local function teamCreateUrl(a1, a2) -- Line: 28; types: a1: string, a2: number
    return ("%s/v1/universes/%d/teamcreate"):format(a1, a2)
end

local function resolveBase(a1) -- Line: 34; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.new("develop")

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 40
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

return {
    fetchSummary = function(a1, a2)
        -- Line: 47
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "universe-configuration.get-summary",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/universes/%d"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 58
                    return a1
                end,
            }))
        )
    end,
    fetchConfiguration = function(a1, a2)
        -- Line: 65
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "universe-configuration.get-configuration",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/universes/%d/configuration"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 76
                    return a1
                end,
            }))
        )
    end,
    patchConfiguration = function(a1, a2, a3)
        -- Line: 83
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "PATCH", analyticsKey = "universe-configuration.patch-configuration", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v2/universes/%d/configuration"):format(baseUrl, a1)
        v2.body = a2

        function v2.decode(a1) -- Line: 96
            if a1.studioAccessToApisAllowed ~= nil then
                a1.isStudioAccessToApisAllowed = a1.studioAccessToApisAllowed
            end

            return a1
        end

        return asPromise((fetch(v2)))
    end,
    fetchTeamCreate = function(a1, a2)
        -- Line: 107
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "universe-configuration.get-team-create",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/universes/%d/teamcreate"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 118
                    return a1
                end,
            }))
        )
    end,
    setTeamCreate = function(a1, a2, a3)
        -- Line: 125
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a2: boolean, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "PATCH", analyticsKey = "universe-configuration.set-team-create", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v1/universes/%d/teamcreate"):format(baseUrl, a1)
        v2.body = {isEnabled = a2}

        function v2.decode(a1) -- Line: 139; upvalues: a2 (val)
            return {isEnabled = a2}
        end

        return asPromise((fetch(v2)))
    end,
}