-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ShareLinkMetadata.fetchShareLinkMetadata
-- Decompile time: 2.66 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase

require(script.Parent.ShareLinkMetadataStoreTypes)

local function normalizeId(a1) -- Line: 18
    if a1 == nil then
        return nil
    end

    return (tostring(a1))
end

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: HttpClient (val), UrlBase (val), HttpService (val)
    -- types: a1: string, a2: string, a3: table?
    local v1 = a3 or {}
    local fetch = HttpClient.fetch
    local v2 = {method = "POST", analyticsKey = "share-link-metadata.get", network = v1.network}
    local baseUrl = v1.baseUrl or UrlBase.APIS
    v2.url = baseUrl .. "/sharelinks/v1/get-metadata"
    v2.body = {linkId = a1, linkType = a2}

    function v2.decode(a1) -- Line: 40; upvalues: HttpService (upval)
        if a1.data == nil then
            error("Share link metadata response is missing data")
        end

        local v1 = HttpService:JSONDecode(a1.data)
        local v2 = {}
        local universeId = v1.universeId
        v2.universeId = if universeId ~= nil then tostring(universeId) else nil
        local placeId = v1.placeId
        v2.placeId = if placeId ~= nil then tostring(placeId) else nil

        return v2
    end

    return HttpClient.asPromise((fetch(v2)))
end