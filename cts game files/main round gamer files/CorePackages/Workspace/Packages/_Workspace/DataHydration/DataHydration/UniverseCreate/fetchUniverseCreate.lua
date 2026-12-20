-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UniverseCreate.fetchUniverseCreate
-- Decompile time: 3.77 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.UniverseCreateStoreTypes)

local function tryJsonDecode(a1) -- Line: 15; upvalues: HttpService (val)
    if a1 ~= nil and a1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(a1) ~= "buffer" then a1 else buffer.tostring(a1))

        if success then
            return err
        end

        return nil
    end

    return nil
end

local function decode(a1) -- Line: 25; upvalues: HttpService (val)
    local v1
    local responseBody = a1.responseBody

    if responseBody == nil then
        v1 = nil
    elseif responseBody ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody))
        v1 = if not success then nil else err
    else
        v1 = nil
    end

    if typeof(v1) == "table"
        and typeof(v1.code) == "string"
        and typeof(v1.message) == "string" then
        return nil, (("%s: %s"):format(v1.code, v1.message)), a1.statusCode
    end

    if not (a1.statusCode < 200) and not (300 <= a1.statusCode) then
        return v1, nil, nil
    end

    return nil,
        (("http %d: %s"):format(a1.statusCode, if typeof(a1.responseBody) ~= "buffer" then a1.responseBody or "" else buffer.tostring(a1.responseBody))),
        a1.statusCode
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: withCsrfRetry (val), HttpClient (val), UrlBase (val), decode (val)
    -- types: a2: table?
    local v1 = a2 or {}
    return HttpClient.asPromise(
        (HttpClient.createRequest({
            method = "POST",
            analyticsKey = "universes-create.create",
            networkImpl = v1.network or withCsrfRetry(HttpClient.createRequestInternalNetwork()),
            url = (v1.baseUrl or UrlBase.APIS) .. "/universes/v1/universes/create",
            body = a1,
            decode = decode,
        }))
    )
end