-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.MultiGetUsersAreTrustedConnections
-- Decompile time: 1.91 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId

return function(a1)
    -- Line: 11
    -- upvalues: getLocalPlayerUserId (val), HttpService (val), Url (val), myHttpRequest (val)
    local v1 = getLocalPlayerUserId()
    local v2 = HttpService:UrlEncode((table.concat(a1, ",")))

    return (myHttpRequest(string.format("%s/user/%s/multiget-are-trusted-friends?userids=%s", Url.FRIEND_URL, tostring(v1), v2), "GET")):andThen(function(a1)
        -- Line: 22
        return a1 and a1.responseBody and a1.responseBody.trustedFriendsId
    end)
end