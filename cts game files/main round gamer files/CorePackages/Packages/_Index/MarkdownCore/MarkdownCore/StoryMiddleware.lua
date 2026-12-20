-- Script path: game:GetService("CorePackages").Packages._Index.MarkdownCore.MarkdownCore.StoryMiddleware
-- Decompile time: 1.81 ms

local Parent = script.Parent.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FoundationProvider = Foundation.FoundationProvider
local Theme = Foundation.Enums.Theme
local Device = Foundation.Enums.Device

return function(a1) -- Line: 19; upvalues: Theme (val), React (val), FoundationProvider (val), Device (val)
    return function(a1_2)
        -- Line: 21
        -- upvalues: Theme (upval), React (upval), FoundationProvider (upval), Device (upval), a1 (val)
        -- types: a1_2: table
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
                FoundationContext = React.createElement(
                    FoundationProvider,
                    {
                        theme = Theme[a1_2.theme],
                        device = Device[a1_2.platform],
                        preferences = a1_2.settings,
                    },
                    {Child = React.createElement(a1, a1_2)}
                ),
            }
        )
    end
end