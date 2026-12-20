-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.IconWithTextCell
-- Decompile time: 6.00 ms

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
    secondaryIcon = "",
    secondaryIconSize = 24,
    iconCellWidth = 60,
    LayoutOrder = 0,
    showDivider = true,
}
u39.Size = UDim2.new(1, 0, 1, 0)

function u39.onActivated() -- Line: 46
    print("IconWithTextCell onActivated")
end

u39.style = Cryo.Dictionary.join(
    TestStyle,
    {Tokens = {Color = {None = {}}}}
)

return memo(function(a1)
    -- Line: 67
    -- upvalues: Cryo (val), u39 (val), useTokens (val), React (val), BaseCell (val), ImageSetLabel (val)
    -- upvalues: normalizeFontFace (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u39, a1)
    local style = v1.style
    local Theme = style.Theme
    local Font = style.Font
    local v2 = useTokens()
    local v3 = v1.primaryIcon == nil
    local createElement = React.createElement
    local v4 = {
        Size = v1.Size,
        BackgroundColor3 = Theme.BackgroundDefault.Color,
        BackgroundTransparency = style.Tokens.Color.None.Transparency,
        onPressedBackgroundColor3 = Theme.BackgroundOnPress.Color,
        onPressedBackgroundTransparency = Theme.BackgroundOnPress.Transparency,
        LayoutOrder = v1.LayoutOrder,
        onActivated = v1.onActivated,
        showDivider = v1.showDivider,
        dividerColor3 = Theme.Divider.Color,
        dividerTransparency = Theme.Divider.Transparency,
        isDisabled = v1.isDisabled,
        avatarCircleCellWidth = v1.iconCellWidth,
        testId = a1.testId,
    }
    local v5 = {
        leftFrame = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, -v1.iconCellWidth, 1, 0),
            },
            {
                leftListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                imageFrame = if v3 then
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
                    ),
                text = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, if not v3 then -v1.iconCellWidth else 0, 1, 0),
                        Text = v1.Text,
                        TextSize = Font.Header2.RelativeSize * Font.BaseSize,
                        FontFace = normalizeFontFace(v2.Typography.TitleLarge.Font),
                        TextColor3 = Theme.TextEmphasis.Color,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromOffset(v1.iconCellWidth, v1.iconCellWidth),
    }
    local v7 = {}
    local secondaryIcon = v1.secondaryIcon
        and React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = v1.secondaryIcon,
                Size = UDim2.fromOffset(v1.secondaryIconSize, v1.secondaryIconSize),
            }
        )
    v7.secondaryIcon = secondaryIcon
    v5.rightFrame = createElement_7("Frame", v6, v7)

    return createElement(BaseCell, v4, v5)
end)