-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.RatingWithGenreFooter
-- Decompile time: 1.20 ms

local GameTile = script:FindFirstAncestor("GameTile")
local GridTileIconTextFooter = require(GameTile.Footer.GridTileIconTextFooter)
local getGameStatsRatingPercentageText = require(GameTile.Footer.getGameStatsRatingPercentageText)
local Parent = GameTile.Parent
local React = require(Parent.React)
local u23 = (require(Parent.UIBlox)).App.ImageSet.Images["icons/status/games/rating_small"]

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: getGameStatsRatingPercentageText (val), React (val), GridTileIconTextFooter (val), u23 (val)
    -- types: a1: table
    return React.createElement(
        GridTileIconTextFooter,
        {
            Position = a1.Position,
            icon = u23,
            text = ("%* • %*"):format((getGameStatsRatingPercentageText(a1.totalUpVotes, a1.totalDownVotes)) .. "%", a1.genreText),
            useLargerFont = a1.useLargerFont,
            isUnifiedGameTile = a1.isUnifiedGameTile,
        }
    )
end)