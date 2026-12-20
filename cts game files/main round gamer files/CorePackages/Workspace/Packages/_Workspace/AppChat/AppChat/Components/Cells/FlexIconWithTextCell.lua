-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.FlexIconWithTextCell
-- Decompile time: 6.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local BaseCell = require(script.Parent.BaseCell)
local TestStyle = (require(AppChat.SocialLibraries)).Components.TestStyle

require(AppChat.types)

local u39 = {
    Text = "titleText",
    primaryIconSize = 32,
    isDisabled = false,
    topPadding = 8,
    bottomPadding = 8,
    widthScale = 1,
    widthOffset = 0,
    secondaryIcon = "",
    secondaryIconSize = 24,
    iconCellWidth = 60,
    LayoutOrder = 0,
    showDivider = true,
}

function u39.onActivated() -- Line: 56
    print("FlexIconWithTextCell onActivated")
end

u39.style = TestStyle

return memo(function(a1)
    -- Line: 72
    -- upvalues: Cryo (val), u39 (val), useTokens (val), React (val), BaseCell (val), ImageSetLabel (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u39, a1)
    local style = v1.style
    local Theme = style.Theme
    local Font = style.Font
    local v2 = useTokens()
    local v3 = v1.primaryIcon == nil
    local createElement = React.createElement
    local v4 = {
        Size = UDim2.new(1, v1.widthOffset, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.BackgroundDefault.Color,
    }
    local BackgroundTransparency = v1.BackgroundTransparency
        or Theme.BackgroundDefault.Transparency
    v4.BackgroundTransparency = BackgroundTransparency
    v4.onPressedBackgroundColor3 = Theme.BackgroundOnPress.Color
    v4.onPressedBackgroundTransparency = Theme.BackgroundOnPress.Transparency
    v4.LayoutOrder = v1.LayoutOrder
    v4.onActivated = v1.onActivated
    v4.showDivider = v1.showDivider
    v4.dividerColor3 = Theme.Divider.Color
    v4.dividerTransparency = Theme.Divider.Transparency
    v4.isDisabled = v1.isDisabled
    v4.avatarCircleCellWidth = v1.iconCellWidth
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, -v1.iconCellWidth, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v7 = {
        leftListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v7.leftFramePadding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, v1.topPadding),
            PaddingBottom = UDim.new(0, v1.bottomPadding),
        }
    )
    v7.imageFrame = if v3 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(0, v1.iconCellWidth, 0, v1.primaryIconSize),
            },
            {
                primaryIcon = React.createElement(
                    ImageSetLabel,
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = v1.primaryIcon,
                        Size = UDim2.new(0, v1.primaryIconSize, 0, v1.primaryIconSize),
                        ImageColor3 = Theme.IconEmphasis.Color,
                    }
                ),
            }
        )
    local createElement_7 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v9 = {
        uiListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v9.titleText = React.createElement(
        "TextLabel",
        {
            TextWrapped = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, if not v3 then -v1.iconCellWidth else 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = v1.Text,
            TextSize = Font.Header2.RelativeSize * Font.BaseSize,
            FontFace = normalizeFontFace(v2.Typography.TitleLarge.Font),
            TextColor3 = Theme.TextEmphasis.Color,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    v9.subTitleText = if not v1.SubTitleText then
        nil
    else
        React.createElement(
            "TextLabel",
            {
                TextWrapped = true,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(1, if not v3 then -v1.iconCellWidth else 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = v1.SubTitleText,
                TextSize = Font.BodySmall.RelativeSize * Font.BaseSize,
                FontFace = normalizeFontFace(v2.Typography.BodySmall.Font),
                TextColor3 = Theme.TextDefault.Color,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
    v7.textFrame = createElement_7("Frame", v8, v9)
    v5.leftFrame = createElement_2("Frame", v6, v7)
    v5.rightFrame = if not v1.secondaryIcon then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(v1.iconCellWidth, v1.iconCellWidth),
            },
            {
                secondaryIcon = React.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = v1.secondaryIcon,
                        Size = UDim2.fromOffset(v1.secondaryIconSize, v1.secondaryIconSize),
                    }
                ),
            }
        )

    return createElement(BaseCell, v4, v5)
end)