-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFStringExitModalIXPLayer
-- Decompile time: 0.54 ms

local CorePackages = game:GetService("CorePackages")
game:DefineFastString("ExitModalIXPLayer", (require(CorePackages.Workspace.Packages.ExperimentLayers)).AppUserLayers.ExperienceMenuExitModalLayer)

return function() -- Line: 6
    return game:GetFastString("ExitModalIXPLayer")
end