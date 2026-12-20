-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Reducers.FriendPresenceCounts
-- Decompile time: 1.33 ms

local LegacyFriendsRodux = script:FindFirstAncestor("LegacyFriendsRodux")
local Parent = LegacyFriendsRodux.Parent
local Cryo = require(Parent.Cryo)
local UpdateFriendPresenceCounts = require(LegacyFriendsRodux.Actions).UpdateFriendPresenceCounts

return function(a1, a2) -- Line: 8; upvalues: UpdateFriendPresenceCounts (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == UpdateFriendPresenceCounts.name then
        v1 = Cryo.Dictionary.join(
            {},
            a2.presenceCounts
        )
    end

    return v1
end