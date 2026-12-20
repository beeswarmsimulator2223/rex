-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundGenerationPollPublishedInventory
-- Decompile time: 0.51 ms

local FFlagAXRefetchInventoryOnUpdate_2 = require(script.Parent.FFlagAXRefetchInventoryOnUpdate)
return game:DefineFastFlag("AXBackgroundGenerationPollPublishedInventory", false)
    and FFlagAXRefetchInventoryOnUpdate_2