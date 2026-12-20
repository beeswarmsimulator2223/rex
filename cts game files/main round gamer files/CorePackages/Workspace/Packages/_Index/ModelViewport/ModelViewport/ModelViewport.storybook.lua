-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport["ModelViewport.storybook"]
-- Decompile time: 2.28 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Theme = Foundation.Enums.Theme
local Device = Foundation.Enums.Device
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local u21 = {Light = Theme.Light, Dark = Theme.Dark}
local u24 = {Console = Device.Console, Desktop = Device.Desktop}
local u27 = {
    Default = {themeName = "Dark", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}

return {
    name = "ModelViewport",
    storyRoot = ModelViewport,
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1) -- Line: 37; upvalues: u21 (val), React (val), FoundationProvider (val), u27 (val), u24 (val)
        return function(a1_2)
            -- Line: 38
            -- upvalues: u21 (upval), React (upval), FoundationProvider (upval), u27 (upval), u24 (upval), a1 (val)
            return React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 10),
                            PaddingBottom = UDim.new(0, 10),
                            PaddingLeft = UDim.new(0, 10),
                            PaddingRight = UDim.new(0, 10),
                        }
                    ),
                    FoundationProvider = React.createElement(
                        FoundationProvider,
                        {
                            DONOTUSE_colorUpdate = true,
                            styleTable = u27,
                            theme = u21[a1_2.theme],
                            device = u24[a1_2.platform],
                        },
                        {Child = React.createElement(a1, a1_2)}
                    ),
                }
            )
        end
    end,
}