-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXEnableMakeupOutfitCreation
-- Decompile time: 0.78 ms

local FFlagAXOutfitPageRevamp = require(script.Parent.FFlagAXOutfitPageRevamp)
local EngineFeature = game:GetEngineFeature("AvatarEditorServiceV4CreateOutfitType")

return game:DefineFastFlag("AXEnableMakeupOutfitCreation", false)
    and FFlagAXOutfitPageRevamp and EngineFeature