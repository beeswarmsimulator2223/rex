-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableSavePasswordAfterRecovery
-- Decompile time: 1.04 ms

game:DefineFastFlag("EnableSavePasswordAfterRecovery", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSavePasswordAfterRecovery")
end