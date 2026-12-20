-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFFlagMomentsRenderPostAssets
-- Decompile time: 0.25 ms

game:DefineFastFlag("MomentsRenderPostAssets2", false)
return function() -- Line: 3
    return game:GetFastFlag("MomentsRenderPostAssets2")
        and game:GetEngineFeature("MomentsServiceFetchPostApi")
end