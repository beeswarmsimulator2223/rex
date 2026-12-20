-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagSelfViewVisibilityFix
-- Decompile time: 0.41 ms

game:DefineFastFlag("SelfViewVisibilityFix", false)
return function() -- Line: 3
    return game:GetFastFlag("SelfViewVisibilityFix")
end