-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InfoCarouselCell
-- Decompile time: 4.03 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useDesignTokens = require(Parent.Style).useDesignTokens

return function(a1)
    -- Line: 25
    -- upvalues: useDesignTokens (val), React (val), normalizeFontFace (val), ImageSetLabel (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local padding = a1.padding or v1.Size.Size_100
    local v2 = a1.iconSize or 18
    local Font = v1.Typography.BodyLarge.Font
    local FontSize_350 = v1.FontSize.FontSize_350
    local Default = v1.Color.Content.Default
    local Font_2 = v1.Typography.TitleLarge.Font
    local FontSize_2 = v1.Typography.TitleLarge.FontSize
    local Emphasis = v1.Color.Content.Emphasis
    local v3 = React.createElement(
        "TextLabel",
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = a1.bodyText,
            FontFace = normalizeFontFace(Font_2),
            TextSize = FontSize_2,
            TextColor3 = Emphasis.Color3,
            TextTransparency = Emphasis.Transparency,
            TextYAlignment = Enum.TextYAlignment.Center,
        }
    )
    local createElement_2 = React.createElement
    local v4 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        TextTransparency = 1,
        Text = "",
        BackgroundTransparency = 1,
        LayoutOrder = a1.LayoutOrder,
    }
    v4[React.Event.Activated] = a1.onActivated

    return createElement_2(
        "TextButton",
        v4,
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, padding),
                }
            ),
            Header = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = a1.headerText,
                    FontFace = normalizeFontFace(Font),
                    TextSize = FontSize_350,
                    TextColor3 = Default.Color3,
                    TextTransparency = Default.Transparency,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
            Body = if not a1.icon then
                v3
            else
                React.createElement(
                    "Frame",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                    },
                    {
                        BodyLayout = React.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0, v1.Size.Size_100),
                            }
                        ),
                        Icon = React.createElement(
                            ImageSetLabel,
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromOffset(v2, v2),
                                Image = a1.icon,
                                ImageColor3 = Emphasis.Color3,
                                ImageTransparency = Emphasis.Transparency,
                            }
                        ),
                        BodyText = v3,
                    }
                ),
        }
    )
end