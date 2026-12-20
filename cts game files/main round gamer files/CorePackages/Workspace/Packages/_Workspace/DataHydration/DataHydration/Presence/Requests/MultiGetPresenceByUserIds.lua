-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Presence.Requests.MultiGetPresenceByUserIds
-- Decompile time: 0.69 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Url = require(Parent.Http).Url
local Presence = DataHydration.Presence
local myHttpRequest = require(Presence.Networking.myHttpRequest)

return function(a1) -- Line: 35; upvalues: Url (val), myHttpRequest (val); types: a1: table
    return myHttpRequest(
        string.format("%s/presence/users", Url.PRESENCE_URL),
        "POST",
        {postBody = {userIds = a1}}
    )
end