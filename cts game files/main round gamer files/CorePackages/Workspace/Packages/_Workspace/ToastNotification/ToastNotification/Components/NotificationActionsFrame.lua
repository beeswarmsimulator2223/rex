-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.NotificationActionsFrame
-- Decompile time: 15.95 ms

local Parent_2 = script.Parent.Parent
local context = Parent_2.context
local Hooks = Parent_2.Hooks
local utils = Parent_2.utils
local dependencies = require(Parent_2.dependencies)
local UIBlox = dependencies.UIBlox
local useTokens = require(Parent_2.Parent.Foundation).Hooks.useTokens
local useLocalization = dependencies.Localization.Hooks.useLocalization
local type = require(Parent_2.type)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local constants = require(Parent_2.constants)
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultButtonHeight = constants.DefaultButtonHeight
local Parent = Parent_2.Parent
local React = require(Parent.React)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local getTimerFromCardData = (require(utils.toastNotificationHelper)).getTimerFromCardData
local useNotificationCardState = require(context.useNotificationCardState)
local useNotificationCardData = require(context.useNotificationCardData)
local useTimeRemainingMap = require(Hooks.useTimeRemainingMap)

local function v1(a1) -- Line: 34; upvalues: type (val), ButtonType (val)
    if a1 == type.SENDERButtonStyleEnum.Growth then
        return ButtonType.PrimaryContextual
    end

    if a1 == type.SENDERButtonStyleEnum.Primary then
        return ButtonType.PrimarySystem
    end

    if a1 == type.SENDERButtonStyleEnum.Secondary then
        return ButtonType.Secondary
    end

    if a1 == type.SENDERButtonStyleEnum.Alert then
        return ButtonType.Alert
    end

    return ButtonType.Secondary
end

local function u61(a1, a2, a3, a4)
    -- Line: 48
    -- upvalues: useTokens (val), useNotificationCardData (val), getTimerFromCardData (val), useTimeRemainingMap (val)
    -- upvalues: type (val), ButtonType (val)
    -- types: a2: table
    local v1 = useTokens()
    local v2 = useNotificationCardData()
    local v3 = {}

    for i, v in ipairs(a1) do
        if v.timer and v.timer.showTimeOnElement then
            v3[v.timer.showTimeOnElement] = (getTimerFromCardData(v2, v.timer.showTimeOnElement))
        end
    end

    local v4 = useTimeRemainingMap(v3, v2)
    local v5 = {}

    if a1 then
        local PrimaryContextual, buttonStyle, v6
        local v7, v8 = a2, a4

        for i2, i3 in ipairs(a1) do
            v6 = if not i3 or not i3.timer or not i3.timer.showTimeOnElement then
                i3 and i3.label and i3.label.text or ""
            else
                ("%* (%*%*)"):format(i3.label.text, v4[i3.timer.showTimeOnElement], v7.secondsAbbreviated)
            buttonStyle = i3.buttonStyle
            PrimaryContextual = if buttonStyle ~= type.SENDERButtonStyleEnum.Growth then
                if buttonStyle ~= type.SENDERButtonStyleEnum.Primary then
                    if buttonStyle ~= type.SENDERButtonStyleEnum.Secondary then
                        if buttonStyle ~= type.SENDERButtonStyleEnum.Alert then
                            ButtonType.Secondary
                        else
                            ButtonType.Alert
                    else
                        ButtonType.Secondary
                else
                    ButtonType.PrimarySystem
            else
                ButtonType.PrimaryContextual

            table.insert(
                v5,
                {
                    buttonType = PrimaryContextual,
                    props = {
                        text = v6,
                        fontStyle = v1.Typography.TitleLarge,
                        onActivated = function() -- Line: 84; upvalues: a3 (val), i3 (val)
                            if a3 then
                                a3(i3)
                            end
                        end,
                        buttonRef = if PrimaryContextual ~= ButtonType.PrimaryContextual then nil else v8,
                    },
                }
            )
        end
    end

    return v5
end

return function(a1)
    -- Line: 102
    -- upvalues: useNotificationCardState (val), useNotificationCardData (val), useLocalization (val), React (val)
    -- upvalues: useFocusGuiObject (val), u61 (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: ButtonStack (val), DefaultButtonHeight (val), DefaultContentPadding (val)
    -- types: a1: table
    local button = useNotificationCardState("button")
    local handleActions = (useNotificationCardData()).handleActions
    local v1 = useLocalization({secondsAbbreviated = "Feature.Notifications.Label.SecondsAbbreviated"})
    local shouldAutoFocus = a1.shouldAutoFocus
    local u14 = React.useRef(nil)
    local u16 = useFocusGuiObject()
    local v2 = {shouldAutoFocus, u16}

    React.useEffect(
        function() -- Line: 115; upvalues: shouldAutoFocus (val), u14 (val), u16 (val)
            if not shouldAutoFocus then
                return
            end

            local current = u14.current

            if not current then
                return
            end

            u16(current)

            return function() -- Line: 127; upvalues: u16 (upval)
                u16(nil)
            end
        end,
        v2
    )

    local v3 = u61(button, v1, handleActions, u14)

    if not (#v3 > 0) then
        return nil
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        },
        {
            FocusRoot = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                    isFocusable = shouldAutoFocus,
                    isAutoFocusRoot = shouldAutoFocus,
                },
                {
                    ActionButtons = v3
                        and React.createElement(
                            ButtonStack,
                            {
                                buttonHeight = DefaultButtonHeight,
                                buttons = v3,
                                marginBetween = DefaultContentPadding,
                            }
                        ),
                }
            ),
        }
    ))
end