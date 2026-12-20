-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList["UserList.storybook"]
-- Decompile time: 4.45 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Style = require(Parent.Style)
local Foundation = require(Parent.Foundation)
local RoactNavigation = require(Parent.RoactNavigation)
local FoundationProvider = Foundation.FoundationProvider
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local DesignTokenProvider = Style.DesignTokenProvider
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local ColorMode = Foundation.Enums.ColorMode
local u36 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u39 = {}

function u39.Format(a1, a2) -- Line: 26; types: a2: string
    return a2:match("[^%.]+$") or a2
end

function u39.GetLocale() -- Line: 29
    return "en-us"
end

u39.changed = {
    connect = function(a1, a2) -- Line: 33
        return {
            disconnect = function() -- Line: 35
            end,
        }
    end,
}

local function createStore(a1) -- Line: 43; upvalues: Rodux (val)
    return Rodux.Store.new(
        function() -- Line: 44
            return {
                ScreenSize = Vector2.new(600, 600),
                TopBar = {topBarHeight = 100},
                GlobalGuiInset = {left = 0, top = 0, right = 0, bottom = 34},
            }
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

local function mockNavigation(a1) -- Line: 60; upvalues: React (val), RoactNavigation (val)
    return React.createElement(
        RoactNavigation.Provider,
        {
            value = {
                state = {routeName = "appPage"},
                isFocused = function() -- Line: 66
                    return true
                end,
                addListener = function() -- Line: 69
                    return {
                        remove = function() -- Line: 71
                        end,
                    }
                end,
                getParam = function(a1, a2) -- Line: 74
                    return a2
                end,
                navigate = function() -- Line: 77
                end,
            },
        },
        {Child = a1}
    )
end

return {
    name = "UserList",
    storyRoot = UserList,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 89
        -- upvalues: React (val), LocalizationProvider (val), u39 (val), FoundationProvider (val), u36 (val)
        -- upvalues: ColorMode (val), StyleProviderWithDefaultTheme (val), RoactRodux (val), createStore (val)
        -- upvalues: mockNavigation (val), DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 90
            -- upvalues: React (upval), LocalizationProvider (upval), u39 (upval), FoundationProvider (upval)
            -- upvalues: u36 (upval), ColorMode (upval), StyleProviderWithDefaultTheme (upval), RoactRodux (upval)
            -- upvalues: createStore (upval), mockNavigation (upval), DesignTokenProvider (upval), a1 (val)
            local createElement = React.createElement
            local v1 = LocalizationProvider
            local v2 = {}
            local createElement_2 = React.createElement
            local v3 = {}
            local Light = u36[a1_2.theme] or ColorMode.Light
            v3.colorMode = Light
            local v4 = {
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
            v2.FoundationProvider = createElement_2(FoundationProvider, v3, v4)

            return createElement(
                v1,
                {localization = u39},
                v2
            )
        end
    end,
}