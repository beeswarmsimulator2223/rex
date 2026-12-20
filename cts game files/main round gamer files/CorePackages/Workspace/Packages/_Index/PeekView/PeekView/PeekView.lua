-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PeekView.PeekView.PeekView
-- Decompile time: 76.84 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("PeekView").Parent
local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local EventIngestService = game:GetService("EventIngestService")
local RunService = game:GetService("RunService")
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local RoactGamepad = require(Parent.RoactGamepad)
local Focusable = RoactGamepad.Focusable
local RoactRodux = require(Parent.RoactRodux)
local PeekViewState = require(script.Parent.PeekViewState)
local Scrim = require(script.Parent.Scrim)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local ExternalEventConnection = require(Parent.RoactUtils).ExternalEventConnection
local ArgCheck = require(Parent.ArgCheck)
local InputTypeConstants = require(Parent.InputType).InputTypeConstants
local GamepadUtils = require(Parent.InputUi).Gamepad.GamepadUtils
local getInputGroup = require(Parent.InputType).getInputGroup
local peekViewDismissedEvent = require(script.Parent.analytics.peekViewDismissedEvent)
local u100 = require(Parent.Analytics).AnalyticsReporters.EventIngest.new(EventIngestService)
local switchAccountScrimError = require(Parent.UiShellEvents).switchAccountScrimError
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local usePeekViewFocusNavigationBindings = require(script.Parent.usePeekViewFocusNavigationBindings)
local GetFFlagEnablePeekViewStateOnMountParam = require(Parent.SharedFlags).GetFFlagEnablePeekViewStateOnMountParam
local GetFIntPeekViewTransitionDelayTiming = (require(Parent.SharedFlags)).GetFIntPeekViewTransitionDelayTiming
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformPeekDraggerContrast = require(Parent.SharedFlags).FFlagProfilePlatformPeekDraggerContrast
local u135 = game:DefineFastFlag("EnableFastScrollingFixTest", false)
local GetFFlagPreventSuperBriefPeekViewClose = require(Parent.SharedFlags).GetFFlagPreventSuperBriefPeekViewClose
local u145 = game:DefineFastFlag("AXMigratePeekViewToFocusNavigation", false)
local u151 = game:DefineFastFlag("FixPeekViewAnimationJitter", false)
local FFlagPeekViewFixBriefHeightLayoutRace = require(Parent.SharedFlags).FFlagPeekViewFixBriefHeightLayoutRace
local FFlagPeekViewFixFullHeightLayoutRace = require(Parent.SharedFlags).FFlagPeekViewFixFullHeightLayoutRace
local u165 = Rect.new(9, 9, 9, 9)
local u166 = Images["icons/navigation/swipe"]
local u170 = 0.1 * GetFIntPeekViewTransitionDelayTiming()
local Hidden = PeekViewState.Hidden
local Closed = PeekViewState.Closed
local SuperBrief = PeekViewState.SuperBrief
local Brief = PeekViewState.Brief
local Full = PeekViewState.Full
local Extended = PeekViewState.Extended
local u181 = Roact.PureComponent:extend("PeekView")
local v1 = {
    bottomDockedContainerHeight = 0,
    hidden = false,
    showDraggerInClosedState = true,
    showDropShadow = true,
    mountAsFullView = false,
    mountAnimation = true,
    canDragFullViewToBrief = false,
    withNewThemeProvider = true,
    peekHeaderClose = true,
    isScrollingEnabled = true,
    hideDraggerInSuperBrief = false,
    minimizeToSuperBrief = false,
    shouldCaptureFocus = true,
    hasSolidDragger = true,
    briefViewContentHeight = UDim.new(0.5, 0),
    fullViewContentHeight = if u145 then nil else UDim.new(1, 0),
    elasticBehavior = Enum.ElasticBehavior.Always,
}
u181.defaultProps = v1

