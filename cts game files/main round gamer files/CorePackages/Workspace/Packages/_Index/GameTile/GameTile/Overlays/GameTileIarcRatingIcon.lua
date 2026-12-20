-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.GameTileIarcRatingIcon
-- Decompile time: 1.75 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent

require(Parent.DataHydration)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens
local GameTileConstants = require(GameTile.GameTileConstants)
local resolveIarcRatingIcon = require(GameTile.Overlays.resolveIarcRatingIcon)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), resolveIarcRatingIcon (val), GameTileConstants (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = resolveIarcRatingIcon(a1.gameInfo, a1.preferMinimized)

    if not v2 then
        return nil
    end

    local minimizedIconHeight = if not v2.isMinimized then
        a1.fullIconHeight
    else
        a1.minimizedIconHeight
    local v3, v4 = GameTileConstants.TileBadgePositionCalculators.ImageBottomRight(v1.Padding.Medium)

    return React.createElement(
        Foundation.Image,
        {
            testId = "game-tile-iarc-rating-icon",
            Image = v2.contentId,
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromOffset(math.round(minimizedIconHeight * v2.aspectRatio), (math.round(minimizedIconHeight))),
            Position = v3,
            AnchorPoint = v4,
        }
    )
end)