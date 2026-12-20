-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.LocalizationContextProvider
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local LocalizationContext = require(script.Parent.LocalizationContext)

return function(a1) -- Line: 13; upvalues: Roact (val), LocalizationContext (val)
    return Roact.createElement(
        LocalizationContext.Provider,
        {value = a1.localizationContext},
        Roact.oneChild(a1[Roact.Children])
    )
end