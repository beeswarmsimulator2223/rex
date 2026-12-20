-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.NotificationCard
-- Decompile time: 6.21 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local constants = require(Parent.constants)
local dependencies = require(Parent.dependencies)
local context = Parent.context

require(Parent.type)

local NotificationActionsFrame = require(Parent_3.NotificationActionsFrame)
local NotificationContentFrame = require(Parent_3.NotificationContentFrame)
local useNotificationCardData = require(context.useNotificationCardData)
local useNotificationCardState = require(context.useNotificationCardState)
local UIBlox = dependencies.UIBlox
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local useStyle = UIBlox.Core.Style.useStyle
local Interactable = UIBlox.Core.Control.Interactable
local DefaultCardPadding = constants.Padding.DefaultCardPadding
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultCardCornerRadius = constants.DefaultCardCornerRadius

return function(a1)
    -- Line: 32
    -- upvalues: useNotificationCardData (val), constants (val), DefaultCardPadding (val), useStyle (val)
    -- upvalues: useNotificationCardState (val), React (val), Interactable (val), DefaultCardCornerRadius (val)
    -- upvalues: DefaultContentPadding (val), NotificationContentFrame (val), NotificationActionsFrame (val)
    -- types: a1: table
    local v1 = useNotificationCardData()
    local cardSize = v1.cardSize
    local cardTransparency = if not v1.cardTransparency then
        constants.CardTransparency.Default
    else
        v1.cardTransparency
    local cardPadding = if not cardSize then
        DefaultCardPadding
    else
        if not cardSize.cardPadding then DefaultCardPadding else cardSize.cardPadding
    local v2 = useStyle()
    local handleActions = v1.handleActions
    local textBody = useNotificationCardState("textBody")
    local u23 = textBody

    if u23 then
        u23 = textBody[1]
    end

    local createElement = React.createElement
    local v3 = {
        AutoButtonColor = false,
        BackgroundColor3 = v2.Theme.BackgroundUIDefault.Color,
        BackgroundTransparency = cardTransparency,
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
        onStateChanged = function() -- Line: 50
        end,
        Size = UDim2.new(1, 0, 0, 0),
    }

    v3[React.Event.Activated] = function() -- Line: 52; upvalues: handleActions (val), u23 (val)
        if handleActions and u23 then
            handleActions(u23)
        end
    end

    return createElement(
        Interactable,
        v3,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = DefaultCardCornerRadius}
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, DefaultContentPadding),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, cardPadding),
                    PaddingLeft = UDim.new(0, cardPadding),
                    PaddingRight = UDim.new(0, cardPadding),
                    PaddingTop = UDim.new(0, cardPadding),
                }
            ),
            NotificationContentFrame = React.createElement(
                NotificationContentFrame,
                {
                    showHoldButton = a1.showHoldButton,
                    shouldAutoFocus = a1.shouldAutoFocus,
                    holdProgress = a1.holdProgress,
                }
            ),
            NotificationActionsFrame = React.createElement(
                NotificationActionsFrame,
                {shouldAutoFocus = a1.shouldAutoFocus}
            ),
        }
    )
end