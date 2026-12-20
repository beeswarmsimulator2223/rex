-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SnapScroll.SnapScroll.useSnapScroll
-- Decompile time: 27.06 ms

local SnapScroll = script:FindFirstAncestor("SnapScroll")
local Parent = SnapScroll.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local snapMath = require(SnapScroll.snapMath)
local FFlagSnapScrollInputImprovements = require(SnapScroll.Flags.FFlagSnapScrollInputImprovements)
local FFlagSnapScrollOnSnapStart = require(SnapScroll.Flags.FFlagSnapScrollOnSnapStart)
local FFlagSnapScrollInputModeSwitchFix = require(SnapScroll.Flags.FFlagSnapScrollInputModeSwitchFix)
local FFlagSnapScrollFocusNavInput = require(SnapScroll.Flags.FFlagSnapScrollFocusNavInput)

local function isShown(a1) -- Line: 93; types: a1: userdata
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiObject") then
            if Parent:IsA("LayerCollector") then
                return Parent.Enabled
            end
        elseif not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return false
end

local function isWithinFrame(a1, a2) -- Line: 108; upvalues: isShown (val); types: a1: userdata, a2: vector
    if not isShown(a1) then
        return false
    end

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 120
    -- upvalues: FFlagSnapScrollInputModeSwitchFix (val), React (val), FFlagSnapScrollInputImprovements (val)
    -- upvalues: snapMath (val), FFlagSnapScrollOnSnapStart (val), RunService (val), UserInputService (val)
    -- upvalues: isShown (val), FFlagSnapScrollFocusNavInput (val)
    -- types: a1: table
    local scrollingFrame = a1.scrollingFrame
    local count = a1.count
    local distanceBetweenItemStarts = a1.distanceBetweenItemStarts
    local nativeScrollEnabled = a1.nativeScrollEnabled
    local u8 = FFlagSnapScrollInputModeSwitchFix

    if u8 then
        u8 = a1.nativeScrollFollowsTouch == true
    end

    local u13 = React.useRef(a1)
    u13.current = a1
    local u17 = React.useRef(1)
    local u21 = React.useRef(1)
    local u25 = React.useRef(true)
    local u29 = React.useRef(false)
    local u33 = React.useRef(0)
    local u37 = React.useRef(nil)
    local u41 = React.useRef(nil)
    local u45 = React.useRef(0)
    local u49 = React.useRef(0)
    local u53 = React.useRef(nil)
    local u57 = React.useRef({})
    local u61 = React.useRef(false)
    local u65 = React.useRef(0)
    local u71 = if not FFlagSnapScrollInputImprovements then
        nil
    else
        React.useRef({interruptedFromGesture = false, springFromGesture = false})
    local u75 = React.useRef(0)
    local u79 = React.useRef((-1 / 0))
    local u85 = React.useCallback(
        function(a1, a2) -- Line: 156; upvalues: u53 (val); types: a1: userdata, a2: number
            u53.current = a2
            a1.CanvasPosition = Vector2.new(a1.CanvasPosition.X, a2)
        end,
        {}
    )
    local u92 = React.useCallback(
        function(a1) -- Line: 161; upvalues: u21 (val), u13 (val); types: a1: number
            if a1 ~= u21.current then
                u21.current = a1
                local onActiveIndexChanged = u13.current.onActiveIndexChanged

                if onActiveIndexChanged then
                    onActiveIndexChanged(a1)
                end
            end
        end,
        {}
    )
    local u98 = React.useCallback(
        function() -- Line: 171; upvalues: u41 (val)
            if u41.current then
                u41.current:Disconnect()

                u41.current = nil
            end
        end,
        {}
    )
    local v1 = {scrollingFrame, u98, u85, u92}
    local u115 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 178
            -- upvalues: scrollingFrame (val), u13 (val), u98 (val), FFlagSnapScrollInputImprovements (upval), u71 (val)
            -- upvalues: u75 (val), snapMath (upval), u17 (val), FFlagSnapScrollOnSnapStart (upval), u92 (val)
            -- upvalues: u85 (val), u45 (val), u49 (val), u41 (val), RunService (upval), u25 (val), u61 (val)
            -- types: a1: number, a2: number, a3: boolean?
            local u3 = scrollingFrame
            local current = u13.current

            u98()

            if FFlagSnapScrollInputImprovements and u71 then
                u71.current.springFromGesture = false
            end

            u75.current = u75.current + 1

            if current.count < 1 then
                return
            end

            local u24 = snapMath.clampIndex(a1, current.count)
            u17.current = u24

            if FFlagSnapScrollOnSnapStart and current.onSnapStart then
                current.onSnapStart(u24)
            end

            if u3 and not (current.distanceBetweenItemStarts <= 0) then
                local u41_2 = snapMath.offsetForIndex(u24, current.distanceBetweenItemStarts)

                if not a3 and current.animated ~= false then
                    u45.current = u3.CanvasPosition.Y
                    u49.current = a2

                    u3:ResetScrollVelocity()

                    u41.current = RunService.Heartbeat:Connect(function(a1)
                        -- Line: 213
                        -- upvalues: u25 (upval), u61 (upval), u98 (upval), u3 (val), u13 (upval), snapMath (upval)
                        -- upvalues: u45 (upval), u49 (upval), u41_2 (val), u85 (upval), u92 (upval), u24 (val)
                        -- types: a1: number
                        if u25.current and not u61.current then
                            u3:ResetScrollVelocity()

                            local v1 = u13.current.springFrequency or 3
                            local v2, v3 = snapMath.stepSpring(u45.current, u49.current, u41_2, math.min(a1, 0.03333333333333333), v1)
                            u45.current = v2
                            u49.current = v3

                            if not snapMath.isSettled(v2, v3, u41_2) then
                                u85(u3, v2)
                                return
                            end

                            u98()
                            u85(u3, u41_2)
                            u92(u24)

                            return
                        end

                        u98()
                    end)

                    return
                end

                u3:ResetScrollVelocity()
                u85(u3, u41_2)
                u92(u24)

                return
            end

            u92(u24)
        end,
        v1
    )
    local v2 = {u115}
    local v3 = React.useCallback(
        function(a1, a2) -- Line: 242; upvalues: u115 (val); types: a1: number, a2: boolean?
            u115(a1, 0, a2)
        end,
        v2
    )
    local v4 = {u115}
    local u127 = React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 249
            -- upvalues: u13 (val), snapMath (upval), u115 (val)
            -- types: a1: number, a2: number, a3: number, a4: number?, a5: boolean?
            local current = u13.current

            if current.distanceBetweenItemStarts <= 0 then
                return
            end

            u115(snapMath.resolveReleaseIndex(a1, a2, a3, current.distanceBetweenItemStarts, current.count, current.releaseConfig, a4, a5), a3)
        end,
        v4
    )
    local v5 = {scrollingFrame, distanceBetweenItemStarts, count, u115, u98}

    React.useLayoutEffect(
        function()
            -- Line: 277
            -- upvalues: scrollingFrame (val), u37 (val), u98 (val), count (val), distanceBetweenItemStarts (val)
            -- upvalues: u29 (val), u33 (val), snapMath (upval), u13 (val), u21 (val), u115 (val), u17 (val), u41 (val)
            -- upvalues: u61 (val)
            if scrollingFrame ~= u37.current then
                u98()
            end

            if count < 1 then
                u98()
                return
            end

            if scrollingFrame and not (distanceBetweenItemStarts <= 0) then
                local v1, v2

                if not u29.current then
                    u29.current = true
                    u33.current = distanceBetweenItemStarts
                    u37.current = scrollingFrame
                    v2 = snapMath.clampIndex(u13.current.initialIndex or 1, count)
                    u21.current = v2

                    u115(v2, 0, true)

                    return
                end

                v2 = distanceBetweenItemStarts ~= u33.current
                u33.current = distanceBetweenItemStarts
                u37.current = scrollingFrame
                local v3 = snapMath.clampIndex(u17.current, count)
                local v4 = false

                if u41.current ~= nil then
                    v4 = v3 == u17.current
                end

                if u61.current and not v1 then
                    return
                end

                if v4 and not v2 then
                    return
                end

                u115(v3, 0, true)
            end
        end,
        v5
    )

    v5 = {u98}
    React.useEffect(
        function() -- Line: 322; upvalues: u25 (val), u75 (val), u98 (val)
            u25.current = true
            return function() -- Line: 324; upvalues: u25 (upval), u75 (upval), u98 (upval)
                u25.current = false
                local v1 = u75
                v1.current = v1.current + 1

                u98()
            end
        end,
        v5
    )

    if not FFlagSnapScrollInputModeSwitchFix then
        v5 = {scrollingFrame, nativeScrollEnabled, u127, u98}
        React.useEffect(
            function()
                -- Line: 335
                -- upvalues: scrollingFrame (val), nativeScrollEnabled (val), u57 (val), UserInputService (upval)
                -- upvalues: isShown (upval), u61 (val), u65 (val), FFlagSnapScrollInputImprovements (upval), u71 (val)
                -- upvalues: u41 (val), u17 (val), u98 (val), u127 (val)
                local u0 = scrollingFrame

                if u0 and nativeScrollEnabled then
                    u57.current = {}
                    local u9 = UserInputService.InputBegan:Connect(function(a1)
                        -- Line: 342
                        -- upvalues: u0 (val), isShown (upval), u57 (upval), u61 (upval), u65 (upval)
                        -- upvalues: FFlagSnapScrollInputImprovements (upval), u71 (upval), u41 (upval), u17 (upval)
                        -- upvalues: u98 (upval)
                        -- types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.Touch then
                            local v1
                            local Position = a1.Position

                            if isShown(u0) then
                                local AbsolutePosition = u0.AbsolutePosition
                                local AbsoluteSize = u0.AbsoluteSize
                                v1 = false

                                if AbsolutePosition.X <= Position.X then
                                    v1 = false

                                    if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                                        v1 = false

                                        if AbsolutePosition.Y <= Position.Y then
                                            v1 = Position.Y
                                                <= AbsolutePosition.Y + AbsoluteSize.Y
                                        end
                                    end
                                end
                            else
                                v1 = false
                            end

                            if v1 then
                                v1 = next(u57.current) == nil
                                u57.current[a1] = true

                                if v1 then
                                    u61.current = true
                                    u65.current = u0.CanvasPosition.Y

                                    if FFlagSnapScrollInputImprovements and u71 then
                                        local current = u71.current
                                        current.interruptedTarget = if not u41.current then
                                            nil
                                        else
                                            u17.current
                                        current.interruptedFromGesture = current.springFromGesture
                                    end

                                    u98()
                                end
                            end
                        end
                    end)
                    local u15 = UserInputService.InputEnded:Connect(function(a1)
                        -- Line: 364
                        -- upvalues: u57 (upval), u61 (upval), u0 (val), FFlagSnapScrollInputImprovements (upval)
                        -- upvalues: u71 (upval), u127 (upval), u65 (upval)
                        -- types: a1: userdata
                        if not u57.current[a1] then
                            return
                        end

                        u57.current[a1] = nil

                        if next(u57.current) ~= nil then
                            return
                        end

                        u61.current = false
                        local v1 = -u0:GetScrollVelocity().Y

                        if FFlagSnapScrollInputImprovements and u71 then
                            local current = u71.current
                            u127(u65.current, u0.CanvasPosition.Y, v1, current.interruptedTarget, current.interruptedFromGesture)

                            current.springFromGesture = true

                            return
                        end

                        u127(u65.current, u0.CanvasPosition.Y, v1)
                    end)

                    return function() -- Line: 393; upvalues: u9 (val), u15 (val), u57 (upval), u61 (upval)
                        u9:Disconnect()
                        u15:Disconnect()

                        u57.current = {}
                        u61.current = false
                    end
                end
            end,
            v5
        )
    end

    if not FFlagSnapScrollInputModeSwitchFix then
        v5 = {scrollingFrame, nativeScrollEnabled, u115}
        React.useEffect(
            function()
                -- Line: 406
                -- upvalues: scrollingFrame (val), nativeScrollEnabled (val), UserInputService (upval), isShown (upval)
                -- upvalues: u79 (val), u115 (val), u17 (val)
                local u0 = scrollingFrame

                if u0 and not nativeScrollEnabled then
                    local u7 = UserInputService.InputChanged:Connect(function(a1)
                        -- Line: 412
                        -- upvalues: u0 (val), isShown (upval), u79 (upval), u115 (upval), u17 (upval)
                        -- types: a1: userdata
                        if a1.UserInputType == Enum.UserInputType.MouseWheel then
                            local v1
                            local Position = a1.Position

                            if isShown(u0) then
                                local AbsolutePosition = u0.AbsolutePosition
                                local AbsoluteSize = u0.AbsoluteSize
                                v1 = false

                                if AbsolutePosition.X <= Position.X then
                                    v1 = false

                                    if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                                        v1 = false

                                        if AbsolutePosition.Y <= Position.Y then
                                            v1 = Position.Y
                                                <= AbsolutePosition.Y + AbsoluteSize.Y
                                        end
                                    end
                                end
                            else
                                v1 = false
                            end

                            if v1 then
                                v1 = os.clock()
                                local v2 = 0.3 < v1 - u79.current
                                u79.current = v1
                                local Z = a1.Position.Z

                                if v2 and Z ~= 0 then
                                    u115(u17.current + (if not (Z > 0) then 1 else -1), 0)
                                end
                            end
                        end
                    end)
                    return function() -- Line: 426; upvalues: u7 (val)
                        u7:Disconnect()
                    end
                end
            end,
            v5
        )
    end

    if FFlagSnapScrollInputModeSwitchFix then
        v5 = {scrollingFrame, nativeScrollEnabled, u8, u127, u115, u98}
        React.useEffect(
            function()
                -- Line: 436
                -- upvalues: scrollingFrame (val), u57 (val), nativeScrollEnabled (val), u8 (val), u61 (val), u65 (val)
                -- upvalues: u75 (val), FFlagSnapScrollInputImprovements (upval), u71 (val), u41 (val), u17 (val)
                -- upvalues: u98 (val), u127 (val), UserInputService (upval), isShown (upval), u115 (val), u79 (val)
                local u0 = scrollingFrame

                if not u0 then
                    return
                end

                u57.current = {}

                local function isNativeScrolling()
                    -- Line: 443
                    -- upvalues: nativeScrollEnabled (upval), u8 (upval), u57 (upval)
                    return nativeScrollEnabled or u8 and next(u57.current) ~= nil
                end

                local function applyNativeScrolling()
                    -- Line: 448
                    -- upvalues: u8 (upval), u0 (val), nativeScrollEnabled (upval), u57 (upval)
                    if u8 then
                        u0.ScrollingEnabled = nativeScrollEnabled
                            or u8 and next(u57.current) ~= nil
                    end
                end

                if u8 then
                    u0.ScrollingEnabled = nativeScrollEnabled or u8 and next(u57.current) ~= nil
                end

                local u16 = 0

                local function beginDrag()
                    -- Line: 457
                    -- upvalues: u61 (upval), u65 (upval), u0 (val), u16 (ref), u75 (upval)
                    -- upvalues: FFlagSnapScrollInputImprovements (upval), u71 (upval), u41 (upval), u17 (upval)
                    -- upvalues: u98 (upval)
                    u61.current = true
                    u65.current = u0.CanvasPosition.Y
                    u16 = u75.current

                    if FFlagSnapScrollInputImprovements and u71 then
                        local current = u71.current
                        current.interruptedTarget = if not u41.current then nil else u17.current
                        current.interruptedFromGesture = current.springFromGesture
                    end

                    u98()
                end

                local function settleDrag(a1)
                    -- Line: 471
                    -- upvalues: FFlagSnapScrollInputImprovements (upval), u71 (upval), u127 (upval), u65 (upval)
                    -- upvalues: u0 (val)
                    -- types: a1: number
                    if FFlagSnapScrollInputImprovements and u71 then
                        local current = u71.current
                        u127(u65.current, u0.CanvasPosition.Y, a1, current.interruptedTarget, current.interruptedFromGesture)

                        current.springFromGesture = true

                        return
                    end

                    u127(u65.current, u0.CanvasPosition.Y, a1)
                end

                local u25 = UserInputService.InputBegan:Connect(function(a1)
                    -- Line: 488
                    -- upvalues: u0 (val), isShown (upval), u57 (upval), u8 (upval), nativeScrollEnabled (upval)
                    -- upvalues: u61 (upval), u65 (upval), u16 (ref), u75 (upval)
                    -- upvalues: FFlagSnapScrollInputImprovements (upval), u71 (upval), u41 (upval), u17 (upval)
                    -- upvalues: u98 (upval)
                    -- types: a1: userdata
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        local v1
                        local Position = a1.Position

                        if isShown(u0) then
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
                        else
                            v1 = false
                        end

                        if v1 then
                            v1 = next(u57.current) == nil
                            u57.current[a1] = true

                            if u8 then
                                u0.ScrollingEnabled = nativeScrollEnabled
                                    or u8 and next(u57.current) ~= nil
                            end

                            if v1 and (nativeScrollEnabled or u8 and next(u57.current) ~= nil) then
                                u61.current = true
                                u65.current = u0.CanvasPosition.Y
                                u16 = u75.current

                                if FFlagSnapScrollInputImprovements and u71 then
                                    local current = u71.current
                                    current.interruptedTarget = if not u41.current then
                                        nil
                                    else
                                        u17.current
                                    current.interruptedFromGesture = current.springFromGesture
                                end

                                u98()
                            end
                        end
                    end
                end)
                local u31 = UserInputService.InputEnded:Connect(function(a1)
                    -- Line: 501
                    -- upvalues: u57 (upval), u0 (val), u8 (upval), nativeScrollEnabled (upval), u61 (upval), u16 (ref)
                    -- upvalues: u75 (upval), u115 (upval), u17 (upval), FFlagSnapScrollInputImprovements (upval)
                    -- upvalues: u71 (upval), u127 (upval), u65 (upval)
                    -- types: a1: userdata
                    if not u57.current[a1] then
                        return
                    end

                    u57.current[a1] = nil

                    if next(u57.current) ~= nil then
                        return
                    end

                    local v1 = -u0:GetScrollVelocity().Y

                    if u8 then
                        u0.ScrollingEnabled = nativeScrollEnabled
                            or u8 and next(u57.current) ~= nil
                    end

                    if not u61.current then
                        return
                    end

                    u61.current = false

                    if u16 ~= u75.current then
                        u115(u17.current, 0)
                        return
                    end

                    if FFlagSnapScrollInputImprovements and u71 then
                        local current = u71.current
                        u127(u65.current, u0.CanvasPosition.Y, v1, current.interruptedTarget, current.interruptedFromGesture)

                        current.springFromGesture = true

                        return
                    end

                    u127(u65.current, u0.CanvasPosition.Y, v1)
                end)
                local u37 = UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 530
                    -- upvalues: u0 (val), isShown (upval), nativeScrollEnabled (upval), u8 (upval), u57 (upval)
                    -- upvalues: u79 (upval), u115 (upval), u17 (upval)
                    -- types: a1: userdata
                    if a1.UserInputType == Enum.UserInputType.MouseWheel then
                        local v1
                        local Position = a1.Position

                        if isShown(u0) then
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
                        else
                            v1 = false
                        end

                        if v1 then
                            if nativeScrollEnabled or u8 and next(u57.current) ~= nil then
                                return
                            end

                            v1 = os.clock()
                            local v2 = 0.3 < v1 - u79.current
                            u79.current = v1
                            local Z = a1.Position.Z

                            if v2 and Z ~= 0 then
                                u115(u17.current + (if not (Z > 0) then 1 else -1), 0)
                            end
                        end
                    end
                end)

                return function()
                    -- Line: 547
                    -- upvalues: u25 (val), u31 (val), u37 (val), u57 (upval), u61 (upval), u8 (upval), u0 (val)
                    -- upvalues: nativeScrollEnabled (upval)
                    u25:Disconnect()
                    u31:Disconnect()
                    u37:Disconnect()

                    u57.current = {}
                    u61.current = false

                    if u8 then
                        u0.ScrollingEnabled = nativeScrollEnabled
                            or u8 and next(u57.current) ~= nil
                    end
                end
            end,
            v5
        )
    end

    v5 = {scrollingFrame, u127}
    React.useEffect(
        function()
            -- Line: 560
            -- upvalues: scrollingFrame (val), u53 (val), u61 (val), u41 (val), u75 (val), u13 (val), u127 (val)
            -- upvalues: snapMath (upval), u17 (val)
            local u0 = scrollingFrame

            if not u0 then
                return
            end

            local u8 = (u0:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 566
                -- upvalues: u53 (upval), u0 (val), u61 (upval), u41 (upval), u75 (upval), u13 (upval), u127 (upval)
                -- upvalues: snapMath (upval), u17 (upval)
                local current_2 = u53.current
                local Y = u0.CanvasPosition.Y

                if not u61.current and u41.current == nil then
                    if current_2 ~= nil and (math.abs(Y - current_2)) < 0.5 then
                        return
                    end

                    local v1 = u75
                    v1.current = v1.current + 1
                    local current = u75.current

                    task.delay(
                        0.15,
                        function()
                            -- Line: 579
                            -- upvalues: current (val), u75 (upval), u61 (upval), u13 (upval), u127 (upval)
                            -- upvalues: snapMath (upval), u17 (upval), u0 (upval)
                            if current == u75.current and not u61.current then
                                u127(snapMath.offsetForIndex(u17.current, u13.current.distanceBetweenItemStarts), u0.CanvasPosition.Y, 0)
                            end
                        end
                    )
                end
            end)

            return function() -- Line: 592; upvalues: u8 (val), u75 (upval)
                u8:Disconnect()

                local v1 = u75
                v1.current = v1.current + 1
            end
        end,
        v5
    )

    return {
        getActiveIndex = React.useCallback(
            function() -- Line: 598; upvalues: u21 (val)
                return u21.current
            end,
            {}
        ),
        getTargetIndex = if not FFlagSnapScrollFocusNavInput then
            nil
        else
            React.useCallback(
                function() -- Line: 603; upvalues: u17 (val)
                    return u17.current
                end,
                {}
            ),
        scrollToIndex = v3,
    }
end