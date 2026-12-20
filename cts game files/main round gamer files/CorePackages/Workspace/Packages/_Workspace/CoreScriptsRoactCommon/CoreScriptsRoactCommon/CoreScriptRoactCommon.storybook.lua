-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon["CoreScriptRoactCommon.storybook"]
-- Decompile time: 1.89 ms

local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Localization = (require(Parent.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local FoundationStorybookMiddleware = require(script.Parent.FoundationStorybookMiddleware)
local u27 = Localization.new("en-us")

local function wrapWithProviders(a1) -- Line: 12; upvalues: React (val), LocalizationProvider (val), u27 (val)
    return function(a1_2) -- Line: 13; upvalues: React (upval), LocalizationProvider (upval), u27 (upval), a1 (val)
        return React.createElement(
            LocalizationProvider,
            {localization = u27},
            {Child = React.createElement(a1, a1_2)}
        )
    end
end

return {
    name = CoreScriptsRoactCommon.Name,
    storyRoot = CoreScriptsRoactCommon,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 22
        -- upvalues: FoundationStorybookMiddleware (val), React (val), LocalizationProvider (val), u27 (val)
        return FoundationStorybookMiddleware(function(a1_2)
            -- Line: 13
            -- upvalues: React (upval), LocalizationProvider (upval), u27 (upval), a1 (val)
            return React.createElement(
                LocalizationProvider,
                {localization = u27},
                {Child = React.createElement(a1, a1_2)}
            )
        end)
    end,
}