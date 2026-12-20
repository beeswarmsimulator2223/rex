-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience["CapturesInExperience.storybook"]
-- Decompile time: 4.19 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local Roact = require(Parent.Roact)
local SocialTestHelpers = require(Parent.Dev.SocialTestHelpers)
local UIBlox = require(Parent.UIBlox)
local RobloxAppUIBloxConfig = require(Parent.Dev.RobloxAppUIBloxConfig)
local CapturesContext = require(Parent_2.Context.CapturesContext)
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
    name = "CapturesInExperience",
    storyRoot = Parent_2,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 45; upvalues: Dash (val), u39 (val)
        return Dash.join(
            a1,
            {controls = Dash.join(u39, a1.controls)}
        )
    end,
    mapStory = function(a1)
        -- Line: 49
        -- upvalues: Roact (val), CapturesContext (val), Dash (val), AppStyleProvider (val), u35 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 50
            -- upvalues: Roact (upval), CapturesContext (upval), Dash (upval), AppStyleProvider (upval), u35 (upval)
            -- upvalues: mockLocale (upval), a1 (val)
            local createElement = Roact.createElement
            local Provider = CapturesContext.Provider
            local v1 = {value = {fireAnalyticsEvent = Dash.noop}}
            local v2 = {}
            local createElement_2 = Roact.createElement
            local v3 = {}
            local Default = a1_2 and u35[a1_2.theme] or u35.Default
            v3.style = Default
            local v4 = {Child = mockLocale(a1, a1_2)}
            v2.Element = createElement_2(AppStyleProvider, v3, v4)

            return createElement(Provider, v1, v2)
        end
    end,
}