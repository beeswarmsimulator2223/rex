-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Formatters.formatPrimaryName
-- Decompile time: 16.34 ms

local Parent = (script:FindFirstAncestor("UserProfiles")).Parent
local VerifiedBadges = require(Parent.VerifiedBadges)

return function(a1, a2) -- Line: 6; upvalues: VerifiedBadges (val); types: a1: string, a2: table
    if a2.hasVerifiedBadge then
        return (("%*%*"):format(a1, VerifiedBadges.emoji.verified))
    end

    if a2.hasPremiumMembership then
        return (("%*%*"):format(a1, VerifiedBadges.emoji.premium))
    end

    return a1
end