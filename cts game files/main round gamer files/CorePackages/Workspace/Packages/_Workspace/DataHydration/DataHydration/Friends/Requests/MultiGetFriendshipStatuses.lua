-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.Requests.MultiGetFriendshipStatuses
-- Decompile time: 2.00 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local Friends = DataHydration.Friends
local myHttpRequest = require(Friends.Networking.myHttpRequest)

local function isNumericUserId(a1) -- Line: 21; types: a1: string
    return string.match(a1, "^%d+$") ~= nil
end

return function(a1, a2) -- Line: 25; upvalues: HttpService (val), Url (val), myHttpRequest (val); types: a2: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        if string.match(j, "^%d+$") ~= nil then
            table.insert(v1, j)
        end
    end

    local v4 = HttpService:UrlEncode((table.concat(v1, ",")))

    return (myHttpRequest(string.format("%s/users/%s/friends/statuses?userIds=%s", Url.FRIEND_URL, tostring(a1), v4), "GET")):andThen(function(a1)
        -- Line: 37
        if a1 then
            return a1.responseBody
        end

        return nil
    end)
end