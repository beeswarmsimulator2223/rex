-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile
-- Decompile time: 0.73 ms

local v1 = game:DefineFastFlag("UserTileAddDataHydrationWrapper", false)
local v2 = {
    ["jest.config"] = script["jest.config"],
    UserTileEventHandlers = require(script.Components.UserTileEventHandlers),
}
local UserTileContainer = if not v1 then
    require(script.Components.UserTile)
else
    require(script.UserTileEntry.UserTileContainer)
v2.UserTile = UserTileContainer
v2.LayoutMode = require(script.Enums.LayoutMode)

return v2