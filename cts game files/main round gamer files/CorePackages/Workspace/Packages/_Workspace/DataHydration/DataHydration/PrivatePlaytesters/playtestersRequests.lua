-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PrivatePlaytesters.playtestersRequests
-- Decompile time: 5.52 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function playtestersUrl(a1, a2) -- Line: 32; types: a1: string, a2: number
    return ("%s/v1/universes/%d/configuration/playtesters"):format(a1, a2)
end

local function resolveBase(a1) -- Line: 36; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.new("develop")

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 42
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

local function decodePlaytesterIds(a1) -- Line: 49
    local v1 = {}
    local playtesters = if type(a1) ~= "table" then nil else a1.playtesters

    if type(playtesters) == "table" then
        local userId
        local v2 = nil
        local v3 = nil

        for i, j in playtesters, v2, v3 do
            if type(j) == "number" then
                table.insert(v1, j)
            elseif type(j) == "table" then
                userId = j.userId or j.id

                if type(userId) == "number" then
                    table.insert(v1, userId)
                end
            end
        end
    end

    return v1
end

local function decodeEligibleIds(a1) -- Line: 73
    local playtesters, userId

    if type(if type(a1) ~= "table" then nil else a1.playtesters) ~= "table" then
        error("playtesters eligibility response has no playtesters list")
    end

    local v1 = {}

    for i, j in playtesters do
        if type(j) == "table" then
            userId = j.userId

            if j.isEligible == true and type(userId) == "number" then
                table.insert(v1, userId)
            end
        end
    end

    return v1
end

return {
    fetchPlaytesters = function(a1, a2)
        -- Line: 93
        -- upvalues: UrlBase (val), fetch (val), decodePlaytesterIds (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "private-playtesters.fetch",
                legacy = true,
                network = v1.network,
                url = ("%s/v1/universes/%d/configuration/playtesters"):format(v1.baseUrl or UrlBase.new("develop"), a1),
                decode = decodePlaytesterIds,
            }))
        )
    end,
    addPlaytester = function(a1, a2, a3)
        -- Line: 106
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), decodePlaytesterIds (val)
        -- upvalues: asPromise (val)
        -- types: a1: number, a2: table, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "POST", analyticsKey = "private-playtesters.add", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v1/universes/%d/configuration/playtesters"):format(baseUrl, a1)
        v2.body = {playtesters = a2}
        v2.decode = decodePlaytesterIds

        return asPromise((fetch(v2)))
    end,
    fetchEligiblePlaytesters = function(a1, a2, a3)
        -- Line: 126
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), decodeEligibleIds (val)
        -- upvalues: asPromise (val)
        -- types: a1: number, a2: table, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "POST", analyticsKey = "private-playtesters.eligibility", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = (("%s/v1/universes/%d/configuration/playtesters"):format(baseUrl, a1)) .. "/eligibility"
        v2.body = {playtesters = a2}
        v2.decode = decodeEligibleIds

        return asPromise((fetch(v2)))
    end,
    removePlaytester = function(a1, a2, a3)
        -- Line: 144
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), decodePlaytesterIds (val)
        -- upvalues: asPromise (val)
        -- types: a1: number, a2: number, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.new("develop")
        local v2 = {method = "DELETE", analyticsKey = "private-playtesters.remove", legacy = true}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/v1/universes/%d/configuration/playtesters"):format(baseUrl, a1)
        v2.body = {playtesters = {a2}}
        v2.decode = decodePlaytesterIds

        return asPromise((fetch(v2)))
    end,
}