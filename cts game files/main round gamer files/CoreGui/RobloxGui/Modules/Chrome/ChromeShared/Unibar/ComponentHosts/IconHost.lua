-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.ComponentHosts.IconHost
-- Decompile time: 28.85 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local React = require(CorePackages.Packages.React)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagEnableWhatsNew = SharedFlags.FFlagEnableWhatsNew
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local WhatsNewAnchor = if not FFlagEnableWhatsNew then
    nil
else
    require(CorePackages.Workspace.Packages.WhatsNew).WhatsNewAnchor
local Flags = require(script.Parent.Parent.Parent.Parent.Flags)
local FFlagUnibarMenuOpenHamburger = Flags.FFlagUnibarMenuOpenHamburger
local FFlagUnibarMenuOpenSubmenu = Flags.FFlagUnibarMenuOpenSubmenu
local Flags_2 = require(ChromeShared.Flags)
local FFlagChromeNineDotActivityIndicator = Flags_2.FFlagChromeNineDotActivityIndicator
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags_2.FFlagTokenizeUnibarConstantsWithStyleProvider
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local useCursor = Foundation.Hooks.useCursor
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local useStyle = UIBlox.Core.Style.useStyle
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local Constants = require(ChromeShared.Unibar.Constants)
local Service = require(ChromeShared.Service)
local ChromeAnalytics = require(ChromeShared.Analytics.ChromeAnalytics)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local useMappedObservableValueBinding = require(ChromeShared.Hooks.useMappedObservableValueBinding)
local useTimeHysteresis = require(ChromeShared.Hooks.useTimeHysteresis)
local shouldRejectMultiTouch = require(ChromeShared.Utility.shouldRejectMultiTouch)
local ChatNotificationBadge = require(script.Parent.ChatNotificationBadge)
local NineDotActivityIndicator = require(script.Parent.NineDotActivityIndicator)
local NineDotNotificationBadge = require(script.Parent.NineDotNotificationBadge)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = nil
local Panel3DInSpatialUI = nil
local PanelType = nil
local TooltipOrientation = nil
local TooltipCallout = nil
local SPATIAL_TOOLTIP_SPACING = nil
local u186 = nil

if isInExperienceUIVREnabled then
    isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
    PanelType = VrSpatialUi.Constants.PanelType
    TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
    TooltipCallout = UIBlox.App.Dialog.TooltipCallout
    SPATIAL_TOOLTIP_SPACING = VrSpatialUi.Constants.SPATIAL_TOOLTIP_SPACING
    local UIManager = VrSpatialUi.UIManager
    local MappedSignal = require(ChromeShared.Service.ChromeUtils).MappedSignal
    local u179 = UIManager.getInstance():getBottomBarVisibility()

    if u179 and isSpatial() then
        u186 = MappedSignal.new(
            u179,
            function() -- Line: 77; upvalues: u179 (val)
                return u179:get()
            end
        )
    end
end

local MenuIconContext = if not FFlagEnableConsoleExpControls then
    nil
else
    require(ChromeShared.Parent.Parent.TopBar.Components.MenuIconContext)
local u198 = {}

function areTooltipsDisplaying() -- Line: 101; upvalues: u198 (val)
    local v1 = tick()

    for i, j in u198 do
        if not j.displaying and not (v1 - j.time < 0.15) then
            continue
        end

        return true
    end

    return false
end

function logTooltipState(a1, a2) -- Line: 113; upvalues: u198 (val); types: a2: boolean
    if not u198[a1] or u198[a1].displaying ~= a2 then
        u198[a1] = {displaying = a2, time = tick()}
    end
end

