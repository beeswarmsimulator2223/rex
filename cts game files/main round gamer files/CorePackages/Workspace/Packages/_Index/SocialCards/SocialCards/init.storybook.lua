-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards["init.storybook"]
-- Decompile time: 2.21 ms

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local AppStyleProvider = (require(Parent.Dev.UIBlox)).App.Style.AppStyleProvider
local u23 = {
    Default = Foundation.Enums.ColorMode.Dark,
    Light = Foundation.Enums.ColorMode.Light,
    Dark = Foundation.Enums.ColorMode.Dark,
}
local u33 = {Default = "Desktop", Desktop = "Desktop", Console = "Console"}

return {
    name = SocialCards.Name,
    roact = React,
    reactRoblox = ReactRoblox,
    storyRoot = SocialCards,
    mapStory = function(a1) -- Line: 29; upvalues: u23 (val), React (val), Foundation (val), u33 (val), AppStyleProvider (val)
        return function(a1_2)
            -- Line: 30
            -- upvalues: u23 (upval), React (upval), Foundation (upval), u33 (upval), AppStyleProvider (upval), a1 (val)
            local Default = a1_2 and u23[a1_2.theme] or u23.Default
            local createElement = React.createElement
            local FoundationProvider = Foundation.FoundationProvider
            local v1 = {colorMode = Default}
            v1.device = a1_2 and u33[a1_2.platform] or "Desktop"

            return createElement(
                FoundationProvider,
                v1,
                {
                    AppStyleProvider = React.createElement(
                        AppStyleProvider,
                        {style = {fontName = "Gotham", themeName = Default.themeName}},
                        {Child = React.createElement(a1, a1_2)}
                    ),
                }
            )
        end
    end,
}