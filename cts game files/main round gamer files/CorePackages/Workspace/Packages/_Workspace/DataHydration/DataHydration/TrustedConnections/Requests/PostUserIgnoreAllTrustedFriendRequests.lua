-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.PostUserIgnoreAllTrustedFriendRequests
-- Decompile time: 0.76 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function() -- Line: 9; upvalues: Url (val), myHttpRequest (val)
    return myHttpRequest(
        string.format("%s/user/trusted-friend-requests/ignore-all", Url.FRIEND_URL),
        "POST",
        {postBody = {}}
    )
end