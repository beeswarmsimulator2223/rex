-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback["CoreScriptsPlayerFeedback.storybook"]
-- Decompile time: 1.85 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Foundation = require(Parent_2.Foundation)
local Localization = (require(Parent_2.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local FoundationProvider = Foundation.FoundationProvider
local u28 = Localization.new(LocalizationService.RobloxLocaleId)

return {
    name = Parent.Name,
    storyRoot = Parent,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 16
        -- upvalues: React (val), LocalizationProvider (val), u28 (val), FoundationProvider (val), Foundation (val)
        return function(a1_2)
            -- Line: 17
            -- upvalues: React (upval), LocalizationProvider (upval), u28 (upval), FoundationProvider (upval)
            -- upvalues: Foundation (upval), a1 (val)
            return React.createElement(
                LocalizationProvider,
                {localization = u28},
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {colorMode = Foundation.Enums.ColorMode.Dark},
                        {Child = React.createElement(a1, a1_2)}
                    ),
                }
            )
        end
    end,
}