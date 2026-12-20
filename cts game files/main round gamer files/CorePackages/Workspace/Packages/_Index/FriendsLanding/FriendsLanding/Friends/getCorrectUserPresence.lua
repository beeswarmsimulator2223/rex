-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Friends.getCorrectUserPresence
-- Decompile time: 1.42 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local PresenceType = require(FriendsLanding.dependencies).RoduxPresence.Enums.PresenceType
local isUserInGame = require(script.Parent.isUserInGame)

return function(a1) -- Line: 10; upvalues: PresenceType (val), isUserInGame (val)
    if not a1 then
        return nil
    end

    assert(a1, "")

    local userPresenceType = a1.userPresenceType

    if userPresenceType == PresenceType.InGame then
        return isUserInGame(a1) and PresenceType.InGame or PresenceType.Online
    end

    return userPresenceType
end