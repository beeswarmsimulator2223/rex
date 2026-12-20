-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Friends.isUserInGame
-- Decompile time: 0.59 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local PresenceType = require(FriendsLanding.dependencies).RoduxPresence.Enums.PresenceType

return function(a1) -- Line: 11; upvalues: PresenceType (val); types: a1: table?
    local v1

    if not a1 then
        return false
    end

    assert(a1, "user modal must be non-nil")

    if a1.userPresenceType ~= PresenceType.InGame or not a1.lastLocation then
        v1 = false
    else
        v1 = true

        if a1.lastLocation == "" then
            v1 = false
        end
    end

    return v1
end