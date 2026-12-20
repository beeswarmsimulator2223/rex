-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Internal.ContextProviders
-- Decompile time: 2.13 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Style = require(Parent.Style)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider

return function(a1)
    -- Line: 22
    -- upvalues: React (val), Foundation (val), Style (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val)
    -- types: a1: table
    return React.createElement(
        Foundation.FoundationProvider,
        {colorMode = a1.theme, overlayGui = a1.overlayGui},
        {
            AppStyleProvider = React.createElement(
                Style.AppStyleProvider,
                {style = {fontName = "Gotham", themeName = a1.theme}},
                {
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {
                            localization = Localization.new(LocalizationService.RobloxLocaleId),
                        },
                        a1.children
                    ),
                }
            ),
        }
    )
end