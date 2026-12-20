-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundsHideCreateTileWithoutAiEntitlement
-- Decompile time: 0.77 ms

local FFlagAXBackgroundGeneration = require(script.Parent.FFlagAXBackgroundGeneration)
local FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled = require(script.Parent.FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled)

return game:DefineFastFlag("AXBackgroundsHideCreateTileWithoutAiEntitlement", false)
    and FFlagAXBackgroundGeneration and FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled