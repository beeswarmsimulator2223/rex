-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.fetchAuthTicket
-- Decompile time: 3.61 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("VrCommon").Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.LuauPolyfill)

local Url = require(Parent.Http).Url

local function getClientAssertion(a1) -- Line: 16; upvalues: HttpClient (val), Url (val)
    return HttpClient.asPromise(
        HttpClient.createRequest({
            method = "GET",
            analyticsKey = "auth.client-assertion",
            networkImpl = a1,
            url = ("%*v1/client-assertion/"):format(Url.AUTH_URL),
            decode = HttpClient.decodeJson(function(a1) -- Line: 22
                if typeof(a1) == "table" then
                    return a1.clientAssertion
                end

                return nil
            end),
            headers = {},
        })
    )
end

local function decodeTicket(a1) -- Line: 30; upvalues: HttpClient (val)
    local v1, v2
    _, v1, v2 = HttpClient.decodeJson(function() -- Line: 31
        return true
    end)(a1)

    if v1 ~= nil then
        return nil, v1, v2
    end

    local v3 = if not a1.headers then nil else a1.headers["rbx-authentication-ticket"]

    if typeof(v3) == "string" and v3 ~= "" then
        return v3, nil, nil
    end

    return nil, "missing authentication ticket", a1.statusCode
end

return function(a1)
    -- Line: 46
    -- upvalues: HttpClient (val), getClientAssertion (val), Url (val), HttpService (val), decodeTicket (val)
    local u4 = a1

    if not u4 then
        u4 = HttpClient.createRequestInternalNetwork()
    end

    return (getClientAssertion(u4):catch(function() -- Line: 49
        return nil
    end)):andThen(function(a1)
        -- Line: 52
        -- upvalues: HttpClient (upval), u4 (val), Url (upval), HttpService (upval), decodeTicket (upval)
        -- types: a1: string?
        return HttpClient.asPromise(
            HttpClient.createRequest({
                method = "POST",
                analyticsKey = "auth.authentication-ticket",
                networkImpl = u4,
                url = ("%*v1/authentication-ticket/"):format(Url.AUTH_URL),
                body = if not a1 then "{}" else HttpService:JSONEncode({clientAssertion = a1}),
                encode = HttpClient.encodeRaw("application/json"),
                decode = decodeTicket,
                headers = {},
            })
        )
    end)
end