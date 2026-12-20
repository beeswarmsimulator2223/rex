-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCall.NetworkingCall.networkRequests.createGetSuggestedCallees
-- Decompile time: 0.58 ms

local CALL_URL = require(script.Parent.Parent.CALL_URL)
require(script.Parent.Parent.networkingCallTypes)

return function(a1) -- Line: 5; upvalues: CALL_URL (val)
    return (a1.roduxNetworking.GET(
        {Name = "GetSuggestedCallees"},
        function(a1) -- Line: 8; upvalues: CALL_URL (upval)
            return ((a1(CALL_URL):path("call")):path("v1")):path("get-suggested-callees")
        end
    ))
end