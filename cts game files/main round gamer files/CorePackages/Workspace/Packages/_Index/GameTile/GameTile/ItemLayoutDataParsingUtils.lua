-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.ItemLayoutDataParsingUtils
-- Decompile time: 0.64 ms

local GameTile = script:FindFirstAncestor("GameTile")
require(GameTile.GameTileTypes)

return {
    getWideImageAssetId = function(a1) -- Line: 9
        if a1
            and a1.primaryMediaAsset
            and a1.primaryMediaAsset.wideImageAssetId
            and a1.primaryMediaAsset.wideImageAssetId ~= "" then
            return a1.primaryMediaAsset.wideImageAssetId
        end

        return nil
    end,
}