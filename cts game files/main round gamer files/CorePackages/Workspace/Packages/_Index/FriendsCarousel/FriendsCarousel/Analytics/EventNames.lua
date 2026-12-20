-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.EventNames
-- Decompile time: 0.30 ms

return require(script.Parent.Parent.dependencies).enumerate(
    script.Name,
    {
        CarouselLoadedWithUsers = "CarouselLoadedWithUsers",
        UserSeen = "UserSeen",
        UserPressed = "UserPressed",
        RequestFriendship = "RequestFriendship",
        RevokeFriendRequest = "RevokeFriendRequest",
        ViewAllFriends = "ViewAllFriends",
        ViewAddFriends = "ViewAddFriends",
        CarouselLoadingTime = "CarouselLoadingTime",
        ContactImporterOnAddFriends = "ContactImporterOnAddFriends",
        PaginatedFriendsCarouselLoadingTime = "PaginatedFriendsCarouselLoadingTime",
        FriendsEndpointLoadingTime = "FriendsEndpointLoadingTime",
        FriendsCarouselUILoadingTime = "FriendsCarouselUILoadingTime",
        OnlineFriendsRefetchOnPresenceUpdate = "OnlineFriendsRefetchOnPresenceUpdate",
        OnlineFriendsRefetchOnFriendshipUpdate = "OnlineFriendsRefetchOnFriendshipUpdate",
    }
)