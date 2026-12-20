-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Utils.appendPremiumBadge
-- Decompile time: 1.09 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local constants = require(VerifiedBadges.constants)

return function(a1) -- Line: 9; upvalues: constants (val); types: a1: string
    return a1 .. constants.PREMIUM_EMOJI
end