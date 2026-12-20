-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.MockProviders
-- Decompile time: 3.94 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local AppFeaturePolicies = require(Parent.UniversalAppPolicy).AppFeaturePolicies
local React = require(Parent.React)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local RoactAppPolicy = require(Parent.UniversalAppPolicy).RoactAppPolicy
local RoactNavigation = require(Parent.RoactNavigation)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local LayerCollectorProvider = (require(Parent.UIBlox)).Core.Layout.LayerCollector.LayerCollectorProvider
local u46 = {state = {routeName = "", key = "", params = {}}}

function u46.dispatch() -- Line: 34
end

function u46.goBack() -- Line: 35
end

function u46.addListener() -- Line: 36
    return {
        remove = function() -- Line: 38
        end,
    }
end

function u46.isFocused() -- Line: 41
end

function u46.setParams() -- Line: 42
end

function u46.getParam() -- Line: 43
end

function u46.replace() -- Line: 44
end

function u46.push() -- Line: 45
end

local function reducer(a1) -- Line: 48
    return a1
end

return function(a1)
    -- Line: 52
    -- upvalues: Rodux (val), reducer (val), StyleProviderWithDefaultTheme (val), LocalizationProvider (val)
    -- upvalues: LayerCollectorProvider (val), RoactNavigation (val), u46 (val), RoactRodux (val), RoactAppPolicy (val)
    -- upvalues: AppFeaturePolicies (val), React (val), ProviderContainer (val)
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
                    Format = function(a1, a2) -- Line: 70; types: a2: string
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
        {class = RoactNavigation.Provider, props = {value = u46}}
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