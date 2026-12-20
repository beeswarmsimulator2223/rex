-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableLastLoginMethodTracking
-- Decompile time: 0.30 ms

return game:DefineFastFlag("EnableLastLoginMethodTracking", false)
    and game:GetEngineFeature("LastSuccessfulSignInMethodKeyAvailable")