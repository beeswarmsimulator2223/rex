-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
-- Decompile time: 0.56 ms

game:DefineFastFlag("EnableCrossExpVoiceMemoryCheck", false)
return function() -- Line: 3
    return game:GetEngineFeature("PerformanceControlService")
        and game:GetFastFlag("EnableCrossExpVoiceMemoryCheck")
end