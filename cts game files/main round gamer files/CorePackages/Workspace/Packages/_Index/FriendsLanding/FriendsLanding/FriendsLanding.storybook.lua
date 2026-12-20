-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding["FriendsLanding.storybook"]
-- Decompile time: 4.52 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Logger = require(FriendsLanding.Logger)
local dependencies = require(FriendsLanding.dependencies)
local AppStyleProvider = dependencies.UIBlox.App.Style.AppStyleProvider
local Roact = dependencies.Roact
local UniversalAppPolicy = dependencies.UniversalAppPolicy
local llama = dependencies.llama
local Parent = FriendsLanding.Parent
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local v1 = dependencies.Lumberyak.Logger.new()

v1:addSink({
    maxLevel = v1.Levels.fromString("info"),
    log = function(a1, a2, a3) -- Line: 29
        print(a2)
    end,
})

Logger:setParent(v1)

local u48 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u52 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u55 = {language = "en-us"}

return {
    mapDefinition = function(a1) -- Line: 61; upvalues: llama (val), u55 (val)
        return llama.Dictionary.join(
            a1,
            {
                controls = llama.Dictionary.join(
                    u55,
                    a1.controls or {}
                ),
            }
        )
    end,
    roact = Roact,
    mapStory = function(a1)
        -- Line: 66
        -- upvalues: u48 (val), Roact (val), FoundationProvider (val), u52 (val), AppStyleProvider (val)
        -- upvalues: UniversalAppPolicy (val), mockLocale (val)
        return function(a1_2)
            -- Line: 67
            -- upvalues: u48 (upval), Roact (upval), FoundationProvider (upval), u52 (upval), AppStyleProvider (upval)
            -- upvalues: UniversalAppPolicy (upval), mockLocale (upval), a1 (val)
            local Default = a1_2 and u48[a1_2.theme] or u48.Default
            return Roact.createElement(
                FoundationProvider,
                {colorMode = u52[Default.themeName]},
                {
                    AppStyle = Roact.createElement(
                        AppStyleProvider,
                        {style = Default},
                        {
                            Roact.createElement(
                                UniversalAppPolicy.Provider,
                                {
                                    policy = {
                                        function() -- Line: 80; upvalues: a1_2 (val)
                                            return {
                                                getShowDisplayName = function() -- Line: 82; upvalues: a1_2 (upval)
                                                    return a1_2.controls.getShowDisplayName
                                                end,
                                            }
                                        end,
                                    },
                                },
                                {Child = mockLocale(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}