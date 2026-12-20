-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGameCollectionLayoutParams
-- Decompile time: 0.98 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent

require(Parent.Style)

local CollectionViews = require(Parent.CollectionViews)
local GameCollectionLayoutCalculators = require(GameCollections.GameCollectionLayoutCalculators)
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local GameTileLayoutType = require(Parent.GameTile).GameTileTypes.GameTileLayoutType
local u23 = {}
u23[GameTileLayoutType.Event] = CollectionItemSize.Large
u23[GameTileLayoutType.Wide] = CollectionItemSize.Medium
u23[GameTileLayoutType.Narrow] = CollectionItemSize.Small

return function(a1, a2, a3, a4, a5)
    -- Line: 29
    -- upvalues: u23 (val), CollectionItemSize (val), useCollectionLayoutParams (val)
    -- upvalues: GameCollectionLayoutCalculators (val)
    -- types: a2: userdata?, a3: boolean?, a4: table?, a5: userdata?
    return useCollectionLayoutParams(u23[a1] or CollectionItemSize.Small, a2, a3, a4, GameCollectionLayoutCalculators, a5)
end