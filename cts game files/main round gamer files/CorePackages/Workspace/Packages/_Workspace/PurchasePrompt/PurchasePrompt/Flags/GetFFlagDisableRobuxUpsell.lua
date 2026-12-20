-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagDisableRobuxUpsell
-- Decompile time: 1.69 ms

game:DefineFastFlag("DisableRobuxUpsell", false)
return function() -- Line: 3
    return game:GetFastFlag("DisableRobuxUpsell")
end