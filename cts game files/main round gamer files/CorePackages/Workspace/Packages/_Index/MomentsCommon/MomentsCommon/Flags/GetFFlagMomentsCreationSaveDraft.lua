-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft
-- Decompile time: 0.30 ms

game:DefineFastFlag("MomentsCreationSaveDraft", false)
return function() -- Line: 9
    return game:GetFastFlag("MomentsCreationSaveDraft") and game:GetEngineFeature("MomentsDraftStorageKey")
end