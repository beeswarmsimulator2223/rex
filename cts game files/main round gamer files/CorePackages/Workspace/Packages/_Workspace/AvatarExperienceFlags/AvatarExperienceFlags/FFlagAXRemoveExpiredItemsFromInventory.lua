-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXRemoveExpiredItemsFromInventory
-- Decompile time: 0.56 ms

local FFlagAXInventoryDurablesSupport_2 = require(script.Parent.FFlagAXInventoryDurablesSupport)
return game:DefineFastFlag("AXRemoveExpiredItemsFromInventory", false) and FFlagAXInventoryDurablesSupport_2