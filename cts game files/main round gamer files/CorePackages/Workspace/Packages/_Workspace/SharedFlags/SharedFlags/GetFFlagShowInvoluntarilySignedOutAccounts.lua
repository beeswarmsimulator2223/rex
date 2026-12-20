-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagShowInvoluntarilySignedOutAccounts
-- Decompile time: 0.34 ms

game:DefineFastFlag("ShowInvoluntarilySignedOutAccounts", false)
return function() -- Line: 3
    return game:GetFastFlag("ShowInvoluntarilySignedOutAccounts")
end