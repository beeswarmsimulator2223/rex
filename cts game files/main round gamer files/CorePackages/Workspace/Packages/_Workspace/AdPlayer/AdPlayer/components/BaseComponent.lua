-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.BaseComponent
-- Decompile time: 2.09 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("AdPlayer").Parent
local React = require(Parent.React)
local FoundationProvider = (require(Parent.Foundation)).FoundationProvider
local Localization = (require(Parent.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local u28 = Localization.new(LocalizationService.RobloxLocaleId)

return function(a1)
    -- Line: 14
    -- upvalues: React (val), LocalizationProvider (val), u28 (val), FoundationProvider (val)
    return React.createElement(
        LocalizationProvider,
        {localization = u28},
        {
            foundationProvider = React.createElement(
                FoundationProvider,
                {},
                a1.children
            ),
        }
    )
end