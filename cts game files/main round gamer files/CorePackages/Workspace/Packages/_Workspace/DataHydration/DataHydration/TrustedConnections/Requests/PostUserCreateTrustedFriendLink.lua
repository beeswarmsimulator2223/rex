-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.PostUserCreateTrustedFriendLink
-- Decompile time: 1.11 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1, a2) -- Line: 9; upvalues: Url (val), myHttpRequest (val); types: a2: string?
    return myHttpRequest(
        string.format("%s/users/%s/create-trusted-friend-link", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = {}}
    )
end