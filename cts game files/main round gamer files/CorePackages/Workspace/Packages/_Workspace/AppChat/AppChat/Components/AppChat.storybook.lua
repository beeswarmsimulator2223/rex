-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components["AppChat.storybook"]
-- Decompile time: 2.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Logger = require(AppChat.Logger)

;(require(Parent.UIBlox)).init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local MockProviders = require(AppChat.Components.MockProviders)
local u29 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local Logger_2 = require(Parent.Loggers).Logger

Logger_2:addSink({
    maxLevel = Logger_2.Levels.fromString("trace"),
    log = function(a1, a2, a3) -- Line: 38
        print(a2)
    end,
})

Logger:setParent(Logger_2)

return {
    roact = Roact,
    mapStory = function(a1) -- Line: 47; upvalues: u29 (val), Roact (val), MockProviders (val), Cryo (val)
        return function(a1_2)
            -- Line: 48
            -- upvalues: u29 (upval), Roact (upval), MockProviders (upval), a1 (val), Cryo (upval)
            local props = a1_2 and a1_2.definition and a1_2.definition.props or {}
            return Roact.createElement(
                MockProviders,
                {
                    rodux = props.rodux,
                    themeName = (a1_2 and u29[a1_2.theme] or u29.Default).themeName,
                },
                {
                    story = Roact.createElement(a1, Cryo.Dictionary.union(props, a1_2)),
                }
            )
        end
    end,
}