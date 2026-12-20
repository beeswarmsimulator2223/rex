-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.PostUserRemoveTrustedConnection
-- Decompile time: 1.13 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1) -- Line: 9; upvalues: Url (val), myHttpRequest (val)
    return myHttpRequest(
        string.format("%s/users/%s/remove-trusted-friend", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = {}}
    )
end