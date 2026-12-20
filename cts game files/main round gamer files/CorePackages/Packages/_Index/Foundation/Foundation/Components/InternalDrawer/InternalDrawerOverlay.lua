-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.InternalDrawerOverlay
-- Decompile time: 15.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactRoblox = require(Parent.ReactRoblox)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local Backdrop = require(Foundation.Components.Backdrop)
local Constants = require(Foundation.Constants)
local OnCloseCallbackReason = require(Foundation.Enums.OnCloseCallbackReason)
local ElevationOwnerScope = require(Foundation.Providers.Elevation.ElevationProvider).ElevationOwnerScope
local InternalDrawerDismissSwipe = require(script.Parent.InternalDrawerDismissSwipe)
local ScrollView = require(Foundation.Components.ScrollView)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local View = require(Foundation.Components.View)
local drawerMotion = require(script.Parent.drawerMotion)
local useInternalDrawerVariants = require(script.Parent.useInternalDrawerVariants)
local useOverlay = require(Foundation.Providers.Overlay.useOverlay)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useSurfaceWidth = require(script.Parent.useSurfaceWidth)
local useTokens = require(Foundation.Providers.Style.useTokens)
local InternalDrawerBackdrop = require(Foundation.Enums.InternalDrawerBackdrop)
local InternalDrawerOpenPhase = require(Foundation.Enums.InternalDrawerOpenPhase)
local InternalDrawerShadow = require(Foundation.Enums.InternalDrawerShadow)
local InternalDrawerSide = require(Foundation.Enums.InternalDrawerSide)

require(script.Parent.Types)

