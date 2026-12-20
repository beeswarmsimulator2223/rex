-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Utils.appendVerifiedBadge
-- Decompile time: 0.52 ms

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local constants = require(VerifiedBadges.constants)

return function(a1) -- Line: 10; upvalues: constants (val); types: a1: string
    return a1 .. constants.VERIFIED_EMOJI
end