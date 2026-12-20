-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.PhoneVerificationStatusOverlay
-- Decompile time: 1.95 ms

local Parent = script:FindFirstAncestor("PhoneUpsell").Parent
local React = require(Parent.React)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Colors = UIBlox.App.Style.Colors

return function(a1)
    -- Line: 19
    -- upvalues: useStyle (val), React (val), Colors (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 0.3,
            BackgroundColor3 = Colors.Black,
            Size = UDim2.new(1, 0, 1, 0),
        },
        {
            MiddleContent = React.createElement(
                "Frame",
                {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 24),
                        }
                    ),
                    Image = a1.image,
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v1.Tokens.Size.Size_600),
                            PaddingRight = UDim.new(0, v1.Tokens.Size.Size_600),
                        }
                    ),
                    VerifyingText = React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            TextSize = v1.Font.BaseSize * v1.Font.Header1.RelativeSize,
                            TextColor3 = Colors.White,
                            Text = a1.text,
                            FontFace = normalizeFontFace(v1.Tokens.Typography.HeadingSmall.Font),
                        }
                    ),
                }
            ),
        }
    )
end