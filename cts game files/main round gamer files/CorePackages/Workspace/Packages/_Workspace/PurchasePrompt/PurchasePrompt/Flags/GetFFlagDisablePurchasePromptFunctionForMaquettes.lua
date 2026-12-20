-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.GetFFlagDisablePurchasePromptFunctionForMaquettes
-- Decompile time: 1.62 ms

game:DefineFastFlag("DisablePurchasePromptFunctionForMaquettes", false)
return function() -- Line: 3
    return game:GetFastFlag("DisablePurchasePromptFunctionForMaquettes")
        or not game:GetEngineFeature("MaquettesPurchaseFeature")
end