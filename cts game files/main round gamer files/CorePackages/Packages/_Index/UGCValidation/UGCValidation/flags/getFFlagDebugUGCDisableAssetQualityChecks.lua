-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.flags.getFFlagDebugUGCDisableAssetQualityChecks
-- Decompile time: 0.23 ms

game:DefineFastFlag("DebugUGCDisableAssetQualityChecks", false)
return function() -- Line: 3
    return game:GetFastFlag("DebugUGCDisableAssetQualityChecks")
end