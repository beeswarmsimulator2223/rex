-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.NotificationActionsFrame
-- Decompile time: 12.69 ms

local Parent = script.Parent.Parent
local context = Parent.context
local dependencies = require(Parent.dependencies)
local React = require(Parent.Parent.React)
local UIBlox = dependencies.UIBlox
local Foundation = require(Parent.Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local type = require(Parent.type)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local constants = require(Parent.constants)
local FFlagStreamNotifCTARevamp = require(Parent.Flags.FFlagStreamNotifCTARevamp)
local GetFFlagStreamNotifCTARevampExposure = require(Parent.Flags.GetFFlagStreamNotifCTARevampExposure)
local GetFStringStreamNotifCTARevampIxpLayer = require(Parent.Flags.GetFStringStreamNotifCTARevampIxpLayer)
local IXPServiceWrapper = require(Parent.Parent.IxpServiceWrapper).IXPServiceWrapper
local DefaultContentPadding = constants.DefaultContentPadding
local DefaultButtonHeight = constants.DefaultButtonHeight
local useNotificationCardState = require(context.useNotificationCardState)
local useNotificationCardData = require(context.useNotificationCardData)

local function v1(a1) -- Line: 22; upvalues: type (val), ButtonType (val)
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

local function u57(a1, a2, a3) -- Line: 36; upvalues: useTokens (val), type (val), ButtonType (val)
    local CaptionLarge = useTokens().Typography.CaptionLarge
    local v1 = {}

    if a1 then
        local PrimaryContextual, buttonStyle, v2

        for i, v in ipairs(a1) do
            v2 = {}
            buttonStyle = v.buttonStyle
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
            v2.buttonType = PrimaryContextual
            v2.props = {
                text = v.label.text,
                fontStyle = CaptionLarge,
                onActivated = function() -- Line: 51; upvalues: a2 (val), a3 (val), v (val)
                    if a2 and a3 then
                        a2(v, a3)
                    end
                end,
            }

            table.insert(v1, v2)
        end
    end

    return v1
end

local u58 = false

local function StreamCtaExposureLogger()
    -- Line: 66
    -- upvalues: React (val), GetFStringStreamNotifCTARevampIxpLayer (val), u58 (ref), IXPServiceWrapper (val)
    React.useEffect(
        function()
            -- Line: 67
            -- upvalues: GetFStringStreamNotifCTARevampIxpLayer (upval), u58 (upval), IXPServiceWrapper (upval)
            local v1 = GetFStringStreamNotifCTARevampIxpLayer()

            if not u58 and v1 ~= "" then
                u58 = true
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(v1)
            end
        end,
        {}
    )
    return nil
end

local function getFoundationVariant(a1) -- Line: 78; upvalues: Foundation (val); types: a1: string?
    if a1 == "soft_emphasis" then
        return Foundation.Enums.ButtonVariant.SoftEmphasis
    end

    if a1 == "alert" then
        return Foundation.Enums.ButtonVariant.Alert
    end

    return Foundation.Enums.ButtonVariant.Standard
end

local function renderFoundationButtons(a1, a2, a3)
    -- Line: 87
    -- upvalues: React (val), DefaultContentPadding (val), Foundation (val)
    local Button, SoftEmphasis, buttonVariant, createElement_3, v1, v2
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, DefaultContentPadding),
            }
        ),
    }

    for i, v in ipairs(a1) do
        v2 = "Button" .. i
        createElement_3 = React.createElement
        Button = Foundation.Button
        v1 = {LayoutOrder = i, text = v.label.text}
        buttonVariant = v.buttonVariant
        SoftEmphasis = if buttonVariant ~= "soft_emphasis" then
            if buttonVariant ~= "alert" then
                Foundation.Enums.ButtonVariant.Standard
            else
                Foundation.Enums.ButtonVariant.Alert
        else
            Foundation.Enums.ButtonVariant.SoftEmphasis
        v1.variant = SoftEmphasis
        v1.size = Foundation.Enums.InputSize.Small
        v1.fillBehavior = Foundation.Enums.FillBehavior.Fill

        function v1.onActivated() -- Line: 106; upvalues: a2 (val), a3 (val), v (val)
            if a2 and a3 then
                a2(v, a3)
            end
        end

        v3[v2] = (createElement_3(Button, v1))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v3
    )
end

return function()
    -- Line: 120
    -- upvalues: useNotificationCardState (val), useNotificationCardData (val), u57 (val), React (val)
    -- upvalues: DefaultContentPadding (val), FFlagStreamNotifCTARevamp (val), renderFoundationButtons (val)
    -- upvalues: ButtonStack (val), DefaultButtonHeight (val), GetFFlagStreamNotifCTARevampExposure (val)
    -- upvalues: StreamCtaExposureLogger (val)
    local button = useNotificationCardState("button")
    local v1 = useNotificationCardData()
    local handleActions = v1.handleActions
    local v2 = u57(button, handleActions, v1.notificationPayload)

    if not (#v2 > 0) then
        return nil
    end

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, DefaultContentPadding)}
            ),
            ActionButtons = if not FFlagStreamNotifCTARevamp then
                v2
                    and React.createElement(
                        ButtonStack,
                        {
                            buttonHeight = DefaultButtonHeight,
                            buttons = v2,
                            marginBetween = DefaultContentPadding,
                        }
                    )
            else
                renderFoundationButtons(button, handleActions, v1.notificationPayload),
            ExposureLogger = if not GetFFlagStreamNotifCTARevampExposure() then
                nil
            else
                React.createElement(StreamCtaExposureLogger),
        }
    ))
end