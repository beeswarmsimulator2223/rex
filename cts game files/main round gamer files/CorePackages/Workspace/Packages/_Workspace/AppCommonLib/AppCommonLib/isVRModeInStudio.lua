-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.isVRModeInStudio
-- Decompile time: 0.41 ms

game:DefineFastFlag("DebugVRModeInStudio", false)
return function() -- Line: 4
    return game:GetFastFlag("DebugVRModeInStudio") and UserSettings().GameSettings:InStudioMode()
end