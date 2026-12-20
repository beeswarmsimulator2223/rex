-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias["SetAlias.storybook"]
-- Decompile time: 1.97 ms

local SetAlias = script:FindFirstAncestor("SetAlias")
local Parent = SetAlias.Parent
local dependencies = require(SetAlias.dependencies)
local Roact = dependencies.Roact
local Dash = dependencies.Dash
local UIBlox = dependencies.UIBlox
local RobloxAppUIBloxConfig = require(Parent.Dev.RobloxAppUIBloxConfig)
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale

UIBlox.init(RobloxAppUIBloxConfig)

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local u28 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u32 = {language = "en-us"}

return {
    name = "SetAlias",
    storyRoot = SetAlias,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 40; upvalues: Dash (val), u32 (val)
        return Dash.join(
            a1,
            {
                controls = Dash.join(
                    u32,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1) -- Line: 44; upvalues: Roact (val), AppStyleProvider (val), u28 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 45
            -- upvalues: Roact (upval), AppStyleProvider (upval), u28 (upval), mockLocale (upval), a1 (val)
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u28[a1_2.theme] or u28.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = mockLocale(a1, a1_2)}
            )
        end
    end,
}