-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.HiddenGameTile.getGameTileHiddenStore
-- Decompile time: 0.73 ms

local GameTile = script:FindFirstAncestor("GameTile")
local createGameTileHiddenStore = require(GameTile.HiddenGameTile.createGameTileHiddenStore)
local u9 = {}

return function(a1) -- Line: 8; upvalues: u9 (val), createGameTileHiddenStore (val); types: a1: string
    local v1 = u9[a1]

    if v1 == nil then
        u9[a1] = (createGameTileHiddenStore())
        v1 = u9[a1]
    end

    return v1
end