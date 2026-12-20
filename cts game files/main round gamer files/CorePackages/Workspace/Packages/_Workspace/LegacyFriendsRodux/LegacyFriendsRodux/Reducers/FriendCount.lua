-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Reducers.FriendCount
-- Decompile time: 1.68 ms

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local SetFriendCount = require(LegacyFriendsRodux.Actions).SetFriendCount

return function(a1, a2) -- Line: 5; upvalues: SetFriendCount (val)
    local count = a1 or 0

    if a2.type == SetFriendCount.name then
        count = a2.count
    end

    return count
end