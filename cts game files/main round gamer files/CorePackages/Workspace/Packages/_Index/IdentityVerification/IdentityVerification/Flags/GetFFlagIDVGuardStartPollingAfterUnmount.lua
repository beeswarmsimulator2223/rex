-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityVerification.IdentityVerification.Flags.GetFFlagIDVGuardStartPollingAfterUnmount
-- Decompile time: 0.21 ms

game:DefineFastFlag("IDVGuardStartPollingAfterUnmount", false)
return function() -- Line: 3
    return game:GetFastFlag("IDVGuardStartPollingAfterUnmount")
end