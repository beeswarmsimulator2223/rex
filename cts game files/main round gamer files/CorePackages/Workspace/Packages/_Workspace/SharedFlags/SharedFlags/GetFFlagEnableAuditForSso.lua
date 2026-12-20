-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableAuditForSso
-- Decompile time: 0.31 ms

game:DefineFastFlag("EnableAuditForSso", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableAuditForSso")
end