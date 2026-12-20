-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingPresence.NetworkingPresence.networkRequests.createSetInvisibilityStatus
-- Decompile time: 0.64 ms

local Parent = script.Parent.Parent
require(Parent.networkingPresenceTypes)

local PRESENCE_URL = require(Parent.PRESENCE_URL)

return function(a1) -- Line: 7; upvalues: PRESENCE_URL (val)
    return a1.roduxNetworking.POST(
        {Name = "SetInvisibilityStatus"},
        function(a1, a2) -- Line: 10; upvalues: PRESENCE_URL (upval); types: a2: boolean
            return (((a1(PRESENCE_URL):path("v1")):path("presence")):path("set-invisibility-status")):body({isInvisible = a2})
        end
    )
end