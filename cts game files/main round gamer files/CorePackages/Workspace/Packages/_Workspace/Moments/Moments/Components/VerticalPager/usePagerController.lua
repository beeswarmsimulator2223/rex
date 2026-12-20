-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.usePagerController
-- Decompile time: 41.29 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

local snapMath = require(script.Parent.snapMath)
local pagerNavigation = require(script.Parent.pagerNavigation)
local createDragTravelTracker = require(script.Parent.createDragTravelTracker)
local pagerPressBlockers = require(script.Parent.pagerPressBlockers)
local FFlagMomentsEngagementToastSwipe = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local usePreferences = Foundation.Hooks.usePreferences

return function(a1)
    -- Line: 68
    -- upvalues: React (val), usePreferences (val), Signals (val), FFlagMomentsHideNavBarOnScroll (val)
    -- upvalues: createDragTravelTracker (val), RunService (val), Constants (val), snapMath (val), pagerNavigation (val)
    -- upvalues: UserInputService (val), FFlagMomentsEngagementToastSwipe (val), pagerPressBlockers (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table
    local scrollingFrame = a1.scrollingFrame
    local store = a1.store
    local itemHeight = a1.itemHeight
    local gap = a1.gap
    local active = a1.active
    local nativeScrollEnabled = a1.nativeScrollEnabled
    local u10 = React.useRef(store)
    u10.current = store
    local u14 = React.useRef(itemHeight)
    u14.current = itemHeight
    local u18 = React.useRef(itemHeight + gap)
    u18.current = itemHeight + gap
    local u23 = React.useRef(a1.snapSensitivity)
    u23.current = a1.snapSensitivity
    local u28 = React.useRef(a1.animationSpeed)
    u28.current = a1.animationSpeed
    local u33 = React.useRef(a1.analytics)
    u33.current = a1.analytics
    local u38 = React.useRef(active)
    u38.current = active
    local reducedMotion = usePreferences().reducedMotion
    local u45 = React.useRef(reducedMotion)
    u45.current = reducedMotion
    local u49 = React.useRef(nil)
    local u53 = React.useRef(false)
    local u57 = React.useRef(0)
    local u61 = React.useRef(0)
    local u65 = React.useRef(false)
    local u69 = React.useRef({})
    local u73 = React.useRef(0)
    local u77 = React.useRef(0)
    local u83 = React.useRef(store.getCurrentIndex(false))
    local u87 = React.useRef(0)
    local u91 = React.useRef(0)
    local u95 = React.useRef(false)
    local u99 = React.useRef(true)
    local u103 = React.useRef(nil)
    local u108 = React.useMemo(
        function() -- Line: 136; upvalues: Signals (upval), u10 (val)
            local v1, v2 = Signals.createSignal(u10.current.getCurrentIndex(false))
            return {get = v1, set = v2}
        end,
        {}
    )
    local u113 = React.useMemo(
        function() -- Line: 140; upvalues: Signals (upval)
            local Idle, Idle_2 = Signals.createSignal("Idle")
            return {get = Idle, set = Idle_2}
        end,
        {}
    )
    local u121 = nil

    if FFlagMomentsHideNavBarOnScroll then
        u121 = React.useMemo(
            createDragTravelTracker,
            {}
        )
    end

    local v1 = {u113}
    local u129 = React.useCallback(
        function(a1) -- Line: 151; upvalues: u113 (val), u33 (val)
            if u113.get(false) == a1 then
                return
            end

            u113.set(a1)

            local current = u33.current

            if current and current.onScrollStateChanged then
                current.onScrollStateChanged(a1)
            end
        end,
        v1
    )
    local v2 = {u108}
    local u137 = React.useCallback(
        function(a1) -- Line: 162; upvalues: u108 (val), u33 (val), u10 (val); types: a1: number
            if u108.get(false) == a1 then
                return
            end

            u108.set(a1)

            local current = u33.current

            if current and current.onActiveItemChanged then
                current.onActiveItemChanged(a1, u10.current.getItems(false)[a1])
            end
        end,
        v2
    )
    local u143 = React.useCallback(
        function() -- Line: 175; upvalues: u103 (val), u10 (val)
            local current = u103.current

            if current ~= nil then
                u103.current = nil
                u10.current.removeItem(current)
            end
        end,
        {}
    )
    local v3 = {u143}
    local u151 = React.useCallback(
        function() -- Line: 183; upvalues: u49 (val), u53 (val), u143 (val)
            if u49.current then
                u49.current:Disconnect()

                u49.current = nil
            end

            u53.current = false
            u143()
        end,
        v3
    )
    local v4 = {scrollingFrame, u151, u129}
    local u165 = React.useCallback(
        function(a1)
            -- Line: 194
            -- upvalues: scrollingFrame (val), u151 (val), u53 (val), u129 (val), u61 (val), u49 (val)
            -- upvalues: RunService (upval), u65 (val), u99 (val), Constants (upval), snapMath (upval), u57 (val)
            -- upvalues: u28 (val)
            -- types: a1: number
            if not scrollingFrame then
                return
            end

            u151()

            u53.current = true
            u129("Settling")

            u61.current = scrollingFrame.CanvasPosition.Y
            scrollingFrame:ResetScrollVelocity()

            u49.current = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 210
                -- upvalues: scrollingFrame (upval), u53 (upval), u65 (upval), u99 (upval), u151 (upval)
                -- upvalues: Constants (upval), snapMath (upval), u61 (upval), u57 (upval), a1 (val), u28 (upval)
                -- upvalues: u129 (upval)
                local v1 = scrollingFrame

                if v1 and u53.current and not u65.current and u99.current then
                    v1:ResetScrollVelocity()

                    local v2 = math.min(a1_2, Constants.MAX_SPRING_DELTA)
                    local v3, v4 = snapMath.advanceCriticalDampedSpring(u61.current, u57.current, a1, v2, u28.current)
                    u57.current = v4
                    u61.current = v3
                    v1.CanvasPosition = Vector2.new(0, v3)
                    local v5 = false

                    if (math.abs(a1 - v3)) < Constants.POSITION_THRESHOLD then
                        v5 = (math.abs(u57.current)) < Constants.VELOCITY_THRESHOLD
                    end

                    if v5 then
                        v1.CanvasPosition = Vector2.new(0, a1)
                        u61.current = a1

                        u151()
                        u129("Idle")
                    end

                    return
                end

                u151()
            end)
        end,
        v4
    )
    local v5 = {scrollingFrame, u165, u151, u129, u137}
    local u179 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 252
            -- upvalues: scrollingFrame (val), u10 (val), snapMath (upval), u33 (val), u83 (val), u14 (val), u18 (val)
            -- upvalues: u45 (val), u151 (val), u137 (val), u129 (val), u57 (val), u165 (val)
            -- types: a1: number, a2: number, a3: boolean?
            if not scrollingFrame then
                return
            end

            local current = u10.current
            local u12 = snapMath.clampIndex(a1, current.getCount(false))
            local u15 = current.getCurrentIndex(false)
            local current_2 = u33.current
            local onTargetCommitted = if u12 == u15 then
                nil
            else
                if current_2 == nil then nil else current_2.onTargetCommitted
            local onUserStep = if not a3 then
                nil
            else
                if u12 == u15 then nil else if current_2 == nil then nil else current_2.onUserStep

            local function commitTarget()
                -- Line: 269
                -- upvalues: onTargetCommitted (val), u15 (val), u12 (val), current (val), onUserStep (val)
                if onTargetCommitted ~= nil then
                    onTargetCommitted(u15, u12, (current.getItems(false))[u12])
                end

                if onUserStep ~= nil then
                    onUserStep(u15, u12)
                end

                current.goToItem(u12)
            end

            u83.current = u12

            if u14.current <= 0 then
                if onTargetCommitted ~= nil then
                    onTargetCommitted(u15, u12, current.getItems(false)[u12])
                end

                if onUserStep ~= nil then
                    onUserStep(u15, u12)
                end

                current.goToItem(u12)

                return
            end

            local v1 = snapMath.offsetForIndex(u12, u18.current)

            if u45.current then
                if onTargetCommitted ~= nil then
                    onTargetCommitted(u15, u12, current.getItems(false)[u12])
                end

                if onUserStep ~= nil then
                    onUserStep(u15, u12)
                end

                current.goToItem(u12)
                u151()

                scrollingFrame.CanvasPosition = Vector2.new(0, v1)
                u137(u12)
                u129("Idle")

                return
            end

            if onTargetCommitted ~= nil then
                u129("Settling")
            end

            if onTargetCommitted ~= nil then
                onTargetCommitted(u15, u12, current.getItems(false)[u12])
            end

            if onUserStep ~= nil then
                onUserStep(u15, u12)
            end

            current.goToItem(u12)

            u57.current = a2
            u165(v1)
        end,
        v5
    )
    local v6 = {scrollingFrame, u179}
    local u187 = React.useCallback(
        function(a1)
            -- Line: 320
            -- upvalues: scrollingFrame (val), u10 (val), u14 (val), u18 (val), snapMath (upval), u23 (val), u33 (val)
            -- upvalues: u179 (val)
            -- types: a1: number
            if not scrollingFrame then
                return
            end

            local v1 = u10.current.getCount(false)
            local current = u14.current

            if not (v1 <= 0) and not (current <= 0) then
                local Y = scrollingFrame.CanvasPosition.Y
                local current_2 = u18.current
                local v2 = snapMath.resolveSnapIndex(Y, a1, current_2, v1, u23.current)
                local current_3 = u33.current

                if current_3 and current_3.onSnap then
                    current_3.onSnap({
                        fromIndex = snapMath.nearestIndexForOffset(Y, current_2, v1),
                        toIndex = v2,
                        velocity = a1,
                    })
                end

                u179(v2, -a1, true)
            end
        end,
        v6
    )
    local v7 = {u179}
    local u193 = React.useCallback(
        function(a1) -- Line: 348; upvalues: u179 (val); types: a1: number
            u179(a1, 0)
        end,
        v7
    )
    local v8 = {u179}
    local u199 = React.useCallback(
        function() -- Line: 352; upvalues: u179 (val), u10 (val)
            u179(u10.current.getCurrentIndex(false) + 1, 0, true)
        end,
        v8
    )
    local v9 = {u179}
    local u205 = React.useCallback(
        function() -- Line: 356; upvalues: u179 (val), u10 (val)
            u179(u10.current.getCurrentIndex(false) - 1, 0, true)
        end,
        v9
    )
    local v10 = {scrollingFrame, u165}
    local u212 = React.useCallback(
        function(a1)
            -- Line: 363
            -- upvalues: u10 (val), u103 (val), snapMath (upval), u14 (val), scrollingFrame (val), u45 (val), u83 (val)
            -- upvalues: u57 (val), u165 (val), u18 (val)
            -- types: a1: number
            local current = u10.current

            if u103.current ~= nil then
                return
            end

            local v1 = current.getCurrentIndex(false)
            local v2 = current.getCount(false)

            if a1 ~= v1 or v2 <= 1 then
                current.removeItem(a1)
                return
            end

            local v3 = snapMath.neighborForRemoval(v1, v2)
            local current_2 = u14.current

            if scrollingFrame and not (current_2 <= 0) and not u45.current then
                u83.current = v3
                u57.current = 0

                u165(snapMath.offsetForIndex(v3, u18.current))

                u103.current = a1

                return
            end

            current.removeItem(a1)
        end,
        v10
    )
    local v11 = {scrollingFrame, active, u137, u179}

    React.useEffect(
        function()
            -- Line: 405
            -- upvalues: scrollingFrame (val), u14 (val), u10 (val), u137 (val), snapMath (upval), u18 (val), u65 (val)
            -- upvalues: u53 (val), active (val), u91 (val), u95 (val), u99 (val), u38 (val), Constants (upval)
            -- upvalues: u179 (val)
            local u0 = scrollingFrame

            if not u0 then
                return
            end

            local u8 = (u0:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 411
                -- upvalues: u14 (upval), u10 (upval), u137 (upval), snapMath (upval), u0 (val), u18 (upval)
                -- upvalues: u65 (upval), u53 (upval), active (upval), u91 (upval), u95 (upval), u99 (upval)
                -- upvalues: u38 (upval), Constants (upval), u179 (upval)
                if u14.current <= 0 then
                    return
                end

                local v1 = u10.current.getCount(false)
                u137(snapMath.nearestIndexForOffset(u0.CanvasPosition.Y, u18.current, v1))

                if not u65.current and not u53.current and active then
                    local runSettle
                    u91.current = os.clock()

                    if u95.current then
                        return
                    end

                    u95.current = true

                    function runSettle()
                        -- Line: 433
                        -- upvalues: u99 (upval), u65 (upval), u53 (upval), u38 (upval), u95 (upval), u91 (upval)
                        -- upvalues: Constants (upval), runSettle (val), u14 (upval), u18 (upval), u0 (upval)
                        -- upvalues: u10 (upval), snapMath (upval), u179 (upval)
                        if u99.current
                            and not u65.current
                            and not u53.current
                            and u38.current then
                            if os.clock() - u91.current < Constants.SETTLE_DEBOUNCE_SECONDS then
                                task.delay(Constants.SETTLE_DEBOUNCE_SECONDS, runSettle)
                                return
                            end

                            u95.current = false

                            if u14.current <= 0 then
                                return
                            end

                            local current = u18.current
                            local Y = u0.CanvasPosition.Y
                            local v1 = u10.current.getCurrentIndex(false)
                            local v2 = snapMath.resolveSettleIndex(v1, Y, current, u10.current.getCount(false), Constants.WHEEL_PAGE_TURN_FRACTION, 1)

                            if v2 ~= v1 then
                                u179(v2, 0, true)
                            else
                                local v3 = math.abs(Y - (snapMath.offsetForIndex(v1, current)))

                                if Constants.POSITION_THRESHOLD < v3 then
                                    u179(v2, 0, true)
                                end
                            end

                            return
                        end

                        u95.current = false
                    end

                    task.delay(Constants.SETTLE_DEBOUNCE_SECONDS, runSettle)
                end
            end)

            return function() -- Line: 475; upvalues: u8 (val), u95 (upval)
                u8:Disconnect()

                u95.current = false
            end
        end,
        v11
    )

    v11 = {
        scrollingFrame,
        active,
        nativeScrollEnabled,
        u151,
        u129,
        u187,
        u179,
        u199,
        u205,
        u121,
    }
    React.useEffect(
        function()
            -- Line: 486
            -- upvalues: scrollingFrame (val), active (val), pagerNavigation (upval), nativeScrollEnabled (val)
            -- upvalues: u69 (val), UserInputService (upval), FFlagMomentsEngagementToastSwipe (upval)
            -- upvalues: pagerPressBlockers (upval), u65 (val), u73 (val), u151 (val), u129 (val), u121 (ref)
            -- upvalues: Constants (upval), u187 (val), u77 (val), u179 (val), u10 (val)
            local u0 = scrollingFrame

            if u0 and active then
                local function isDragInput(a1) -- Line: 492; types: a1: userdata
                    local v1 = true

                    if a1.UserInputType ~= Enum.UserInputType.Touch then
                        v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
                    end

                    return v1
                end

                local u7 = pagerNavigation.shouldTrackDrag(true, nativeScrollEnabled)
                u69.current = {}

                local function isWithinFrame(a1) -- Line: 512; upvalues: u0 (val); types: a1: userdata
                    local Position = a1.Position
                    local AbsolutePosition = u0.AbsolutePosition
                    local AbsoluteSize = u0.AbsoluteSize
                    local v1 = false

                    if AbsolutePosition.X <= Position.X then
                        v1 = false

                        if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                            v1 = false

                            if AbsolutePosition.Y <= Position.Y then
                                v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                            end
                        end
                    end

                    return v1
                end

                local u16 = UserInputService.InputBegan:Connect(function(a1)
                    -- Line: 522
                    -- upvalues: FFlagMomentsEngagementToastSwipe (upval), pagerPressBlockers (upval), u7 (val)
                    -- upvalues: u69 (upval), u0 (val), u65 (upval), u73 (upval), u151 (upval), u129 (upval)
                    -- upvalues: u121 (upval)
                    if FFlagMomentsEngagementToastSwipe and pagerPressBlockers.isBlocked(a1.Position) then
                        return
                    end

                    if u7 then
                        local v1 = true

                        if a1.UserInputType ~= Enum.UserInputType.Touch then
                            v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
                        end

                        if v1 and not u69.current[a1] then
                            local Position = a1.Position
                            local AbsolutePosition = u0.AbsolutePosition
                            local AbsoluteSize = u0.AbsoluteSize
                            v1 = false

                            if AbsolutePosition.X <= Position.X then
                                v1 = false

                                if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                                    v1 = false

                                    if AbsolutePosition.Y <= Position.Y then
                                        v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                                    end
                                end
                            end

                            if v1 then
                                v1 = next(u69.current) == nil
                                u69.current[a1] = true

                                if v1 then
                                    u65.current = true
                                    u73.current = u0.CanvasPosition.Y

                                    u151()
                                    u129("Dragging")

                                    if u121 ~= nil then
                                        u121.began(a1)
                                    end
                                end
                            end
                        end
                    end
                end)
                local u26 = nil

                if u121 ~= nil then
                    u26 = UserInputService.TouchMoved:Connect(u121.moved)
                end

                local u33 = UserInputService.InputEnded:Connect(function(a1)
                    -- Line: 555
                    -- upvalues: u69 (upval), u121 (upval), u65 (upval), u0 (val), u73 (upval), Constants (upval)
                    -- upvalues: u129 (upval), u187 (upval)
                    if not u69.current[a1] then
                        return
                    end

                    u69.current[a1] = nil

                    if u121 ~= nil then
                        u121.ended(a1)
                    end

                    if next(u69.current) ~= nil then
                        return
                    end

                    u65.current = false
                    local Y = u0:GetScrollVelocity().Y
                    local v1 = math.abs(u0.CanvasPosition.Y - u73.current)

                    if not (Constants.POSITION_THRESHOLD < v1)
                        and (math.abs(Y)) < Constants.VELOCITY_THRESHOLD then
                        u129("Idle")
                        return
                    end

                    u187(Y)
                end)
                local u43 = nil

                local function onWheel(a1)
                    -- Line: 590
                    -- upvalues: pagerNavigation (upval), u77 (upval), Constants (upval), u179 (upval), u10 (upval)
                    -- types: a1: number
                    local v1, v2 = pagerNavigation.resolveWheelGesture(os.clock(), u77.current, Constants.WHEEL_COOLDOWN_SECONDS)
                    u77.current = v2

                    if v1 then
                        u179(u10.current.getCurrentIndex(false) + a1, 0, true)
                    end
                end

                if not nativeScrollEnabled then
                    u43 = UserInputService.InputChanged:Connect(function(a1)
                        -- Line: 610
                        -- upvalues: u0 (val), pagerNavigation (upval), u77 (upval), Constants (upval), u179 (upval)
                        -- upvalues: u10 (upval)
                        -- types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.MouseWheel then
                            local Position = a1.Position
                            local AbsolutePosition = u0.AbsolutePosition
                            local AbsoluteSize = u0.AbsoluteSize
                            local v1 = false

                            if AbsolutePosition.X <= Position.X then
                                v1 = false

                                if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                                    v1 = false

                                    if AbsolutePosition.Y <= Position.Y then
                                        v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                                    end
                                end
                            end

                            if v1 then
                                local v2, v3
                                local Z = a1.Position.Z

                                if Z > 0 then
                                    v2, v3 = pagerNavigation.resolveWheelGesture(os.clock(), u77.current, Constants.WHEEL_COOLDOWN_SECONDS)
                                    u77.current = v3

                                    if not v2 then
                                        return
                                    end

                                    u179(u10.current.getCurrentIndex(false) + -1, 0, true)

                                    return
                                end

                                if Z < 0 then
                                    v2, v3 = pagerNavigation.resolveWheelGesture(os.clock(), u77.current, Constants.WHEEL_COOLDOWN_SECONDS)
                                    u77.current = v3

                                    if v2 then
                                        u179(u10.current.getCurrentIndex(false) + 1, 0, true)
                                    end
                                end
                            end
                        end
                    end)
                end

                return function() -- Line: 625; upvalues: u16 (val), u33 (val), u26 (ref), u121 (upval), u43 (ref)
                    u16:Disconnect()
                    u33:Disconnect()

                    if u26 then
                        u26:Disconnect()
                    end

                    if u121 ~= nil then
                        u121.reset()
                    end

                    if u43 then
                        u43:Disconnect()
                    end
                end
            end
        end,
        v11
    )

    local u250 = SignalsReact.useSignalState(store.getCount)
    local u254 = SignalsReact.useSignalState(store.getCurrentIndex)
    local v12 = {scrollingFrame, u250, u254, itemHeight, gap, u151, u137, u129}

    React.useEffect(
        function()
            -- Line: 666
            -- upvalues: scrollingFrame (val), itemHeight (val), gap (val), u87 (val), snapMath (upval), u254 (val)
            -- upvalues: u250 (val), u83 (val), u151 (val), u137 (val), u129 (val)
            local v1 = scrollingFrame
            local v2 = itemHeight + gap

            if v1 and not (itemHeight <= 0) then
                local v3 = snapMath.clampIndex(u254, u250)

                if v2 ~= u87.current or v3 ~= u83.current then
                    u151()

                    v1.CanvasPosition = Vector2.new(0, snapMath.offsetForIndex(v3, v2))
                    u83.current = v3

                    u137(v3)
                    u129("Idle")
                end

                u87.current = v2

                return
            end

            u87.current = v2
        end,
        v12
    )

    v12 = {active, u151, u129}
    React.useEffect(
        function() -- Line: 706; upvalues: active (val), u151 (val), u129 (val)
            if not active then
                u151()
                u129("Idle")
            end
        end,
        v12
    )

    v12 = {u151}
    React.useEffect(
        function() -- Line: 715; upvalues: u99 (val), u151 (val)
            u99.current = true
            return function() -- Line: 717; upvalues: u99 (upval), u151 (upval)
                u99.current = false
                u151()
            end
        end,
        v12
    )

    return (React.useMemo(
        function()
            -- Line: 725
            -- upvalues: u108 (val), u113 (val), u121 (ref), u193 (val), u199 (val), u205 (val), u212 (val)
            return {
                getActiveIndex = u108.get,
                getScrollState = u113.get,
                getDragTravel = if u121 == nil then nil else u121.getTravel,
                scrollToIndex = u193,
                next = u199,
                previous = u205,
                removeItem = u212,
            }
        end,
        {u108, u113, u121, u193, u199, u205, u212}
    ))
end