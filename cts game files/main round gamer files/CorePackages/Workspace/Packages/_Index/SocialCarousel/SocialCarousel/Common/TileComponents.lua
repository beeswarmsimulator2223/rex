-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Common.TileComponents
-- Decompile time: 4.00 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Tile_2 = require(SocialCarousel.Common.Enums).Tile
local UserTile = require(SocialCarousel.Components.Tiles.UserTile)
local AddFriendsTile = require(SocialCarousel.Components.Tiles.AddFriendsTile)
local FriendsHintTile = require(SocialCarousel.Components.Tiles.FriendsHintTile)
local StartSquadTile = require(SocialCarousel.Components.Tiles.StartSquadTile)
local ShareQRTile = require(SocialCarousel.Components.Tiles.ShareQRTile)
local Tile = require(SocialCarousel.BaseComponents.Tile)
local FFlagSocialCarouselShareQREnabled = (require(Parent.SharedFlags)).FFlagSocialCarouselShareQREnabled
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)

local function renderUserTile(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 16
    -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), React (val), UserTile (val)
    -- types: a2: number, a3: userdata, a4: number?, a6: boolean?, a8: function?, a9: number?, a10: function?
    -- types: a11: function?, a12: boolean?, a13: boolean?
    local v1 = {
        item = a1,
        index = a2,
        itemSize = a3,
        selectionOrder = a4,
        onTileContentChanged = a5,
    }

    if FFlagSocialCarouselInGameTitleMarquee then
        v1.playStatus = a7
        v1.onMarqueeFinished = a8
        v1.marqueeRunId = a9
        v1.onManualMarqueeStart = a10
        v1.onManualMarqueeEnd = a11
        v1.marqueeOnFocusEnabled = a12
        v1.marqueeShortTitlesEnabled = a13
    end

    return React.createElement(UserTile, v1)
end

local v1 = {
    [Tile_2.Friend] = renderUserTile,
    [Tile_2.Recommendation] = renderUserTile,
    [Tile_2.FriendRequest] = renderUserTile,
}

v1[Tile_2.AddFriends] = function(a1, a2, a3, a4, a5, a6)
    -- Line: 68
    -- upvalues: React (val), AddFriendsTile (val), FFlagSocialCarouselXXSmallTiles (val)
    -- types: a2: number, a3: userdata, a4: number?, a6: boolean?
    return React.createElement(
        AddFriendsTile,
        {
            index = a2,
            itemSize = a3,
            selectionOrder = a4,
            isCompact = if not FFlagSocialCarouselXXSmallTiles then nil else a6,
        }
    )
end

v1[Tile_2.FriendsHint] = function(a1, a2, a3, a4, a5)
    -- Line: 83
    -- upvalues: React (val), FriendsHintTile (val)
    -- types: a2: number, a3: userdata, a4: number?
    return React.createElement(
        FriendsHintTile,
        {index = a2, itemSize = a3, selectionOrder = a4}
    )
end

v1[Tile_2.StartSquad] = function(a1, a2, a3, a4, a5, a6)
    -- Line: 90
    -- upvalues: React (val), StartSquadTile (val), FFlagSocialCarouselXXSmallTiles (val)
    -- types: a2: number, a3: userdata, a4: number?, a6: boolean?
    return React.createElement(
        StartSquadTile,
        {
            index = a2,
            item = a1,
            itemSize = a3,
            selectionOrder = a4,
            isCompact = if not FFlagSocialCarouselXXSmallTiles then nil else a6,
        }
    )
end

local ShareQR = Tile_2.ShareQR
v1[ShareQR] = if not FFlagSocialCarouselShareQREnabled then
    nil
else
    function(a1, a2, a3, a4, a5, a6)
        -- Line: 107
        -- upvalues: React (val), ShareQRTile (val), FFlagSocialCarouselXXSmallTiles (val)
        -- types: a2: number, a3: userdata, a4: number?, a6: boolean?
        return React.createElement(
            ShareQRTile,
            {
                index = a2,
                itemSize = a3,
                selectionOrder = a4,
                isCompact = if not FFlagSocialCarouselXXSmallTiles then nil else a6,
            }
        )
    end

v1[Tile_2.Skeleton] = function(a1, a2, a3, a4, a5)
    -- Line: 116
    -- upvalues: React (val), Tile (val)
    -- types: a2: number, a3: userdata, a4: number?
    return React.createElement(
        Tile,
        {isLoading = true, index = a2, itemSize = a3}
    )
end

return v1