function u181.init(a1)
    -- Line: 139
    -- upvalues: UserGameSettings (val), Hidden (val), getInputGroup (val), UserInputService (val), Roact (val)
    -- upvalues: UIBlox (val), Closed (val), SuperBrief (val), Brief (val), Full (val), u145 (val)
    -- upvalues: switchAccountScrimError (val), u100 (val), u151 (val), FFlagPeekViewFixFullHeightLayoutRace (val)
    -- upvalues: FFlagPeekViewFixBriefHeightLayoutRace (val), u135 (val), GetFFlagPreventSuperBriefPeekViewClose (val)
    -- upvalues: PeekViewState (val), InputTypeConstants (val), peekViewDismissedEvent (val), Extended (val)
    -- upvalues: ArgCheck (val), RunService (val), u170 (val), GuiService (val)
    a1.isMounted = false
    a1.isTouched = false
    a1.isInGoToState = false
    a1.useReducedMotion = UserGameSettings.ReducedMotion
    a1.viewType = Hidden

    a1:setState({
        scrollableViewType = false,
        absoluteWindowSizeX = 0,
        absoluteWindowSizeY = 0,
        canvasGroupTransparency = 0,
        lastInputGroup = getInputGroup(UserInputService:GetLastInputType()),
    })

    a1.containerFrameRef = Roact.createRef()
    a1.clipFrameRef = Roact.createRef()
    a1.shadowRef = Roact.createRef()
    a1.fillingAreaRef = Roact.createRef()
    a1.swipeScrollingFrameRef = Roact.createRef()
    a1.bottomContainerRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(0)
    a1.transitionPercent = v1
    a1.setTransitionPercent = v2

    function a1.onAbsoluteWindowSizeChanged(a1_2) -- Line: 165; upvalues: a1 (val)
        if a1_2.AbsoluteWindowSize.X ~= a1.state.absoluteWindowSizeX
            or a1_2.AbsoluteWindowSize.Y ~= a1.state.absoluteWindowSizeY then
            a1:setState({
                absoluteWindowSizeX = a1_2.AbsoluteWindowSize.X,
                absoluteWindowSizeY = a1_2.AbsoluteWindowSize.Y,
            })
        end
    end

    function a1.withStyle(a1_2) -- Line: 177; upvalues: a1 (val), UIBlox (upval)
        if a1.props.withNewThemeProvider then
            return UIBlox.Style.withStyle(a1_2)
        end

        return a1_2({
            Theme = {
                BackgroundDefault = {Transparency = 0, Color = Color3.fromRGB(35, 37, 39)},
                UIEmphasis = {Transparency = 0.7, Color = Color3.fromRGB(255, 255, 255)},
                DropShadow = {Transparency = 0, Color = Color3.fromRGB(0, 0, 0)},
            },
            Settings = {ReducedMotion = false},
        })
    end

    function a1.inputBeganCallback(a1_2) -- Line: 203; upvalues: a1 (val)
        if not a1.isMounted or a1_2.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        a1.isTouched = true
    end

    function a1.inputEndedCallback(a1_2) -- Line: 215; upvalues: a1 (val)
        if not a1.isMounted or a1_2.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        a1.isTouched = false
        a1.checkGoTo()
    end

    function a1.getViewSize(a1_2)
        -- Line: 228
        -- upvalues: Hidden (upval), Closed (upval), SuperBrief (upval), a1 (val), Brief (upval), Full (upval)
        if a1_2 == Hidden or a1_2 == Closed then
            return UDim.new(0, 0)
        end

        if a1_2 == SuperBrief then
            if not a1.props.superBriefViewContentHeight then
                return UDim.new(0, 0)
            end

            local superBriefViewContentHeight = a1.props.superBriefViewContentHeight

            return UDim.new(superBriefViewContentHeight.Scale, superBriefViewContentHeight.Offset + 25)
        end

        if a1_2 == Brief then
            local briefViewContentHeight = a1.props.briefViewContentHeight
            return UDim.new(briefViewContentHeight.Scale, briefViewContentHeight.Offset + 25)
        end

        if a1_2 == Full then
            return a1.props.fullViewContentHeight
        end

        return nil
    end

    function a1.hasNilRefs() -- Line: 253; upvalues: u145 (upval), a1 (val)
        local current = if not u145 then
            a1.swipeScrollingFrameRef.current
        else
            a1.props.swipeScrollingFrameRef.current
        local current_2 = if not u145 then
            a1.containerFrameRef.current
        else
            a1.props.containerFrameRef.current
        local current_3 = a1.clipFrameRef.current
        local current_4 = a1.shadowRef.current
        local current_5 = a1.fillingAreaRef.current

        return not (current and current_2 and current_3 and current_4 and current_5)
    end

    function a1.reportRefStatus(a1, a2, a3, a4, a5, a6)
        -- Line: 267
        -- upvalues: switchAccountScrimError (upval), u100 (upval)
        switchAccountScrimError(
            u100,
            "switchAccountScrimError",
            {
                callSite = a1,
                swipeScrollingFrame = if not a2 then "nil" else "true",
                containerFrame = if not a3 then "nil" else "true",
                clipFrame = if not a4 then "nil" else "true",
                shadow = if not a5 then "nil" else "true",
                fillingArea = if not a6 then "nil" else "true",
            }
        )
    end

    function a1.reconcileRbxInstances(a1_2) -- Line: 279; upvalues: u145 (upval), a1 (val); types: a1_2: string?
        local current = if not u145 then
            a1.swipeScrollingFrameRef.current
        else
            a1.props.swipeScrollingFrameRef.current
        local Y = current and current.CanvasPosition.Y or 0
        local current_2 = if not u145 then
            a1.containerFrameRef.current
        else
            a1.props.containerFrameRef.current
        local current_3 = a1.clipFrameRef.current
        local current_4 = a1.shadowRef.current
        local current_5 = a1.fillingAreaRef.current

        if a1.hasNilRefs() then
            a1.reportRefStatus(a1_2, current, current_2, current_3, current_4, current_5)
            return
        end

        local X = current_2.AbsoluteSize.X
        local Y_2 = current_2.AbsoluteSize.Y
        current_3.Size = UDim2.new(0, X, 0, Y)
        current_4.Size = UDim2.new(0, X, 0, 36)
        current_3.Position = UDim2.new(0, 0, 1, -Y)
        current_4.Position = UDim2.new(0, 0, 1, -Y - 30)
        current.Size = UDim2.new(0, X, 0, Y_2)
        current.Position = UDim2.new(0, 0, 0, -(Y_2 - Y))
        current_5.Size = UDim2.new(0, X, 0, Y_2)
        local current_6 = a1.bottomContainerRef.current

        if current_6 then
            local bottomDockedContainerHeight = a1.props.bottomDockedContainerHeight
            local Y_3 = current_3.AbsoluteSize.Y

            if not (25 + bottomDockedContainerHeight < Y_3) then
                current_6.Active = false
                current_6.Position = UDim2.new(0, 0, 1, -current_3.AbsoluteSize.Y + 25)
            else
                current_6.Active = true
                current_6.Position = UDim2.new(0, 0, 1, -bottomDockedContainerHeight)
            end
        end

        a1.transitionCallbacks()

        if a1.props.peekHeaderPositionYChange then
            a1.props.peekHeaderPositionYChange(Y)
        end
    end

    function a1.updateSwipeScrollingFrame() -- Line: 329; upvalues: a1 (val), u145 (upval)
        local v1 = a1.getViewSize(a1.viewType)
        local v2 = if not u145 then
            a1.containerFrameRef.current and a1.swipeScrollingFrameRef.current
        else
            a1.props.containerFrameRef.current
                and a1.props.swipeScrollingFrameRef.current

        if v1 and v2 then
            local current_3 = if not u145 then
                a1.containerFrameRef.current
            else
                a1.props.containerFrameRef.current
            local Y = current_3.AbsoluteSize.Y
            local current_4 = if not u145 then
                a1.swipeScrollingFrameRef.current
            else
                a1.props.swipeScrollingFrameRef.current
            local v3 = Y * v1.Scale + v1.Offset

            if current_4.CanvasPosition.Y ~= v3 then
                current_4.CanvasPosition = Vector2.new(0, v3)

                if a1.props.peekHeaderPositionYChange then
                    a1.props.peekHeaderPositionYChange(v3)
                end
            end
        end
    end

    function a1.onContainerFrameAbsoluteSizeChanged() -- Line: 358; upvalues: a1 (val), u151 (upval), Hidden (upval)
        if not a1.isMounted then
            return
        end

        a1.reconcileRbxInstances("onContainerFrameAbsoluteSizeChanged")

        if not u151 then
            a1.updateSwipeScrollingFrame()
            return
        end

        if a1:isAnimating() and a1.viewType == Hidden then
            return
        end

        a1.updateSwipeScrollingFrame()
    end

    if FFlagPeekViewFixFullHeightLayoutRace then
        function a1.reapplyFullViewHeight() -- Line: 374; upvalues: u145 (upval), a1 (val)
            local current = if not u145 then
                a1.swipeScrollingFrameRef.current
            else
                a1.props.swipeScrollingFrameRef.current
            local current_2 = if not u145 then
                a1.containerFrameRef.current
            else
                a1.props.containerFrameRef.current

            if current and current_2 then
                local v1 = current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y
                local v2 = math.min(if not u145 then a1.getFullViewY() else a1.props.getFullViewY(), v1)

                if current.CanvasPosition.Y < v2 then
                    current.CanvasPosition = Vector2.new(0, v2)
                end
            end
        end
    end

    if FFlagPeekViewFixBriefHeightLayoutRace or FFlagPeekViewFixFullHeightLayoutRace then
        function a1.onAbsoluteCanvasSizeChanged()
            -- Line: 405
            -- upvalues: a1 (val), FFlagPeekViewFixFullHeightLayoutRace (upval), Full (upval)
            -- upvalues: FFlagPeekViewFixBriefHeightLayoutRace (upval), Brief (upval), SuperBrief (upval), u145 (upval)
            if a1.isMounted and not a1:isAnimating() and not a1.isTouched then
                if FFlagPeekViewFixFullHeightLayoutRace then
                    if a1.viewType == Full then
                        a1.reapplyFullViewHeight()
                        return
                    end

                    if not FFlagPeekViewFixBriefHeightLayoutRace then
                        return
                    end
                end

                if a1.viewType ~= Brief and a1.viewType ~= SuperBrief then
                    return
                end

                local v1 = a1.getViewSize(a1.viewType)

                if not v1 then
                    return
                end

                local current = if not u145 then
                    a1.swipeScrollingFrameRef.current
                else
                    a1.props.swipeScrollingFrameRef.current
                local current_2 = if not u145 then
                    a1.containerFrameRef.current
                else
                    a1.props.containerFrameRef.current

                if current and current_2 then
                    local v2 = current_2.AbsoluteSize.Y * v1.Scale + v1.Offset
                    local v3 = current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y

                    if current.CanvasPosition.Y < v2 and v2 <= v3 then
                        current.CanvasPosition = Vector2.new(0, v2)
                    end
                end
            end
        end
    end

    function a1.onSwipeScrollingFrameCanvasPositionChanged()
        -- Line: 444
        -- upvalues: a1 (val), u145 (upval), u135 (upval), GetFFlagPreventSuperBriefPeekViewClose (upval)
        -- upvalues: PeekViewState (upval), InputTypeConstants (upval)
        if not a1.isMounted then
            return
        end

        local current = if not u145 then
            a1.swipeScrollingFrameRef.current
        else
            a1.props.swipeScrollingFrameRef.current
        local Y = current.CanvasPosition.Y

        if Y ~= math.floor(Y) then
            if not u135 then
                if not GetFFlagPreventSuperBriefPeekViewClose() then
                    current.CanvasPosition = Vector2.new(0, (math.floor(Y + 0.5)))
                else
                    local v1 = math.floor(Y + 0.5)

                    if a1.viewType == PeekViewState.SuperBrief
                        and a1.props.minimizeToSuperBrief then
                        local v2 = a1.getSuperBriefViewY()

                        if v2 ~= nil and v1 ~= nil and v1 < v2 then
                            v1 = v2
                        end
                    end

                    current.CanvasPosition = Vector2.new(0, v1)
                end
            end

            if a1.props.peekHeaderPositionYChange then
                a1.props.peekHeaderPositionYChange(Y)
            end

            if not u135 then
                return
            end
        end

        a1.reconcileRbxInstances("onSwipeScrollingFrameCanvasPositionChanged")

        if a1.state.lastInputGroup ~= InputTypeConstants.Gamepad then
            a1.checkGoTo()
        end
    end

    function a1.getBriefViewY() -- Line: 493; upvalues: u145 (upval), a1 (val)
        local Y = if not u145 then
            a1.containerFrameRef.current.AbsoluteSize.Y
        else
            a1.props.containerFrameRef.current.AbsoluteSize.Y
        local briefViewContentHeight = a1.props.briefViewContentHeight

        return Y * briefViewContentHeight.Scale + briefViewContentHeight.Offset + 25
    end

    function a1.getSuperBriefViewY() -- Line: 501; upvalues: u145 (upval), a1 (val)
        local Y, superBriefViewContentHeight

        if u145 then
            if a1.props.superBriefViewContentHeight and a1.props.containerFrameRef:getValue() then
                Y = if not u145 then
                    a1.containerFrameRef:getValue().AbsoluteSize.Y
                else
                    a1.props.containerFrameRef:getValue().AbsoluteSize.Y
                superBriefViewContentHeight = a1.props.superBriefViewContentHeight

                return Y * superBriefViewContentHeight.Scale + superBriefViewContentHeight.Offset
                    + 25
            end

            return nil
        end

        if a1.props.superBriefViewContentHeight and a1.containerFrameRef:getValue() then
            Y = if not u145 then
                a1.containerFrameRef:getValue().AbsoluteSize.Y
            else
                a1.props.containerFrameRef:getValue().AbsoluteSize.Y
            superBriefViewContentHeight = a1.props.superBriefViewContentHeight

            return Y * superBriefViewContentHeight.Scale + superBriefViewContentHeight.Offset + 25
        end

        return nil
    end

    function a1.getFullViewY() -- Line: 519; upvalues: a1 (val)
        return a1.containerFrameRef.current.AbsoluteSize.Y
            * a1.props.fullViewContentHeight.Scale
            + a1.props.fullViewContentHeight.Offset
    end

    function a1.transitionCallbacks() -- Line: 524; upvalues: a1 (val), u145 (upval)
        local briefToFullTransitionPercent = a1.props.briefToFullTransitionPercent
        local current = if not u145 then
            a1.swipeScrollingFrameRef.current
        else
            a1.props.swipeScrollingFrameRef.current
        local Y = current.CanvasPosition.Y
        local v1 = a1.getBriefViewY()
        local v2 = if not u145 then a1.getFullViewY() else a1.props.getFullViewY()
        local v3 = v2 - v1
        local v4 = 0

        if not (v1 < Y) then
            if v2 < Y then
                v4 = 1
            end
        elseif Y <= v2 then
            v4 = (Y - v1) / v3
        elseif v2 < Y then
            v4 = 1
        end

        a1.setTransitionPercent(v4)

        if briefToFullTransitionPercent then
            briefToFullTransitionPercent(v4)
        end
    end

    function a1.checkGoTo()
        -- Line: 561
        -- upvalues: a1 (val), u145 (upval), PeekViewState (upval), FFlagPeekViewFixFullHeightLayoutRace (upval)
        -- upvalues: Full (upval)
        if a1.isInGoToState or a1.isTouched then
            return
        end

        local current = if not u145 then
            a1.swipeScrollingFrameRef.current
        else
            a1.props.swipeScrollingFrameRef.current

        if current
            and a1.state.absoluteWindowSizeX == 0
            and a1.state.absoluteWindowSizeY == 0 then
            return
        end

        local v1 = a1.getBriefViewY()
        local v2 = a1.getSuperBriefViewY()
        local v3 = if not u145 then a1.getFullViewY() else a1.props.getFullViewY()

        if v3 < v1 then
            return
        end

        if v2 and v1 < v2 then
            return
        end

        local v4 = current.AbsoluteWindowSize.Y + 25 + a1.props.bottomDockedContainerHeight
        local Y = current.AbsoluteCanvasSize.Y or current.CanvasSize.Y.Offset

        if Y < v4 then
            return
        end

        local Y_2 = current.ScrollVelocity.Y
        local v5 = Y_2 < 0
        local v6 = Y_2 > 0
        local Y_3 = current.CanvasPosition.Y
        local v7 = false

        if a1.viewType == PeekViewState.Brief then
            v7 = Y_3 == v1
        end

        local v8 = false

        if a1.viewType == PeekViewState.Full then
            v8 = Y_3 == v3
        end

        if not v7 and not v8 then
            if FFlagPeekViewFixFullHeightLayoutRace
                and a1.viewType == Full
                and Y_3 <= v1
                and current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y - 1 < Y_3 then
                return
            end

            if v3 < Y_3 then
                a1:handleCurYAboveFullViewY(v5)
                return
            end

            if v1 < Y_3 and Y_3 <= v3 then
                a1:handleCurYFromBriefToFull(Y_3, Y_2, v5, v6)
                return
            end

            if not v2 then
                if Y_3 <= v1 then
                    a1:handleCurYFromClosedToBrief(Y_3, v6, v5)
                end

                return
            end

            if v2 < Y_3 and Y_3 <= v1 then
                a1:handleCurYFromSuperBriefToBrief(Y_3, v2, Y_2, v5, v6)
                return
            end

            if not (Y_3 <= v2) then
                return
            end

            a1:handleCurYFromClosedToSuperBrief(Y_3, v2, Y_2, v6, v5)

            return
        end

        if Y_2 == 0 then
            return
        end

        if FFlagPeekViewFixFullHeightLayoutRace
            and a1.viewType == Full
            and Y_3 <= v1
            and current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y - 1 < Y_3 then
            return
        end

        if v3 < Y_3 then
            a1:handleCurYAboveFullViewY(v5)
            return
        end

        if v1 < Y_3 and Y_3 <= v3 then
            a1:handleCurYFromBriefToFull(Y_3, Y_2, v5, v6)
            return
        end

        if not v2 then
            if Y_3 <= v1 then
                a1:handleCurYFromClosedToBrief(Y_3, v6, v5)
            end

            return
        end

        if v2 < Y_3 and Y_3 <= v1 then
            a1:handleCurYFromSuperBriefToBrief(Y_3, v2, Y_2, v5, v6)
            return
        end

        if not (Y_3 <= v2) then
            return
        end

        a1:handleCurYFromClosedToSuperBrief(Y_3, v2, Y_2, v6, v5)
    end

    function a1.onPeekHeaderActivated()
        -- Line: 657
        -- upvalues: a1 (val), Closed (upval), Brief (upval), Full (upval), SuperBrief (upval)
        -- upvalues: peekViewDismissedEvent (upval)
        if a1.viewType == Closed then
            a1.goTo(Brief)
            return
        end

        if a1.viewType == Brief then
            a1.goTo(Full)
            return
        end

        if a1.viewType == SuperBrief then
            a1.goTo(Brief)
            return
        end

        if a1.viewType == Full then
            if a1.props.peekHeaderClose then
                a1.goTo(
                    Closed,
                    nil,
                    nil,
                    {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.handleTap}
                )
                return
            end

            a1.goTo(Brief)
        end
    end

    function a1.setViewType(a1_2, a2) -- Line: 675; upvalues: a1 (val), Extended (upval), Full (upval)
        if a1.goToAnimationConnection then
            a1.goToAnimationConnection:disconnect()

            a1.goToAnimationConnection = nil
        end

        a1.isInGoToState = false
        a1.clipFrameRef.current.Active = false
        local viewType = a1.viewType

        if viewType ~= a1_2 then
            a1.viewType = a1_2
            local v1 = true

            if a1.viewType ~= Extended then
                v1 = a1.viewType == Full
            end

            a1:setState({scrollableViewType = v1})

            local viewStateChanged = a1.props.viewStateChanged

            if viewStateChanged then
                viewStateChanged(
                    a1_2,
                    viewType,
                    a2 or {}
                )
            end
        end

        a1.updateSwipeScrollingFrame()
    end

    function a1.goTo(a1_2, a2, a3, a4)
        -- Line: 703
        -- upvalues: a1 (val), ArgCheck (upval), u145 (upval), Full (upval), Closed (upval), RunService (upval)
        -- upvalues: Brief (upval), u170 (upval)
        if a1.viewType == a1_2
            or ArgCheck.isEqual(a1.isInGoToState, false, "self.isInGoToState")
            or ArgCheck.isEqual(a1.goToAnimationConnection, nil, "self.goToAnimationConnection") then
            return
        end

        a1.isInGoToState = true
        local v1 = if not u145 then
            a1.swipeScrollingFrameRef:getValue()
        else
            a1.props.swipeScrollingFrameRef:getValue()
        v1.ScrollVelocity = Vector2.new(0, 0)
        a1.clipFrameRef.current.Active = true

        if a2 == false then
            a1.setViewType(a1_2, a4)

            if a1_2 ~= Full then
                return
            end

            a1:adjustScrollingFramePosition()

            return
        end

        local u60 = tick()

        if not a3 then
            a1:setState({canvasGroupTransparency = if a1_2 ~= Closed then 0 else 1})

            a1.goToAnimationConnection = RunService.RenderStepped:Connect(function()
                -- Line: 738
                -- upvalues: a1 (upval), u60 (val), a1_2 (val), Brief (upval), u170 (upval), u145 (upval)
                -- upvalues: ArgCheck (upval), a4 (val), Full (upval)
                if not a1.isMounted then
                    return
                end

                local v1 = tick() - u60

                if a1_2 == Brief and not (u170 <= v1) then
                    return
                end

                local v2 = if not u145 then
                    a1.swipeScrollingFrameRef:getValue()
                else
                    a1.props.swipeScrollingFrameRef:getValue()
                v2.ScrollVelocity = Vector2.new(0, 0)
                local current = if not u145 then
                    a1.swipeScrollingFrameRef.current
                else
                    a1.props.swipeScrollingFrameRef.current
                local Y = if not u145 then
                    a1.containerFrameRef.current.AbsoluteSize.Y
                else
                    a1.props.containerFrameRef.current.AbsoluteSize.Y
                local v3 = ArgCheck.isNotNil(a1.getViewSize(a1_2), "self.goTo.viewSize")
                local v4 = Y * v3.Scale + v3.Offset

                if a1_2 == Brief then
                    v1 = v1 - u170
                end

                if not (v1 >= 0.35) then
                    local Y_2 = current.CanvasPosition.Y
                    current.CanvasPosition = Vector2.new(0, Y_2 + (v4 - Y_2) * math.sin(v1 * 2.468394227820552))

                    return
                end

                a1.setViewType(a1_2, a4)

                if a1_2 == Full then
                    a1:adjustScrollingFramePosition()
                end
            end)

            return
        end

        if a1_2 ~= Closed then
            a1.setViewType(a1_2, a4)

            if a1_2 == Full then
                a1:adjustScrollingFramePosition()
            end
        end

        a1:setState({canvasGroupTransparency = if a1_2 ~= Closed then 1 else 0})

        a1.goToAnimationConnection = RunService.RenderStepped:Connect(function()
            -- Line: 791
            -- upvalues: a1 (upval), a1_2 (val), Full (upval), u60 (val), Closed (upval), a4 (val)
            if not a1.isMounted then
                return
            end

            if a1_2 == Full then
                a1.updateSwipeScrollingFrame()
            end

            local v1 = tick() - u60

            if v1 >= 0.35 then
                a1:setState({canvasGroupTransparency = if a1_2 ~= Closed then 0 else 1})
                a1.setViewType(a1_2, a4)

                if a1_2 == Full then
                    a1:adjustScrollingFramePosition()
                end

                return
            end

            local v2 = a1
            local v3 = {}
            local v4 = if a1_2 ~= Closed then 1 - v1 / 0.35 else v1 / 0.35
            v3.canvasGroupTransparency = v4

            v2:setState(v3)
        end)
    end

    a1.selectedCoreObjectConnection = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):connect(function()
        -- Line: 825
        -- upvalues: u145 (upval), a1 (val), InputTypeConstants (upval)
        if not u145 then
            if a1.swipeScrollingFrameRef.current
                and a1.state.lastInputGroup == InputTypeConstants.Gamepad then
                a1:adjustScrollingFramePosition()
            end

            return
        end

        if a1.props.swipeScrollingFrameRef.current
            and a1.state.lastInputGroup == InputTypeConstants.Gamepad then
            a1:adjustScrollingFramePosition()
        end
    end)
