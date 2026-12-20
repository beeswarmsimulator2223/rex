-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableMultiPageSignup
-- Decompile time: 0.63 ms

game:DefineFastFlag("EnableMultiPageSignup5", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableMultiPageSignup5")
        and game:GetEngineFeature("MultipageSignupMetadataMapKeyAvailable")
end