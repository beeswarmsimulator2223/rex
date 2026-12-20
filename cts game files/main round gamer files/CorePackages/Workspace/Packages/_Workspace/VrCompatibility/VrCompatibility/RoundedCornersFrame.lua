-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCompatibility.VrCompatibility.RoundedCornersFrame
-- Decompile time: 2.46 ms

local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

return function(a1) -- Line: 13; upvalues: React (val), Cryo (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundColor3 = a1.backgroundColor,
            BackgroundTransparency = a1.backgroundTransparency,
            Size = UDim2.new(1, 0, 1, 0),
        },
        Cryo.Dictionary.join(
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingRight = UDim.new(0, a1.cornerRadius),
                        PaddingLeft = UDim.new(0, a1.cornerRadius),
                        PaddingTop = UDim.new(0, a1.cornerRadius),
                        PaddingBottom = UDim.new(0, a1.cornerRadius),
                    }
                ),
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
            },
            a1.children
        )
    )
end