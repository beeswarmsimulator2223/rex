-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.formatFriendStatus
-- Decompile time: 0.59 ms

local Parent = script.Parent.Parent
local FriendStatuses = (require(Parent.dependencies)).SocialLuaAnalytics.Analytics.Enums.FriendStatuses

require(Parent.Common.LocalTypes)

return function(a1) -- Line: 9; upvalues: FriendStatuses (val)
    if a1.isFriendWithUser then
        return FriendStatuses.Friends
    end

    if a1.hasPendingFriendRequest then
        return FriendStatuses.RequestSent
    end

    if a1.hasIncomingFriendRequest then
        return FriendStatuses.RequestReceived
    end

    return FriendStatuses.NotFriends
end