function NotificationBadge(a1)
    -- Line: 133
    -- upvalues: React (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: StatusIndicator (val), StatusIndicatorVariant (val), FFlagChromeNineDotActivityIndicator (val)
    -- upvalues: NineDotActivityIndicator (val)
    -- types: a1: table
    local ICON_BADGE_OFFSET_X, ICON_BADGE_OFFSET_Y, notification

    if not a1.integration then
        return nil
    end

    if not a1.integration.integration then
        notification = nil
    else
        notification = a1.integration.integration.notification

        if not notification then
            notification = nil
        end
    end

    local v1, v2 = React.useBinding(notification and notification:get().value or 0)
    local v3 = v1
    local u27 = v2
    v1, v2 = React.useState(false)
    local v4 = v1
    local u34 = v2
    local useEffect = React.useEffect
    local v5 = {a1.integration.integration.id}

    useEffect(
        function() -- Line: 145; upvalues: notification (val), u34 (ref), u27 (ref)
            if not notification then
                return
            end

            local u5 = notification:connect(function()
                -- Line: 150
                -- upvalues: notification (upval), u34 (upval), u27 (upval)
                local v1 = notification:get().value or 0
                u34(v1 > 0)
                u27(v1)
            end)

            return function() -- Line: 155; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v5
    )

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        ICON_BADGE_OFFSET_X = Constants.ICON_BADGE_OFFSET_X
        ICON_BADGE_OFFSET_Y = Constants.ICON_BADGE_OFFSET_Y
    else
        v1 = UnibarStyle.use()
        ICON_BADGE_OFFSET_X = v1.ICON_BADGE_OFFSET_X
        ICON_BADGE_OFFSET_Y = v1.ICON_BADGE_OFFSET_Y
    end

    local u65 = a1.minBadgeCount or 0
    local v6 = v4 or u65 > 0
    local v7 = v3:map(function(a1) -- Line: 176; upvalues: u65 (val)
        return (math.min(math.max(a1, u65), 99))
    end)
    local createElement = React.createElement
    local v8 = {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
    v8.Visible = a1.toggleTransition
        and a1.toggleTransition:map(function(a1) -- Line: 183
            return true
        end)
        or true
    local v9 = {
        Badge = if not v6 then
            nil
        else
            React.createElement(
                StatusIndicator,
                {
                    value = v7,
                    variant = StatusIndicatorVariant.Emphasis,
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.new(0, ICON_BADGE_OFFSET_X, 0, ICON_BADGE_OFFSET_Y),
                }
            ),
    }
    v9.ActivityIndicator = if not FFlagChromeNineDotActivityIndicator
        or a1.integration.id ~= "nine_dot" then
        nil
    else
        React.createElement(
            NineDotActivityIndicator,
            {
                hasNotificationBadge = v6,
                position = UDim2.new(0, ICON_BADGE_OFFSET_X, 0, ICON_BADGE_OFFSET_Y),
                visible = a1.showNineDotActivityIndicator == true,
            }
        )

    return (createElement("Frame", v8, v9))
end

function NotificationIndicator(a1)
    -- Line: 217
    -- upvalues: useObservableValue (val), Service (val), React (val)
    -- types: a1: table
    local v1 = useObservableValue(Service:notificationIndicator())
    a1.setIconVisible(not v1)

    local createElement = React.createElement
    local v2 = {
        Name = "NotificationIndicatorFrame",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v3 = {IntegrationIcon = v1 and v1.component(a1) or nil}
    v3.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
        }
    )

    return (createElement("Frame", v2, v3))
end

function HighlightCircle(a1)
    -- Line: 236
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val), React (val)
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Name = a1.name or "Highlighter",
            Size = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
                Constants.ICON_HIGHLIGHT_SIZE
            else
                UnibarStyle.use().ICON_HIGHLIGHT_SIZE,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = a1.color.Color,
            BackgroundTransparency = a1.color.Transparency,
            Visible = a1.visible,
        },
        {
            corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end

function TooltipButton(a1)
    -- Line: 266
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val), React (val)
    -- upvalues: useTimeHysteresis (val), isInExperienceUIVREnabled (val), isSpatial (ref), useObservableValue (val)
    -- upvalues: Service (val), u186 (ref), ControlState (val), ChromeAnalytics (val), UserInputService (val)
    -- upvalues: shouldRejectMultiTouch (val), FFlagEnableConsoleExpControls (val), MenuIconContext (val)
    -- upvalues: Interactable (val), FFlagUnibarMenuOpenHamburger (val), FFlagUnibarMenuOpenSubmenu (val)
    -- upvalues: useCursor (val), Foundation (val), Panel3DInSpatialUI (ref), PanelType (ref)
    -- upvalues: SPATIAL_TOOLTIP_SPACING (ref), TooltipCallout (ref), TooltipOrientation (ref), withTooltip (val)
    -- upvalues: CoreGui (val)
    -- types: a1: table
    local u209, u388, v1, v2
    local ICON_HIGHLIGHT_SIZE = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.ICON_HIGHLIGHT_SIZE
    else
        UnibarStyle.use().ICON_HIGHLIGHT_SIZE
    local u14 = React.useRef(nil)
    local secondaryAction = a1.integration.integration.secondaryAction
    local u103 = a1.integration.integration.draggable or false
    local u26 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 282; upvalues: u26 (val)
            return function() -- Line: 283; upvalues: u26 (upval)
                if u26.current then
                    u26.current:Disconnect()

                    u26.current = nil
                end
            end
        end,
        {}
    )

    if not secondaryAction then
        v2, v1 = useTimeHysteresis(0.6, 0.65, 0.7)
    else
        v2, v1 = useTimeHysteresis(0.05, 0.15, 0.35)
    end

    local u49 = v1
    local u54, u55 = useTimeHysteresis(0, 0, 0.65)
    local v3, u60 = React.useState(false)
    local v4, u65 = useTimeHysteresis(0, 1)
    local u69 = if not isInExperienceUIVREnabled then nil else isSpatial()
    local v5 = if not isInExperienceUIVREnabled then
        nil
    else
        useObservableValue(Service:getTopBarVisibiity())
    local v6 = if not isInExperienceUIVREnabled then
        nil
    else
        if not u186 then nil else useObservableValue(u186)
    local u94 = false

    if isInExperienceUIVREnabled and u69 and not v5 and not v6 then
        u94 = true
        u103 = u103 and not u94
    end

    local useCallback = React.useCallback
    local v7 = if not isInExperienceUIVREnabled then
        {a1.setHovered, u49, u65, u54}
    else
        {a1.setHovered, u49, u65, u54, u69, u94}
    local u153 = useCallback(
        function(a1_2, a2)
            -- Line: 321
            -- upvalues: isInExperienceUIVREnabled (upval), u94 (ref), ControlState (upval), Service (upval), a1 (val)
            -- upvalues: u49 (ref), u54 (val), u65 (val)
            local v1

            if isInExperienceUIVREnabled and u94 then
                return
            end

            if a2 ~= ControlState.Selected then
                if a2 == ControlState.Selected and a1_2 == ControlState.Default then
                    Service:setSelected(a1.integration.id)
                end
            elseif a1_2 == ControlState.Default
                or a1_2 == ControlState.Hover
                or a2 == ControlState.Selected and a1_2 == ControlState.Default then
                Service:setSelected(a1.integration.id)
            end

            a1.setHovered(a2 ~= ControlState.Default)

            local v2 = a2 == ControlState.Hover
            u49(v2, v2 and u54 or areTooltipsDisplaying())

            if v2 then
                (Service:onIntegrationHovered()):fire(a1.integration.id)
            end

            if not v1 then
                u65(false)
            end
        end,
        v7
    )
    local v8 = {u103}
    local u171 = React.useCallback(
        function(a1_2, a2)
            -- Line: 357
            -- upvalues: u103 (ref), u65 (val), ChromeAnalytics (upval), a1 (val), u26 (val), UserInputService (upval)
            -- upvalues: shouldRejectMultiTouch (upval), Service (upval), Constants (upval)
            -- types: a1_2: userdata, a2: userdata
            if not u103 then
                return
            end

            if a2.UserInputType == Enum.UserInputType.MouseButton1
                or a2.UserInputType == Enum.UserInputType.Touch then
                local Position = a2.Position
                u65(true, true)
                ChromeAnalytics.default:onIconTouchBegan(a1.integration.id)

                if not u26.current then
                    u26.current = UserInputService.InputChanged:Connect(function(a1_2, a2_2)
                        -- Line: 370
                        -- upvalues: shouldRejectMultiTouch (upval), a2 (val), Service (upval), a1 (upval), u26 (upval)
                        -- upvalues: Position (val), Constants (upval), ChromeAnalytics (upval)
                        -- types: a1_2: userdata
                        if shouldRejectMultiTouch(a2, a1_2) then
                            return
                        end

                        if not Service:isWindowOpen(a1.integration.id) and u26.current then
                            local v1 = math.abs((Position - a1_2.Position).Magnitude)

                            if Constants.DRAG_MAGNITUDE_THRESHOLD < v1 then
                                ChromeAnalytics.default:onIconDrag(a1.integration.id)
                                Service:storeChromeInteracted()
                                Service:toggleWindow(a1.integration.id)

                                local v2 = u26
                                Service:gesture(a1.integration.id, v2, a2)
                            end
                        end
                    end)
                end
            end
        end,
        v8
    )
    local v9 = {u103}
    local u177 = React.useCallback(
        function(a1_2, a2)
            -- Line: 396
            -- upvalues: u103 (ref), u65 (val), u26 (val), Service (upval), a1 (val)
            -- types: a1_2: userdata, a2: userdata
            if not u103 then
                return
            end

            if a2.UserInputType == Enum.UserInputType.MouseButton1
                or a2.UserInputType == Enum.UserInputType.Touch then
                u65(false)

                if u26.current then
                    u26.current:Disconnect()

                    u26.current = nil
                    Service:gesture(a1.integration.id, nil)
                end
            end
        end,
        v9
    )

    if v2 or u54 then
        u209 = not v4
    else
        u209 = v3

        if u209 then
            u209 = not v4
        end
    end

    if isInExperienceUIVREnabled and u209 and u94 then
        u209 = false
    end

    logTooltipState(a1.integration.id, u209)

    local u224 = if not FFlagEnableConsoleExpControls then nil else React.useContext(MenuIconContext)
    local useCallback_4 = React.useCallback
    local v10 = {}
    local v11 = u49
    local isCurrentlyOpenSubMenu = a1.isCurrentlyOpenSubMenu
    local v12 = u209
    local menuIconRef = if not FFlagEnableConsoleExpControls then nil else u224.menuIconRef
    v10[1] = u153
    v10[2] = v11
    v10[3] = u65
    v10[4] = u171
    v10[5] = u177
    v10[6] = isCurrentlyOpenSubMenu
    v10[7] = v12
    v10[8] = secondaryAction
    v10[9] = if not isInExperienceUIVREnabled then nil else u94
    v10[10] = menuIconRef
    local v13 = useCallback_4(
        function(a1_2)
            -- Line: 424
            -- upvalues: FFlagEnableConsoleExpControls (upval), Service (upval), React (upval), Interactable (upval)
            -- upvalues: Constants (upval), a1 (val), ICON_HIGHLIGHT_SIZE (ref), u153 (val), u14 (val)
            -- upvalues: FFlagUnibarMenuOpenHamburger (upval), FFlagUnibarMenuOpenSubmenu (upval), useCursor (upval)
            -- upvalues: Foundation (upval), u209 (ref), secondaryAction (val), u224 (val), u171 (val), u177 (val)
            -- upvalues: isInExperienceUIVREnabled (upval), u69 (val), u94 (ref), u65 (val), u26 (val)
            local id = nil

            if FFlagEnableConsoleExpControls then
                id = Service:menuList():get()[1].id
            end

            local createElement = React.createElement
            local v1 = Interactable
            local v2 = {
                Name = (if not FFlagEnableConsoleExpControls then "IconHitArea_" else Constants.ICON_NAME_PREFIX)
                    .. a1.integration.id,
                Size = ICON_HIGHLIGHT_SIZE,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                onStateChanged = u153,
                ref = u14,
            }
            local order = if FFlagUnibarMenuOpenHamburger then
                a1.integration.order
            else
                if not FFlagUnibarMenuOpenSubmenu then
                    100 - a1.integration.order
                else
                    a1.integration.order
            v2.SelectionOrder = order
            v2.Position = a1.isCurrentlyOpenSubMenu:map(function(a1)
                -- Line: 442
                -- upvalues: FFlagEnableConsoleExpControls (upval)
                -- types: a1: boolean?
                return UDim2.new(0.5, 0, 0.5, if FFlagEnableConsoleExpControls then 0 else if not a1 then 0 else 1)
            end)
            v2.SelectionImageObject = useCursor(Foundation.Enums.CursorType.SkinToneCircle)
            v2.SelectionGroup = true
            v2.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
            v2.SelectionBehaviorDown = a1.isCurrentlyOpenSubMenu:map(function(a1)
                -- Line: 448
                -- upvalues: u209 (upval), secondaryAction (upval)
                -- types: a1: boolean?
                if u209 and secondaryAction then
                    return Enum.SelectionBehavior.Escape
                end

                if a1 then
                    return Enum.SelectionBehavior.Escape
                end

                return Enum.SelectionBehavior.Stop
            end)
            v2.NextSelectionLeft = if not FFlagEnableConsoleExpControls then
                nil
            else
                if a1.integration.id ~= id then nil else u224.menuIconRef
            v2[React.Change.AbsolutePosition] = a1_2
            v2[React.Change.AbsoluteSize] = a1_2
            v2[React.Event.InputBegan] = u171
            v2[React.Event.InputEnded] = u177

            v2[React.Event.Activated] = function()
                -- Line: 462
                -- upvalues: isInExperienceUIVREnabled (upval), u69 (upval), u94 (upval), Service (upval), u65 (upval)
                -- upvalues: a1 (upval), u26 (upval)
                if isInExperienceUIVREnabled and u69 then
                    if u94 then
                        return
                    end

                    Service:onTriggerVRToggleButton():fire(true)
                end

                u65(true, true)
                a1.integration.activated()

                if u26.current then
                    u26.current:Disconnect()

                    u26.current = nil
                    Service:gesture(a1.integration.id, nil)
                end
            end

            return createElement(
                v1,
                v2,
                {
                    corner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                }
            )
        end,
        v10
    )
    local u345 = React.useRef(nil)
    v11 = {u55}
    local u364 = React.useCallback(
        function(a1) -- Line: 499; upvalues: u345 (val), u55 (val)
            local u1 = nil
            local u2 = nil
            local u3 = nil

            if a1 ~= u345.current then
                pcall(function() -- Line: 506; upvalues: u1 (ref), u2 (ref), u3 (ref)
                    if u1 then
                        u1:disconnect()

                        u1 = nil
                    end

                    if u2 then
                        u2:disconnect()

                        u2 = nil
                    end

                    if u3 then
                        u3:disconnect()

                        u3 = nil
                    end
                end)

                if a1 then
                    u1 = (a1.MouseEnter:Connect(function() -- Line: 524; upvalues: u55 (upval)
                        u55(true, true)
                    end))
                    u2 = (a1.MouseLeave:Connect(function() -- Line: 527; upvalues: u55 (upval)
                        u55(false)
                    end))
                    u3 = (a1.Destroying:Connect(function() -- Line: 530; upvalues: u55 (upval)
                        u55(false)
                    end))
                end

                u345.current = a1
            end
        end,
        v11
    )

    if not secondaryAction then
        u388 = nil
    else
        u388 = {text = secondaryAction.label}

        function u388.onStateChanged(a1, a2) -- Line: 541; upvalues: ControlState (upval), u60 (val)
            if a2 == ControlState.Selected then
                u60(true)
                return
            end

            u60(false)
        end

        function u388.onActivated() -- Line: 548; upvalues: secondaryAction (val), a1 (val)
            secondaryAction.activated(a1.integration)
        end

        u388.NextSelectionUp = u14
        u388.NextSelectionLeft = u14
        u388.NextSelectionRight = u14
        u388.NextSelectionDown = u14
    end

    if isInExperienceUIVREnabled and u69 then
        local u396, u397 = React.useBinding(Vector2.zero)
        local u401, u402 = React.useBinding(Vector2.zero)

        return (React.createElement(
            React.Fragment,
            nil,
            {
                VRSpatialTooltip = if not u209 or not Panel3DInSpatialUI then
                    nil
                else
                    React.createElement(
                        Panel3DInSpatialUI,
                        {
                            panelType = PanelType.ToolTipsContainer,
                            renderFunction = function(a1_2)
                                -- Line: 574
                                -- upvalues: u396 (val), u401 (val), SPATIAL_TOOLTIP_SPACING (upval), React (upval)
                                -- upvalues: TooltipCallout (upval), a1 (val), TooltipOrientation (upval), u388 (val)
                                -- upvalues: secondaryAction (val), u364 (val)
                                -- types: a1_2: userdata
                                return React.createElement(
                                    TooltipCallout,
                                    {
                                        distanceOffset = 0,
                                        textAlignment = Enum.TextXAlignment.Center,
                                        headerText = a1.integration.integration.label,
                                        orientation = TooltipOrientation.Top,
                                        triggerPointCenter = Vector2.new(u396:getValue().X + u401:getValue().X / 2, a1_2.Y - SPATIAL_TOOLTIP_SPACING),
                                        contentOffsetVector = Vector2.zero,
                                        triggerPointRadius = Vector2.zero,
                                        buttonProps = u388,
                                        ref = if not secondaryAction then nil else u364,
                                    }
                                )
                            end,
                        }
                    ),
                v13(
                    (React.useCallback(
                        function(a1) -- Line: 562; upvalues: u397 (val), u402 (val); types: a1: userdata
                            u397(a1.AbsolutePosition)
                            u402(a1.AbsoluteSize)
                        end,
                        {u397, u402}
                    ))
                ),
            }
        ))
    end

    return (withTooltip(
        {
            headerText = a1.integration.integration.label,
            hotkeyCodes = a1.integration.integration.hotkeyCodes,
            textAlignment = Enum.TextXAlignment.Left,
            buttonProps = u388,
            ref = if not secondaryAction then nil else u364,
        },
        {DisplayOrder = 10, active = u209, guiTarget = CoreGui},
        v13
    ))
