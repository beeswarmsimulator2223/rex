-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagUseEnablePremiumUserFeaturesAppPolicy
-- Decompile time: 1.39 ms

game:DefineFastFlag("UseEnablePremiumUserFeaturesAppPolicy", false)
return function() -- Line: 3
    return game:GetFastFlag("UseEnablePremiumUserFeaturesAppPolicy")
end