end

function u181:handleCurYAboveFullViewY(a2) -- Line: 851; upvalues: Full (val), Extended (val)
    if self.viewType ~= Full and self.viewType ~= Extended then
        if a2 then
            self.goTo(Full)
            return
        end

        self.setViewType(Extended)

        return
    end

    if self.viewType == Full then
        self.setViewType(Extended)
    end
end

function u181:handleCurYFromBriefToFull(a2, a3, a4, a5)
    -- Line: 863
    -- upvalues: u145 (val), Full (val), Brief (val), Closed (val), peekViewDismissedEvent (val), Extended (val)
    local canDragFullViewToBrief = self.props.canDragFullViewToBrief
    local minimizeToSuperBrief = self.props.minimizeToSuperBrief
    local v1 = if not u145 then
        self.swipeScrollingFrameRef:getValue()
    else
        self.props.swipeScrollingFrameRef:getValue()
    local v2 = self.getBriefViewY()
    local v3 = if not u145 then self.getFullViewY() else self.props.getFullViewY()
    local v4 = v3 - v2

    if self.viewType ~= Full then
        if self.viewType == Extended then
            if a5 and not (a2 < v2 + v4 * 0.8) and not (a3 > -1) then
                return
            end

            self.goTo(Full)

            return
        end

        if not a4 and not (v2 + v4 * 0.2 < a2) then
            self.goTo(Brief)
            return
        end

        self.goTo(Full)

        return
    end

    if v1.AbsoluteCanvasSize.Y - v1.AbsoluteWindowSize.Y - 1 < a2 then
        return
    end

    if not a5 and not (a2 < v2 + v4 * 0.8) then
        return
    end

    local v5 = a5 and a3 > 500

    if not canDragFullViewToBrief then
        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )
        return
    end

    if v5 and not minimizeToSuperBrief then
        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )
        return
    end

    self.goTo(Brief)
