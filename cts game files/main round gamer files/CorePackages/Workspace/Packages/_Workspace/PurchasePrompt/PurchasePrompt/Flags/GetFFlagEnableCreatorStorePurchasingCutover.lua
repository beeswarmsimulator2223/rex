-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover
-- Decompile time: 0.51 ms

game:DefineFastFlag("EnableCreatorStorePurchasingCutover", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableCreatorStorePurchasingCutover")
        and game:GetEngineFeature("EnableCreatorStorePurchasing")
end