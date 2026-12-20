-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.installReducer.Friends
-- Decompile time: 1.15 ms

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local dependencies = require(FriendsCarousel.dependencies)
local RoduxFriends = dependencies.RoduxFriends

return dependencies.convertActions(
    RoduxFriends.installReducer(),
    dependencies.friendsActionAdaptor(RoduxFriends),
    {
        countsByUserId = {},
        byUserId = {},
        requests = {receivedCount = 0, newFriendRequestsCount = 0},
        recommendations = {},
        friendshipStatus = {},
        friendsRankByUserId = {},
    }
)