-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagUsePlatformNameForUnknown
-- Decompile time: 0.40 ms

game:DefineFastFlag("UsePlatformNameForUnknown", false)
return function() -- Line: 3
    return game:GetFastFlag("UsePlatformNameForUnknown")
end