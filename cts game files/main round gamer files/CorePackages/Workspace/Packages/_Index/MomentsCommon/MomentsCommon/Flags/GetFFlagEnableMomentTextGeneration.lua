-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
-- Decompile time: 0.30 ms

game:DefineFastFlag("EnableMomentTextGeneration3", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableMomentTextGeneration3")
        and game:GetEngineFeature("CaptureServiceGenerateMomentText")
end