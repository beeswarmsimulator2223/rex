-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundGeneration
-- Decompile time: 1.52 ms

local FFlagAXBackgroundsRoot = require(script.Parent.FFlagAXBackgroundsRoot)
local FFlagAXBackgroundsCustomizeHydration = require(script.Parent.FFlagAXBackgroundsCustomizeHydration)
local FFlagAXBackgroundGenerationResultActionButtons = require(script.Parent.FFlagAXBackgroundGenerationResultActionButtons)
local v1 = game:DefineFastFlag("AXBackgroundGenerationV2", false)
local v2 = game:DefineFastFlag("AXBackgroundGenerationBuildGate", false)

return if v1 then
    FFlagAXBackgroundsRoot and FFlagAXBackgroundsCustomizeHydration
else
    if v2 then
        FFlagAXBackgroundsRoot and FFlagAXBackgroundsCustomizeHydration
    else
        FFlagAXBackgroundGenerationResultActionButtons
            and FFlagAXBackgroundsRoot and FFlagAXBackgroundsCustomizeHydration