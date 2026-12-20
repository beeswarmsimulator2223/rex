-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagHideLaunchAtStartupMac
-- Decompile time: 0.58 ms

game:DefineFastFlag("HideLaunchAtStartupMac", false)
return function() -- Line: 3
    return game:GetEngineFeature("HideLaunchAtStartupMac") and game:GetFastFlag("HideLaunchAtStartupMac")
end