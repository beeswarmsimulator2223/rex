-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCall.NetworkingCall.networkRequests.createGetCallHistory
-- Decompile time: 1.36 ms

local CALL_URL = require(script.Parent.Parent.CALL_URL)
require(script.Parent.Parent.networkingCallTypes)

return function(a1) -- Line: 5; upvalues: CALL_URL (val)
    return (a1.roduxNetworking.GET(
        {Name = "GetCallHistory"},
        function(a1, a2) -- Line: 10; upvalues: CALL_URL (upval)
            return (((a1(CALL_URL):path("call")):path("v1")):path("get-call-history")):queryArgs({
                universeId = if not a2 then nil else a2.universeId,
                limit = if not a2 then nil else a2.limit,
                cursor = if not a2 then nil else a2.cursor,
            })
        end
    ))
end