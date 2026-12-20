-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.PostUserAddTrustedFriendFromLink
-- Decompile time: 1.07 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1, a2) -- Line: 11; upvalues: Url (val), myHttpRequest (val), HttpService (val)
    return myHttpRequest(
        string.format("%s/users/%s/add-trusted-friend-from-link", Url.FRIEND_URL, (tostring(a1))),
        "POST",
        {postBody = HttpService:JSONEncode({Tokens = a2})}
    )
end