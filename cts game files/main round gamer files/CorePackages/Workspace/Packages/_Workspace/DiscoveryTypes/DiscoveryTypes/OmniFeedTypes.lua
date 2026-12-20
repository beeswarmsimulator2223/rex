-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.OmniFeedTypes
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("DiscoveryTypes")).Parent
return {
    GenreExplorer = "GenreExplorerLabel",
    Carousel = "Carousel",
    AvatarCarousel = "AvatarCarousel",
    UserInfo = "UserInfo",
    FriendCarousel = "FriendCarousel",
    FriendRecommendationCarousel = "FriendRecommendationCarousel",
    HomeGameGrid = "SortlessGrid",
    JoinYourFriendsCarousel = "JoinYourFriendsCarousel",
    ServerDrivenUi = "sdui",
    ServerDrivenUiV2 = "SduiV2",
    SearchGameGrid = "SearchGameGrid",
    SearchText = "SearchText",
    UpsellCard = "UpsellCard",
    Prompts = "Prompts",
    UserSearchGrid = "UserSearchGrid",
    Pills = "Pills",
    SearchPillCarousel = "SearchPillCarousel",
    SongCarousel = if not require(Parent.SharedFlags).FFlagEnableTopSongsSort then nil else "SongCarousel",
}