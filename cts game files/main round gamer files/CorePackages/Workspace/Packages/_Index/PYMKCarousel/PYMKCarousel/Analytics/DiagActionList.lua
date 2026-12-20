-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.DiagActionList
-- Decompile time: 1.93 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local EventNames = require(script.Parent.EventNames)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local DiagEventTypes = SocialLuaAnalytics.Analytics.Enums.DiagEventTypes
local getFFlagPYMKAddFriendsEntry = dependencies.getFFlagPYMKAddFriendsEntry
local v1 = {}
v1[EventNames.CarouselLoadedWithUsers] = {name = game:DefineFastString("PYMKCarouselLoadedWithUsers", "PYMKCarouselLoadedWithUsers")}
v1[EventNames.UserPressed] = {name = game:DefineFastString("PYMKCarouselUserPressed", "PYMKCarouselUserPressed")}
v1[EventNames.RequestFriendship] = {name = game:DefineFastString("PYMKCarouselRequestFriendship", "PYMKCarouselRequestFriendship")}
v1[EventNames.PYMKCarouselLoadingTime] = {
    type = DiagEventTypes.Stats,
    name = EventNames.PYMKCarouselLoadingTime.rawValue(),
    stats = function(a1) -- Line: 24
        return a1.loadingTime or 0
    end,
    platformSpecificity = SocialLuaAnalytics.Analytics.Enums.PlatformSpecificity.BucketsOnly,
}

if getFFlagPYMKAddFriendsEntry() then
    v1[EventNames.CarouselGenericTileClicked] = {
        name = game:DefineFastString("PYMKCarouselGenericTileClicked", "PYMKCarouselGenericTileClicked"),
    }
end

return v1