-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar["AvatarExperienceControlBar.storybook"]
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("AvatarExperienceControlBar").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.Dev.AppLocales).Localization
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local u30 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u33 = {Console = Device.Console, Desktop = Device.Desktop}
local u36 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "AvatarExperienceControlBar",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 38
        -- upvalues: u30 (val), React (val), LocalizationProvider (val), Localization (val), FoundationProvider (val)
        -- upvalues: u36 (val), u33 (val)
        return function(a1_2)
            -- Line: 39
            -- upvalues: u30 (upval), React (upval), LocalizationProvider (upval), Localization (upval)
            -- upvalues: FoundationProvider (upval), u36 (upval), u33 (upval), a1 (val)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 10),
                            PaddingBottom = UDim.new(0, 10),
                            PaddingLeft = UDim.new(0, 10),
                            PaddingRight = UDim.new(0, 10),
                        }
                    ),
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {localization = Localization.new("en-us")},
                        {
                            FoundationProvider = React.createElement(
                                FoundationProvider,
                                {
                                    DONOTUSE_colorUpdate = true,
                                    styleTable = u36,
                                    colorMode = u30[a1_2.theme],
                                    device = u33[a1_2.platform],
                                    preferences = a1_2.settings,
                                },
                                {Child = React.createElement(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}