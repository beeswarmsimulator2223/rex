-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseActivation.fetchUniverseActivation
-- Decompile time: 8.42 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.UniverseActivationStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function eligibilityUrl(a1, a2) -- Line: 18; types: a1: string, a2: number
    return ("%s/v1/universes/%d/activation-eligibility"):format(a1, a2)
end

local function activateUrl(a1, a2) -- Line: 22; types: a1: string, a2: number
    return ("%s/v1/universes/%d/activate"):format(a1, a2)
end

local function deactivateUrl(a1, a2) -- Line: 26; types: a1: string, a2: number
    return ("%s/v1/universes/%d/deactivate"):format(a1, a2)
end

local function v2ConfigurationUrl(a1, a2) -- Line: 30; types: a1: string, a2: number
    return ("%s/v2/universes/%d/configuration"):format(a1, a2)
end

local function resolveBase(a1) -- Line: 34; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.new("develop")

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 39
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

return {
    fetchEligibility = function(a1, a2)
        -- Line: 46
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "universe-activation.get-eligibility",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/universes/%d/activation-eligibility"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 57
                    return a1
                end,
            }))
        )
    end,
    activate = function(a1, a2, a3)
        -- Line: 64
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        v1 = {}

        if a2 and a2.versionId ~= nil then
            v1.versionId = a2.versionId
        end

        local v2 = {method = "POST", analyticsKey = "universe-activation.activate", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v1/universes/%d/activate"):format(baseUrl, a1)
        v2.body = v1

        function v2.decode(a1) -- Line: 82
            return {isActive = true}
        end

        return asPromise((fetch(v2)))
    end,
    deactivate = function(a1, a2)
        -- Line: 89
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "POST", analyticsKey = "universe-activation.deactivate", legacy = true}
        local network_2 = (a2 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v1/universes/%d/deactivate"):format(baseUrl, a1)
        v2.body = {}

        function v2.decode(a1) -- Line: 98
            return {isActive = false}
        end

        return asPromise((fetch(v2)))
    end,
    fetchAudiences = function(a1, a2)
        -- Line: 105
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "universe-activation.get-audiences",
                legacy = true,
                network = v1.network,
                url = ("%s/v2/universes/%d/configuration"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = function(a1) -- Line: 116
                    return a1
                end,
            }))
        )
    end,
    setAudiences = function(a1, a2, a3)
        -- Line: 123
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a2: table, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "PATCH", analyticsKey = "universe-activation.set-audiences", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v2/universes/%d/configuration"):format(baseUrl, a1)
        v2.body = {audiences = a2}

        function v2.decode(a1_2) -- Line: 136; upvalues: a1 (val), a2 (val)
            if a1_2 and typeof(a1_2) == "table" and a1_2.audiences ~= nil then
                return a1_2
            end

            return {id = a1, audiences = a2}
        end

        return asPromise((fetch(v2)))
    end,
}