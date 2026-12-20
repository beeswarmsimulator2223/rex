-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
-- Decompile time: 0.28 ms

game:DefineFastFlag("MomentsUseUploadPostAsync", false)
return function() -- Line: 3
    return game:GetFastFlag("MomentsUseUploadPostAsync") and game:GetEngineFeature("PostUploadFormat")
end