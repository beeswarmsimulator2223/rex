-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation["MomentsCreation.storybook"]
-- Decompile time: 2.67 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local u21 = {Dark = ColorMode.Dark, Light = ColorMode.Light}

return {
    name = "MomentsCreation",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 24
        -- upvalues: React (val), FoundationProvider (val), u21 (val), ColorMode (val), Device (val)
        return function(a1_2)
            -- Line: 25
            -- upvalues: React (upval), FoundationProvider (upval), u21 (upval), ColorMode (upval), Device (upval)
            -- upvalues: a1 (val)
            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {}
            local Dark = u21[a1_2.theme] or ColorMode.Dark
            v2.colorMode = Dark
            local Phone = Device[a1_2.platform] or Device.Phone
            v2.device = Phone
            v2.preferences = a1_2.settings
            local settings = a1_2.settings and a1_2.settings.scale
            v2.scale = settings

            return createElement(
                v1,
                v2,
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
    storyRoots = {MomentsCreation},
}