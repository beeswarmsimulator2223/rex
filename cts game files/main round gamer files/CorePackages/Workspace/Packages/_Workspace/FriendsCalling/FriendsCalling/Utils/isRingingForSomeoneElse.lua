-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Utils.isRingingForSomeoneElse
-- Decompile time: 1.00 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local FriendsCallingPhase = Enum.FriendsCallingPhase

return function(a1) -- Line: 14; upvalues: FriendsCallingPhase (val), getLocalUserId (val); types: a1: table
    local initiatorUserId = a1.initiatorUserId
    local v1 = false

    if a1.phase == FriendsCallingPhase.Ringing then
        v1 = false

        if initiatorUserId ~= 0 then
            v1 = initiatorUserId ~= getLocalUserId()
        end
    end

    return v1
end