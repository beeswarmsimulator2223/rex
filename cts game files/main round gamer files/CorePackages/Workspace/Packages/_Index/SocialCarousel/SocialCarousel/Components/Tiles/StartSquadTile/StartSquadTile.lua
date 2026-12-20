-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.StartSquadTile.StartSquadTile
-- Decompile time: 4.20 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Localization = require(Parent.Localization)
local useNavigation = require(Parent.Navigation).useNavigation
local React = require(Parent.React)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Tile = require(SocialCarousel.BaseComponents.Tile)
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local useLocalization = Localization.Hooks.useLocalization
local Constants = require(SocialCarousel.Common.Constants)

return function(a1)
    -- Line: 32
    -- upvalues: FFlagSocialCarouselXXSmallTiles (val), useNavigation (val), useSocialCarouselAnalytics (val)
    -- upvalues: useSocialCarouselContext (val), useLocalization (val), Constants (val), React (val), AppPage (val)
    -- upvalues: Tile (val)
    -- types: a1: table
    local v1 = FFlagSocialCarouselXXSmallTiles and a1.isCompact == true
    local u6 = useNavigation()
    local u8 = useSocialCarouselAnalytics()
    local u10 = useSocialCarouselContext()
    local v2 = useLocalization({startPartyText = Constants.LOCALIZATION.START_SQUAD_TEXT})
    local useCallback = React.useCallback
    local v3 = {u6, a1.item, a1.index, u8.startSquadPressed}
    local v4 = useCallback(
        function() -- Line: 42; upvalues: a1 (val), u6 (val), AppPage (upval), u8 (val)
            if not a1.item or not a1.item.onActivated then
                u6.navigate(AppPage.Chat)
            else
                a1.item.onActivated()
            end

            u8.startSquadPressed(a1.index)
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 59; upvalues: u10 (val), Constants (upval)
            u10.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.START_SQUAD)
        end,
        {}
    )

    local createElement = React.createElement
    local v5 = {}
    local testId = a1.testId or ("--social-social-carousel-view-start-squad-%*"):format(a1.index)
    v5.testId = testId
    v5.index = a1.index
    v5.itemSize = a1.itemSize
    v5.onActivated = v4
    v5.title = v2.startPartyText
    v5.icon = if not v1 then "icons/actions/friends/friendsplaying" else "person-play"
    v5.iconScale = if not v1 then nil else Constants.TILE_ICON_SCALE
    v5.selectionOrder = a1.selectionOrder

    return createElement(Tile, v5)
end