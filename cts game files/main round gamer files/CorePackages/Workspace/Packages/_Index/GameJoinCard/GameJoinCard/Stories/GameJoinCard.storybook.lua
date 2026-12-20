-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Stories["GameJoinCard.storybook"]
-- Decompile time: 3.63 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local Cryo = require(Parent.Dev.Cryo)
local Style = require(Parent.Style)
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local DesignTokenProvider = Style.DesignTokenProvider
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local Rodux = require(Parent.Dev.Rodux)
local RoactRodux = require(Parent.Dev.RoactRodux)
local u36 = {}

local function createStore(a1) -- Line: 15; upvalues: Rodux (val)
    return Rodux.Store.new(
        function() -- Line: 16
            return {
                ScreenSize = Vector2.new(600, 600),
                TopBar = {topBarHeight = 0},
                GlobalGuiInset = {left = 0, top = 0, right = 0, bottom = 0},
            }
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

return {
    name = "GameJoinCard",
    storyRoot = GameJoinCard.Stories,
    roact = React,
    reactRoblox = ReactRoblox,
    mapDefinition = function(a1) -- Line: 37; upvalues: Cryo (val), u36 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u36,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1)
        -- Line: 41
        -- upvalues: React (val), StyleProviderWithDefaultTheme (val), RoactRodux (val), createStore (val)
        -- upvalues: DesignTokenProvider (val), mockLocale (val)
        return function(a1_2)
            -- Line: 42
            -- upvalues: React (upval), StyleProviderWithDefaultTheme (upval), RoactRodux (upval), createStore (upval)
            -- upvalues: DesignTokenProvider (upval), mockLocale (upval), a1 (val)
            local v1 = true

            if a1_2.theme ~= nil then
                v1 = a1_2.theme ~= "Light"
            end

            return React.createElement(
                StyleProviderWithDefaultTheme,
                {withUiModeSupport = false, withDarkTheme = v1},
                {
                    React.createElement(
                        RoactRodux.StoreProvider,
                        {store = createStore(nil)},
                        {
                            designTokenProvider = React.createElement(
                                DesignTokenProvider,
                                {tokenMappers = {}},
                                {Child = mockLocale(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}