-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagDisablePVUpsellDataConsent
-- Decompile time: 0.32 ms

game:DefineFastFlag("DisablePVUpsellDataConsent", false)
return function() -- Line: 3
    return game:GetFastFlag("DisablePVUpsellDataConsent")
end