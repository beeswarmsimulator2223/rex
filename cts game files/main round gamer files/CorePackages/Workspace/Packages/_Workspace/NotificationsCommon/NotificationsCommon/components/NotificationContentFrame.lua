-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.NotificationContentFrame
-- Decompile time: 16.18 ms

local NotificationsCommon = script:FindFirstAncestor("NotificationsCommon")
local Parent = NotificationsCommon.Parent
local components = NotificationsCommon.components
local context = NotificationsCommon.context
local dependencies = require(NotificationsCommon.dependencies)
local NotificationStyledText = require(components.NotificationStyledText)
local NotificationThumbnail = require(components.NotificationThumbnail)

require(NotificationsCommon.type)

local React = dependencies.React
local UIBlox = dependencies.UIBlox
local Foundation = require(Parent.Foundation)
local useStyle = UIBlox.Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local constants = require(NotificationsCommon.constants)
local useNotificationCardState = require(context.useNotificationCardState)
local useNotificationCardData = require(context.useNotificationCardData)
local NotificationActionsFrame = require(components.NotificationActionsFrame)
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local u54 = Images["icons/common/overflow"]
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultTextContentPadding = constants.DefaultTextContentPadding
local MetaActionsWidth = constants.MetaActionsWidth
local TimestampWidth = constants.TimestampWidth
local TimestampHeight = constants.TimestampHeight

return function()
    -- Line: 31
    -- upvalues: useStyle (val), useTokens (val), useNotificationCardData (val), constants (val)
    -- upvalues: useNotificationCardState (val), normalizeFontFace (val), DefaultTextContentPadding (val)
    -- upvalues: MetaActionsWidth (val), TimestampWidth (val), TimestampHeight (val), React (val)
    -- upvalues: DefaultContentPadding (val), NotificationThumbnail (val), NotificationStyledText (val)
    -- upvalues: IconButton (val), IconSize (val), u54 (val), NotificationActionsFrame (val)
    local v1 = useStyle()
    local v2 = useTokens()
    local FontSize = v2.Typography.CaptionLarge.FontSize
    local FontSize_2 = v2.Typography.BodySmall.FontSize
    local v3 = useNotificationCardData()
    local cardSize = v3.cardSize
    local readOnly = v3.readOnly
    local thumbnail = cardSize and cardSize.thumbnail or constants.CardSizeDefault.thumbnail
    local openMetaActions = v3.openMetaActions
    local notificationPayload = v3.notificationPayload
    local handleActions = v3.handleActions
    local textBody = useNotificationCardState("textBody")
    local u27 = textBody

    if u27 then
        u27 = textBody[1]
    end

    local title = u27
        and u27.title
            and {
                LayoutOrder = 1,
                Text = u27.title,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                TextSize = FontSize,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = normalizeFontFace(v2.Typography.CaptionLarge.Font),
                TextColor3 = v1.Theme.TextEmphasis.Color,
            }
    local label = u27
        and u27.label
            and {
                LayoutOrder = 2,
                Text = u27.label,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                TextSize = FontSize_2,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = normalizeFontFace(v2.Typography.BodySmall.Font),
                TextColor3 = v1.Theme.TextEmphasis.Color,
            }
    local v4 = if not readOnly then
        -(MetaActionsWidth + DefaultTextContentPadding)
    else
        -DefaultTextContentPadding
    local timestamp = notificationPayload

    if timestamp then
        timestamp = notificationPayload.timestamp

        if timestamp then
            timestamp = {
                LayoutOrder = 2,
                TextTransparency = 0,
                Text = {text = notificationPayload.timestamp},
            }
            timestamp.Size = UDim2.new(0, TimestampWidth + DefaultTextContentPadding, 0, TimestampHeight)
            timestamp.TextSize = FontSize
            timestamp.AutomaticSize = Enum.AutomaticSize.Y
            timestamp.TextXAlignment = Enum.TextXAlignment.Right
            timestamp.AnchorPoint = Vector2.new(1, 0)
            timestamp.Position = UDim2.new(1, v4, 0, 0)
            timestamp.FontFace = normalizeFontFace(v2.Typography.CaptionLarge.Font)
            timestamp.TextColor3 = v1.Theme.TextEmphasis.Color
        end
    end

    local createElement = React.createElement
    local v5 = {
        Selectable = false,
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
    }

    v5[React.Event.Activated] = function()
        -- Line: 102
        -- upvalues: handleActions (val), u27 (val), notificationPayload (val)
        if handleActions and u27 and notificationPayload then
            handleActions(u27, notificationPayload)
        end
    end

    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, DefaultContentPadding),
            }
        ),
    }
    v6.NotificationThumbnailFrame = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(0, thumbnail, 0, thumbnail),
        },
        {NotificationThumbnail = React.createElement(NotificationThumbnail)}
    )
    local createElement_4 = React.createElement
    local v7 = {BackgroundTransparency = 1, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.Y}
    v7.Size = UDim2.new(1, -(thumbnail + DefaultContentPadding), 0, 0)
    local v8 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, DefaultTextContentPadding),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, constants.MetaActionsHeight),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v10 = {
        NotificationsText = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, if not readOnly then -(MetaActionsWidth + TimestampWidth + DefaultTextContentPadding * 2) else -(TimestampWidth + DefaultTextContentPadding), 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, DefaultTextContentPadding)}
                ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        Padding = UDim.new(0, DefaultTextContentPadding),
                    }
                ),
                Title = if not title then nil else React.createElement(NotificationStyledText, title),
                Subtitle = if not label then nil else React.createElement(NotificationStyledText, label),
            }
        ),
        Timestamp = if not timestamp then nil else React.createElement(NotificationStyledText, timestamp),
    }
    v10.MetaActionsButton = if not openMetaActions or readOnly then
        nil
    else
        React.createElement(
            IconButton,
            {
                layoutOrder = 3,
                anchorPoint = Vector2.new(1, 0),
                position = UDim2.new(1, 0, 0, 0),
                size = UDim2.fromOffset(0, 0),
                iconSize = IconSize.Medium,
                icon = u54,
                onActivated = function() -- Line: 177; upvalues: openMetaActions (val), notificationPayload (val)
                    openMetaActions(notificationPayload)
                end,
            }
        )
    v8.NotificationsBody = createElement_6("Frame", v9, v10)
    v8.NotificationActionsFrame = if readOnly then nil else React.createElement(NotificationActionsFrame)
    v6.ContentFrame = createElement_4("Frame", v7, v8)

    return createElement("TextButton", v5, v6)
end