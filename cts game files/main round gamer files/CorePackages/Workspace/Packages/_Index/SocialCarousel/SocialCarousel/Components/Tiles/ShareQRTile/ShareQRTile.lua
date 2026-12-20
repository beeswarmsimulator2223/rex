-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.ShareQRTile.ShareQRTile
-- Decompile time: 1.53 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local useLocalization = Localization.Hooks.useLocalization
local Constants = require(SocialCarousel.Common.Constants)
local Tile = require(SocialCarousel.BaseComponents.Tile)

return function(a1)
    -- Line: 22
    -- upvalues: FFlagSocialCarouselXXSmallTiles (val), useLocalization (val), Constants (val), React (val), Tile (val)
    -- types: a1: table
    local v1 = FFlagSocialCarouselXXSmallTiles and a1.isCompact == true
    local v2 = useLocalization({shareQRHeading = Constants.LOCALIZATION.SHARE_QR_HEADING})
    local createElement = React.createElement
    local v3 = {}
    local testId = a1.testId or ("--social-social-carousel-view-share-qr-%*"):format(a1.index)
    v3.testId = testId
    v3.index = a1.index
    v3.itemSize = a1.itemSize
    v3.onActivated = a1.onActivated
    v3.title = v2.shareQRHeading
    v3.icon = if not v1 then "icons/actions/friend_sort/qr_code" else "squares-grid-qr"
    v3.iconScale = if not v1 then nil else Constants.TILE_ICON_SCALE
    v3.selectionOrder = a1.selectionOrder

    return createElement(Tile, v3)
end