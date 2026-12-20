-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms["CustomForms.storybook"]
-- Decompile time: 3.22 ms

local Parent = script:FindFirstAncestor("CustomForms").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local u30 = require(script.Parent.Form["CustomForm.testlocalization"])
local u31 = {Light = ColorMode.Light, Dark = ColorMode.Dark}

return {
    name = "CustomForms",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 17
        -- upvalues: React (val), LocalizationProvider (val), u30 (val), FoundationProvider (val), u31 (val)
        -- upvalues: Device (val)
        return function(a1_2)
            -- Line: 18
            -- upvalues: React (upval), LocalizationProvider (upval), u30 (upval), FoundationProvider (upval)
            -- upvalues: u31 (upval), Device (upval), a1 (val)
            local createElement = React.createElement
            local v1 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
            }
            local v2 = {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 10),
                        PaddingBottom = UDim.new(0, 10),
                        PaddingLeft = UDim.new(0, 10),
                        PaddingRight = UDim.new(0, 10),
                    }
                ),
            }
            local createElement_3 = React.createElement
            local v3 = {}
            local createElement_4 = React.createElement
            local v4 = {
                colorMode = u31[a1_2.theme],
                device = Device[a1_2.platform],
                preferences = a1_2.settings,
            }
            local settings = a1_2.settings and a1_2.settings.scale
            v4.scale = settings
            local v5 = {Child = React.createElement(a1, a1_2)}
            v3.FoundationContext = createElement_4(FoundationProvider, v4, v5)
            v2.LocalizationContext = createElement_3(
                LocalizationProvider,
                {localization = u30},
                v3
            )

            return createElement("Frame", v1, v2)
        end
    end,
}