end

function u181:handleCurYFromSuperBriefToBrief(a2, a3, a4, a5, a6)
    -- Line: 904
    -- upvalues: u145 (val), Full (val), SuperBrief (val), Closed (val), peekViewDismissedEvent (val), Brief (val)
    -- upvalues: Extended (val)
    local v1
    local canDragFullViewToBrief = self.props.canDragFullViewToBrief
    local minimizeToSuperBrief = self.props.minimizeToSuperBrief
    local v2 = if not u145 then self.getFullViewY() else self.props.getFullViewY()
    local v3 = v2 - a3

    if self.viewType == Full then
        if not a6 and not (a2 < a3 + v3 * 0.8) then
            self.goTo(Brief)
            return
        end

        v1 = a6 and a4 > 500

        if not canDragFullViewToBrief then
            self.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
            )
            return
        end

        if v1 and not minimizeToSuperBrief then
            self.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
            )
            return
        end

        self.goTo(SuperBrief)

        return
    end

    if self.viewType == Extended then
        if a6 and not (a2 < a3 + v3 * 0.8) and not (a4 > -1) then
            return
        end

        self.goTo(Brief)

        return
    end

    if not a5 and not (a3 + v3 * 0.2 < a2) then
        v1 = a6 and a4 > 500

        if not canDragFullViewToBrief then
            self.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
            )
            return
        end

        if v1 and not minimizeToSuperBrief then
            self.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
            )
            return
        end

        self.goTo(SuperBrief)

        return
    end

    self.goTo(Brief)
