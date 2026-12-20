-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.getGameTileLayoutData
-- Decompile time: 0.65 ms

local GameTile = script:FindFirstAncestor("GameTile")
require(GameTile.GameTileTypes)

local u8 = {}

return function(a1, a2) -- Line: 17; upvalues: u8 (val); types: a1: table?, a2: string?
    if a1 and a1.layoutDataBySort and a2 and a2 ~= "" and a1.layoutDataBySort[a2] then
        return a1.layoutDataBySort[a2]
    end

    if a1 and a1.defaultLayoutData then
        return a1.defaultLayoutData
    end

    return u8
end