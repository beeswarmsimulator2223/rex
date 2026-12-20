-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Flags.GetFFlagMomentsStickerButton
-- Decompile time: 0.31 ms

game:DefineFastFlag("MomentsStickerButton3", false)
return function() -- Line: 3
    return game:GetFastFlag("MomentsStickerButton3") and game:GetEngineFeature("MomentsStickerOverlay")
end