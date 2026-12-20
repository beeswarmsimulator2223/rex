-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtonsContainer
-- Decompile time: 1.10 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local React = require(CorePackages.Packages.React)

require(CorePackages.Packages.Signals)

local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local MenuButtons = require(script.Parent.MenuButtons)

return function(a1)
    -- Line: 27
    -- upvalues: Localization (val), LocalizationService (val), React (val), LocalizationProvider (val)
    -- upvalues: FoundationProvider (val), Foundation (val), MenuButtons (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FoundationProvider = React.createElement(
                FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {MenuButtons = React.createElement(MenuButtons, a1)}
            ),
        }
    )
end