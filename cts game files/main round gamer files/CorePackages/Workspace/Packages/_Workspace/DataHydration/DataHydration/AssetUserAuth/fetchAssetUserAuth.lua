-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.AssetUserAuth.fetchAssetUserAuth
-- Decompile time: 11.31 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.AssetUserAuthStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function resolveBase(a1) -- Line: 27; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.APIS

    return network, baseUrl
end

local function resolveMutatingNetwork(a1)
    -- Line: 32
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

local function buildMultipartBody(a1, a2, a3) -- Line: 37; types: a1: string, a2: string?, a3: string?
    local v1 = "---------PublishServiceCreateAsset\r\nContent-Disposition: form-data; name=\"request\"\r\nContent-Type: application/json\r\n\r\n"
        .. a1 .. "\r\n"

    if a2 then
        v1 = ((((v1 .. "---------PublishServiceCreateAsset\r\n")
            .. "Content-Disposition: form-data; name=\"fileContent\"; filename=\"contentToUpload\"\r\n")
            .. "Content-Type: " .. (a3 or "application/octet-stream") .. "\r\n")
            .. "\r\n")
            .. a2 .. "\r\n"
    end

    return v1 .. "---------PublishServiceCreateAsset--\r\n"
end

local createRequest = HttpClient.createRequest
local encodeRaw = HttpClient.encodeRaw
local decodeJson = HttpClient.decodeJson

local function multipartRequest(a1, a2, a3, a4, a5)
    -- Line: 59
    -- upvalues: createRequest (val), encodeRaw (val), decodeJson (val), asPromise (val)
    -- types: a2: string, a3: string, a4: string, a5: string
    return asPromise(
        (createRequest({
            networkImpl = a1,
            method = a2,
            url = a3,
            body = a4,
            headers = {},
            encode = encodeRaw("multipart/form-data; boundary=-------PublishServiceCreateAsset"),
            decode = decodeJson(function(a1) -- Line: 73
                return a1
            end),
            analyticsKey = a5,
        }))
    )
end

return {
    patchAssetIcon = function(a1, a2, a3)
        -- Line: 83
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: string, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets/%s?updateMask=icon"):format(v1.baseUrl or UrlBase.APIS, a1)
        local v2 = {method = "PATCH", analyticsKey = "asset-user-auth.patch-icon"}
        local network_2 = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = v1
        v2.body = a2

        function v2.decode(a1) -- Line: 96
            return a1
        end

        return asPromise((fetch(v2)))
    end,
    updateIcon = function(a1, a2, a3)
        -- Line: 103
        -- upvalues: UrlBase (val), HttpService (val), multipartRequest (val), withCsrfRetry (val), HttpClient (val)
        -- types: a1: string, a2: string, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets/%s?updateMask=icon"):format(v1.baseUrl or UrlBase.APIS, a1)

        return multipartRequest(
            (a3 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork()),
            "PATCH",
            v1,
            ("---------PublishServiceCreateAsset\r\nContent-Disposition: form-data; name=\"request\"\r\nContent-Type: application/json\r\n\r\n"
                .. (HttpService:JSONEncode({assetId = tonumber(a1), icon = ("assets/%*"):format(a2)}))
                    .. "\r\n")
                .. "---------PublishServiceCreateAsset--\r\n",
            "asset-user-auth.update-icon"
        )
    end,
    getAsset = function(a1, a2, a3)
        -- Line: 118
        -- upvalues: UrlBase (val), HttpService (val), fetch (val), asPromise (val)
        -- types: a1: string, a2: string?, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets/%s"):format(v1.baseUrl or UrlBase.APIS, a1)

        if a2 then
            v1 = ("%s?readMask=%s"):format(v1, (HttpService:UrlEncode(a2)))
        end

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "asset-user-auth.get-asset",
                network = network,
                retry = if not a3 then nil else a3.retry,
                url = v1,
                decode = function(a1) -- Line: 130
                    return a1
                end,
            }))
        )
    end,
    getPreviews = function(a1, a2)
        -- Line: 137
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: string, a2: table?
        local v1 = a2 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets/%s?readMask=previews"):format(v1.baseUrl or UrlBase.APIS, a1)

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "asset-user-auth.get-previews",
                network = network,
                url = v1,
                decode = function(a1) -- Line: 145
                    return a1.previews or {}
                end,
            }))
        )
    end,
    updatePreviews = function(a1, a2, a3)
        -- Line: 152
        -- upvalues: UrlBase (val), HttpService (val), multipartRequest (val), withCsrfRetry (val), HttpClient (val)
        -- types: a1: string, a2: table, a3: table?
        local v1 = a3 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets/%s?updateMask=previews"):format(v1.baseUrl or UrlBase.APIS, a1)

        return multipartRequest(
            (a3 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork()),
            "PATCH",
            v1,
            ("---------PublishServiceCreateAsset\r\nContent-Disposition: form-data; name=\"request\"\r\nContent-Type: application/json\r\n\r\n"
                .. (HttpService:JSONEncode({assetId = tonumber(a1), previews = a2})) .. "\r\n")
                .. "---------PublishServiceCreateAsset--\r\n",
            "asset-user-auth.update-previews"
        )
    end,
    createImageAsset = function(a1, a2, a3, a4)
        -- Line: 167
        -- upvalues: UrlBase (val), HttpService (val), multipartRequest (val), withCsrfRetry (val), HttpClient (val)
        -- types: a1: string, a2: string, a4: table?
        local v1 = a4 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/assets"):format(v1.baseUrl or UrlBase.APIS)
        local v2 = if not a3.groupId then
            {userId = a3.userId or ""}
        else
            {groupId = a3.groupId}
        local v3 = HttpService:JSONEncode({
            assetType = "Image",
            displayName = a3.displayName or "Game Thumbnail",
            description = a3.description or "Game thumbnail from capture",
            creationContext = {creator = v2},
        })
        local v4 = "---------PublishServiceCreateAsset\r\nContent-Disposition: form-data; name=\"request\"\r\nContent-Type: application/json\r\n\r\n"
            .. v3 .. "\r\n"

        if a1 then
            v4 = ((((v4 .. "---------PublishServiceCreateAsset\r\n")
                .. "Content-Disposition: form-data; name=\"fileContent\"; filename=\"contentToUpload\"\r\n")
                .. "Content-Type: " .. (a2 or "application/octet-stream") .. "\r\n")
                .. "\r\n")
                .. a1 .. "\r\n"
        end

        v4 = v4 .. "---------PublishServiceCreateAsset--\r\n"

        return multipartRequest(
            (a4 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork()),
            "POST",
            v1,
            v4,
            "asset-user-auth.create-image-asset"
        )
    end,
    fetchOperation = function(a1, a2)
        -- Line: 188
        -- upvalues: UrlBase (val), fetch (val), asPromise (val)
        -- types: a1: string, a2: table?
        local v1 = a2 or {}
        local network = v1.network
        v1 = ("%s/assets/user-auth/v1/operations/%s"):format(v1.baseUrl or UrlBase.APIS, a1)

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "asset-user-auth.get-operation",
                network = network,
                url = v1,
                decode = function(a1) -- Line: 196
                    return a1
                end,
            }))
        )
    end,
}