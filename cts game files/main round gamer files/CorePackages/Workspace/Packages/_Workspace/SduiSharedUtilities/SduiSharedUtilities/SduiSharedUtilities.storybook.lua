-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities["SduiSharedUtilities.storybook"]
-- Decompile time: 2.47 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local ReactRoblox = require(Parent.ReactRoblox)
local u20 = {Light = ColorMode.Light, Dark = ColorMode.Dark}

return {
    name = "SduiSharedUtilities",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 15; upvalues: React (val), FoundationProvider (val), u20 (val), Device (val)
        return function(a1_2)
            -- Line: 16
            -- upvalues: React (upval), FoundationProvider (upval), u20 (upval), Device (upval), a1 (val)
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
            local v3 = {
                colorMode = u20[a1_2.theme],
                device = Device[a1_2.platform],
                preferences = a1_2.settings,
            }
            local settings = a1_2.settings and a1_2.settings.scale
            v3.scale = settings
            local v4 = {Child = React.createElement(a1, a1_2)}
            v2.FoundationContext = createElement_3(FoundationProvider, v3, v4)

            return createElement("Frame", v1, v2)
        end
    end,
}