-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.getGameTileCollectionItemSize
-- Decompile time: 1.18 ms

local GameTile = script:FindFirstAncestor("GameTile")
local GameTileLayoutType = (require(GameTile.GameTileTypes)).GameTileLayoutType
local Parent = GameTile.Parent
local CollectionItemSize = (require(Parent.CollectionViews)).CollectionViewTypes.CollectionItemSize

return function(a1) -- Line: 12; upvalues: GameTileLayoutType (val), CollectionItemSize (val)
    if a1 == GameTileLayoutType.Narrow then
        return CollectionItemSize.Small
    end

    if a1 == GameTileLayoutType.Wide then
        return CollectionItemSize.Medium
    end

    if a1 == GameTileLayoutType.Event then
        return CollectionItemSize.Large
    end

    return CollectionItemSize.Small
end