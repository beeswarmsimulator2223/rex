-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.BtnValues
-- Decompile time: 0.97 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local enumerate = dependencies.enumerate
local getFFlagPYMKAddFriendsEntry = dependencies.getFFlagPYMKAddFriendsEntry

return enumerate(
    script.Name,
    {
        RequestFriendship = "requestFriendship",
        OpenPeopleList = "openPeopleList",
        AcceptFriendship = "acceptFriendship",
        FindFriends = if not getFFlagPYMKAddFriendsEntry() then "" else "findFriends",
        SeeAll = if not getFFlagPYMKAddFriendsEntry() then "" else "seeAll",
    }
)