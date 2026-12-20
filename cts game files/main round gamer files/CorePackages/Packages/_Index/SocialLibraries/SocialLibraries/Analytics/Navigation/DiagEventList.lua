-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.Navigation.DiagEventList
-- Decompile time: 1.01 ms

local EventNames = require(script.Parent.EventNames)
require(script.Parent.Parent.FireEvent.Types)

local v1 = {}
v1[EventNames.HomePage_AddFriends] = {name = game:DefineFastString("SocialNavigationHomePageAddFriends", "HomePageAddFriends")}
v1[EventNames.HomePage_Carousel_LuaProfile] = {
    name = game:DefineFastString("SocialNavigationHomePageCarouselLuaProfile", "LuaProfileEntryHomePageFriendsCarousel"),
}
v1[EventNames.HomePage_Carousel_FriendsLanding] = {
    name = game:DefineFastString("SocialNavigationHomePageFriendsLanding", "HomePageNavigationFriendsLanding"),
}
v1[EventNames.MorePage_FriendsLanding] = {
    name = game:DefineFastString("SocialNavigationMorePageFriendsLanding", "MorePageNavigationFriendsLanding"),
}

return v1