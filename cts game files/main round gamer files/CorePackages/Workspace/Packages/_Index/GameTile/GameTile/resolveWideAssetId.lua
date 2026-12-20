-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.resolveWideAssetId
-- Decompile time: 0.84 ms

local GameTile = script:FindFirstAncestor("GameTile")
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local ItemLayoutDataParsingUtils = require(GameTile.ItemLayoutDataParsingUtils)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: getGameTileLayoutData (val), ItemLayoutDataParsingUtils (val)
    -- types: a1: string?, a2: table?, a3: string?
    if a1 then
        return a1
    end

    return ItemLayoutDataParsingUtils.getWideImageAssetId((getGameTileLayoutData(a2, a3)))
        or a2 and a2.primaryWideAssetId or nil
end