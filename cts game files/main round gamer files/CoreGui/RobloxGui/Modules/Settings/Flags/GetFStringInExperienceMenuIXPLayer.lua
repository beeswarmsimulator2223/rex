-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPLayer
-- Decompile time: 0.71 ms

local CorePackages = game:GetService("CorePackages")
game:DefineFastString("InExperienceMenuIXPLayer", (require(CorePackages.Workspace.Packages.ExperimentLayers)).AppUserLayers.ExperienceMenuSettingsExposureLayer)

return function() -- Line: 6
    return game:GetFastString("InExperienceMenuIXPLayer")
end