end

function IconHost(a1)
    -- Line: 613
    -- upvalues: React (val), useStyle (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val)
    -- upvalues: Constants (val), useMappedObservableValueBinding (val), Service (val)
    -- upvalues: FFlagAllowGrayUnsupportedFeatures (val), ChatNotificationBadge (val)
    -- upvalues: FFlagChromeNineDotActivityIndicator (val), NineDotNotificationBadge (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), FFlagEnableWhatsNew (val), WhatsNewAnchor (val)
    -- types: a1: table
    if not a1.integration or not a1.integration.component then
        warn("IconHost has no component to render")
    end

    local v1, v2 = React.useBinding(false)
    local v3, v4 = React.useBinding(true)
    local BackgroundOnHover = useStyle().Theme.BackgroundOnHover
    local ICON_CELL_WIDTH = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.ICON_CELL_WIDTH
    else
        UnibarStyle.use().ICON_CELL_WIDTH
    local v5 = useMappedObservableValueBinding(
        Service:currentSubMenu(),
        function(a1_2) -- Line: 636; upvalues: a1 (val)
            return a1_2 == a1.integration.id
        end
    )
    local v6 = FFlagAllowGrayUnsupportedFeatures
        and a1.integration.integration.isDisabled == true
    local v7 = {}
    local createElement = React.createElement
    local v8 = {
        Name = "IntegrationIconFrame",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Visible = v3,
    }
    v8.GroupTransparency = if not FFlagAllowGrayUnsupportedFeatures then nil else if not v6 then nil else 0.5
    local v9 = {
        IntegrationIcon = a1.integration
            and a1.integration.component and a1.integration.component(a1)
            or nil,
    }
    v9.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
        }
    )
    local v10 = createElement(if not FFlagAllowGrayUnsupportedFeatures then "Frame" else if not v6 then "Frame" else "CanvasGroup", v8, v9)
    local v11 = if not a1.integration.integration.flashNotificationSource then
        nil
    else
        React.createElement(
            NotificationIndicator,
            {integration = a1.integration, setIconVisible = v4}
        )
    v8 = React.createElement(
        HighlightCircle,
        {name = "SelectedHighlighter", color = BackgroundOnHover, visible = v5}
    )
    v9 = React.createElement(
        HighlightCircle,
        {name = "Highlighter", color = BackgroundOnHover, visible = v1}
    )
    local v12 = if a1.integration.id == "chat" then
        React.createElement(
            ChatNotificationBadge,
            {iconHostProps = a1, NotificationBadge = NotificationBadge}
        )
    else
        if not FFlagChromeNineDotActivityIndicator or a1.integration.id ~= "nine_dot" then
            React.createElement(NotificationBadge, a1)
        else
            React.createElement(
                NineDotNotificationBadge,
                {iconHostProps = a1, NotificationBadge = NotificationBadge}
            )
    local v13 = if not a1.disableButtonBehaviors then
        React.createElement(
            TooltipButton,
            {integration = a1.integration, setHovered = v2, isCurrentlyOpenSubMenu = v5}
        )
    else
        nil
    v7[1] = v10
    v7[2] = v11
    v7[3] = v8
    v7[4] = v9
    v7[5] = v12
    v7[6] = v13
    v10 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, ICON_CELL_WIDTH, 0, ICON_CELL_WIDTH),
        LayoutOrder = a1.integration.order,
        Position = a1.position,
        Visible = a1.visible,
        ZIndex = if not FFlagEnableConsoleExpControls then a1.integration.order else nil,
    }

    if FFlagEnableWhatsNew then
        return React.createElement(
            "Frame",
            v10,
            {
                WhatsNewAnchor = React.createElement(
                    WhatsNewAnchor,
                    {tag = "size-full", anchorId = a1.integration.id},
                    v7
                ),
            }
        )
    end

    return React.createElement("Frame", v10, v7)
end

return IconHost