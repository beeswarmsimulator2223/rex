-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXRefetchInventoryOnUpdate
-- Decompile time: 0.42 ms

local FFlagAXMigrateOutfitsToUserInventory_2 = require(script.Parent.FFlagAXMigrateOutfitsToUserInventory)
return game:DefineFastFlag("AXRefetchInventoryOnUpdate", false) and FFlagAXMigrateOutfitsToUserInventory_2