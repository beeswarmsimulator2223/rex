-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.PlaytestModeThemeProvider
-- Decompile time: 1.26 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Constants = require(CorePackages.Packages.UIBlox).App.Style.Constants
local Style = require(CorePackages.Workspace.Packages.Style)
local UiModeStyleProvider = Style.UiModeStyleProvider
local AppearanceContext = Style.AppearanceContext
local ColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode
local useIsPlaytestMode = require(script.Parent.Parent.Hooks.useIsPlaytestMode)

local function ThemeSwitcher(a1) -- Line: 23; upvalues: React (val), AppearanceContext (val); types: a1: table
    local u4 = React.useContext(AppearanceContext)
    local useLayoutEffect = React.useLayoutEffect
    local v1 = {a1.themeName, u4}

    useLayoutEffect(
        function() -- Line: 26; upvalues: u4 (val), a1 (val)
            u4.setTheme(a1.themeName)
        end,
        v1
    )

    return React.createElement(React.Fragment, nil, a1.children)
end

return function(a1)
    -- Line: 33
    -- upvalues: useIsPlaytestMode (val), ColorMode (val), React (val), UiModeStyleProvider (val), Constants (val)
    -- upvalues: ThemeSwitcher (val)
    -- types: a1: table
    local Light = if not useIsPlaytestMode() then ColorMode.Dark else ColorMode.Light
    return React.createElement(
        UiModeStyleProvider,
        {style = {themeName = Light, fontName = Constants.FontName.Gotham}},
        {
            ThemeSwitcher = React.createElement(
                ThemeSwitcher,
                {themeName = Light},
                a1.children
            ),
        }
    )
end