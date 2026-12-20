-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.Flags.getFFlagPassNavigationToContactsRevoked
-- Decompile time: 0.33 ms

game:DefineFastFlag("PassNavigationToContactsRevoked", false)
return function() -- Line: 3
    return game:GetFastFlag("PassNavigationToContactsRevoked")
end