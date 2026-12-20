-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.utils.generateDummyFriends
-- Decompile time: 0.93 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent

require(FriendsMenu.friendsMenuModalType)

local Constants = require(FriendsMenu.Constants)
local GetFFlagFriendsMenuDummyLoadingFriendsFix = require(Parent.SharedFlags).GetFFlagFriendsMenuDummyLoadingFriendsFix

local function u16(a1)
    -- Line: 9
    -- upvalues: GetFFlagFriendsMenuDummyLoadingFriendsFix (val), Constants (val)
    -- types: a1: number
    local v1 = {
        displayName = "",
        hasVerifiedBadge = false,
        isFetching = true,
        isFriend = true,
        lastLocation = "",
        name = "",
        presence = "",
        isLoadingPlaceholder = true,
        friendFrequentRank = a1,
        friendRank = a1,
    }
    local v2 = GetFFlagFriendsMenuDummyLoadingFriendsFix()
        and Constants.DummyFriendsPrefix .. tostring(a1)
        or tostring(a1)
    v1.id = v2
    v1.lastOnline = DateTime.now()

    return v1
end

return function(a1) -- Line: 28; upvalues: u16 (val); types: a1: number
    local v1 = {}

    for i = 1, a1 do
        v1[i] = (u16(i))
    end

    return v1
end