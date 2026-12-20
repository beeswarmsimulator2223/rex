-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingPresence.NetworkingPresence.createRequestThunks
-- Decompile time: 0.41 ms

local networkRequests = script.Parent.networkRequests
local createGetPresencesFromUserIds = require(networkRequests.createGetPresencesFromUserIds)
local createSetInvisibilityStatus = require(networkRequests.createSetInvisibilityStatus)

require(script.Parent.networkingPresenceTypes)

return function(a1) -- Line: 7; upvalues: createGetPresencesFromUserIds (val), createSetInvisibilityStatus (val)
    return {
        GetPresencesFromUserIds = createGetPresencesFromUserIds(a1),
        SetInvisibilityStatus = createSetInvisibilityStatus(a1),
    }
end