local function assignForwardedRef(a1, a2) -- Line: 39; types: a2: userdata?
    if typeof(a1) == "function" then
        a1(a2)
        return
    end

    if a1 ~= nil then
        a1.current = a2
    end
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 47
        -- upvalues: useOverlay (val), useTokens (val), useInternalDrawerVariants (val), InternalDrawerShadow (val)
        -- upvalues: usePreferences (val), useSurfaceWidth (val), InternalDrawerSide (val), React (val)
        -- upvalues: InternalDrawerOpenPhase (val), useAnimatedBinding (val), drawerMotion (val)
        -- upvalues: InternalDrawerBackdrop (val), OnCloseCallbackReason (val), ReactRoblox (val), View (val)
        -- upvalues: StateLayerAffordance (val), Dash (val), Constants (val), ElevationOwnerScope (val)
        -- upvalues: ScrollView (val), Backdrop (val), InternalDrawerDismissSwipe (val)
        local u121
        local v1 = useOverlay()
        local u5 = useTokens()
        local v2 = useInternalDrawerVariants(a1.layout, a1.side)
        local v3 = a1.shadow == InternalDrawerShadow.Overlay300
        local elevation = a1.elevation
        local reducedMotion = usePreferences().reducedMotion
        local surface = v2.surface
        local u23 = a1.outerBleed or 0
        local u28, v4 = useSurfaceWidth(a1.width, surface.margin, u23)
        local v5 = if not (u23 > 0) then
            nil
        else
            if a1.side ~= InternalDrawerSide.End then
                {left = UDim.new(0, u23)}
            else
                {right = UDim.new(0, u23)}
        local u49 = React.useRef(a1.isOpen)
        u49.current = a1.isOpen
        local u54 = React.useRef(nil)
        local v6 = React.useRef(nil)
        local v7 = React.useRef(nil)
        local v8 = {a2}
        local v9 = React.useCallback(
            function(a1) -- Line: 70; upvalues: u54 (val), a2 (val); types: a1: userdata?
                u54.current = a1

                if typeof(a2) == "function" then
                    a2(a1)
                    return
                end

                if a2 ~= nil then
                    a2.current = a1
                end
            end,
            v8
        )
        local u74 = React.useRef(true)
        local u78 = React.useRef(true)
        local u82 = React.useRef(0)
        local u86 = React.useRef(1)
        local u90 = React.useRef(false)
        local u94 = React.useRef(a1.onExited)
        u94.current = a1.onExited
        local u99 = React.useRef(a1.onOpenComplete)
        u99.current = a1.onOpenComplete
        local u104 = React.useRef(false)
        local u110 = false

        if a1.openPhase == InternalDrawerOpenPhase.Pressed then
            u110 = not a1.isOpen
        end

        if a1.openPhase == InternalDrawerOpenPhase.Dragging then
            u121 = not a1.isOpen
        else
            u121 = false

            if a1.openPhase == InternalDrawerOpenPhase.Requested then
                u121 = not a1.isOpen
            end
        end

        u104.current = u121 or u110

        local function notifySettled()
            -- Line: 91
            -- upvalues: u49 (val), u104 (val), u74 (val), u78 (val), u94 (val), u90 (val), u82 (val), u86 (val)
            -- upvalues: u99 (val)
            if not u49.current and not u104.current and u74.current and u78.current then
                u94.current()
                return
            end

            if u90.current
                and u74.current
                and u78.current
                and u82.current == 1
                and u86.current == 0 then
                u90.current = false
                local current = u99.current

                if current then
                    current()
                end
            end
        end

        local u158, u159 = useAnimatedBinding(
            0,
            function(a1) -- Line: 114; upvalues: u82 (val), u74 (val), notifySettled (val); types: a1: number
                u82.current = a1
                u74.current = true

                notifySettled()
            end
        )
        local u163, u164 = useAnimatedBinding(
            1,
            function(a1) -- Line: 119; upvalues: u86 (val), u78 (val), notifySettled (val); types: a1: number
                u86.current = a1
                u78.current = true

                notifySettled()
            end
        )
        local drag = a1.drag
        local setDrag = a1.setDrag
        local v10 = {u158, u163, u159, u164, drag, setDrag}
        local u178 = React.useMemo(
            function()
                -- Line: 129
                -- upvalues: u158 (val), u163 (val), u159 (val), u164 (val), drag (val), setDrag (val)
                return {
                    panelProgress = u158,
                    backdropTransparency = u163,
                    setPanelGoal = u159,
                    setBackdropGoal = u164,
                    drag = drag,
                    setDrag = setDrag,
                }
            end,
            v10
        )
        local v11 = {u158, drag}
        local u185 = React.useMemo(
            function() -- Line: 140; upvalues: React (upval), u158 (val), drag (val)
                return React.joinBindings({animated = u158, dragged = drag}):map(function(a1)
                    -- Line: 142
                    -- types: a1: table
                    if a1.dragged ~= nil then
                        return a1.dragged
                    end

                    return a1.animated
                end)
            end,
            v11
        )
        local v12 = {u163, drag}
        v10 = React.useMemo(
            function() -- Line: 146; upvalues: React (upval), u163 (val), drag (val)
                return React.joinBindings({animated = u163, dragged = drag}):map(function(a1)
                    -- Line: 148
                    -- types: a1: table
                    if a1.dragged ~= nil then
                        return 1 - a1.dragged
                    end

                    return a1.animated
                end)
            end,
            v12
        )
        local useEffect = React.useEffect
        local v13 = {a1.isOpen, u121, u110, reducedMotion}

        useEffect(
            function()
                -- Line: 154
                -- upvalues: u121 (val), drawerMotion (upval), u178 (val), u110 (val), u74 (val), u78 (val), u90 (val)
                -- upvalues: a1 (val), u99 (val), u5 (val), reducedMotion (val)
                if u121 then
                    drawerMotion.hold(u178)
                    return
                end

                if u110 then
                    return
                end

                u74.current = false
                u78.current = false
                local isOpen = a1.isOpen and u99.current ~= nil
                u90.current = isOpen

                drawerMotion.animate(u178, a1.isOpen, u5, reducedMotion)
            end,
            v13
        )

        local useCallback_2 = React.useCallback
        v13 = {a1.backdrop, a1.onRequestClose}
        v11 = useCallback_2(
            function()
                -- Line: 170
                -- upvalues: a1 (val), InternalDrawerBackdrop (upval), u49 (val), OnCloseCallbackReason (upval)
                if a1.backdrop == InternalDrawerBackdrop.Dismissible and u49.current then
                    a1.onRequestClose(OnCloseCallbackReason.BackdropClick)
                end
            end,
            v13
        )
        v12 = UDim2.new(0, u28 + u23, 1, -surface.margin * 2)
        local side = a1.side
        local v14 = {u185, side, u28, u23, surface}
        local v15 = React.useMemo(
            function()
                -- Line: 178
                -- upvalues: u185 (val), u23 (val), side (val), InternalDrawerSide (upval), u28 (val), surface (val)
                return u185:map(function(a1)
                    -- Line: 179
                    -- upvalues: u23 (upval), side (upval), InternalDrawerSide (upval), u28 (upval), surface (upval)
                    -- types: a1: number
                    local v1
                    local v2 = (1 - a1) * u23

                    if side ~= InternalDrawerSide.End then
                        local v3 = (1 - a1) * u28
                        v1 = surface.openOffsetSign * surface.margin * a1
                            + surface.hiddenOffsetSign * (v3 + u23 + v2)
                    else
                        v1 = -a1 * (u28 + surface.margin) + v2
                    end

                    return UDim2.new(surface.anchorScaleX, v1, 0, surface.margin)
                end)
            end,
            v14
        )
        local v16 = v1

        if v16 then
            local createPortal = ReactRoblox.createPortal
            local createElement = React.createElement
            local v17 = {
                tag = "size-full",
                Visible = a1.openPhase ~= InternalDrawerOpenPhase.Pressed,
                ZIndex = elevation.zIndex,
            }
            v17.testId = ("%*--container"):format(a1.testId)
            local v18 = {}
            local createElement_2 = React.createElement
            local v19 = {ClipsDescendants = true, Size = v12, Position = v15}
            v19.ZIndex = if not v3 then 2 else 3
            v19.stateLayer = {affordance = StateLayerAffordance.None}
            v19.onActivated = Dash.noop
            v19.selection = Constants.MODAL.DISABLE_SELECTION
            v19.selectionGroup = Constants.MODAL.TRAP_FOCUS
            v19.tag = ("%* %*"):format(surface.tag, a1.backgroundColor)
            v19.ref = if a1.swipeToDismiss == nil then a2 else v9
            v19.testId = a1.testId
            local v20 = {}
            local createElement_3 = React.createElement
            local v21 = {tag = "col size-full", padding = v5}
            v21.testId = ("%*--column"):format(a1.testId)
            local createElement_4 = React.createElement
            local v22 = {
                Header = if a1.header == nil then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "col size-full-0 auto-y",
                            testId = ("%*--header"):format(a1.testId),
                        },
                        a1.header
                    ),
            }
            local v23 = if a1.scrolls ~= false then
                React.createElement(
                    ScrollView,
                    {
                        LayoutOrder = 2,
                        tag = "fill size-full-0",
                        selection = {Selectable = false},
                        scroll = {
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.fromScale(1, 0),
                            ScrollingDirection = Enum.ScrollingDirection.Y,
                            scrollBarVisibility = a1.scrollBarVisibility,
                        },
                        scrollingFrameRef = if a1.swipeToDismiss == nil then nil else v7,
                        testId = ("%*--body"):format(a1.testId),
                    },
                    {
                        Children = React.createElement(
                            View,
                            {
                                tag = "col size-full-0 auto-y",
                                testId = ("%*--body-content"):format(a1.testId),
                            },
                            a1.children
                        ),
                    }
                )
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "fill size-full-0",
                        testId = ("%*--body"):format(a1.testId),
                    },
                    a1.children
                )
            v22.Body = v23
            v22.Footer = if a1.footer == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 3,
                        tag = "col size-full-0 auto-y",
                        testId = ("%*--footer"):format(a1.testId),
                    },
                    a1.footer
                )
            v20.Content = createElement_3(
                View,
                v21,
                createElement_4(
                    ElevationOwnerScope,
                    {owner = elevation},
                    v22
                )
            )
            v20.InnerEdge = if not v2.innerEdge.isVisible then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        Size = UDim2.new(0, v2.innerEdge.thickness, 1, 0),
                        backgroundStyle = v2.innerEdge.backgroundStyle,
                        tag = v2.innerEdge.tag,
                        testId = ("%*--inner-edge"):format(a1.testId),
                    }
                )
            v18.Surface = createElement_2(View, v19, v20)
            v18.Shadow = if not v3 then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        Size = v12,
                        Position = v15,
                        tag = v2.shadow.tag,
                        testId = ("%*--shadow"):format(a1.testId),
                    }
                )
            v18.Backdrop = React.createElement(
                Backdrop,
                {
                    ZIndex = 1,
                    transparency = v10,
                    onActivated = v11,
                    ref = if a1.swipeToDismiss == nil then nil else v6,
                    testId = ("%*--backdrop"):format(a1.testId),
                }
            )
            v18.Swipe = if a1.swipeToDismiss == nil then
                nil
            else
                React.createElement(
                    InternalDrawerDismissSwipe,
                    {
                        config = a1.swipeToDismiss,
                        panelRef = u54,
                        backdropRef = v6,
                        scrollingFrameRef = v7,
                        travel = v4,
                        side = a1.side,
                        isOpen = a1.isOpen,
                        motion = u178,
                        onRequestClose = a1.onRequestClose,
                        testId = a1.testId,
                    }
                )
            v16 = createPortal(createElement(View, v17, v18), v1)
        end

        return v16
    end)
)