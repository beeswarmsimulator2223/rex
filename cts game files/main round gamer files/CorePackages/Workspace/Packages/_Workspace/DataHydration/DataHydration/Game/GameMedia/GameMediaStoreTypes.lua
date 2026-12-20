-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameMedia.GameMediaStoreTypes
-- Decompile time: 0.82 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local t = require(Parent.t)

require(DataHydration.DataHydrationTypes)

return {
    gameMediaResponseValidator = t.interface({
        data = t.array((require(DataHydration.MediaAsset.MediaAssetStoreTypes)).mediaAssetResponseItemValidator),
    }),
}