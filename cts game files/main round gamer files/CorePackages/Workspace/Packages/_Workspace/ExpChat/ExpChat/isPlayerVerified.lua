-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isPlayerVerified
-- Decompile time: 0.98 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local getFFlagOverridePlayerVerifiedBadge = require(ExpChat.Flags.getFFlagOverridePlayerVerifiedBadge)
local getFStringWhitelistVerifiedUserId = require(ExpChat.Flags.getFStringWhitelistVerifiedUserId)

return function(a1)
    -- Line: 16
    -- upvalues: getFFlagOverridePlayerVerifiedBadge (val), getFStringWhitelistVerifiedUserId (val)
    -- types: a1: userdata
    if getFFlagOverridePlayerVerifiedBadge()
        or (tostring(a1.UserId)) == getFStringWhitelistVerifiedUserId() then
        return true
    end

    return a1.HasVerifiedBadge
end