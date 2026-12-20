-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu["FriendsMenu.storybook"]
-- Decompile time: 1.89 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Dev.Roact)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local u31 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u35 = {language = "en-us"}

return {
    name = "FriendsMenu",
    storyRoot = FriendsMenu,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 39; upvalues: Cryo (val), u35 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u35,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1) -- Line: 43; upvalues: Roact (val), AppStyleProvider (val), u31 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 44
            -- upvalues: Roact (upval), AppStyleProvider (upval), u31 (upval), mockLocale (upval), a1 (val)
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u31[a1_2.theme] or u31.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = mockLocale(a1, a1_2)}
            )
        end
    end,
}