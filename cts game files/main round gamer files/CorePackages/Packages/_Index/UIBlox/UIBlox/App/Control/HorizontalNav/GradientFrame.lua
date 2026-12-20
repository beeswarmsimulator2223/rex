-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.GradientFrame
-- Decompile time: 1.78 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local React = require(Parent_3.React)

require(Parent.Style.StyleTypes)

local useStyle = require(Core.Style.useStyle)

return function(a1) -- Line: 29; upvalues: useStyle (val), React (val); types: a1: table
    local frameRef = a1.frameRef
    local gradientStyle = a1.gradientStyle
    local height = a1.height
    local ZIndex = a1.ZIndex
    local Theme = useStyle().Theme
    local Color = gradientStyle and gradientStyle.Color or Theme.BackgroundDefault.Color
    local Transparency = gradientStyle and gradientStyle.Transparency
        or Theme.BackgroundDefault.Transparency

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = ZIndex,
            ref = frameRef,
        },
        {
            Left = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = Transparency,
                    BackgroundColor3 = Color,
                    Size = UDim2.new(0, 50, 0, height),
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0),
                                (NumberSequenceKeypoint.new(1, 1)),
                            }),
                        }
                    ),
                }
            ),
            Right = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = Transparency,
                    BackgroundColor3 = Color,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.fromScale(1, 0),
                    Size = UDim2.new(0, 50, 0, height),
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                (NumberSequenceKeypoint.new(1, 0)),
                            }),
                        }
                    ),
                }
            ),
        }
    )
end