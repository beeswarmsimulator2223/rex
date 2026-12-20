-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.creatorApiHttp
-- Decompile time: 9.49 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder)
local UrlBase = UrlBuilder.UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)
local u21 = {}

function u21.baseUrl(a1) -- Line: 45; upvalues: UrlBase (val); types: a1: table?
    return (a1 or {}).baseUrl or UrlBase.APIS
end

function u21.withoutRestrictedAcceptHeader(a1) -- Line: 50
    return {
        request = function(a1_2, a2) -- Line: 52; upvalues: a1 (val); types: a2: function
            local v1
            local v2 = nil

            if a1_2.headers ~= nil then
                v1 = {}

                for i, j in a1_2.headers do
                    if string.lower(i) ~= "accept" then
                        v1[i] = j
                    end
                end

                v2 = v1
            end

            v1 = table.clone(a1_2)
            v1.headers = v2

            return a1.request(v1, a2)
        end,
    }
end

function u21.readNetwork(a1) -- Line: 74; upvalues: u21 (val), HttpClient (val); types: a1: table?
    local v1 = a1 or {}
    local readNetwork = v1.readNetwork or v1.network

    if readNetwork ~= nil then
        return u21.withoutRestrictedAcceptHeader(readNetwork)
    end

    local v2 = HttpClient.createRequestInternalNetwork()

    return u21.withoutRestrictedAcceptHeader(if v1.retryReads ~= false then HttpClient.withRetry(v2) else v2)
end

function u21.mutatingNetwork(a1)
    -- Line: 86
    -- upvalues: u21 (val), withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    local v1 = a1 or {}
    return u21.withoutRestrictedAcceptHeader(v1.mutatingNetwork or v1.network or withCsrfRetry(HttpClient.createRequestInternalNetwork()))
end

function u21.imagePart(a1) -- Line: 93; types: a1: table
    return {
        name = "imageFile",
        value = a1.content,
        fileName = a1.fileName,
        contentType = a1.contentType,
    }
end

function u21.buildMultipartBody(a1) -- Line: 102; types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        table.insert(v1, "--" .. "-------CreatorMonetizationFormBoundary" .. "\r\n" .. (if j.fileName == nil then ("Content-Disposition: form-data; name=\"%s\""):format(j.name) else ("Content-Disposition: form-data; name=\"%s\"; filename=\"%s\""):format(j.name, j.fileName)) .. "\r\n" .. (if j.contentType == nil then "" else "Content-Type: " .. j.contentType .. "\r\n") .. "\r\n" .. j.value .. "\r\n")
    end

    table.insert(v1, "---------CreatorMonetizationFormBoundary--\r\n")

    return table.concat(v1)
end

local function tryJsonDecode(a1) -- Line: 118; upvalues: HttpService (val)
    if a1 ~= nil and a1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, if typeof(a1) ~= "buffer" then a1 else buffer.tostring(a1))

        if success then
            return err
        end

        return nil
    end

    return nil
end

local function isOk(a1) -- Line: 127; types: a1: number
    local v1 = false

    if a1 >= 200 then
        v1 = a1 < 300
    end

    return v1
end

function u21.errorFrom(a1) -- Line: 131; upvalues: HttpService (val)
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

    if typeof(v1) == "table" then
        local errorMessage = v1.errorMessage or v1.message

        if typeof(errorMessage) == "string" then
            return if typeof(v1.errorCode) ~= "string" then
                errorMessage
            else
                ("%*: %*"):format(v1.errorCode, errorMessage), a1.statusCode
        end
    end

    return (("http %d: %s"):format(a1.statusCode, if typeof(a1.responseBody) ~= "buffer" then a1.responseBody or "" else buffer.tostring(a1.responseBody))),
        a1.statusCode
end

function u21.jsonDecoder(a1) -- Line: 146; upvalues: u21 (val), HttpService (val); types: a1: function
    return function(a1_2) -- Line: 147; upvalues: u21 (upval), a1 (val), HttpService (upval)
        local v1
        local statusCode = a1_2.statusCode
        local v2 = false

        if statusCode >= 200 then
            v2 = statusCode < 300
        end

        if not v2 then
            v2, v1 = u21.errorFrom(a1_2)
            return nil, v2, v1
        end

        local responseBody = a1_2.responseBody

        if responseBody == nil then
            v1 = nil
        elseif responseBody ~= "" then
            local v3 = HttpService
            local success, err = pcall(HttpService.JSONDecode, v3, if typeof(responseBody) ~= "buffer" then responseBody else buffer.tostring(responseBody))
            v1 = if not success then nil else err
        else
            v1 = nil
        end

        return (a1(v1)), nil, nil
    end
end

function u21.noContentDecoder(a1) -- Line: 156; upvalues: u21 (val); types: a1: function
    return function(a1_2) -- Line: 157; upvalues: u21 (upval), a1 (val)
        local v1
        local statusCode = a1_2.statusCode
        local v2 = false

        if statusCode >= 200 then
            v2 = statusCode < 300
        end

        if v2 then
            return a1(), nil, nil
        end

        v2, v1 = u21.errorFrom(a1_2)

        return nil, v2, v1
    end
end

function u21.multipart(a1, a2, a3, a4, a5, a6)
    -- Line: 166
    -- upvalues: HttpClient (val), u21 (val)
    -- types: a2: string, a3: string, a4: table, a5: string, a6: function
    return HttpClient.asPromise(
        HttpClient.createRequest({
            networkImpl = a1,
            method = a2,
            url = a3,
            body = u21.buildMultipartBody(a4),
            headers = {},
            encode = HttpClient.encodeRaw("multipart/form-data; boundary=-------CreatorMonetizationFormBoundary"),
            decode = a6,
            analyticsKey = a5,
        })
    )
end

function u21.json(a1, a2, a3, a4, a5, a6)
    -- Line: 186
    -- upvalues: HttpClient (val)
    -- types: a2: string, a3: string, a5: string, a6: function
    return HttpClient.asPromise(
        HttpClient.createRequest({
            networkImpl = a1,
            method = a2,
            url = a3,
            body = a4,
            headers = {},
            decode = a6,
            analyticsKey = a5,
        })
    )
end

function u21.get(a1, a2, a3, a4)
    -- Line: 205
    -- upvalues: HttpClient (val), u21 (val)
    -- types: a1: table?, a2: string, a3: string, a4: function
    return HttpClient.asPromise(
        HttpClient.createRequest({
            method = "GET",
            networkImpl = u21.readNetwork(a1),
            url = a2,
            headers = {},
            analyticsKey = a3,
            decode = u21.jsonDecoder(a4),
        })
    )
end

function u21.withQuery(a1, a2) -- Line: 222; upvalues: UrlBuilder (val); types: a1: string, a2: table
    local v1 = {}

    for i, j in a2 do
        if j ~= nil and j ~= "" then
            v1[i] = j
        end
    end

    if next(v1) == nil then
        return a1
    end

    return UrlBuilder.UrlBuilder.addQueryString(a1, v1)
end

return u21