end

function u181:handleCurYFromClosedToSuperBrief(a2, a3, a4, a5, a6)
    -- Line: 942
    -- upvalues: SuperBrief (val), Closed (val), peekViewDismissedEvent (val)
    local v1 = a3 - 0
    local minimizeToSuperBrief = self.props.minimizeToSuperBrief

    if self.viewType == SuperBrief then
        if not a5 and not (a2 < v1 * 0.8) then
            self.goTo(SuperBrief)
            return
        end

        if not minimizeToSuperBrief then
            self.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
            )
            return
        end

        self.goTo(SuperBrief)

        return
    end

    if a5 and a4 > 500 then
        if minimizeToSuperBrief then
            self.goTo(SuperBrief)
            return
        end

        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )

        return
    end

    if not a6 and not (v1 * 0.8 < a2) and not minimizeToSuperBrief then
        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )
        return
    end

    self.goTo(SuperBrief)
end

function u181:handleCurYFromClosedToBrief(a2, a3, a4)
    -- Line: 965
    -- upvalues: Brief (val), Closed (val), peekViewDismissedEvent (val)
    local v1 = self.getBriefViewY() - 0

    if self.viewType == Brief then
        if not a3 and not (a2 < 0 + v1 * 0.8) then
            self.goTo(Brief)
            return
        end

        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )

        return
    end

    if not a4 and not (0 + v1 * 0.2 < a2) then
        self.goTo(
            Closed,
            nil,
            nil,
            {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.swipe}
        )
        return
    end

    self.goTo(Brief)
