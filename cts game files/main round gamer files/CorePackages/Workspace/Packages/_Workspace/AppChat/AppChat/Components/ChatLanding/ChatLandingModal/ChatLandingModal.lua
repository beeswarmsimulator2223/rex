-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingModal.ChatLandingModal
-- Decompile time: 60.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local u13 = (require(AppChat.Logger)):new(script.Name)

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local ButtonStack = UIBlox.App.Button.ButtonStack
local Enum_2 = UIBlox.App.Button.Enum
local Label = require(AppChat.Components.Label.Label)
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local AppChatNetworking = require(Parent.AppChatNetworking)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagAppChatLandingModalThemedBackground = require(AppChat.Flags.FFlagAppChatLandingModalThemedBackground)
local u60 = UIBlox.App.ImageSet.Images["icons/actions/favoriteOn"]
local X = Foundation.Enums.IconName.X
local u66 = {}

u66[AppChatNetworking.Constants.ModalContentType.Link] = function(a1)
    -- Line: 34
    -- upvalues: useStyle (val), React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local createElement = React.createElement
    local v2 = {
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = a1.layoutOrder,
        FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
        BorderSizePixel = 0,
        Text = ("<u>%*</u>"):format(a1.content.text),
        RichText = true,
        TextColor3 = v1.Theme.TextDefault.Color,
        TextSize = v1.Font.CaptionBody.RelativeSize * v1.Font.BaseSize,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v2[React.Event.Activated] = a1.content.onActivated

    return createElement("TextButton", v2)
end

u66[AppChatNetworking.Constants.ModalContentType.Text] = function(a1)
    -- Line: 52
    -- upvalues: useStyle (val), React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    return React.createElement(
        "TextLabel",
        {
            BorderSizePixel = 0,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = a1.layoutOrder,
            FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
            Text = a1.content.text,
            TextColor3 = v1.Theme.TextDefault.Color,
            TextSize = v1.Font.CaptionBody.RelativeSize * v1.Font.BaseSize,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
        }
    )
end

local u73 = {
    titleText = "",
    bodyText = "",
    actionText = "",
    paddingX = 12,
    hideActionButton = false,
    additionalContent = {},
    buttonType = Enum_2.ButtonType.PrimarySystem,
}

function u73.onActivated() -- Line: 101
end

function u73.onDismissed() -- Line: 102
end

return React.forwardRef(function(a1, a2)
    -- Line: 105
    -- upvalues: Cryo (val), u73 (val), useStyle (val), useChatPagePadding (val), Foundation (val), React (val)
    -- upvalues: u66 (val), u13 (val), FFlagAppChatLandingModalThemedBackground (val), Label (val), u60 (val)
    -- upvalues: normalizeFontFace (val), X (val), ButtonStack (val)
    -- types: a1: table
    local u7 = Cryo.Dictionary.join(u73, a1)
    local v1 = useStyle()
    local v2 = u7.style or v1
    local v3 = useChatPagePadding()
    local Size_200 = v2.Tokens.Size.Size_200
    local Size_1000 = v2.Tokens.Size.Size_1000
    local v4 = Foundation.Hooks.useTokens()
    local Size_600 = v4.Size.Size_600
    local useMemo = React.useMemo
    local v5 = {u7.additionalContent}
    local v6, v7 = useMemo(
        function() -- Line: 116; upvalues: Cryo (upval), u7 (val), u66 (upval), React (upval), u13 (upval)
            local v1 = Cryo.Dictionary.map(
                u7.additionalContent,
                function(a1, a2) -- Line: 117; upvalues: u66 (upval), React (upval), u13 (upval); types: a2: number
                    local v1 = u66[a1.type]
                    local v2 = a2 + 2
                    local v3 = if not v1 then
                        nil
                    else
                        React.createElement(
                            v1,
                            {layoutOrder = v2, content = a1}
                        )

                    if v3 then
                        return v3, (("additionalContent_%*"):format(a2))
                    end

                    u13:warning((("Unsupported additional content type: %*"):format(a1.type)))

                    return nil, nil
                end
            )
            return v1, not Cryo.isEmpty(v1)
        end,
        v5
    )
    local createElement = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        LayoutOrder = u7.LayoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ref = a2,
    }
    local v9 = {
        ContentPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, Size_200),
                PaddingBottom = UDim.new(0, Size_200),
                PaddingLeft = UDim.new(0, v3.left),
                PaddingRight = UDim.new(0, v3.right),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v10 = {}
    local Transparency = if not FFlagAppChatLandingModalThemedBackground then
        v2.Theme.SystemPrimaryContent.Transparency
    else
        v2.Theme.BackgroundUIDefault.Transparency
    v10.BackgroundTransparency = Transparency
    local Color = if not FFlagAppChatLandingModalThemedBackground then
        v2.Theme.SystemPrimaryContent.Color
    else
        v2.Theme.BackgroundUIDefault.Color
    v10.BackgroundColor3 = Color
    v10.Size = UDim2.new(1, 0, 0, 0)
    v10.AutomaticSize = Enum.AutomaticSize.Y
    v9.Content = createElement_3(
        "Frame",
        v10,
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, Size_200 * 2),
                }
            ),
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v2.Tokens.Radius.Medium)}
            ),
            UIStroke = React.createElement(
                "UIStroke",
                {
                    Thickness = v2.Tokens.Stroke.Standard,
                    Color = v2.Theme.Divider.Color,
                    Transparency = v2.Theme.Divider.Transparency,
                }
            ),
            ContentPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, Size_200),
                    PaddingBottom = UDim.new(0, Size_200),
                    PaddingLeft = UDim.new(0, Size_200),
                    PaddingRight = UDim.new(0, Size_200),
                }
            ),
            IconAndTextFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    HorizontalLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            Padding = UDim.new(0, Size_200),
                        }
                    ),
                    TextFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, -Size_600 - Size_200, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        },
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    FillDirection = Enum.FillDirection.Vertical,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    Padding = UDim.new(0, Size_200),
                                }
                            ),
                            LabelAndTextFrame = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                },
                                {
                                    Layout = React.createElement(
                                        "UIListLayout",
                                        {
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            FillDirection = Enum.FillDirection.Horizontal,
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            Padding = UDim.new(0, Size_200),
                                        }
                                    ),
                                    TitleLabelWithIcon = if u7.titleLabelText then
                                        React.createElement(
                                            Label,
                                            {
                                                layoutOrder = 1,
                                                bodyText = u7.titleLabelText,
                                                iconImage = u60,
                                            }
                                        )
                                    else
                                        nil,
                                    TitleTextLabel = React.createElement(
                                        "TextLabel",
                                        {
                                            LayoutOrder = 2,
                                            BorderSizePixel = 0,
                                            TextWrapped = true,
                                            BackgroundTransparency = 1,
                                            Size = UDim2.new(1, 0, 0, 0),
                                            FontFace = normalizeFontFace(v4.Typography.HeadingLarge.Font),
                                            Text = u7.titleText,
                                            TextColor3 = v2.Theme.TextEmphasis.Color,
                                            TextSize = v2.Font.Header2.RelativeSize
                                                * v2.Font.BaseSize,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                        },
                                        {
                                            UIFlexItem = React.createElement(
                                                "UIFlexItem",
                                                {FlexMode = Enum.UIFlexMode.Fill}
                                            ),
                                        }
                                    ),
                                }
                            ),
                            BodyTextLabel = React.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 2,
                                    BorderSizePixel = 0,
                                    TextWrapped = true,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, 0),
                                    FontFace = normalizeFontFace(v4.Typography.BodyLarge.Font),
                                    Text = u7.bodyText,
                                    TextColor3 = v2.Theme.TextDefault.Color,
                                    TextSize = v2.Font.CaptionBody.RelativeSize * v2.Font.BaseSize,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                }
                            ),
                            AdditionalContent = if not v7 then nil else React.createElement(
                                React.Fragment,
                                {},
                                v6
                            ),
                        }
                    ),
                    ImageIcon = React.createElement(
                        Foundation.View,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy x-default-transparent radius-xsmall",
                            onActivated = u7.onDismissed,
                        },
                        {
                            Icon = React.createElement(
                                Foundation.Icon,
                                {size = Size_600, name = X}
                            ),
                        }
                    ),
                }
            ),
            Buttons = if not u7.hideActionButton then
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, Size_1000),
                    },
                    {
                        ButtonStack = React.createElement(
                            ButtonStack,
                            {
                                forcedFillDirection = Enum.FillDirection.Horizontal,
                                buttons = {
                                    {
                                        buttonType = u7.buttonType,
                                        props = {
                                            onActivated = u7.onActivated,
                                            text = u7.actionText,
                                        },
                                    },
                                },
                            }
                        ),
                    }
                )
            else
                nil,
        }
    )

    return createElement("Frame", v8, v9)
end)