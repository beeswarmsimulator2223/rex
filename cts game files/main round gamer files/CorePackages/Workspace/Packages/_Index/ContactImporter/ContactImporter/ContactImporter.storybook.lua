-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter["ContactImporter.storybook"]
-- Decompile time: 2.55 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local dependencies = require(Parent_2.dependencies)
local Roact = dependencies.Roact
local llama = dependencies.llama
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

Roact.setGlobalConfig({propValidation = true, elementTracing = true})

local u29 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u33 = {language = "en-us"}

return {
    name = "ContactImporter",
    storyRoot = Parent_2,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 44; upvalues: llama (val), u33 (val)
        return llama.Dictionary.join(
            a1,
            {
                controls = llama.Dictionary.join(
                    u33,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1) -- Line: 48; upvalues: Roact (val), AppStyleProvider (val), u29 (val), mockLocale (val)
        return function(a1_2)
            -- Line: 49
            -- upvalues: Roact (upval), AppStyleProvider (upval), u29 (upval), mockLocale (upval), a1 (val)
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u29[a1_2.theme] or u29.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = mockLocale(a1, a1_2)}
            )
        end
    end,
}