end

function u181:adjustScrollingFramePosition()
    -- Line: 988
    -- upvalues: GuiService (val), u145 (val), Extended (val), Full (val), ArgCheck (val)
    local SelectedCoreObject = GuiService.SelectedCoreObject

    if SelectedCoreObject
        and self.props.contentFrameRef
        and SelectedCoreObject:IsDescendantOf(self.props.contentFrameRef.current) then
        local current_2 = if not u145 then
            self.swipeScrollingFrameRef.current
        else
            self.props.swipeScrollingFrameRef.current

        if self.viewType ~= Extended and self.viewType ~= Full then
            current_2.CanvasPosition = Vector2.new(current_2.CanvasPosition.X, (ArgCheck.isNotNil(self.getViewSize(self.viewType), "self.adjustScrollingFramePosition.viewSize")).Offset)
            return
        end

        local v1 = SelectedCoreObject.AbsolutePosition.Y - self.props.topBarHeight
        local Y = SelectedCoreObject.AbsoluteSize.Y
        local Y_2 = current_2.AbsoluteWindowSize.Y
        local v2 = Y_2 - (v1 + Y)
        local Y_3 = current_2.CanvasPosition.Y

        if v2 < self.props.bottomDockedContainerHeight then
            Y_3 = Y_3 + self.props.bottomDockedContainerHeight - v2
        elseif v1 + Y + (Y_3 - Y_2) < Y_2 - self.props.bottomDockedContainerHeight then
            Y_3 = Y_2
        end

        current_2.CanvasPosition = Vector2.new(current_2.CanvasPosition.X, (math.max(0, (math.min(Y_3, (current_2.AbsoluteCanvasSize.Y or current_2.CanvasSize.Y.Offset) - current_2.AbsoluteWindowSize.Y)))))
    end
end

function u181:handleThumbstickInput(a2, a3) -- Line: 1035; upvalues: GamepadUtils (val)
    local Position = a2.Position
    local v1 = self.swipeScrollingFrameRef:getValue()

    if self.containerFrameRef:getValue() and v1 then
        local v2 = v1.CanvasPosition.Y
            + a3 * -GamepadUtils.normalizeStickByDeadzone(Position).Y * 1000

        if self.getFullViewY() < v2 then
            v1.CanvasPosition = Vector2.new(0, v2)
        end
    end
end

