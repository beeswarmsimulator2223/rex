-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.EventNames
-- Decompile time: 0.66 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)

return dependencies.enumerate(
    script.Name,
    {
        CarouselLoadedWithUsers = "CarouselLoadedWithUsers",
        PYMKCarouselLoadingTime = "PYMKCarouselLoadingTime",
        UserSeen = "UserSeen",
        UserSeenCollection = "UserSeenCollection",
        UserPressed = "UserPressed",
        RequestFriendship = "RequestFriendship",
        AcceptFriendship = "AcceptFriendship",
        PYMKUserPresenceLoad = "PYMKUserPresenceLoad",
        CarouselGenericTileClicked = if not dependencies.getFFlagPYMKAddFriendsEntry() then nil else "CarouselGenericTileClicked",
    }
)