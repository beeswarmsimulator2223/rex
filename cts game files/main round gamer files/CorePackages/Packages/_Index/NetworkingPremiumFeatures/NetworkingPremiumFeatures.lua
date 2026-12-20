-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingPremiumFeatures.NetworkingPremiumFeatures
-- Decompile time: 0.82 ms

local createGetUserPremiumMembershipStatus = require(script.networkRequests.createGetUserPremiumMembershipStatus)
return {
    config = function(a1) -- Line: 4; upvalues: createGetUserPremiumMembershipStatus (val)
        return {GetUserPremiumMembershipStatus = createGetUserPremiumMembershipStatus(a1)}
    end,
}