-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.GameCollectionLayoutCalculators
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local CollectionViews = require(Parent.CollectionViews)
local GameTileViewConfig = (require(Parent.GameTile)).GameTileViewConfig
local CollectionLayoutCalculators = CollectionViews.CollectionLayoutCalculators

require(Parent.Style)

return {
    calculateNumColumns = CollectionLayoutCalculators.calculateNumColumns,
    calculateTileHeightFromWidth = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
        -- Line: 15
        -- upvalues: GameTileViewConfig (val)
        -- types: a1: number, a2: boolean?, a5: boolean?, a6: boolean?, a7: boolean?, a8: number?, a9: number?
        -- types: a10: number?, a11: number?
        return GameTileViewConfig.getTileHeight(a4, a1, a3, a5, a6, a7, a8, a9, a10, a11)
    end,
    calculateSideMargin = CollectionLayoutCalculators.calculateSideMargin,
    calculateColumnGap = CollectionLayoutCalculators.calculateColumnGap,
    calculateVerticalPadding = CollectionLayoutCalculators.calculateVerticalPadding,
    calculateFractionalItemAmount = CollectionLayoutCalculators.calculateFractionalItemAmount,
    calculateMaxTilesToShow = CollectionLayoutCalculators.calculateMaxTilesToShow,
    calculateLoadMoreThreshold = CollectionLayoutCalculators.calculateLoadMoreThreshold,
}