function u181:renderWithStyle(a2)
    -- Line: 1048
    -- upvalues: Roact (val), FFlagProfilePlatformNewProfileHeader (val), FFlagProfilePlatformPeekDraggerContrast (val)
    -- upvalues: u145 (val), SuperBrief (val), ImageSetLabel (val), u166 (val), Focusable (val), RoactGamepad (val)
    -- upvalues: FFlagPeekViewFixBriefHeightLayoutRace (val), FFlagPeekViewFixFullHeightLayoutRace (val), u165 (val)
    -- upvalues: Brief (val), Full (val), FocusNavigableSurfaceWrapper (val), FocusNavigationUtils (val)
    -- upvalues: ExternalEventConnection (val), UserInputService (val)
    local Color3_2, Transparency
    local v1 = self.props[Roact.Children]
    local bottomDockedContainerHeight = self.props.bottomDockedContainerHeight
    local bottomDockedContainerContent = self.props.bottomDockedContainerContent
    local thumbstickScrollEnabled = self.props.thumbstickScrollEnabled
        and self.state.scrollableViewType
    local Color = a2.Theme.BackgroundContrast.Color
    local v2 = FFlagProfilePlatformNewProfileHeader and not self.props.hasSolidDragger

    if not FFlagProfilePlatformPeekDraggerContrast then
        Color3_2 = a2.Theme.UIEmphasis.Color
        Transparency = a2.Theme.UIEmphasis.Transparency
    else
        local draggerImageStyle = self.props.draggerImageStyle
        Color3_2 = if not draggerImageStyle then
            a2.Theme.UIEmphasis.Color
        else
            draggerImageStyle.Color3
        Transparency = if not draggerImageStyle then
            a2.Theme.UIEmphasis.Transparency
        else
            draggerImageStyle.Transparency
    end

    local function getDraggerTransparency() -- Line: 1075; upvalues: u145 (upval), self (val), Transparency (ref)
        local current = if not u145 then
            self.swipeScrollingFrameRef.current
        else
            self.props.swipeScrollingFrameRef.current

        if not current then
            return Transparency
        end

        local Y = current.CanvasPosition.Y
        local v1 = self.getBriefViewY()
        local v2 = if not u145 then self.getFullViewY() else self.props.getFullViewY()
        local v3 = math.max(0, (math.min(1, (Y - v1) / (v2 - v1))))

        return Transparency + v3 * (1 - Transparency)
    end

    local v3 = if not v2 then Transparency else getDraggerTransparency()
    local createElement = Roact.createElement
    local v4 = {
        Text = "",
        LayoutOrder = 3,
        ZIndex = 3,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 25),
    }
    v4[Roact.Event.Activated] = self.onPeekHeaderActivated
    v4.Selectable = false
    local v5 = createElement(
        "TextButton",
        v4,
        {
            Dragger = if not self.props.hideDraggerInSuperBrief
                or self.props.peekViewState ~= SuperBrief then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Active = false,
                        Size = UDim2.new(0, 36, 0, 36),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Image = u166,
                        ImageColor3 = Color3_2,
                        ImageTransparency = v3,
                    }
                )
            else
                nil,
        }
    )
    local createElement_3 = Roact.createElement
    local Frame = Focusable.Frame
    local v6 = {BackgroundTransparency = 1, ClipsDescendants = true}
    v6[Roact.Ref] = self.clipFrameRef
    v6.restorePreviousChildFocus = true
    v6.inputBindings = if u145 or not thumbstickScrollEnabled then
        nil
    else
        {
            ScrollPeekView = RoactGamepad.Input.onStep(
                Enum.KeyCode.Thumbstick2,
                function(a1, a2) -- Line: 1126; upvalues: self (val)
                    self:handleThumbstickInput(a1, a2)
                end
            ),
        }
    local v7 = {}
    local createElement_4 = Roact.createElement
    local v8 = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Selectable = false,
        CanvasSize = UDim2.fromScale(1, 0),
        Active = true,
        BackgroundTransparency = 1,
        ZIndex = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        ClipsDescendants = false,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = self.props.elasticBehavior,
        ScrollingEnabled = self.props.isScrollingEnabled,
    }
    local Ref = Roact.Ref
    local swipeScrollingFrameRef = if not u145 then
        self.swipeScrollingFrameRef
    else
        self.props.swipeScrollingFrameRef
    v8[Ref] = swipeScrollingFrameRef
    v8[Roact.Change.CanvasPosition] = self.onSwipeScrollingFrameCanvasPositionChanged
    v8[Roact.Change.AbsoluteWindowSize] = self.onAbsoluteWindowSizeChanged
    local AbsoluteCanvasSize = Roact.Change.AbsoluteCanvasSize
    v8[AbsoluteCanvasSize] = if FFlagPeekViewFixBriefHeightLayoutRace then
        self.onAbsoluteCanvasSizeChanged
    else
        if not FFlagPeekViewFixFullHeightLayoutRace then nil else self.onAbsoluteCanvasSizeChanged
    local v9 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 0),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
    }
    local createElement_6 = Roact.createElement
    local v10 = {LayoutOrder = 1, BackgroundTransparency = 1, Active = false}
    v10[Roact.Ref] = self.fillingAreaRef
    v9.FillingArea = createElement_6("Frame", v10)
    local createElement_7 = Roact.createElement
    v10 = {LayoutOrder = 2, ZIndex = 1, Active = false, Size = UDim2.new(1, 0, 0, 0)}
    local v11 = {
        BackgroundImage = Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Active = false,
                Size = UDim2.new(1, 0, 0, 9999),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = u165,
                BackgroundColor3 = if not self.props.customBackground then
                    Color
                else
                    self.props.customBackground,
            }
        ),
    }
    v9.BackgroundFrame = createElement_7("Frame", v10, v11)
    v9.PeekHeader = if not FFlagProfilePlatformNewProfileHeader then
        v5
    else
        if self.props.hasSolidDragger then v5 else nil
    local createElement_9 = Roact.createElement
    local Frame_2 = Focusable.Frame
    v10 = {
        LayoutOrder = 4,
        ZIndex = 2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v10[Roact.Ref] = self.props.contentFrameRef
    v10.restorePreviousChildFocus = true

    function v10.onFocusGained() -- Line: 1201; upvalues: self (val), Brief (upval), Full (upval)
        if self.viewType == Brief and self.props.peekViewState ~= Full then
            self.goTo(Full)
        end
    end

    if not FFlagProfilePlatformNewProfileHeader or self.props.hasSolidDragger then
        v11 = v1
    else
        v11 = {PeekHeader = v5}
        v11.Content = Roact.createElement(
            "Frame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            v1
        )
    end

    v9.ContentFrame = createElement_9(Frame_2, v10, v11)
    local v12 = false

    if bottomDockedContainerHeight > 0 then
        v12 = Roact.createElement(
            "Frame",
            {
                LayoutOrder = 5,
                BackgroundTransparency = 1,
                Active = false,
                Size = UDim2.new(1, 0, 0, bottomDockedContainerHeight),
            }
        )
    end

    v9.BottomContainerPlaceHolder = v12
    v7.SwipeScrollingFrame = createElement_4("ScrollingFrame", v8, v9)
    local v13 = false

    if bottomDockedContainerHeight > 0 then
        local createElement_12 = Roact.createElement
        v8 = {
            Active = true,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, bottomDockedContainerHeight),
            BackgroundTransparency = 1,
        }
        v8[Roact.Ref] = self.bottomContainerRef
        v13 = createElement_12("Frame", v8, bottomDockedContainerContent)
    end

    v7.BottomContainer = v13
    local v14 = createElement_3(Frame, v6, v7)
    local createFragment = Roact.createFragment
    v6 = {}
    local createElement_13 = Roact.createElement
    local v15 = {ZIndex = 0, Visible = self.props.showDropShadow}
    v15[Roact.Ref] = self.shadowRef
    v6.DropShadowBackground = createElement_13(
        "Frame",
        v15,
        {
            UIGradient = Roact.createElement(
                "UIGradient",
                {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, a2.Theme.DropShadow.Color),
                        (ColorSequenceKeypoint.new(1, a2.Theme.DropShadow.Color)),
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        (NumberSequenceKeypoint.new(1, 0.7)),
                    }),
                }
            ),
        }
    )
    v6.ClipFrameContainer = if self.props.shouldCaptureFocus then
        Roact.createElement(
            FocusNavigableSurfaceWrapper,
            {
                isIsolated = true,
                surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PeekView,
            },
            {ClipFrame = v14}
        )
    else
        nil
    v6.ClipFrame = if self.props.shouldCaptureFocus then nil else v14
    v6.InputBegan = Roact.createElement(
        ExternalEventConnection,
        {event = UserInputService.InputBegan, callback = self.inputBeganCallback}
    )
    v6.InputEnded = Roact.createElement(
        ExternalEventConnection,
        {event = UserInputService.InputEnded, callback = self.inputEndedCallback}
    )

    return (createFragment(v6))
end

function u181.render(a1)
    -- Line: 1273
    -- upvalues: Roact (val), Scrim (val), u145 (val), Closed (val), peekViewDismissedEvent (val)
    return a1.withStyle(function(a1_2)
        -- Line: 1274
        -- upvalues: a1 (val), Roact (upval), Scrim (upval), u145 (upval), Closed (upval)
        -- upvalues: peekViewDismissedEvent (upval)
        local v1
        local v2 = if not a1.useReducedMotion then
            a1:renderWithStyle(a1_2)
        else
            Roact.createElement(
                "CanvasGroup",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    GroupTransparency = a1.state.canvasGroupTransparency,
                },
                {a1:renderWithStyle(a1_2)}
            )

        if not a1.props.hasScrim then
            local createElement_3 = Roact.createElement
            v1 = {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                ClipsDescendants = false,
            }
            local Ref_2 = Roact.Ref
            local containerFrameRef_2 = if not u145 then
                a1.containerFrameRef
            else
                a1.props.containerFrameRef
            v1[Ref_2] = containerFrameRef_2
            v1[Roact.Change.AbsoluteSize] = a1.onContainerFrameAbsoluteSizeChanged

            return createElement_3("Frame", v1, v2)
        end

        local createElement_2 = Roact.createElement
        local v3 = Scrim
        v1 = {}
        local Ref = Roact.Ref
        local containerFrameRef = if not u145 then
            a1.containerFrameRef
        else
            a1.props.containerFrameRef
        v1[Ref] = containerFrameRef

        function v1.onActivated() -- Line: 1290; upvalues: a1 (upval), Closed (upval), peekViewDismissedEvent (upval)
            if a1.isInGoToState then
                return
            end

            a1.goTo(
                Closed,
                nil,
                nil,
                {dismissMethod = peekViewDismissedEvent.dismissMethodEnum.scrimTap}
            )
        end

        v1.onSizeChanged = a1.onContainerFrameAbsoluteSizeChanged

        return createElement_2(v3, v1, v2)
    end)
