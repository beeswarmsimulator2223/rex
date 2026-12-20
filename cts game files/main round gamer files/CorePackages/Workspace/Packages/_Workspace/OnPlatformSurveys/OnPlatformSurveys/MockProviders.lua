-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.MockProviders
-- Decompile time: 2.54 ms

local Parent = script:FindFirstAncestor("OnPlatformSurveys").Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local RoactUtils = require(Parent.RoactUtils)
local Rodux = require(Parent.Rodux)
local Style = require(Parent.Style)
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local LayerCollectorProvider = UIBlox.Core.Layout.LayerCollector.LayerCollectorProvider
local LocalizationProvider = Localization.LocalizationProvider
local ProviderContainer = RoactUtils.Components.ProviderContainer
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme

local function reducer(a1) -- Line: 30
    return a1 or {}
end

return function(a1)
    -- Line: 34
    -- upvalues: Rodux (val), reducer (val), StyleProviderWithDefaultTheme (val), LocalizationProvider (val)
    -- upvalues: LayerCollectorProvider (val), RoactRodux (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: React (val), ProviderContainer (val)
    -- types: a1: table
    local v1 = {}
    local v2 = Rodux.Store.new(
        reducer,
        {},
        {Rodux.thunkMiddleware}
    )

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
                    Format = function(a1, a2) -- Line: 52; types: a2: string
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

    table.insert(
        v1,
        {class = RoactRodux.StoreProvider, props = {store = v2}}
    )

    table.insert(
        v1,
        {class = RoactAppPolicy.Provider, props = {policy = {AppFeaturePolicies}}}
    )

    return React.createElement(
        ProviderContainer,
        {providers = v1},
        a1.children
    )
end