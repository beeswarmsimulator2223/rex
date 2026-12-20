-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.MetaActionsMenu
-- Decompile time: 22.15 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local constants = require(StreamNotifications.constants)
local React = require(Parent.React)
local NotificationsCommon = require(Parent.NotificationsCommon)
local NotificationCardProvider = NotificationsCommon.NotificationCardProvider
local NotificationCard = NotificationsCommon.NotificationCard
local NotificationHelper = NotificationsCommon.NotificationHelper
local constants_2 = NotificationsCommon.constants
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

require(Parent.ReactFocusNavigation)

local InputHandlers = require(Parent.InputHandlers)
local marshalStreamNotificationData = NotificationHelper.marshalStreamNotificationData
local EnumStreamNotificationsDisplayState = require(StreamNotifications.EnumStreamNotificationsDisplayState)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local BaseMenu = UIBlox.App.Menu.BaseMenu
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

return function(a1)
    -- Line: 35
    -- upvalues: useStyle (val), React (val), EnumStreamNotificationsDisplayState (val)
    -- upvalues: marshalStreamNotificationData (val), constants (val), NotificationCardProvider (val)
    -- upvalues: NotificationCard (val), constants_2 (val), ImageSetLabel (val), IconButton (val), IconSize (val)
    -- upvalues: BaseMenu (val), FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- types: a1: table
    local v1 = useStyle()
    local activeNotification = a1.activeNotification
    local displayState = a1.displayState
    local isSmallScreen = a1.isSmallScreen
    local handleActions = a1.handleActions
    local closeNotificationDisplay = a1.closeNotificationDisplay
    local v2 = React.useRef(nil)

    if displayState ~= EnumStreamNotificationsDisplayState.MetaActions then
        return nil
    end

    local v3 = marshalStreamNotificationData(activeNotification)
    local v4 = {}

    if v3 then
        local default, v5

        for i, v in ipairs(v3.state.visualItems.metaAction) do
            v5 = {}
            default = constants.MetaActions.ActionIcons[v.actionIcon]
                or constants.MetaActions.ActionIcons.default
            v5.icon = default
            v5.text = v.label.text

            function v5.onActivated() -- Line: 57; upvalues: handleActions (val), v (val), activeNotification (val)
                if handleActions then
                    handleActions(v, activeNotification)
                end
            end

            table.insert(v4, v5)
        end
    end

    local v6 = {}
    local createElement = React.createElement
    local v7 = {}
    local v8 = if isSmallScreen then
        UDim.new(0, 0)
    else
        UDim.new(0, constants.Modal.CornerRadius)
    v7.CornerRadius = v8
    v6.UICorner = createElement("UICorner", v7)
    v6.MetaActions = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ref = v2,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, constants.Modal.Padding),
                    PaddingLeft = UDim.new(0, constants.Modal.Padding),
                    PaddingRight = UDim.new(0, constants.Modal.Padding),
                    PaddingBottom = UDim.new(0, constants.Modal.Padding),
                }
            ),
            React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, constants.DefaultPadding),
                }
            ),
            CardAndClose = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    ActiveCard = React.createElement(
                        NotificationCardProvider,
                        {
                            isCompact = false,
                            readOnly = false,
                            notificationPayload = activeNotification,
                            state = v3 and v3.state,
                            handleActions = handleActions,
                        },
                        {
                            NotificationCard = React.createElement(
                                NotificationCard,
                                {isHover = false, layoutOrder = 1}
                            ),
                        }
                    ),
                    CloseButtonFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromOffset(constants.MetaActions.CloseButtonFrameSize, constants.MetaActions.CloseButtonFrameSize),
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, -constants_2.Padding.DefaultCardPadding, 0, constants_2.Padding.DefaultCardPadding),
                        },
                        {
                            CloseIcon = React.createElement(
                                ImageSetLabel,
                                {
                                    LayoutOrder = 2,
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Size = UDim2.fromOffset(constants.MetaActions.CloseIconSize, constants.MetaActions.CloseIconSize),
                                    Image = constants.Modal.CloseIcon,
                                    ImageColor3 = v1.Theme.UIEmphasis.Color,
                                }
                            ),
                            CloseButton = React.createElement(
                                IconButton,
                                {
                                    layoutOrder = 1,
                                    iconSize = IconSize.Small,
                                    size = UDim2.fromOffset(constants.MetaActions.CloseButtonSize, constants.MetaActions.CloseButtonSize),
                                    anchorPoint = Vector2.new(0.5, 0.5),
                                    position = UDim2.new(0.5, 0, 0.5, 0),
                                    onActivated = closeNotificationDisplay,
                                }
                            ),
                        }
                    ),
                }
            ),
            Menu = React.createElement(
                BaseMenu,
                {layoutOrder = 2, buttonProps = v4, width = UDim.new(1, 0)}
            ),
        }
    )
    local createElement_11 = React.createElement
    v7 = {
        isIsolated = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        frameProps = {ref = v2},
    }
    v8 = {}
    v8[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1) -- Line: 166; upvalues: closeNotificationDisplay (val)
            closeNotificationDisplay()
            a1:cancel()
        end),
    }
    v7.customEventHandlers = v8

    return createElement_11(FocusNavigableSurfaceWrapper, v7, v6)
end