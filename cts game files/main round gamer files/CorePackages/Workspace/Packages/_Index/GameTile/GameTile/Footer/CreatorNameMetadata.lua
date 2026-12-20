-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.CreatorNameMetadata
-- Decompile time: 1.67 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local u20 = utf8.char(57344)

return function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), React (val), u20 (val), GridTileTextFooter (val)
    -- types: a1: table
    local creatorByLabel = useLocalization({creatorByLabel = "Feature.GameDetails.Label.By"}).creatorByLabel
    return React.createElement(
        GridTileTextFooter,
        {
            RichText = true,
            useLargerFont = true,
            isUnifiedGameTile = true,
            LayoutOrder = a1.LayoutOrder,
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            text = React.useMemo(
                function() -- Line: 24; upvalues: a1 (val), creatorByLabel (val), u20 (upval)
                    if a1.name ~= nil and a1.name ~= "" then
                        local name = a1.name
                        return (("<b>%* %*</b>%*"):format(creatorByLabel, name, if not a1.hasVerifiedBadge then "" else u20))
                    end

                    return ""
                end,
                {creatorByLabel, a1.name, a1.hasVerifiedBadge}
            ),
        }
    )
end