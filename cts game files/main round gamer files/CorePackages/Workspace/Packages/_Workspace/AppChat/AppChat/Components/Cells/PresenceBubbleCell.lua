-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.PresenceBubbleCell
-- Decompile time: 27.84 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local BaseCell = require(script.Parent.BaseCell)
local ConversationFacePile = require(AppChat.Components.Cells.ConversationFacePile)
local AvatarCircle = require(script.Parent.AvatarCircle)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagAppChatFixPlusBadgeAlignment = require(AppChat.Flags.FFlagAppChatFixPlusBadgeAlignment)
local FFlagAppChatTimestampInSubtitle = require(AppChat.Flags.FFlagAppChatTimestampInSubtitle)
local u60 = {}
u60.BackgroundColor3 = Color3.new(1, 1, 1)
u60.BackgroundTransparency = 0
u60.onPressedBackgroundColor3 = Color3.new(0, 0.2, 0.3)
u60.onPressedBackgroundTransparency = 1
u60.testId = nil
u60.avatarCircleCellWidth = 60
u60.avatarCircleSize = 36
u60.avatarCircleBackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
u60.avatarCircleDividerColor3 = Color3.new(0.2, 0.2, 0.2)
u60.avatarCircleDividerTransparency = 0
u60.avatarCirclePresenceImage = nil
u60.subTitleText = nil
u60.subTitleTextFont = Enum.Font.Gotham
u60.subTitleTextTransparency = 0
u60.subTitleTextColor3 = Color3.new(0.1, 0.1, 0.1)
u60.subTitleTextSize = 15
u60.subTitlePadding = 2
u60.subTitleIconColor3 = Color3.new(0.1, 0.1, 0.1)
u60.subTitleIconTransparency = 0
u60.titleText = "titleText"
u60.titleFont = Enum.Font.Gotham
u60.titleTextTransparency = 0
u60.titleTextColor3 = Color3.new(0, 0, 0)
u60.titleTextSize = 20
u60.secondaryTitleText = nil
u60.secondaryTitleFont = Enum.Font.Gotham
u60.secondaryTitleTextTransparency = 0
u60.secondaryTitleTextColor3 = Color3.new(0.2, 0.2, 0.2)
u60.secondaryTitleTextSize = 16
u60.showDivider = true
u60.dividerTransparency = 0
u60.dividerColor3 = Color3.fromRGB(227, 227, 227)
u60.thumbnails = {}
u60.conversationId = nil
u60.childWidth = 0
u60.onActivated = nil
u60.onCircleActivated = nil
u60.Size = UDim2.new(1, 0, 1, 0)
u60.isLoading = false
u60.hideLeftAvatarPadding = false
u60.paddingLeft = 0
u60.paddingRight = 0

