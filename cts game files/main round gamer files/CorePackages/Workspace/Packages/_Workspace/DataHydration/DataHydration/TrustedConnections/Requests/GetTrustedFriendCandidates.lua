-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.GetTrustedFriendCandidates
-- Decompile time: 2.16 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1, a2)
    -- Line: 10
    -- upvalues: HttpService (val), Url (val), myHttpRequest (val)
    -- types: a1: string?, a2: number?
    local v1 = {}

    if a1 ~= nil then
        table.insert(v1, (string.format("cursor=%s", (HttpService:UrlEncode(a1)))))
    end

    if a2 ~= nil then
        table.insert(v1, (string.format("limit=%d", a2)))
    end

    local v2 = string.format("%s/my/trusted-friends/candidates", Url.FRIEND_URL)

    if #v1 > 0 then
        v2 = string.format("%s?%s", v2, table.concat(v1, "&"))
    end

    return (myHttpRequest(v2, "GET")):andThen(function(a1) -- Line: 24
        return a1 and a1.responseBody
    end)
end