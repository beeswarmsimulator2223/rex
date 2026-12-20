-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingPresence.NetworkingPresence.networkRequests.createGetPresencesFromUserIds
-- Decompile time: 0.53 ms

local Parent = script.Parent.Parent
require(Parent.networkingPresenceTypes)

local PRESENCE_URL = require(Parent.PRESENCE_URL)

return function(a1) -- Line: 5; upvalues: PRESENCE_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "GetPresencesFromUserIds"},
        function(a1, a2) -- Line: 8; upvalues: PRESENCE_URL (upval)
            return ((((a1(PRESENCE_URL):path("v1")):path("presence")):path("users")):body({userIds = a2})):setStatusIds(a2)
        end
    )
end