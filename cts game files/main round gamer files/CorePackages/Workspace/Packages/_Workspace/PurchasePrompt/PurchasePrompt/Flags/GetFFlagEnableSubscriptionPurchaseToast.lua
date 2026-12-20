-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagEnableSubscriptionPurchaseToast
-- Decompile time: 0.36 ms

game:DefineFastFlag("EnableSubscriptionPurchaseToast", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSubscriptionPurchaseToast")
end