-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableStorePreviousAccountData
-- Decompile time: 0.65 ms

game:DefineFastFlag("EnableStorePreviousAccountData", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableStorePreviousAccountData")
        and game:GetEngineFeature("PreviousAccountsListAvailable")
end