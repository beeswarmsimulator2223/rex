-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay["InExperienceCloudPlay.storybook"]
-- Decompile time: 1.97 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local u20 = {Light = ColorMode.Light, Dark = ColorMode.Dark}

return {
    name = "InExperienceCloudPlay",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 17; upvalues: React (val), FoundationProvider (val), u20 (val), Device (val)
        return function(a1_2)
            -- Line: 18
            -- upvalues: React (upval), FoundationProvider (upval), u20 (upval), Device (upval), a1 (val)
            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {
                colorMode = u20[a1_2.theme],
                device = Device[a1_2.platform],
                preferences = a1_2.settings,
            }
            local settings = a1_2.settings and a1_2.settings.scale
            v2.scale = settings

            return createElement(
                v1,
                v2,
                {Child = React.createElement(a1, a1_2)}
            )
        end
    end,
    storyRoots = {InExperienceCloudPlay},
}