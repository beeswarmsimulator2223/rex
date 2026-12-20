-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableReadAloudInUA
-- Decompile time: 0.70 ms

game:DefineFastFlag("EnableReadAloudInUA2", false)
return function() -- Line: 3
    return game:GetEngineFeature("EnableReadAloudSetting") and game:GetFastFlag("EnableReadAloudInUA2")
end