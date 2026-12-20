-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof["SocialProof.storybook"]
-- Decompile time: 2.88 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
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

local function createStore(a1) -- Line: 18; upvalues: Rodux (val)
    return Rodux.Store.new(
        function() -- Line: 19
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

local function mockNavigation(a1) -- Line: 35; upvalues: React (val), RoactNavigation (val)
    return React.createElement(
        RoactNavigation.Provider,
        {
            value = {
                state = {routeName = "appPage"},
                isFocused = function() -- Line: 41
                    return true
                end,
                addListener = function() -- Line: 44
                    return {
                        remove = function() -- Line: 46
                        end,
                    }
                end,
                getParam = function(a1, a2) -- Line: 49
                    return a2
                end,
                navigate = function() -- Line: 52
                end,
            },
        },
        {Child = a1}
    )
end

return {
    name = "SocialProof",
    storyRoot = SocialProof,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 64
        -- upvalues: React (val), StyleProviderWithDefaultTheme (val), RoactRodux (val), createStore (val)
        -- upvalues: mockNavigation (val), FoundationProvider (val), Foundation (val), DesignTokenProvider (val)
        return function(a1_2)
            -- Line: 65
            -- upvalues: React (upval), StyleProviderWithDefaultTheme (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: mockNavigation (upval), FoundationProvider (upval), Foundation (upval)
            -- upvalues: DesignTokenProvider (upval), a1 (val)
            return React.createElement(
                StyleProviderWithDefaultTheme,
                {withDarkTheme = true, withUiModeSupport = false},
                {
                    React.createElement(
                        RoactRodux.StoreProvider,
                        {store = createStore(nil)},
                        {
                            navigationProvider = mockNavigation(
                                React.createElement(
                                    FoundationProvider,
                                    {colorMode = Foundation.Enums.ColorMode.Light},
                                    {
                                        designTokenProvider = React.createElement(
                                            DesignTokenProvider,
                                            {tokenMappers = {}},
                                            {Child = a1(a1_2)}
                                        ),
                                    }
                                )
                            ),
                        }
                    ),
                }
            )
        end
    end,
}