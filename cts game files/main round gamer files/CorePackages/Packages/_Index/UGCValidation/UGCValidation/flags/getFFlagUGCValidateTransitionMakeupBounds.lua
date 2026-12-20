-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.getFFlagUGCValidateTransitionMakeupBounds
-- Decompile time: 0.30 ms

game:DefineFastFlag("UGCValidateTransitionMakeupBounds", false)
return function() -- Line: 3
    return game:GetEngineFeature("EngineUGCValidationUseFIntsInUVMinMaxBounds")
        and game:GetFastFlag("UGCValidateTransitionMakeupBounds")
end