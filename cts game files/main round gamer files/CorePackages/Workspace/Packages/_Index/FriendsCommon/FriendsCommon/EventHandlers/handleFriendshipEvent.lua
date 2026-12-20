-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.EventHandlers.handleFriendshipEvent
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local FFlagFriendsStoresRealtimeListener = require(Parent.SharedFlags).FFlagFriendsStoresRealtimeListener
local u16 = (require(Parent.DataHydration)).Friends.FriendsStore.get()

return function(a1) -- Line: 16; upvalues: FFlagFriendsStoresRealtimeListener (val), u16 (val); types: a1: table
    if a1.friendshipUpdate.removedUserId then
        if FFlagFriendsStoresRealtimeListener then
            return
        end

        u16.UpdateIsFriendsWith(a1.friendshipUpdate.removedUserId, false)
        u16.UpdateFriendshipStatus(a1.friendshipUpdate.removedUserId, Enum.FriendStatus.NotFriend)

        return
    end

    if a1.friendshipUpdate.addedUserId then
        u16.RefetchOnlineFriends()

        if not FFlagFriendsStoresRealtimeListener then
            u16.UpdateIsFriendsWith(a1.friendshipUpdate.addedUserId, true)
            u16.UpdateFriendshipStatus(a1.friendshipUpdate.addedUserId, Enum.FriendStatus.Friend)
        end
    end
end