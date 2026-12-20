-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList["PlayerList.storybook"]
-- Decompile time: 2.02 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode

return {
    name = "PlayerList (legacy)",
    storyRoot = script.Parent,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 12; upvalues: React (val), FoundationProvider (val), ColorMode (val), AppStyleProvider (val)
        return function(a1_2)
            -- Line: 13
            -- upvalues: React (upval), FoundationProvider (upval), ColorMode (upval), AppStyleProvider (upval)
            -- upvalues: a1 (val)
            local settings = a1_2.settings
            return React.createElement(
                FoundationProvider,
                {
                    colorMode = ColorMode.Dark,
                    preferences = settings,
                    scale = if not settings then nil else settings.scale,
                },
                {
                    Style = React.createElement(
                        AppStyleProvider,
                        {style = {themeName = "Dark", fontName = "Gotham", settings = settings}},
                        {Child = React.createElement(a1, a1_2)}
                    ),
                }
            )
        end
    end,
}