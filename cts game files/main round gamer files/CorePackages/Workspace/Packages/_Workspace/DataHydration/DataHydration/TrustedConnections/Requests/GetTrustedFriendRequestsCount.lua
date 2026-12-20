-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.GetTrustedFriendRequestsCount
-- Decompile time: 1.86 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function() -- Line: 9; upvalues: Url (val), myHttpRequest (val)
    return (myHttpRequest(string.format("%s/user/trusted-friend-requests/count", Url.FRIEND_URL), "GET")):andThen(function(a1)
        -- Line: 12
        return a1 and a1.responseBody
    end)
end