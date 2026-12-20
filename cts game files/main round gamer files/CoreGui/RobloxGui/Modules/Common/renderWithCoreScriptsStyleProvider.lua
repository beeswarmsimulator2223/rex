-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider
-- Decompile time: 0.67 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local StyleProviderWithDefaultTheme = (require(CorePackages.Workspace.Packages.Style)).StyleProviderWithDefaultTheme

return function(a1, a2) -- Line: 7; upvalues: React (val), StyleProviderWithDefaultTheme (val)
    return React.createElement(
        StyleProviderWithDefaultTheme,
        {
            withUiModeSupport = if not a2 then false else a2.withUiModeSupport,
            withDarkTheme = if not a2 then true else a2.withDarkTheme,
        },
        a1
    )
end