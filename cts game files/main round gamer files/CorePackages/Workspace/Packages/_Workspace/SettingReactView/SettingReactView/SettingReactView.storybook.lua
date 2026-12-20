-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView["SettingReactView.storybook"]
-- Decompile time: 2.73 ms

local SettingReactView = script:FindFirstAncestor("SettingReactView")
local Parent = SettingReactView.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local u16 = {
    Default = Foundation.Enums.ColorMode.Dark,
    Light = Foundation.Enums.ColorMode.Light,
    Dark = Foundation.Enums.ColorMode.Dark,
}
local u26 = {Default = "Desktop", Desktop = "Desktop", Console = "Console"}

return {
    name = SettingReactView.Name,
    storyRoot = SettingReactView,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 26; upvalues: React (val), FoundationProvider (val), u16 (val), u26 (val)
        return function(a1_2)
            -- Line: 27
            -- upvalues: React (upval), FoundationProvider (upval), u16 (upval), u26 (upval), a1 (val)
            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {}
            local Default = a1_2 and u16[a1_2.theme] or u16.Default
            v2.colorMode = Default
            v2.device = a1_2 and u26[a1_2.platform] or "Desktop"

            return createElement(v1, v2, React.createElement(a1, a1_2))
        end
    end,
}