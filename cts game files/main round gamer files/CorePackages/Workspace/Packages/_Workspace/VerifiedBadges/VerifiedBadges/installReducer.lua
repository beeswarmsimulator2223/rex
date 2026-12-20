-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.installReducer
-- Decompile time: 1.61 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local Rodux = require(VerifiedBadges.Parent.Rodux)
local RoduxNetworking = (require(VerifiedBadges.dependencies)).RoduxNetworking

return function() -- Line: 12; upvalues: Rodux (val), RoduxNetworking (val)
    return Rodux.combineReducers({
        VerifiedUsers = require(script.VerifiedUsers),
        VerifiedGroups = require(script.VerifiedGroups),
        NetworkStatus = RoduxNetworking.installReducer(),
    })
end