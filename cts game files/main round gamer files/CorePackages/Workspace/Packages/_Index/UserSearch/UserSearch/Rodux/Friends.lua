-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Rodux.Friends
-- Decompile time: 1.34 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local RoduxFriends = require(UserSearch.Rodux.RoduxFriends)

return (require(Parent.SocialReducerAdaptors)).convertActions(
    RoduxFriends.installReducer(),
    (require(Parent.SocialReducerAdaptors)).friendsActionAdaptor(RoduxFriends),
    {
        countsByUserId = {},
        byUserId = {},
        requests = {receivedCount = 0},
        recommendations = {},
        friendshipStatus = {},
        followings = {},
        friendsRankByUserId = {},
    }
)