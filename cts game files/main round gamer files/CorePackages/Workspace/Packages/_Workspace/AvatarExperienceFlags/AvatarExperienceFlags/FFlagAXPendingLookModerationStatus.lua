-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXPendingLookModerationStatus
-- Decompile time: 0.80 ms

local FFlagAXMigrateOutfitsToUserInventory_2 = require(script.Parent.FFlagAXMigrateOutfitsToUserInventory)
return game:DefineFastFlag("AXPendingLookModerationStatus", false) and FFlagAXMigrateOutfitsToUserInventory_2