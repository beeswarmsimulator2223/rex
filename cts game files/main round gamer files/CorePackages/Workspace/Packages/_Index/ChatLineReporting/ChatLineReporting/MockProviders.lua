-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.MockProviders
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("ChatLineReporting").Parent
local React = require(Parent.React)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local LayerCollectorProvider = (require(Parent.UIBlox)).Core.Layout.LayerCollector.LayerCollectorProvider

return function(a1)
    -- Line: 22
    -- upvalues: StyleProviderWithDefaultTheme (val), LocalizationProvider (val), LayerCollectorProvider (val)
    -- upvalues: React (val), ProviderContainer (val)
    -- types: a1: table
    local v1 = {}
    table.insert(
        v1,
        {class = StyleProviderWithDefaultTheme, props = {withDarkTheme = true}}
    )

    table.insert(
        v1,
        {
            class = LocalizationProvider,
            props = {
                localization = {
                    Format = function(a1, a2) -- Line: 36; types: a2: string
                        return a2
                    end,
                },
            },
        }
    )

    table.insert(
        v1,
        {class = LayerCollectorProvider, props = {}}
    )

    return React.createElement(
        ProviderContainer,
        {providers = v1},
        a1.children
    )
end