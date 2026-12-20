-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.fetchGifting
-- Decompile time: 2.81 ms

local HttpService = game:GetService("HttpService")
local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local GiftErrorModel = require(Gifting.Models.GiftErrorModel)

require(Gifting.Types)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local u26 = {400, 403, 404, 503}

local function decodeErrorBody(a1) -- Line: 41; upvalues: HttpService (val)
    local responseBody = a1.responseBody
    local v1 = if typeof(responseBody) ~= "buffer" then
        responseBody
    else
        buffer.tostring(responseBody)

    if v1 ~= nil and v1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, v1)

        if success and type(err) == "table" then
            return err
        end

        return {}
    end

    return {}
end

return function(a1)
    -- Line: 52
    -- upvalues: GiftErrorModel (val), decodeErrorBody (val), u26 (val), fetch (val), asPromise (val), Promise (val)
    -- types: a1: table
    local v1
    local u1 = nil
    local v2 = {}

    for i, j in u26 do
        v1 = {
            function(a1) -- Line: 55; upvalues: u1 (ref), GiftErrorModel (upval), decodeErrorBody (upval)
                u1 = GiftErrorModel.format(decodeErrorBody(a1), a1.statusCode)
            end,
        }
        v2[j] = v1
    end

    return ((asPromise(
        (fetch({
            retry = false,
            network = a1.network,
            method = a1.method,
            url = a1.url,
            body = a1.body,
            analyticsKey = a1.analyticsKey,
            decode = function(a1_2) -- Line: 64; upvalues: a1 (val)
                local v1, v2 = a1.decode(a1_2)

                if v1 == nil then
                    error(v2 or "malformed response", 0)
                end

                return v1
            end,
            statusCodeActions = v2,
        }))
    )):catch(function(a1) -- Line: 84; upvalues: Promise (upval), u1 (ref), GiftErrorModel (upval)
        return Promise.reject(
            u1 or GiftErrorModel.format(
                {},
                a1.responseCode,
                a1.errorMessage
            )
        )
    end))
end