-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.MockProviders
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("InlineRichText").Parent
local React = require(Parent.React)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local Style = require(Parent.Style)
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local NavigationRodux = require(Parent.NavigationRodux)
local u38 = {withUiModeSupport = false}

return function(a1)
    -- Line: 31
    -- upvalues: Cryo (val), u38 (val), FoundationProvider (val), RoactRodux (val), Rodux (val), NavigationRodux (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), Style (val), LocalizationProvider (val), React (val)
    -- upvalues: ProviderContainer (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u38, a1)
    local v2 = {}

    table.insert(
        v2,
        {class = FoundationProvider, props = {device = "Desktop", theme = v1.themeName}}
    )

    local v3 = {class = RoactRodux.StoreProvider}
    local v4 = {}
    local new = Rodux.Store.new
    local v5 = {
        Rodux.thunkMiddleware,
        NavigationRodux.Thunks.RNAdapterThunk.middleware(function(a1) -- Line: 55
            print((("[Mock Providers Debug] Navigating to %* with detail %*"):format(a1.routeName, a1.params.detail)))
        end),
    }
    v4.store = new(
        function(a1, a2) -- Line: 47
            return a1
        end,
        {Navigation = {lockNavigationActions = false}},
        v5
    )
    v3.props = v4

    table.insert(v2, v3)

    table.insert(
        v2,
        {
            class = StyleProviderWithDefaultTheme,
            props = {
                withDarkTheme = v1.themeName ~= "Light",
                withUiModeSupport = v1.withUiModeSupport,
            },
        }
    )

    table.insert(
        v2,
        {class = Style.DesignTokenProvider, props = {tokenMappers = {}}}
    )

    table.insert(
        v2,
        {
            class = LocalizationProvider,
            props = {
                localization = {
                    Format = function(a1, a2) -- Line: 81; types: a2: string
                        return a2
                    end,
                },
            },
        }
    )

    return React.createElement(
        ProviderContainer,
        {providers = v2},
        v1.children
    )
end