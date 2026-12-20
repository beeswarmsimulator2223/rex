-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ExperienceTileMetadata.SocialProofFooter
-- Decompile time: 1.15 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_3 = Parent.Parent.Parent
local React = require(Parent_3.React)
local StatGroup = require(Parent.Indicator.StatGroup)
local FooterFrame = require(Parent_4.FooterFrame)

return function(a1) -- Line: 19; upvalues: React (val), FooterFrame (val), StatGroup (val)
    return React.createElement(
        FooterFrame,
        a1,
        {
            Stats = React.createElement(
                StatGroup,
                {ratingText = a1.ratingText, playingText = a1.playingText}
            ),
        }
    )
end