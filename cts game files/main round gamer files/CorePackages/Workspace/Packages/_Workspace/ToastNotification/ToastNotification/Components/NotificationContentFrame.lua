-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.NotificationContentFrame
-- Decompile time: 20.86 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local context = Parent.context
local dependencies = require(Parent.dependencies)
local NotificationStyledText = require(Parent_2.NotificationStyledText)
local NotificationThumbnail = require(Parent_2.NotificationThumbnail)
local ToastHoldButton = require(Parent_2.ToastHoldButton)
local type = require(Parent.type)
local UIBlox = dependencies.UIBlox
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local constants = require(Parent.constants)
local useNotificationCardState = require(context.useNotificationCardState)
local useNotificationCardData = require(context.useNotificationCardData)
local Parent_3 = Parent.Parent
local React = require(Parent_3.React)
local Foundation = require(Parent_3.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagLuaAppAddTestIdsForArrow = require(Parent_3.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultTextContentPadding = constants.DefaultTextContentPadding
local u58 = Vector2.new(36, 36)
local utils = Parent.utils
local isUserThumbnail = (require(utils.toastNotificationHelper)).isUserThumbnail

return function(a1)
    -- Line: 39
    -- upvalues: useStyle (val), useTokens (val), useNotificationCardData (val), isUserThumbnail (val)
    -- upvalues: useNotificationCardState (val), React (val), constants (val), normalizeFontFace (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), DefaultContentPadding (val), u58 (val)
    -- upvalues: NotificationThumbnail (val), DefaultTextContentPadding (val), NotificationStyledText (val)
    -- upvalues: ToastHoldButton (val), Interactable (val), ImageSetLabel (val), type (val)
    -- types: a1: table
    local v1, v2
    local u2 = useStyle()
    local v3 = useTokens()
    local FontSize = v3.Typography.CaptionLarge.FontSize
    local FontSize_2 = v3.Typography.BodySmall.FontSize
    local cardSize = useNotificationCardData().cardSize

    if not isUserThumbnail then
        v2 = cardSize and cardSize.thumbnail or constants.CardSizeDefault.thumbnail
    else
        local thumbnail = useNotificationCardState("thumbnail")
        local useMemo = React.useMemo
        local v4 = {thumbnail, u2.Tokens.Size.Size_1000, cardSize}
        v2 = useMemo(
            function()
                -- Line: 51
                -- upvalues: thumbnail (val), isUserThumbnail (upval), u2 (val), cardSize (ref), constants (upval)
                local v1 = false

                if thumbnail then
                    for i, j in thumbnail do
                        if not isUserThumbnail(j) then
                            v1 = true
                            break
                        end
                    end
                end

                if not v1 then
                    return u2.Tokens.Size.Size_1000
                end

                return cardSize and cardSize.thumbnail or constants.CardSizeDefault.thumbnail
            end,
            v4
        )
    end

    local Size_700 = u2.Tokens.Size.Size_700
    local textBody = useNotificationCardState("textBody")
    local v5 = textBody and textBody[1]
    local title = v5

    if title then
        title = v5.title

        if title then
            title = {
                LayoutOrder = 1,
                Text = v5.title,
                MaxSize = Vector2.new((1 / 0), FontSize * 2),
                Size = UDim2.new(1, 0, 0, 0),
                TextSize = FontSize,
                AutomaticSize = Enum.AutomaticSize.Y,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = normalizeFontFace(v3.Typography.CaptionLarge.Font),
                TextColor3 = u2.Theme.TextEmphasis.Color,
            }
            title.testTag = if not FFlagLuaAppAddTestIdsForArrow then
                nil
            else
                "data-testid=--toast-notification-title"
        end
    end

    local label = v5

    if label then
        label = v5.label

        if label then
            label = {
                LayoutOrder = 2,
                Text = v5.label,
                MaxSize = Vector2.new((1 / 0), FontSize_2 * 2),
                Size = UDim2.new(1, 0, 0, 0),
                TextSize = FontSize_2,
                AutomaticSize = Enum.AutomaticSize.Y,
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = normalizeFontFace(v3.Typography.BodySmall.Font),
            }
            label.testTag = if not FFlagLuaAppAddTestIdsForArrow then
                nil
            else
                "data-testid=--toast-notification-subtitle"
        end
    end

    local v6 = useNotificationCardData()
    cardSize = v6.cardSize
    local handleActions = v6.handleActions
    local singleMetaAction = useNotificationCardState("singleMetaAction")
    local u130 = singleMetaAction

    if u130 then
        u130 = singleMetaAction[1]
    end

    local createElement = React.createElement
    local v7 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v8 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, DefaultContentPadding),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v9 = {LayoutOrder = 1, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y}
    local v10 = if not u130 then
        UDim2.new(1, 0, 0, 0)
    else
        UDim2.new(1, -(DefaultContentPadding + u58.X), 0, 0)
    v9.Size = v10
    v10 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, DefaultContentPadding),
            }
        ),
        NotificationThumbnailFrame = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(0, v2, 0, v2),
            },
            {NotificationThumbnail = React.createElement(NotificationThumbnail)}
        ),
    }
    local createElement_6 = React.createElement
    local v11 = {BackgroundTransparency = 1, LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.Y}
    local v12 = if not a1.showHoldButton then
        UDim2.new(1, -(v2 + DefaultContentPadding), 0, 0)
    else
        UDim2.new(1, -(v2 + DefaultContentPadding * 2 + Size_700), 0, 0)
    v11.Size = v12
    v10.ToastTextFrame = createElement_6(
        "Frame",
        v11,
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, 2)}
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
            ToastTitle = title and React.createElement(NotificationStyledText, title),
            ToastSubtitle = label and React.createElement(NotificationStyledText, label),
        }
    )
    v10.ToastHoldButton = React.createElement(
        ToastHoldButton,
        {
            layoutOrder = 3,
            iconSize = Size_700,
            visible = a1.showHoldButton,
            iconTransparency = if not a1.shouldAutoFocus then 0 else 0.5,
            progress = a1.holdProgress,
        }
    )
    v8.ThumbnailTextContainer = createElement_3("Frame", v9, v10)

    if not u130 then
        v1 = nil
    else
        local createElement_10 = React.createElement
        v9 = {
            AutoButtonColor = false,
            BackgroundColor3 = u2.Theme.UIMuted.Color,
            BackgroundTransparency = 0.9,
            LayoutOrder = 2,
            onStateChanged = function() -- Line: 178
            end,
        }

        v9[React.Event.Activated] = function() -- Line: 179; upvalues: handleActions (val), u130 (val)
            if handleActions then
                handleActions(u130)
            end
        end

        v9.Size = UDim2.fromOffset(u58.X, u58.Y)
        v1 = createElement_10(
            Interactable,
            v9,
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
                Icon = React.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = type.MetaActionIcons[u130.actionIcon],
                        ImageColor3 = u2.Theme.IconEmphasis.Color,
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(28, 28),
                    }
                ),
            }
        )
    end

    v8.SingleMetaAction = v1

    return (createElement("Frame", v7, v8))
end