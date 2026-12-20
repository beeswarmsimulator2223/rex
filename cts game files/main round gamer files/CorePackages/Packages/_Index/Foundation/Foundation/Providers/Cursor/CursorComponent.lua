-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.CursorComponent
-- Decompile time: 2.61 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Enums.ColorNamespace)

local React = require(Parent.React)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(
    (React.forwardRef(function(a1, a2) -- Line: 19; upvalues: useTokens (val), React (val); types: a1: table
        local v1 = useTokens()
        local colorNamespace = a1.colorNamespace

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.fromOffset(-a1.offset, -a1.offset),
                Size = UDim2.new(1, a1.offset * 2, 1, a1.offset * 2),
                ref = a2,
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = a1.cornerRadius}
                ),
                UIStroke = React.createElement(
                    "UIStroke",
                    {
                        Color = v1[colorNamespace].Selection.Start.Color3,
                        Transparency = v1[colorNamespace].Selection.Start.Transparency,
                        Thickness = a1.borderWidth,
                    },
                    {}
                ),
            }
        )
    end))
)