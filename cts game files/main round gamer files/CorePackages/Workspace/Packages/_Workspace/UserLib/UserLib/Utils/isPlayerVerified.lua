-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.isPlayerVerified
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("UserLib")).Parent
local SharedFlags = require(Parent.SharedFlags)
local getFFlagOverridePlayerVerifiedBadge = SharedFlags.getFFlagOverridePlayerVerifiedBadge
local getFStringWhitelistVerifiedUserId = SharedFlags.getFStringWhitelistVerifiedUserId

return function(a1)
    -- Line: 27
    -- upvalues: getFFlagOverridePlayerVerifiedBadge (val), getFStringWhitelistVerifiedUserId (val)
    -- types: a1: table
    if getFFlagOverridePlayerVerifiedBadge()
        or (tostring(a1.UserId)) == getFStringWhitelistVerifiedUserId() then
        return true
    end

    if a1.HasVerifiedBadge ~= nil then
        return a1.HasVerifiedBadge
    end

    return false
end