-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXProfileConfigurationMultiFieldApply
-- Decompile time: 0.33 ms

local v1 = game:DefineFastFlag("AXProfileConfigurationMultiFieldApply", false)
local EngineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled")
    and game:GetEngineFeature("FrameAssetInProfileConfigurationEnabled")

return v1 and EngineFeature