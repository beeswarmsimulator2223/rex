-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.StatWidget
-- Decompile time: 4.83 ms

local App = script:FindFirstAncestor("App")
local Parent = App.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Cryo = require(Parent_2.Cryo)

require(App.ImageSet.ImagesTypes)
require(App.Style.StyleTypes)

local IconSize = require(App.ImageSet.Enum.IconSize)
local getIconSize = require(App.ImageSet.getIconSize)
local Label = require(Parent.Core.ImageSet.ImageSetComponent).Label
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local useStyle = require(Parent.Core.Style.useStyle)
local u47 = {containerPaddingLeft = 12, containerPaddingRight = 12, containerGap = 12, dataGap = 0}
u47.iconSize = getIconSize(IconSize.Large)

return function(a1)
    -- Line: 65
    -- upvalues: useStyle (val), Cryo (val), u47 (val), React (val), Label (val), GenericTextLabel (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = Cryo.Dictionary.join(
        u47,
        a1.styleProps or {}
    )
    local containerPaddingLeft = v2.containerPaddingLeft
    local containerPaddingRight = v2.containerPaddingRight
    local containerGap = v2.containerGap
    local iconSize = v2.iconSize

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Position = a1.position,
            AnchorPoint = a1.anchorPoint,
            Size = a1.size,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
        },
        {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = a1.horizontalAlignment,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, containerGap),
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, containerPaddingLeft),
                    PaddingRight = UDim.new(0, containerPaddingRight),
                }
            ),
            Icon = React.createElement(
                Label,
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, iconSize, 0, iconSize),
                    Image = a1.icon,
                    ImageColor3 = (v2.iconContentColor or v1.Theme.IconEmphasis).Color,
                    Position = UDim2.new(0, 0, 0, 0),
                }
            ),
            TextSection = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Position = UDim2.new(0, iconSize + containerGap, 0, 0),
                },
                {
                    ListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, v2.dataGap),
                        }
                    ),
                    Number = React.createElement(
                        GenericTextLabel,
                        {
                            LayoutOrder = 1,
                            fluidSizing = true,
                            TextWrapped = false,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Text = a1.countText,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            colorStyle = v2.dataContentColor or v1.Theme.TextEmphasis,
                            fontStyle = v1.Font.Title,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                    Label = React.createElement(
                        GenericTextLabel,
                        {
                            LayoutOrder = 2,
                            fluidSizing = true,
                            TextWrapped = false,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            Text = a1.labelText,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            colorStyle = v2.dataLabelContentColor or v1.Theme.TextEmphasis,
                            fontStyle = v1.Font.CaptionHeader,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                }
            ),
        }
    )
end