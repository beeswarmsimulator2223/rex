-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.CustomConversationListEntry
-- Decompile time: 8.37 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local getBoldTextTheme = require(script.Parent.Utils.getBoldTextTheme)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local u51 = Images["icons/navigation/pushRight"]

function CustomConversationListEntry(a1)
    -- Line: 33
    -- upvalues: useStyle (val), getBoldTextTheme (val), useTextSizeOffset (val), useChatPagePadding (val)
    -- upvalues: IconSize (val), Foundation (val), React (val), FFlagDebugAppChatEnableDomLocators (val)
    -- upvalues: ImageSetLabel (val), normalizeFontFace (val), u51 (val)
    -- upvalues: FFlagAppChatRemoveConversationListDivider (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = getBoldTextTheme(v1)
    local v3 = useTextSizeOffset()
    local v4 = useChatPagePadding()
    local onActivated = a1.onActivated
    local titleText = a1.titleText
    local Transparency = v2.Theme.TextEmphasis.Transparency
    local Color = v2.Theme.TextEmphasis.Color
    local v5 = v2.Font.Header2.RelativeSize * v2.Font.BaseSize
    local subTitleText = a1.subTitleText
    local Transparency_2 = v1.Theme.TextDefault.Transparency
    local Color_2 = v1.Theme.TextDefault.Color
    local v6 = v1.Font.CaptionBody.RelativeSize * v1.Font.BaseSize
    local v7 = IconSize.Regular + 12
    local v8 = 60 - (60 - IconSize.Regular) / 2

    return React.createElement(
        Foundation.View,
        {
            Size = UDim2.new(1, 0, 0, a1.entryHeight),
            BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
            BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
            onActivated = onActivated,
            testId = if not FFlagDebugAppChatEnableDomLocators then nil else a1.testId,
        },
        {
            leftAlign = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, -v7, 1, 0)},
                {
                    padding = React.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, v4.left)}
                    ),
                    layout = React.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    iconHolder = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 0,
                            Size = UDim2.new(0, v8, 1, 0),
                        },
                        {
                            layout = React.createElement(
                                "UIListLayout",
                                {
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                }
                            ),
                            icon = React.createElement(
                                ImageSetLabel,
                                {
                                    BorderSizePixel = 0,
                                    BackgroundColor3 = v2.Theme.BackgroundUIDefault.Color,
                                    BackgroundTransparency = v2.Theme.BackgroundUIDefault.Transparency,
                                    Size = UDim2.new(0, IconSize.Regular, 0, IconSize.Regular),
                                    ScaleType = Enum.ScaleType.Stretch,
                                    Image = a1.entryIcon,
                                    ImageColor3 = v1.Theme.IconEmphasis.Color,
                                    ImageTransparency = v1.Theme.IconEmphasis.Transparency,
                                },
                                {
                                    corner = React.createElement(
                                        "UICorner",
                                        {CornerRadius = UDim.new(0, 8)}
                                    ),
                                }
                            ),
                        }
                    ),
                    centerContent = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, -60, 1, 0),
                        },
                        {
                            layout = React.createElement(
                                "UIListLayout",
                                {
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    FillDirection = Enum.FillDirection.Vertical,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 2),
                                }
                            ),
                            title = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    Size = UDim2.new(1, 0, 0, v5 + v3),
                                    TextSize = v5,
                                    TextColor3 = Color,
                                    TextTransparency = Transparency,
                                    FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                                    Text = titleText or "",
                                    TextTruncate = Enum.TextTruncate.AtEnd,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                            subTitle = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    Size = UDim2.new(1, 0, 0, v6 + v3),
                                    TextSize = v6,
                                    TextColor3 = Color_2,
                                    TextTransparency = Transparency_2,
                                    FontFace = normalizeFontFace(v1.Tokens.Typography.BodySmall.Font),
                                    Text = subTitleText,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    TextTruncate = Enum.TextTruncate.AtEnd,
                                }
                            ),
                        }
                    ),
                }
            ),
            rightAlign = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    layout = React.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    padding = React.createElement(
                        "UIPadding",
                        {PaddingRight = UDim.new(0, v4.right)}
                    ),
                    icon = React.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 0,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, IconSize.Regular, 0, IconSize.Regular),
                            ScaleType = Enum.ScaleType.Stretch,
                            Image = u51,
                            ImageColor3 = v1.Theme.IconEmphasis.Color,
                            ImageTransparency = v1.Theme.IconEmphasis.Transparency,
                        }
                    ),
                }
            ),
            divider = if FFlagAppChatRemoveConversationListDivider then
                nil
            else
                React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    {
                        layout = React.createElement(
                            "UIListLayout",
                            {
                                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            }
                        ),
                        divider = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                BackgroundTransparency = v1.Theme.Divider.Transparency,
                                BackgroundColor3 = v1.Theme.Divider.Color,
                                Size = UDim2.new(1, -v8, 0, 1),
                            }
                        ),
                    }
                ),
        }
    )
end

return CustomConversationListEntry