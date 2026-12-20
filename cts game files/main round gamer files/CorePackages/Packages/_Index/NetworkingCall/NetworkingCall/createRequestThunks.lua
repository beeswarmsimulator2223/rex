-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCall.NetworkingCall.createRequestThunks
-- Decompile time: 0.51 ms

require(script.Parent.networkingCallTypes)

local networkRequests = script.Parent.networkRequests
local createGetCallHistory = require(networkRequests.createGetCallHistory)
local createGetSuggestedCallees = require(networkRequests.createGetSuggestedCallees)

return function(a1) -- Line: 9; upvalues: createGetCallHistory (val), createGetSuggestedCallees (val)
    return {
        GetCallHistory = createGetCallHistory(a1),
        GetSuggestedCallees = createGetSuggestedCallees(a1),
    }
end