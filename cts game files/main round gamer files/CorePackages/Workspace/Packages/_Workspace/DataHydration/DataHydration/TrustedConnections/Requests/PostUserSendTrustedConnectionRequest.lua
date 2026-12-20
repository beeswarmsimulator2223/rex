-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.Requests.PostUserSendTrustedConnectionRequest
-- Decompile time: 1.22 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local SharedFlags = require(Parent.SharedFlags)
local Url = require(Parent.Http).Url
local TrustedConnections = DataHydration.TrustedConnections
local myHttpRequest = require(TrustedConnections.Networking.myHttpRequest)

return function(a1, a2) -- Line: 10; upvalues: Url (val), SharedFlags (val), myHttpRequest (val); types: a2: string?
    local v1 = string.format("%s/users/%s/send-trusted-friend-request", Url.FRIEND_URL, (tostring(a1)))

    if SharedFlags.FFlagProfilePlatformTrustedConnectionsMVP and a2 ~= nil then
        v1 = v1 .. ("?source=%*"):format(a2)
    end

    return myHttpRequest(
        v1,
        "POST",
        {postBody = {}}
    )
end