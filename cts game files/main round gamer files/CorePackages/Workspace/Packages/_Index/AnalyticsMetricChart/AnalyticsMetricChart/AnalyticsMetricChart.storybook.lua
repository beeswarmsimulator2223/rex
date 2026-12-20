-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AnalyticsMetricChart.AnalyticsMetricChart["AnalyticsMetricChart.storybook"]
-- Decompile time: 1.78 ms

local AnalyticsMetricChart = script:FindFirstAncestor("AnalyticsMetricChart")
local Parent = AnalyticsMetricChart.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local u21 = {Light = ColorMode.Light, Dark = ColorMode.Dark}

return {
    name = "AnalyticsMetricChart",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 17; upvalues: React (val), FoundationProvider (val), u21 (val), Device (val)
        return function(a1_2)
            -- Line: 18
            -- upvalues: React (upval), FoundationProvider (upval), u21 (upval), Device (upval), a1 (val)
            local createElement = React.createElement
            local v1 = FoundationProvider
            local v2 = {
                colorMode = u21[a1_2.theme],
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
    storyRoots = {AnalyticsMetricChart},
}