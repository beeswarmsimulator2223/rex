-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile["UserTile.storybook"]
-- Decompile time: 9.08 ms

local UserTile = script:FindFirstAncestor("UserTile")
local Parent = UserTile.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local Style = require(Parent.Style)
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local FoundationProvider = Foundation.FoundationProvider
local DesignTokenProvider = Style.DesignTokenProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Rodux = require(Parent.Rodux)
local RoactNavigation = require(Parent.RoactNavigation)
local RoactRodux = require(Parent.RoactRodux)
local ColorMode = Foundation.Enums.ColorMode
local u36 = {Light = ColorMode.Light, Dark = ColorMode.Dark}

local function createStore(a1) -- Line: 21; upvalues: Rodux (val)
    return Rodux.Store.new(
        function() -- Line: 22
            return {
                ScreenSize = Vector2.new(600, 600),
                TopBar = {topBarHeight = 100},
                GlobalGuiInset = {left = 0, top = 0, right = 0, bottom = 0},
            }
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

local u40 = {}

function u40.Format(a1, a2) -- Line: 39; types: a2: string
    return a2
end

function u40.GetLocale() -- Line: 42
    return "en-us"
end

u40.changed = {
    connect = function(a1, a2) -- Line: 46
        return {
            disconnect = function() -- Line: 48
            end,
        }
    end,
}

local function mockNavigation(a1) -- Line: 54; upvalues: React (val), RoactNavigation (val)
    return React.createElement(
        RoactNavigation.Provider,
        {
            value = {
                state = {routeName = "appPage"},
                isFocused = function() -- Line: 60
                    return true
                end,
                addListener = function() -- Line: 63
                    return {
                        remove = function() -- Line: 65
                        end,
                    }
                end,
                getParam = function(a1, a2) -- Line: 68
                    return a2
                end,
                navigate = function() -- Line: 71
                end,
            },
        },
        {Child = a1}
    )
end

return {
    name = "UserTile",
    storyRoot = UserTile.Stories,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 83
        -- upvalues: u36 (val), React (val), LocalizationProvider (val), u40 (val), FoundationProvider (val)
        -- upvalues: StyleProviderWithDefaultTheme (val), RoactRodux (val), createStore (val), mockNavigation (val)
        -- upvalues: DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 84
            -- upvalues: u36 (upval), React (upval), LocalizationProvider (upval), u40 (upval)
            -- upvalues: FoundationProvider (upval), StyleProviderWithDefaultTheme (upval), RoactRodux (upval)
            -- upvalues: createStore (upval), mockNavigation (upval), DesignTokenProvider (upval), a1 (val)
            return React.createElement(
                LocalizationProvider,
                {localization = u40},
                {
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {colorMode = u36[a1_2.theme]},
                        {
                            StyleProvider = React.createElement(
                                StyleProviderWithDefaultTheme,
                                {withDarkTheme = true, withUiModeSupport = false},
                                {
                                    React.createElement(
                                        RoactRodux.StoreProvider,
                                        {store = createStore(nil)},
                                        {
                                            navigationProvider = mockNavigation(
                                                React.createElement(
                                                    DesignTokenProvider,
                                                    {tokenMappers = {}},
                                                    {Child = a1(a1_2)}
                                                )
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
    end,
}