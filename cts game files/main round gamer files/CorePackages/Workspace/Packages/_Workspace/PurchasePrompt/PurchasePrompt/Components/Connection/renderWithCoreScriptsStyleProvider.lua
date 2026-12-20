-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.renderWithCoreScriptsStyleProvider
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local React = require(Parent.React)
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme

return function(a1, a2) -- Line: 8; upvalues: React (val), StyleProviderWithDefaultTheme (val)
    return React.createElement(
        StyleProviderWithDefaultTheme,
        {
            withUiModeSupport = if not a2 then false else a2.withUiModeSupport,
            withDarkTheme = if not a2 then true else a2.withDarkTheme,
        },
        a1
    )
end