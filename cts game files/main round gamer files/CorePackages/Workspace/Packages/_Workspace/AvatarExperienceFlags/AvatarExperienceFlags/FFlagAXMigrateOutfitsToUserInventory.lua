-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXMigrateOutfitsToUserInventory
-- Decompile time: 0.73 ms

local FFlagAXInventoryDurablesSupport = require(script.Parent.FFlagAXInventoryDurablesSupport)
local FFlagAXAvatarEditorStoresContext = require(script.Parent.FFlagAXAvatarEditorStoresContext)

return game:DefineFastFlag("AXMigrateOutfitsToUserInventory2", false)
    and FFlagAXInventoryDurablesSupport and FFlagAXAvatarEditorStoresContext