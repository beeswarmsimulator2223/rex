-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Menu.RoundedFrame
-- Decompile time: 2.82 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local React = require(Parent_2.React)
local Object = (require(Parent_2.LuauPolyfill)).Object

require(Parent.Style.StyleTypes)

local u16 = {zIndex = 1}

return function(a1) -- Line: 27; upvalues: Object (val), u16 (val), React (val); types: a1: table
    local v1 = Object.assign(
        {},
        u16,
        a1
    )
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, ZIndex = v1.zIndex, Size = UDim2.fromScale(1, 1)},
        {
            TopContainer = React.createElement(
                "Frame",
                {
                    ClipsDescendants = true,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0, 0),
                    Size = UDim2.fromScale(1, 0.5),
                },
                {
                    Content = React.createElement(
                        "Frame",
                        {
                            Position = UDim2.fromScale(0, 0),
                            Size = UDim2.fromScale(1, 2),
                            BackgroundColor3 = v1.background.Color,
                            BackgroundTransparency = v1.background.Transparency,
                        },
                        {
                            UICorner = if not v1.topCornerRadius then
                                nil
                            else
                                React.createElement(
                                    "UICorner",
                                    {CornerRadius = v1.topCornerRadius}
                                ),
                        }
                    ),
                }
            ),
            BottomContainer = React.createElement(
                "Frame",
                {
                    ClipsDescendants = true,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromScale(1, 0.5),
                },
                {
                    Content = React.createElement(
                        "Frame",
                        {
                            Position = UDim2.fromScale(0, -1),
                            Size = UDim2.fromScale(1, 2),
                            BackgroundColor3 = v1.background.Color,
                            BackgroundTransparency = v1.background.Transparency,
                        },
                        {
                            UICorner = if not v1.bottomCornerRadius then
                                nil
                            else
                                React.createElement(
                                    "UICorner",
                                    {CornerRadius = v1.bottomCornerRadius}
                                ),
                        }
                    ),
                }
            ),
        }
    )
end