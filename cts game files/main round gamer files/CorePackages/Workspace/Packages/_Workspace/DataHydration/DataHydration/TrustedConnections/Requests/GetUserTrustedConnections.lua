-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.GetUserTrustedConnections
-- Decompile time: 1.05 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1) -- Line: 9; upvalues: Url (val), myHttpRequest (val)
    return (myHttpRequest(string.format("%s/users/%s/friends/find?&findFriendsType=FindTrustedFriends", Url.FRIEND_URL, (tostring(a1))), "GET")):andThen(function(a1)
        -- Line: 12
        return a1 and a1.responseBody
    end)
end