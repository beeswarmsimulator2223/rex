-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.provideRobloxLocale
-- Decompile time: 4.13 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local LocalizationContextProvider = require(script.Parent.LocalizationContextProvider)
local Localization = require(Parent.RobloxAppLocales).Localization

return function(a1)
    -- Line: 17
    -- upvalues: Localization (val), LocalizationService (val), Roact (val), LocalizationContextProvider (val)
    return Roact.createElement(
        LocalizationContextProvider,
        {localizationContext = Localization.new(LocalizationService.RobloxLocaleId)},
        {PurchasePromptApp = a1()}
    )
end