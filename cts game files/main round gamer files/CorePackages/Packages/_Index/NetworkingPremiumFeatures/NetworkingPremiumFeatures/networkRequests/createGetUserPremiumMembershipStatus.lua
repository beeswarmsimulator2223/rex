-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingPremiumFeatures.NetworkingPremiumFeatures.networkRequests.createGetUserPremiumMembershipStatus
-- Decompile time: 0.94 ms

local PREMIUM_FEATURES_URL = require(script.Parent.Parent.PREMIUM_FEATURES_URL)
return function(a1) -- Line: 8; upvalues: PREMIUM_FEATURES_URL (val)
    return a1.roduxNetworking.GET(
        {Name = "GetUserPremiumMembershipStatus"},
        function(a1, a2) -- Line: 13; upvalues: PREMIUM_FEATURES_URL (upval)
            return (((a1(PREMIUM_FEATURES_URL):path("v1")):path("users")):id(a2)):path("validate-membership")
        end
    )
end