-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Network.HttpRequest
-- Decompile time: 3.25 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local Promise = require(Parent.Promise)
local u9 = {}
u9.__index = u9

function u9.new(a1) -- Line: 9; upvalues: u9 (val)
    local v1 = setmetatable(
        {},
        u9
    )
    v1.http = a1 or game:GetService("HttpService")

    return v1
end

function u9.get(a1, a2) -- Line: 15; upvalues: Promise (val); types: a1: table, a2: string
    return Promise.new(function(a1_2, a2_2) -- Line: 16; upvalues: a1 (val), a2 (val)
        (a1.http:RequestInternal({Method = "GET", Url = a2, Headers = {Accept = "application/json"}})):Start(function(a1_3, a2)
            -- Line: 25
            -- upvalues: a1_2 (val), a1 (upval), a2_2 (val)
            if a2.StatusCode == 200 then
                a1_2(a1.http:JSONDecode(a2.Body))
                return
            end

            a2_2({status = a2.StatusCode, body = a2.Body})
        end)
    end)
end

function u9.post(a1, a2, a3) -- Line: 38; upvalues: Promise (val); types: a1: table, a2: string, a3: table
    return Promise.new(function(a1_2, a2_2) -- Line: 39; upvalues: a1 (val), a2 (val), a3 (val)
        (a1.http:RequestInternal({
            Method = "POST",
            Url = a2,
            Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            Body = a1.http:JSONEncode(a3),
        })):Start(function(a1_3, a2) -- Line: 50; upvalues: a1_2 (val), a1 (upval), a2_2 (val)
            if a2.StatusCode == 200 then
                a1_2(a1.http:JSONDecode(a2.Body))
                return
            end

            a2_2({status = a2.StatusCode, body = a2.Body})
        end)
    end)
end

return u9