-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastLite.ToastLite["ToastLite.storybook"]
-- Decompile time: 2.33 ms

local ToastLite = script:FindFirstAncestor("ToastLite")
local Parent = ToastLite.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ReactRoblox = require(Parent.Dev.ReactRoblox)

UIBlox.init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local u26 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "ToastLite",
    storyRoot = ToastLite,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 34; upvalues: React (val), AppStyleProvider (val), u26 (val)
        return function(a1_2) -- Line: 35; upvalues: React (upval), AppStyleProvider (upval), u26 (upval), a1 (val)
            local createElement = React.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u26[a1_2.theme] or u26.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
}