return React.memo(function(a1)
    -- Line: 145
    -- upvalues: Cryo (val), u60 (val), useTextSizeOffset (val), FFlagAppChatTimestampInSubtitle (val), React (val)
    -- upvalues: BaseCell (val), FFlagDebugAppChatEnableDomLocators (val), ConversationFacePile (val)
    -- upvalues: AvatarCircle (val), Skeleton (val), Radius (val), FFlagAppChatFixPlusBadgeAlignment (val)
    -- upvalues: normalizeFontFace (val), Foundation (val), FFlagEnableBlackbirdCheck (val), ImageSetLabel (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local u6 = Cryo.Dictionary.join(u60, a1)
    local v8 = useTextSizeOffset()
    local v9 = u6.subTitleTextSize + v8
    local v10 = u6.titleTextSize + v8
    local v11 = u6.subTitleTextSize + v8
    local u28 = nil
    local u35 = nil
    local v12 = nil
    local v13 = nil

    if FFlagAppChatTimestampInSubtitle then
        v1, v2 = React.useBinding((1 / 0))
        local v14 = v1
        u28 = v2
        v1, v2 = React.useBinding(0)
        u35 = v2
        v12 = React.joinBindings({v14, v1}):map(function(a1) -- Line: 160; types: a1: table
            return Vector2.new(math.max(0, a1[1] - a1[2]), (1 / 0))
        end)
        local useMemo = React.useMemo
        v3 = {u6.subTitleTimestamp, u6.subTitleText}
        v13 = useMemo(
            function() -- Line: 163; upvalues: u6 (val)
                if not u6.subTitleTimestamp then
                    return nil
                end

                local subTitleText = u6.subTitleText

                if subTitleText and subTitleText ~= "" then
                    return u6.subTitleTimestamp:map(function(a1) -- Line: 169; types: a1: string
                        if a1 == "" then
                            return ""
                        end

                        return " · " .. a1
                    end)
                end

                return u6.subTitleTimestamp
            end,
            v3
        )
    end

    v1 = u6.conversationId ~= nil
    v2 = {
        layout = React.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v3 = -(u6.paddingLeft + u6.paddingRight + u6.childWidth)
    v2 = Cryo.Dictionary.join(
        v2,
        u6.children or {}
    )
    local createElement_2 = React.createElement
    local v15 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Size = u6.Size,
        BackgroundTransparency = u6.BackgroundTransparency,
        BackgroundColor3 = u6.BackgroundColor3,
        dividerColor3 = u6.dividerColor3,
        dividerTransparency = u6.dividerTransparency,
        avatarCircleCellWidth = u6.avatarCircleCellWidth,
        onPressedBackgroundColor3 = u6.onPressedBackgroundColor3,
        onPressedBackgroundTransparency = u6.onPressedBackgroundTransparency,
    }
    v15.testId = if not FFlagDebugAppChatEnableDomLocators then nil else u6.testId
    v15.LayoutOrder = u6.LayoutOrder
    v15.onActivated = u6.onActivated
    v15.showDivider = u6.showDivider
    local v16 = {}
    local createElement_3 = React.createElement
    local v17 = {BackgroundTransparency = 1, Size = UDim2.new(1, v3, 1, 0)}
    local v18 = {
        uiPadding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, u6.paddingLeft)}
        ),
    }
    v18.layout = React.createElement(
        "UIListLayout",
        {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_6 = React.createElement
    local v19 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.new(0, u6.avatarCircleCellWidth, 1, 0),
    }
    local v20 = {}
    local createElement_7 = React.createElement
    local v21 = {
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = if not u6.hideLeftAvatarPadding then
            Enum.HorizontalAlignment.Center
        else
            Enum.HorizontalAlignment.Left,
    }
    v20.layout = createElement_7("UIListLayout", v21)

    if u6.isLoading then
        v4 = React.createElement(
            Skeleton,
            {
                Size = UDim2.new(0, u6.avatarCircleSize, 0, u6.avatarCircleSize),
                radius = Radius.Circle,
            }
        )
    else
        local createElement_8 = React.createElement
        v21 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, u6.avatarCircleSize, 0, u6.avatarCircleSize),
        }
        v5 = {}

        if not v1 then
            v6 = nil
        else
            local createElement_9 = React.createElement
            v7 = {conversationId = u6.conversationId, participants = u6.participants}
            local onCircleActivated = u6.onCircleActivated or u6.onActivated
            v7.onActivated = onCircleActivated
            v7.selectable = if u6.onCircleActivated ~= nil then nil else false
            v6 = createElement_9(ConversationFacePile, v7)
        end

        v5.conversationFacePile = v6

        if v1 then
            v6 = nil
        else
            local createElement_10 = React.createElement
            v7 = {
                circleColor3 = u6.BackgroundColor3,
                circleTransparency = u6.BackgroundTransparency,
                circleInteriorBackgroundColor3 = u6.avatarCircleBackgroundColor3,
                circleDividerColor3 = u6.avatarCircleDividerColor3,
                circleDividerTransparency = u6.avatarCircleDividerTransparency,
                thumbnails = u6.thumbnails,
                presenceImage = u6.avatarCirclePresenceImage,
                presenceImageColor3 = u6.avatarCirclePresenceImageColor3,
                presenceImageTransparency = u6.avatarCirclePresenceImageTransparency,
                selectable = if u6.onCircleActivated ~= nil then nil else false,
                showNewPresenceImage = u6.showNewPresenceImage,
            }
            local onCircleActivated_2 = u6.onCircleActivated or u6.onActivated
            v7.onActivated = onCircleActivated_2
            v6 = createElement_10(AvatarCircle, v7)
        end

        v5.avatarCircle = v6
        v4 = createElement_8("Frame", v21, v5)
            or React.createElement(
                Skeleton,
                {
                    Size = UDim2.new(0, u6.avatarCircleSize, 0, u6.avatarCircleSize),
                    radius = Radius.Circle,
                }
            )
    end

    v20.circleSizeContainer = v4
    v18.circleHolder = createElement_6("Frame", v19, v20)
    local createElement_12 = React.createElement
    v19 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, -u6.avatarCircleCellWidth, 1, 0),
    }
    v20 = {}
    local createElement_13 = React.createElement
    v21 = {
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 2),
    }
    v20.layout = createElement_13("UIListLayout", v21)

    if u6.isLoading then
        v4 = React.createElement(
            Skeleton,
            {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v10), radius = Radius.Small}
        )
    else
        local createElement_14 = React.createElement
        v21 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v10)}
        v5 = {
            layout = React.createElement(
                "UIListLayout",
                {
                    VerticalAlignment = if not FFlagAppChatFixPlusBadgeAlignment then
                        Enum.VerticalAlignment.Bottom
                    else
                        Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
        }
        v5.title = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, v10),
                TextSize = u6.titleTextSize,
                TextColor3 = u6.titleTextColor3,
                TextTransparency = u6.titleTextTransparency,
                FontFace = normalizeFontFace(u6.titleFont),
                Text = u6.titleText or "",
                TextTruncate = Enum.TextTruncate.SplitWord,
                TextXAlignment = Enum.TextXAlignment.Left,
            },
            {
                flex = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Shrink}
                ),
            }
        )
        v5.subscriptionBadge = if not FFlagAppChatFixPlusBadgeAlignment then
            React.createElement(
                Foundation.View,
                {
                    tag = "size-400-400",
                    LayoutOrder = 2,
                    Visible = u6.isRobloxSubscriber == true,
                },
                {
                    Icon = React.createElement(
                        Foundation.Icon,
                        {
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                            style = {
                                Color3 = u6.titleTextColor3,
                                Transparency = u6.titleTextTransparency,
                            },
                        }
                    ),
                }
            )
        else
            if not u6.isRobloxSubscriber then
                nil
            else
                React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 2,
                        name = Foundation.Enums.IconName.RobloxPlus,
                        size = Foundation.Enums.IconSize.Small,
                        style = {
                            Color3 = u6.titleTextColor3,
                            Transparency = u6.titleTextTransparency,
                        },
                    }
                )
        v5.secondaryTitle = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 0, 0, u6.secondaryTitleTextSize),
                TextSize = u6.secondaryTitleTextSize,
                TextColor3 = u6.secondaryTitleTextColor3,
                TextTransparency = u6.secondaryTitleTextTransparency,
                FontFace = normalizeFontFace(u6.secondaryTitleFont),
                Text = u6.secondaryTitleText or "",
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = if not FFlagEnableBlackbirdCheck then 2 else 3,
            },
            {
                flex = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                ),
            }
        )
        v4 = createElement_14("Frame", v21, v5)
            or React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v10),
                    radius = Radius.Small,
                }
            )
    end

    v20.titleContainer = v4

    if not u6.subTitleText then
        v4 = nil
    else
        local createElement_24 = React.createElement
        v21 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, v9), LayoutOrder = 2}
        local AbsoluteSize = React.Change.AbsoluteSize
        v21[AbsoluteSize] = if not FFlagAppChatTimestampInSubtitle then
            nil
        else
            function(a1) -- Line: 375; upvalues: u28 (ref)
                u28(a1.AbsoluteSize.X)
            end
        v5 = {}
        local createElement_25 = React.createElement
        v7 = {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        v7.Padding = UDim.new(0, if not FFlagAppChatTimestampInSubtitle then u6.subTitlePadding else if u6.subTitleIcon then u6.subTitlePadding else 0)
        v5.layout = createElement_25("UIListLayout", v7)
        v5.subTitleIcon = if not u6.subTitleIcon or u6.isLoading then
            nil
        else
            React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, v9, 0, v9),
                    Image = u6.subTitleIcon,
                    ImageColor3 = u6.subTitleIconColor3,
                    ImageTransparency = u6.subTitleIconTransparency,
                }
            )

        if not u6.isLoading then
            local createElement_28 = React.createElement
            v7 = {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutomaticSize = if not FFlagAppChatTimestampInSubtitle then nil else Enum.AutomaticSize.X,
            }
            local v22 = if not FFlagAppChatTimestampInSubtitle then
                UDim2.new(1, if not u6.subTitleIcon then 0 else -v9 - u6.subTitlePadding, 0, v11)
            else
                UDim2.new(0, 0, 0, v11)
            v7.Size = v22
            v7.TextSize = u6.subTitleTextSize + 1
            v7.TextColor3 = u6.subTitleTextColor3
            v7.TextTransparency = u6.subTitleTextTransparency
            v7.TextXAlignment = Enum.TextXAlignment.Left
            v7.Text = u6.subTitleText
            v7.TextTruncate = if not FFlagAppChatTimestampInSubtitle then
                Enum.TextTruncate.AtEnd
            else
                Enum.TextTruncate.SplitWord
            v7.FontFace = normalizeFontFace(u6.subTitleTextFont)
            v6 = createElement_28(
                "TextLabel",
                v7,
                if not FFlagAppChatTimestampInSubtitle then
                    nil
                else
                    {
                        sizeConstraint = React.createElement(
                            "UISizeConstraint",
                            {MaxSize = v12}
                        ),
                    }
            )
        else
            v6 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(0.6, 0, 0, v11),
                    radius = Radius.Small,
                }
            )
        end

        v5.userPresenceLabel = v6

        if not FFlagAppChatTimestampInSubtitle or not u6.subTitleTimestamp or u6.isLoading then
            v6 = nil
        else
            local createElement_30 = React.createElement
            v7 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, v11),
                TextSize = u6.subTitleTextSize + 1,
                TextColor3 = u6.subTitleTextColor3,
                TextTransparency = u6.subTitleTextTransparency,
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = v13,
                FontFace = normalizeFontFace(u6.subTitleTextFont),
                LayoutOrder = 3,
            }

            v7[React.Change.AbsoluteSize] = function(a1) -- Line: 458; upvalues: u35 (ref)
                u35(a1.AbsoluteSize.X)
            end

            v6 = createElement_30("TextLabel", v7)
        end

        v5.timestampLabel = v6
        v4 = createElement_24("Frame", v21, v5)
    end

    v20.userPresenceLabelWithIcon = v4
    v18.conversationInfo = createElement_12("Frame", v19, v20)
    v16.leftAlign = createElement_3("Frame", v17, v18)
    v16.rightAlign = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, u6.childWidth, 1, 0),
            Position = UDim2.new(1, -u6.childWidth, 0, 0),
        },
        Cryo.Dictionary.join(
            {
                uiPadding = React.createElement(
                    "UIPadding",
                    {PaddingRight = UDim.new(0, u6.paddingRight)}
                ),
                layout = React.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            },
            v2
        )
    )

    return (createElement_2(BaseCell, v15, v16))
end)