-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Overlays.useValidTileBadges
-- Decompile time: 1.74 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GameInfosReducer = require(Parent.GameInfosRodux).GameInfosReducer
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local getValidTileBadges = require(GameTile.Overlays.getValidTileBadges)

require(GameTile.GameTileTypes)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: useSelector (val), GameInfosReducer (val), getGameTileLayoutData (val), React (val)
    -- upvalues: getValidTileBadges (val)
    -- types: a1: string, a2: string?
    local u9 = getGameTileLayoutData(
        useSelector(function(a1_2) -- Line: 18; upvalues: GameInfosReducer (upval), a1 (val)
            return a1_2.Personalization[GameInfosReducer.key][a1]
        end),
        a2
    )
    return (React.useMemo(
        function() -- Line: 25; upvalues: a3 (val), u9 (val), getValidTileBadges (upval)
            local tileBadgesByPosition = nil

            if a3 then
                tileBadgesByPosition = a3
            elseif u9 and u9.tileBadgesByPosition then
                tileBadgesByPosition = u9.tileBadgesByPosition
            end

            if tileBadgesByPosition then
                return getValidTileBadges(tileBadgesByPosition)
            end

            return nil
        end,
        {u9, a3}
    ))
end