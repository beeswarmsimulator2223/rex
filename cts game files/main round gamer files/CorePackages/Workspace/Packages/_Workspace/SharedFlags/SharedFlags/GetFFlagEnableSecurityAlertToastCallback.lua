-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableSecurityAlertToastCallback
-- Decompile time: 0.42 ms

game:DefineFastFlag("EnableSecurityAlertToastCallback", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSecurityAlertToastCallback")
end