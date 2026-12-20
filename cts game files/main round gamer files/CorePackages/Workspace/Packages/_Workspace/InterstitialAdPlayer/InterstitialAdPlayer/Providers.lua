-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.Providers
-- Decompile time: 5.68 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InExperienceLocales = require(Parent.InExperienceLocales)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

return function(a1)
    -- Line: 14
    -- upvalues: React (val), InExperienceLocales (val), LocalizationService (val), ReactFocusNavigation (val)
    -- upvalues: Localization (val), FocusNavigationUtils (val)
    -- types: a1: table
    local v1 = React.useState(function()
        -- Line: 15
        -- upvalues: InExperienceLocales (upval), LocalizationService (upval)
        return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
    end)
    local u8 = React.useState(function() -- Line: 18; upvalues: ReactFocusNavigation (upval)
        return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    end)
    local v2 = {u8}

    React.useEffect(
        function() -- Line: 21; upvalues: u8 (val)
            return function() -- Line: 22; upvalues: u8 (upval)
                u8:teardown()
            end
        end,
        v2
    )

    return React.createElement(
        Localization.LocalizationProvider,
        {localization = v1},
        {
            FocusNavigation = React.createElement(
                ReactFocusNavigation.FocusNavigationContext.Provider,
                {value = u8},
                {
                    Surfaces = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, a1.children),
                }
            ),
        }
    )
end