-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingCurrentlyWearing.NetworkingCurrentlyWearing.networkRequests.createGetCurrentlyWearing
-- Decompile time: 0.49 ms

local AVATAR_URL = require(script.Parent.Parent.AVATAR_URL)
return function(a1) -- Line: 8; upvalues: AVATAR_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetCurrentlyWearing"},
        function(a1, a2) -- Line: 11; upvalues: AVATAR_URL (upval)
            return (((a1(AVATAR_URL):path("v1")):path("users")):id(a2)):path("currently-wearing")
        end
    )
end