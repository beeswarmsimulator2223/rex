-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage["HelpReactView.storybook"]
-- Decompile time: 2.87 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Localization = (require(Parent_2.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local KeybindContextProvider = require(Parent.Context.KeybindContextProvider)
local u31 = Localization.new(LocalizationService.RobloxLocaleId)
local FoundationProvider = Foundation.FoundationProvider

return {
    name = Parent.Name,
    storyRoot = Parent,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 19
        -- upvalues: React (val), LocalizationProvider (val), u31 (val), KeybindContextProvider (val)
        -- upvalues: FoundationProvider (val), Foundation (val)
        return function(a1_2)
            -- Line: 20
            -- upvalues: React (upval), LocalizationProvider (upval), u31 (upval), KeybindContextProvider (upval)
            -- upvalues: FoundationProvider (upval), Foundation (upval), a1 (val)
            return React.createElement(
                LocalizationProvider,
                {localization = u31},
                {
                    KeybindContextProvider = React.createElement(
                        KeybindContextProvider,
                        nil,
                        {
                            FoundationProvider = React.createElement(
                                FoundationProvider,
                                {colorMode = Foundation.Enums.ColorMode.Dark},
                                {React.createElement(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}