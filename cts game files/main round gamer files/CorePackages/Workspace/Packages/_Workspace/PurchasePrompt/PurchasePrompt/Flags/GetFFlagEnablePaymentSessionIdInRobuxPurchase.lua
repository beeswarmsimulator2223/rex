-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagEnablePaymentSessionIdInRobuxPurchase
-- Decompile time: 0.68 ms

game:DefineFastFlag("EnablePaymentSessionIdInRobuxPurchase", false)
return function() -- Line: 3
    return game:GetFastFlag("EnablePaymentSessionIdInRobuxPurchase")
end