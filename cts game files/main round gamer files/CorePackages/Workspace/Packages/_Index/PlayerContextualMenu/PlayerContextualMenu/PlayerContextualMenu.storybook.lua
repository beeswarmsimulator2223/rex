-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu["PlayerContextualMenu.storybook"]
-- Decompile time: 1.59 ms

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local Dash = require(Parent.Dash)
local Roact = require(Parent.Dev.Roact)
local SocialTestHelpers = require(Parent.Dev.SocialTestHelpers)
local UIBlox = require(Parent.UIBlox)
local RobloxAppUIBloxConfig = require(Parent.Dev.RobloxAppUIBloxConfig)
local mockLocale = SocialTestHelpers.StoryHelpers.mockLocale

UIBlox.init(RobloxAppUIBloxConfig)

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
Roact.setGlobalConfig({elementTracing = true})

local u35 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u39 = {language = "en-us"}

return {
    name = "PlayerContextualMenu",
    storyRoot = PlayerContextualMenu,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 47; upvalues: Dash (val), u39 (val)
        return Dash.join(
            a1,
            {controls = Dash.join(u39, a1.controls)}
        )
    end,
    mapStory = function(a1) -- Line: 51; upvalues: Roact (val), AppStyleProvider (val), u35 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 52
            -- upvalues: Roact (upval), AppStyleProvider (upval), u35 (upval), mockLocale (upval), a1 (val)
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u35[a1_2.theme] or u35.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = mockLocale(a1, a1_2)}
            )
        end
    end,
}