end

function u181.didMount(a1)
    -- Line: 1315
    -- upvalues: Closed (val), GetFFlagEnablePeekViewStateOnMountParam (val), Full (val), Brief (val)
    -- upvalues: getInputGroup (val), UserInputService (val)
    a1.isMounted = true

    if a1.props.closeSignal then
        a1.closeSignalConnection = a1.props.closeSignal:connect(function()
            -- Line: 1319
            -- upvalues: a1 (val), Closed (upval)
            if not a1.isInGoToState then
                a1.goTo(Closed, true, a1.useReducedMotion)
            end
        end)
    end

    local hidden = a1.props.hidden
    local mountAsFullView = a1.props.mountAsFullView
    local mountAnimation = a1.props.mountAnimation
    local stateOnMount = if not GetFFlagEnablePeekViewStateOnMountParam() then
        nil
    else
        a1.props.stateOnMount

    if not hidden then
        if mountAsFullView then
            a1.goTo(Full, mountAnimation, a1.useReducedMotion)
        elseif stateOnMount == nil then
            a1.goTo(Brief, mountAnimation, a1.useReducedMotion)
        else
            a1.goTo(stateOnMount, mountAnimation, a1.useReducedMotion)
        end
    end

    a1:setState({lastInputGroup = getInputGroup(UserInputService:GetLastInputType())})

    UserInputService.LastInputTypeChanged:Connect(function(a1_2)
        -- Line: 1347
        -- upvalues: a1 (val), getInputGroup (upval)
        a1:setState({lastInputGroup = getInputGroup(a1_2)})
    end)
end

function u181:isAnimating() -- Line: 1352
    return self.goToAnimationConnection ~= nil
end

function u181.didUpdate(a1, a2, a3) -- Line: 1356; upvalues: Hidden (val), Brief (val), Extended (val)
    if a3.absoluteWindowSizeX ~= a1.state.absoluteWindowSizeX
        or a3.absoluteWindowSizeY ~= a1.state.absoluteWindowSizeY then
        a1.reconcileRbxInstances("didUpdate")

        if not a1:isAnimating() then
            a1.updateSwipeScrollingFrame()
        end
    end

    if a2.bottomDockedContainerHeight ~= a1.props.bottomDockedContainerHeight then
        a1.onContainerFrameAbsoluteSizeChanged()
    end

    if a2.briefViewContentHeight ~= a1.props.briefViewContentHeight and not a1:isAnimating() then
        a1.updateSwipeScrollingFrame()
    end

    if a2.hidden ~= false then
        if a2.hidden == true and a1.props.hidden == false then
            a1.goTo(Brief)
        end
    elseif a1.props.hidden == true then
        a1.goTo(Hidden)
    elseif a2.hidden == true and a1.props.hidden == false then
        a1.goTo(Brief)
    end

    local peekViewState = a1.props.peekViewState
    local isInGoToState = a1.isInGoToState

    if peekViewState ~= a2.peekViewState
        and a1.viewType == a2.peekViewState
        and peekViewState ~= Extended
        and not isInGoToState then
        a1.goTo(a1.props.peekViewState)
    end
end

function u181.willUnmount(a1) -- Line: 1403
    a1.isMounted = false

    if a1.closeSignalConnection then
        a1.closeSignalConnection:disconnect()

        a1.closeSignalConnection = nil
    end

    if a1.goToAnimationConnection then
        a1.goToAnimationConnection:disconnect()

        a1.goToAnimationConnection = nil
    end

    if a1.selectedCoreObjectConnection then
        a1.selectedCoreObjectConnection:disconnect()

        a1.selectedCoreObjectConnection = nil
    end
end

local v2 = u181
u181 = (RoactRodux.connect(
    function(a1, a2) -- Line: 1422
        return {topBarHeight = a1.TopBar and a1.TopBar.topBarHeight or 0}
    end,
    nil
)(v2))

if u145 then
    return function(a1)
        -- Line: 1428
        -- upvalues: React (val), GamepadUtils (val), usePeekViewFocusNavigationBindings (val), u181 (ref), Cryo (val)
        local scrollingFrameRef = React.useRef(nil)

        if a1.scrollingFrameRef then
            scrollingFrameRef = a1.scrollingFrameRef
        end

        local u10 = React.useRef(nil)
        local fullViewContentHeight = if not a1.fullViewContentHeight then
            UDim.new(1, 0)
        else
            a1.fullViewContentHeight
        local v1 = {fullViewContentHeight, u10}
        local u28 = React.useCallback(
            function() -- Line: 1442; upvalues: u10 (val), fullViewContentHeight (ref)
                return u10.current.AbsoluteSize.Y * fullViewContentHeight.Scale
                    + fullViewContentHeight.Offset
            end,
            v1
        )
        local v2 = {u28, scrollingFrameRef, u10}

        usePeekViewFocusNavigationBindings(
            (React.useCallback(
                function(a1, a2)
                    -- Line: 1447
                    -- upvalues: scrollingFrameRef (ref), u10 (val), GamepadUtils (upval), u28 (val)
                    -- types: a1: userdata, a2: number
                    local Position = a1.Position
                    local v1 = scrollingFrameRef:getValue()

                    if u10:getValue() and v1 then
                        local v2 = v1.CanvasPosition.Y
                            + a2 * -GamepadUtils.normalizeStickByDeadzone(Position).Y * 1000

                        if u28() < v2 then
                            v1.CanvasPosition = Vector2.new(0, v2)
                        end
                    end
                end,
                v2
            ))
        )

        return (React.createElement(
            u181,
            (Cryo.Dictionary.join(
                a1,
                {
                    swipeScrollingFrameRef = scrollingFrameRef,
                    containerFrameRef = u10,
                    fullViewContentHeight = fullViewContentHeight,
                    getFullViewY = u28,
                }
            ))
        ))
    end
end

return u181