-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform["ProfilePlatform.storybook"]
-- Decompile time: 5.27 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Roact = require(Parent.Dev.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale

UIBlox.init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
Roact.setGlobalConfig({elementTracing = true})

local u41 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u45 = {language = "en-us"}

local function u46(a1) -- Line: 41; upvalues: Rodux (val), Cryo (val)
    return Rodux.Store.new(
        function() -- Line: 42; upvalues: Cryo (upval), a1 (val)
            return Cryo.Dictionary.join(
                a1,
                {ScreenSize = Vector2.new(600, 600)}
            )
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

return {
    name = "ProfilePlatform",
    storyRoot = ProfilePlatform,
    roact = Roact,
    roactRodux = RoactRodux,
    mapDefinition = function(a1) -- Line: 54; upvalues: Cryo (val), u45 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u45,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1)
        -- Line: 58
        -- upvalues: Roact (val), AppStyleProvider (val), u41 (val), RoactRodux (val), u46 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 59
            -- upvalues: Roact (upval), AppStyleProvider (upval), u41 (upval), RoactRodux (upval), u46 (upval)
            -- upvalues: mockLocale (upval), a1 (val)
            local state = a1_2.definition.state or {}
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u41[a1_2.theme] or u41.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {
                    storeProvider = Roact.createElement(
                        RoactRodux.StoreProvider,
                        {store = u46(state)},
                        {Child = mockLocale(a1, a1_2)}
                    ),
                }
            )
        end
    end,
}