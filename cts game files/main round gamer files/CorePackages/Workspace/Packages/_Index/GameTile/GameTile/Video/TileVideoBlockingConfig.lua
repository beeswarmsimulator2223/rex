-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Video.TileVideoBlockingConfig
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
require(Parent.VideoUtils)

return {
    enableManufacturerDeny = game:DefineFastFlag("LuaAppGameTileVideoManufacturerDeny", false),
    enableDeviceDeny = game:DefineFastFlag("LuaAppGameTileVideoDeviceDeny", false),
    enableMaxMemoryDeny = game:DefineFastFlag("LuaAppGameTileVideoMaxMemoryDeny", false),
    enableAvailableRamDeny = game:DefineFastFlag("LuaAppGameTileVideoAvailableRamDeny", false),
    maxMemoryThresholdMb = game:DefineFastInt("LuaAppGameTileVideoMaxMemoryThresholdMb", -1),
    availableRamThresholdMb = game:DefineFastInt("LuaAppGameTileVideoAvailableRamThresholdMb", -1),
    manufacturerDenyList = game:DefineFastString("LuaAppGameTileVideoManufacturerPipeDenyList", ""),
    deviceDenyList = game:DefineFastString("LuaAppGameTileVideoDevicePipeDenyList", ""),
}