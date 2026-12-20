-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.NetworkRequests.HttpRequest
-- Decompile time: 7.02 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local ErrorTransferModel = require(CurrencyTransfers.Models.ErrorTransferModel)
local u18 = {}
u18.__index = u18

function u18.new(a1) -- Line: 26; upvalues: u18 (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.http = a1 or game:GetService("HttpService")
    v1.networkImpl = nil

    return v1
end

function u18.fromNetworkImpl(a1) -- Line: 39; upvalues: u18 (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.http = nil
    v1.networkImpl = a1

    return v1
end

local function rejectFromNetworkImpl(a1, a2) -- Line: 50; upvalues: HttpService (val), ErrorTransferModel (val)
    local StatusCode = a2 and a2.StatusCode or 0
    local Body = a2 and a2.Body
    local v1 = nil

    if type(Body) == "table" then
        v1 = Body
    elseif type(Body) == "string" and Body ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, Body)

        if success then
            v1 = err
        end
    end

    if v1 then
        a1(ErrorTransferModel.format(v1))
        return
    end

    a1({status = StatusCode, body = Body})
end

function u18.get(a1, a2) -- Line: 79; upvalues: Promise (val), rejectFromNetworkImpl (val), ErrorTransferModel (val)
    if a1.networkImpl then
        return Promise.new(function(a1_2, a2_2)
            -- Line: 81
            -- upvalues: a1 (val), a2 (val), rejectFromNetworkImpl (upval)
            (a1.networkImpl(
                a2,
                "GET",
                {headers = {Accept = "application/json"}}
            )):andThen(
                function(a1) -- Line: 87; upvalues: a1_2 (val)
                    a1_2(a1.responseBody)
                end,
                function(a1) -- Line: 89; upvalues: rejectFromNetworkImpl (upval), a2_2 (val)
                    rejectFromNetworkImpl(a2_2, a1)
                end
            )
        end)
    end

    return Promise.new(function(a1_2, a2_2) -- Line: 95; upvalues: a1 (val), a2 (val), ErrorTransferModel (upval)
        (a1.http:RequestInternal({Method = "GET", Url = a2, Headers = {Accept = "application/json"}})):Start(function(a1_3, a2)
            -- Line: 104
            -- upvalues: a1_2 (val), a1 (upval), ErrorTransferModel (upval), a2_2 (val)
            if a2.StatusCode == 200 then
                a1_2(a1.http:JSONDecode(a2.Body))
                return
            end

            if a2.StatusCode ~= 400 and a2.StatusCode ~= 403 then
                a2_2({status = a2.StatusCode, body = a2.Body})
                return
            end

            local v1 = if not a2.Body or a2.Body == "" then
                nil
            else
                a1.http:JSONDecode(a2.Body)

            if v1 then
                a2_2((ErrorTransferModel.format(v1)))
                return
            end

            a2_2({status = a2.StatusCode, body = a2.Body})
        end)
    end)
end

function u18.post(a1, a2, a3)
    -- Line: 131
    -- upvalues: Promise (val), HttpService (val), rejectFromNetworkImpl (val), ErrorTransferModel (val)
    if a1.networkImpl then
        return Promise.new(function(a1_2, a2_2)
            -- Line: 133
            -- upvalues: a1 (val), a2 (val), HttpService (upval), a3 (val), rejectFromNetworkImpl (upval)
            (a1.networkImpl(
                a2,
                "POST",
                {
                    headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                    postBody = HttpService:JSONEncode(a3),
                }
            )):andThen(
                function(a1) -- Line: 141; upvalues: a1_2 (val)
                    a1_2(a1.responseBody)
                end,
                function(a1) -- Line: 143; upvalues: rejectFromNetworkImpl (upval), a2_2 (val)
                    rejectFromNetworkImpl(a2_2, a1)
                end
            )
        end)
    end

    return Promise.new(function(a1_2, a2_2)
        -- Line: 149
        -- upvalues: a1 (val), a2 (val), a3 (val), ErrorTransferModel (upval)
        (a1.http:RequestInternal({
            Method = "POST",
            Url = a2,
            Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            Body = a1.http:JSONEncode(a3),
        })):Start(function(a1_3, a2)
            -- Line: 160
            -- upvalues: a1_2 (val), a1 (upval), ErrorTransferModel (upval), a2_2 (val)
            if a2.StatusCode == 200 then
                a1_2(a1.http:JSONDecode(a2.Body))
                return
            end

            if a2.StatusCode ~= 400 and a2.StatusCode ~= 403 then
                a2_2({status = a2.StatusCode, body = a2.Body})
                return
            end

            local v1 = if not a2.Body or a2.Body == "" then
                nil
            else
                a1.http:JSONDecode(a2.Body)

            if v1 then
                a2_2((ErrorTransferModel.format(v1)))
                return
            end

            a2_2({status = a2.StatusCode, body = a2.Body})
        end)
    end)
end

return u18