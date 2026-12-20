-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagTriggerLogoutOnAuthErrorCode
-- Decompile time: 1.38 ms

game:DefineFastFlag("TriggerLogoutOnAuthErrorCode", false)
return function() -- Line: 3
    return game:GetFastFlag("TriggerLogoutOnAuthErrorCode")
end