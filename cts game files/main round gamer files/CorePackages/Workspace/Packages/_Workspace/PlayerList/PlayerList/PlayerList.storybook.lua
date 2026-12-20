-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList["PlayerList.storybook"]
-- Decompile time: 8.26 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local FFlagPlayerListContrastingTeamText = require(Parent_2.Flags.FFlagPlayerListContrastingTeamText)
local u19 = {Default = ColorMode.Dark, Light = ColorMode.Light, Dark = ColorMode.Dark}

return {
    name = "PlayerList",
    storyRoots = {Parent_2},
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 18
        -- upvalues: FFlagPlayerListContrastingTeamText (val), React (val), FoundationProvider (val), u19 (val)
        -- upvalues: ColorMode (val)
        return function(a1_2)
            -- Line: 19
            -- upvalues: FFlagPlayerListContrastingTeamText (upval), React (upval), FoundationProvider (upval)
            -- upvalues: u19 (upval), ColorMode (upval), a1 (val)
            local settings = a1_2.settings

            if not FFlagPlayerListContrastingTeamText then
                local UserGameSettings = UserSettings():GetService("UserGameSettings")
                local preferredTransparency = if not settings then nil else settings.preferredTransparency

                React.useEffect(
                    function() -- Line: 26; upvalues: UserGameSettings (val)
                        local PreferredTransparency = UserGameSettings.PreferredTransparency
                        return function() -- Line: 28; upvalues: UserGameSettings (upval), PreferredTransparency (val)
                            UserGameSettings.PreferredTransparency = PreferredTransparency
                        end
                    end,
                    {}
                )

                local v1 = {preferredTransparency}
                React.useEffect(
                    function() -- Line: 33; upvalues: preferredTransparency (val), UserGameSettings (val)
                        if preferredTransparency == nil then
                            return
                        end

                        UserGameSettings.PreferredTransparency = preferredTransparency
                    end,
                    v1
                )
            end

            local createElement = React.createElement
            local v2 = FoundationProvider
            local v3 = {}
            local Dark = u19[a1_2.theme] or ColorMode.Dark
            v3.colorMode = Dark
            v3.preferences = settings
            v3.scale = if not settings then nil else settings.scale

            return createElement(
                v2,
                v3,
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
}