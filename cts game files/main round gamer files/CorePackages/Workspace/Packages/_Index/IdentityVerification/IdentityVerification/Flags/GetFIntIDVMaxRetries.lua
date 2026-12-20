-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityVerification.IdentityVerification.Flags.GetFIntIDVMaxRetries
-- Decompile time: 0.24 ms

game:DefineFastInt("IDVMaxRetries", 20)
return function() -- Line: 3
    return game:GetFastInt("IDVMaxRetries")
end