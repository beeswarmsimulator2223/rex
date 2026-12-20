-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.InternalDrawerDismissSwipe
-- Decompile time: 3.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)

require(Foundation.Enums.InternalDrawerSide)
require(script.Parent.Types)

local OnCloseCallbackReason = require(Foundation.Enums.OnCloseCallbackReason)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local View = require(Foundation.Components.View)
local dismissSwipeHandlers = require(script.Parent.dismissSwipeHandlers)
local drawerMotion = require(script.Parent.drawerMotion)
local swipeMath = require(script.Parent.swipeMath)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useSwipeSession = require(script.Parent.useSwipeSession)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), usePreferences (val), React (val), swipeMath (val), drawerMotion (val)
    -- upvalues: OnCloseCallbackReason (val), useSwipeSession (val), dismissSwipeHandlers (val), View (val), Dash (val)
    -- upvalues: Constants (val), StateLayerAffordance (val)
    -- types: a1: table
    local u2 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local u9, u10 = React.useState(false)
    local u14 = React.useRef(nil)
    local v1, v2 = swipeMath.resolveThresholds(a1.config)
    local useCallback = React.useCallback
    local v3 = {a1.motion}
    local v4 = useCallback(
        function() -- Line: 47; upvalues: drawerMotion (upval), a1 (val)
            drawerMotion.hold(a1.motion)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.motion, a1.onRequestClose, u2, reducedMotion}
    local v6 = useCallback_2(
        function(a1_2)
            -- Line: 51
            -- upvalues: a1 (val), OnCloseCallbackReason (upval), u10 (val), drawerMotion (upval), u2 (val)
            -- upvalues: reducedMotion (val)
            -- types: a1_2: boolean
            if not a1_2 then
                drawerMotion.animate(a1.motion, true, u2, reducedMotion)
                return
            end

            a1.onRequestClose(OnCloseCallbackReason.Swipe)
            u10(true)
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v7 = {a1.motion, a1.isOpen, u2, reducedMotion}

    useSwipeSession(
        {
            side = a1.side,
            travel = a1.travel,
            isOpen = a1.isOpen,
            distanceFraction = v1,
            velocityThreshold = v2,
            onClaim = v4,
            setDrag = a1.motion.setDrag,
            onRelease = v6,
            onCancel = useCallback_3(
                function() -- Line: 60; upvalues: drawerMotion (upval), a1 (val), u2 (val), reducedMotion (val)
                    drawerMotion.animate(a1.motion, a1.isOpen, u2, reducedMotion)
                end,
                v7
            ),
        },
        function(a1_2) -- Line: 75; upvalues: a1 (val), u14 (val); types: a1_2: table
            return {
                latest = a1_2,
                panelRef = a1.panelRef,
                backdropRef = a1.backdropRef,
                scrollingFrameRef = a1.scrollingFrameRef,
                captureRef = u14,
            }
        end,
        dismissSwipeHandlers,
        a1.isOpen
    )

    local useEffect = React.useEffect
    local v8 = {u9, a1.isOpen, a1.motion, u2, reducedMotion}

    useEffect(
        function()
            -- Line: 87
            -- upvalues: u9 (val), a1 (val), drawerMotion (upval), u2 (val), reducedMotion (val), u10 (val)
            if not u9 then
                return
            end

            if a1.isOpen then
                drawerMotion.animate(a1.motion, true, u2, reducedMotion)
            end

            u10(false)
        end,
        v8
    )

    return React.createElement(
        View,
        {
            Visible = false,
            ZIndex = 5,
            tag = "size-full",
            onActivated = Dash.noop,
            selection = Constants.MODAL.DISABLE_SELECTION,
            stateLayer = {affordance = StateLayerAffordance.None},
            ref = u14,
            testId = ("%*--swipe-capture"):format(a1.testId),
        }
    )
end