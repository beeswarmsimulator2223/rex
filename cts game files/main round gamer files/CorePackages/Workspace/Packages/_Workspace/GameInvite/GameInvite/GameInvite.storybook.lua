-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite["GameInvite.storybook"]
-- Decompile time: 2.89 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Style = require(Parent.Style)
local Foundation = require(Parent.Foundation)
local GameInviteReducer = require(GameInvite.State.Reducers.GameInviteReducer)

return {
    name = "GameInvite",
    storyRoot = GameInvite,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 18
        -- upvalues: React (val), Style (val), RoactRodux (val), Rodux (val), GameInviteReducer (val), Foundation (val)
        return function(a1_2)
            -- Line: 19
            -- upvalues: React (upval), Style (upval), RoactRodux (upval), Rodux (upval), GameInviteReducer (upval)
            -- upvalues: Foundation (upval), a1 (val)
            return React.createElement(
                Style.StyleProviderWithDefaultTheme,
                {withDarkTheme = true},
                {
                    StoreProvider = React.createElement(
                        RoactRodux.StoreProvider,
                        {
                            store = Rodux.Store.new(
                                GameInviteReducer,
                                nil,
                                {Rodux.thunkMiddleware}
                            ),
                        },
                        {
                            FoundationProvider = React.createElement(
                                Foundation.FoundationProvider,
                                {colorMode = Foundation.Enums.ColorMode.Dark},
                                {Story = a1(a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}