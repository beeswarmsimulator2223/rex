-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.wrapWithProviders
-- Decompile time: 6.53 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local Chrome = require(Parent.Chrome)
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Style = require(Parent.Style)
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local Constants = UIBlox.App.Style.Constants
local UiModeStyleProvider = Style.UiModeStyleProvider
local UnibarStyle = Chrome.UnibarStyle
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Provider = require(Parent.FocusNavigationUtils).FocusNavigableSurfaceRegistry.Provider
local u71 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local u72 = {}

function u72.isFocused() -- Line: 39
    return true
end

function u72.addListener(a1, a2) -- Line: 42; types: a1: string, a2: function
    return {
        remove = function() -- Line: 44
        end,
    }
end

return function(a1, a2, a3)
    -- Line: 49
    -- upvalues: Rodux (val), isPioneerLaunch (val), React (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: RoactNavigation (val), u72 (val), RoactRodux (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), UiModeStyleProvider (val), ColorMode (val), Constants (val)
    -- upvalues: UnibarStyle (val), ReactFocusNavigation (val), u71 (val), Provider (val)
    -- types: a2: table
    local v1 = a3
        or Rodux.Store.new(function(a1) -- Line: 50
            return a1 or {}
        end)
    local v2 = a1

    if isPioneerLaunch() then
        v2 = React.createElement(
            RoactAppPolicy.Provider,
            {policy = {AppFeaturePolicies}},
            v2
        )
    end

    for i, j in a2 do
        v2 = React.createElement(j, nil, v2)
    end

    v2 = React.createElement(
        RoactNavigation.Provider,
        {value = u72},
        v2
    )

    return React.createElement(
        RoactRodux.StoreProvider,
        {store = v1},
        {
            LocalizationProvider = React.createElement(
                LocalizationProvider,
                {localization = Localization.new(LocalizationService.RobloxLocaleId)},
                {
                    UiModeStyleProvider = React.createElement(
                        UiModeStyleProvider,
                        {
                            style = {
                                themeName = ColorMode.Dark,
                                fontName = Constants.FontName.Gotham,
                            },
                        },
                        {
                            UnibarStyleProvider = React.createElement(
                                UnibarStyle.Provider,
                                {},
                                {
                                    FocusNavigationProvider = React.createElement(
                                        ReactFocusNavigation.FocusNavigationContext.Provider,
                                        {value = u71},
                                        {Registry = React.createElement(Provider, nil, v2)}
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end