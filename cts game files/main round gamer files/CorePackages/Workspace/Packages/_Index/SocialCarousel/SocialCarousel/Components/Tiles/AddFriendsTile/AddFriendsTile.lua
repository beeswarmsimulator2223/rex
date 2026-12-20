-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.AddFriendsTile.AddFriendsTile
-- Decompile time: 2.35 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local useLocalization = Localization.Hooks.useLocalization
local Constants = require(SocialCarousel.Common.Constants)
local Tile = require(SocialCarousel.BaseComponents.Tile)

return function(a1)
    -- Line: 23
    -- upvalues: FFlagSocialCarouselXXSmallTiles (val), useLocalization (val), Constants (val), React (val), Tile (val)
    -- types: a1: table
    local v1 = FFlagSocialCarouselXXSmallTiles and a1.isCompact == true
    local v2 = {}
    local ADD_FRIENDS_HEADING_SENTENCE_CASE = if not v1 then
        Constants.LOCALIZATION.ADD_FRIENDS_HEADING
    else
        Constants.LOCALIZATION.ADD_FRIENDS_HEADING_SENTENCE_CASE
    v2.addFriendsHeading = ADD_FRIENDS_HEADING_SENTENCE_CASE
    local v3 = useLocalization(v2)
    local createElement = React.createElement
    local v4 = {}
    local testId = a1.testId or ("--social-social-carousel-view-add-friends-%*"):format(a1.index)
    v4.testId = testId
    v4.index = a1.index
    v4.itemSize = a1.itemSize
    v4.onActivated = a1.onActivated
    v4.title = v3.addFriendsHeading
    v4.icon = if not v1 then "icons/actions/friend_sort/add_friends" else "person-plus"
    v4.iconScale = if not v1 then nil else Constants.TILE_ICON_SCALE
    v4.titleOverhang = if not v1 then nil else Constants.ADD_FRIENDS_TITLE_OVERHANG
    v4.selectionOrder = a1.selectionOrder
    v4.badge = a1.badge

    return createElement(Tile, v4)
end