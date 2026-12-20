-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGetGameTileHeight
-- Decompile time: 3.33 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local React = require(Parent.React)
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local GameTileConstants = (require(Parent.GameTile)).GameTileConstants
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local GameCollectionLayoutCalculators = require(GameCollections.GameCollectionLayoutCalculators)
local FFlagLuaAppFixHomeGridPlaceholderFlowIssues = require(Parent.SharedFlags).FFlagLuaAppFixHomeGridPlaceholderFlowIssues
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = (require(Parent.SharedFlags)).FFlagLuaAppNarrowTileHidePlayerCount

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 22
    -- upvalues: useDesignTokens (val), useBreakpointXOrSmaller (val), Responsive (val)
    -- upvalues: FFlagLuaAppFixHomeGridPlaceholderFlowIssues (val), FFlagLuaAppNarrowTileHideRating (val)
    -- upvalues: FFlagLuaAppNarrowTileHidePlayerCount (val), GameTileConstants (val), React (val)
    -- upvalues: GameCollectionLayoutCalculators (val)
    -- types: a1: boolean?, a3: boolean?, a4: boolean?, a5: boolean?, a6: number?, a7: number?, a8: number?
    -- types: a9: boolean?
    local v1
    local u10 = useDesignTokens()
    local v2 = useBreakpointXOrSmaller(Responsive.Keys.Small)

    if not FFlagLuaAppFixHomeGridPlaceholderFlowIssues then
        v1 = v2

        if v1 then
            v1 = false

            if a6 > 0 then
                v1 = not (if FFlagLuaAppNarrowTileHideRating then
                    a9
                else
                    FFlagLuaAppNarrowTileHidePlayerCount and a9)
            end
        end
    else
        v1 = v2

        if v1 then
            v1 = a6

            if v1 then
                v1 = false

                if a6 > 0 then
                    v1 = not (if FFlagLuaAppNarrowTileHideRating then
                        a9
                    else
                        FFlagLuaAppNarrowTileHidePlayerCount and a9)
                end
            end
        end
    end

    local largeMetadataTextLines = if not v1 then
        GameTileConstants.TileTextLines[a2].metadataTextLines
    else
        GameTileConstants.TileTextLines[a2].largeMetadataTextLines

    return (React.useCallback(
        function(a1_2)
            -- Line: 50
            -- upvalues: GameCollectionLayoutCalculators (upval), a1 (val), a2 (val), u10 (val), a3 (val), a4 (val)
            -- upvalues: a5 (val), a6 (val), a7 (val), a8 (val), largeMetadataTextLines (ref)
            -- types: a1_2: number
            return GameCollectionLayoutCalculators.calculateTileHeightFromWidth(a1_2, a1, a2, u10, a3, a4, a5, a6, a7, a8, largeMetadataTextLines)
        end,
        {
            u10,
            a1,
            a2,
            a3,
            a4,
            a5,
            a6,
            a7,
            a8,
            largeMetadataTextLines,
            if FFlagLuaAppNarrowTileHideRating then
                a9
            else
                if not FFlagLuaAppNarrowTileHidePlayerCount then nil else a9,
        }
    ))
end