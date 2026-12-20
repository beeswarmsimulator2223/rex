-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.GridTileSponsoredFooter
-- Decompile time: 3.87 ms

local GameTile = script:FindFirstAncestor("GameTile")
local GridTileIconTextFooter = require(GameTile.Footer.GridTileIconTextFooter)
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local Parent = GameTile.Parent
local React = require(Parent.React)
local SponsoredTooltipHover = require(Parent.Ads).SponsoredTooltipHover
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TooltipOrientation = require(Parent.UIBlox).App.Dialog.Enum.TooltipOrientation

require(GameTile.GameTileTypes)

local getUserInputIsSelectionOnly = require(GameTile.Footer.getUserInputIsSelectionOnly)
local View = (require(Parent.Foundation)).View
local Responsive = require(Parent.Responsive)
local useBreakpointXOrLarger = Responsive.useBreakpointXOrLarger

function GridTileSponsoredFooter(a1)
    -- Line: 31
    -- upvalues: useLocalization (val), useBreakpointXOrLarger (val), Responsive (val), React (val)
    -- upvalues: GridTileTextFooter (val), View (val), GridTileIconTextFooter (val), SponsoredTooltipHover (val)
    -- upvalues: TooltipOrientation (val), getUserInputIsSelectionOnly (val)
    -- types: a1: table
    local v1 = useLocalization({sponsoredText = "Feature.GamePage.Label.Sponsored", adText = "Feature.GamePage.Label.Ad"})
    local v2 = if not a1.useLargerFont then 20 else 24
    local v3 = useBreakpointXOrLarger(Responsive.Keys.Medium)

    if not a1.enableSponsoredFeedback then
        return React.createElement(
            GridTileIconTextFooter,
            {
                iconElement = React.createElement(
                    SponsoredTooltipHover,
                    {
                        supportTenFootUi = true,
                        tooltipOrientation = TooltipOrientation.Bottom,
                        onActivateTooltip = a1.onActivateSponsoredTooltip,
                        size = UDim2.fromOffset(v2, v2),
                        position = UDim2.fromScale(0.5, 0.5),
                        anchorPoint = Vector2.new(0.5, 0.5),
                        selectable = getUserInputIsSelectionOnly(),
                    }
                ),
                text = v1.sponsoredText,
                iconSize = if not a1.useLargerFont then 20 else 24,
                useLargerFont = a1.useLargerFont,
                isUnifiedGameTile = a1.isUnifiedGameTile,
                gameTileLayoutType = a1.gameTileLayoutType,
                isNarrowScreenXSmall = a1.isNarrowScreenXSmall,
            }
        )
    end

    local v4 = React.createElement(
        GridTileTextFooter,
        {
            shouldSizeToContentWidth = true,
            text = v1.adText,
            useLargerFont = a1.useLargerFont,
            isUnifiedGameTile = a1.isUnifiedGameTile,
        }
    )

    if v3 and a1.isSponsoredRatingFooterAllowed and a1.gameStatsElement then
        return React.createElement(
            View,
            {tag = "size-full-0 auto-y row align-y-center gap-xsmall clip"},
            {
                AdLabelWrapper = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    },
                    {Content = v4}
                ),
                DotSeparator = React.createElement(
                    GridTileTextFooter,
                    {
                        LayoutOrder = 2,
                        text = "•",
                        shouldSizeToContentWidth = true,
                        useLargerFont = a1.useLargerFont,
                        isUnifiedGameTile = a1.isUnifiedGameTile,
                    }
                ),
                GameStatsWrapper = React.createElement(
                    View,
                    {
                        LayoutOrder = 3,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    },
                    {Content = a1.gameStatsElement}
                ),
            }
        )
    end

    return v4
end

return GridTileSponsoredFooter