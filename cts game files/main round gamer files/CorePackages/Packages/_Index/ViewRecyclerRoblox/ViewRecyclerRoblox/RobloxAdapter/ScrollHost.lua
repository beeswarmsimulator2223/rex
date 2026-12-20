-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.ScrollHost
-- Decompile time: 50.15 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ScrollHostLifecyclePhase = require(ViewRecyclerRoblox.RobloxAdapter.ScrollHostLifecyclePhase)
local axisMap = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local v1 = {}

local function normalizeScrollOffset(a1, a2, a3) -- Line: 62; types: a1: number, a2: number, a3: number
    return (math.clamp(a1, 0, (math.max(0, a3 - a2))))
end

function v1.new(a1)
    -- Line: 66
    -- upvalues: ScrollHostLifecyclePhase (val), FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val)
    -- upvalues: axisMap (val), ViewRecycler (val), RunService (val), UserInputService (val)
    -- types: a1: table
    local u14
    local getCurrent = a1.getCurrent
    local u3 = a1.getConfiguration()
    local axis = u3.axis
    local Disconnected = ScrollHostLifecyclePhase.Disconnected
    local u7 = 0
    local u8 = nil

    if not FFlagViewRecyclerReact084 then
        u14 = nil

        if FFlagViewRecyclerReact08 then
            u14 = nil
        end
    else
        u14 = nil
    end

    local u15 = {}
    local u16 = 0
    local u17 = nil
    local u18 = nil
    local u21 = nil

    if FFlagViewRecyclerReact084 then
        u21 = nil
    end

    local u22 = nil
    local u23 = 0
    local u24 = 0
    local u25 = nil
    local u26 = {}
    local u27 = false
    local u28 = 0
    local u29 = nil
    local u30 = nil
    local u31 = nil
    local u32 = nil
    local u36 = nil
    local u37 = nil

    if FFlagViewRecyclerReact084 then
        u36 = nil
        u37 = nil
    end

    local function sampleConfiguration() -- Line: 113; upvalues: u3 (ref), a1 (val)
        u3 = a1.getConfiguration()
        return u3
    end

    local function resolveInstance(a1_2) -- Line: 118; upvalues: a1 (val); types: a1_2: userdata?
        return a1_2 or a1.getInstance()
    end

    local function getViewportState(a1_2)
        -- Line: 122
        -- upvalues: a1 (val), u3 (ref), axisMap (upval)
        -- types: a1_2: userdata?
        local v1 = a1_2 or a1.getInstance()

        if v1 == nil then
            return nil
        end

        local axis = u3.axis

        return {
            scrollOffset = axisMap.mainOf(v1.CanvasPosition, axis),
            viewportLength = axisMap.mainOf(v1.AbsoluteWindowSize, axis),
            crossAxisLength = axisMap.crossOf(v1.AbsoluteWindowSize, axis),
        }
    end

    local function setHostScrollOffset(a1_2)
        -- Line: 135
        -- upvalues: a1 (val), u3 (ref), ViewRecycler (upval)
        -- types: a1_2: number
        local v1 = a1.getInstance()

        if v1 == nil then
            return false
        end

        local CanvasPosition = v1.CanvasPosition
        local v2 = if u3.axis ~= ViewRecycler.Axis.X then
            Vector2.new(CanvasPosition.X, a1_2)
        else
            Vector2.new(a1_2, CanvasPosition.Y)
        v1.CanvasPosition = v2

        return true
    end

    local function observeHostOffset(a1_2, a2) -- Line: 147; upvalues: a1 (val); types: a2: number
        a1.observeScrollOffset({kind = a1_2, offset = a2})
    end

    local function getLogicalScrollOffset(a1) -- Line: 154; upvalues: u23 (ref), getCurrent (val); types: a1: table
        return (math.clamp(a1.scrollOffset - u23, 0, (math.max(0, (getCurrent()).contentLength - a1.viewportLength))))
    end

    local function notifyLogicalScrollOffset(a1) -- Line: 162; upvalues: u3 (ref), u22 (ref); types: a1: number
        local onScrollOffsetChanged = u3.onScrollOffsetChanged

        if onScrollOffsetChanged ~= nil and a1 ~= u22 then
            onScrollOffsetChanged(a1)

            u22 = a1
        end
    end

    local function setCanvasOriginOffset(a1_2, a2)
        -- Line: 170
        -- upvalues: u23 (ref), a1 (val)
        -- types: a1_2: number, a2: boolean?
        if u23 == a1_2 then
            return
        end

        u23 = a1_2
        local onCanvasOriginMoved = a1.onCanvasOriginMoved

        if onCanvasOriginMoved ~= nil and a2 ~= false then
            onCanvasOriginMoved()
        end
    end

    local function reportHostWrite(a1_2)
        -- Line: 181
        -- upvalues: u23 (ref), getCurrent (val), ViewRecycler (upval), a1 (val), u17 (ref), u18 (ref)
        -- upvalues: FFlagViewRecyclerReact084 (upval), u21 (ref), u3 (ref), u22 (ref)
        -- types: a1_2: table
        local v1 = a1_2.scrollOffset - u23
        local viewportLength = a1_2.viewportLength
        local v2 = math.clamp(v1, 0, (math.max(0, (getCurrent()).contentLength - viewportLength)))

        a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.Programmatic, offset = v2})

        u17 = a1_2.scrollOffset
        u18 = v2

        if FFlagViewRecyclerReact084 then
            u21 = a1_2.scrollOffset
            local onScrollOffsetChanged = u3.onScrollOffsetChanged

            if onScrollOffsetChanged ~= nil and v2 ~= u22 then
                onScrollOffsetChanged(v2)

                u22 = v2
            end
        end
    end

    local function publishCanvas()
        -- Line: 196
        -- upvalues: getCurrent (val), u23 (ref), a1 (val), u30 (ref), u31 (ref), u3 (ref), u32 (ref)
        -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), axisMap (upval), u16 (ref)
        -- upvalues: getViewportState (val), setHostScrollOffset (val), ViewRecycler (upval), u17 (ref), u18 (ref)
        -- upvalues: FFlagViewRecyclerReact084 (upval), u21 (ref), u22 (ref)
        local v1 = math.max(0, (getCurrent()).contentLength + u23)
        local v2 = a1.getInstance()

        if v2 ~= nil then
            local v3
            local v4 = false

            if u30 == v2 then
                v4 = u31 == u3.axis
            end

            if (if not v4 then nil else u32) == v1 then
                return v1
            end

            if Disconnected ~= ScrollHostLifecyclePhase.Synchronized or v3 == nil then
                v2.CanvasSize = axisMap.canvasSizeFor(v1, u3.axis)
            else
                if not (v3 <= v1) then
                    local v5 = getViewportState(v2)
                    u16 = u16 + 1
                    v2.CanvasSize = axisMap.canvasSizeFor(v1, u3.axis)

                    if v5 ~= nil then
                        local v6 = math.clamp(v5.scrollOffset, 0, (math.max(0, v1 - v5.viewportLength)))

                        if v6 ~= v5.scrollOffset then
                            setHostScrollOffset(v6)

                            local v7 = {
                                scrollOffset = v6,
                                viewportLength = v5.viewportLength,
                                crossAxisLength = v5.crossAxisLength,
                            }
                            local v8 = v7.scrollOffset - u23
                            local viewportLength_2 = v7.viewportLength
                            local v9 = math.clamp(v8, 0, (math.max(0, (getCurrent()).contentLength - viewportLength_2)))

                            a1.observeScrollOffset({
                                kind = ViewRecycler.ScrollObservationKind.Programmatic,
                                offset = v9,
                            })

                            u17 = v7.scrollOffset
                            u18 = v9

                            if FFlagViewRecyclerReact084 then
                                u21 = v7.scrollOffset
                                local onScrollOffsetChanged = u3.onScrollOffsetChanged

                                if onScrollOffsetChanged ~= nil and v9 ~= u22 then
                                    onScrollOffsetChanged(v9)

                                    u22 = v9
                                end
                            end
                        end
                    end
                else
                    u16 = u16 + 1
                    v2.CanvasSize = axisMap.canvasSizeFor(v1, u3.axis)
                end

                u16 = u16 - 1
            end

            u30 = v2
            u31 = u3.axis
            u32 = v1
        end

        return v1
    end

    local publishViewportSize = nil

    if FFlagViewRecyclerReact084 then
        function publishViewportSize(a1_2) -- Line: 242; upvalues: u36 (ref), a1 (val); types: a1_2: table
            u36 = a1_2.viewportLength
            a1.setViewportSize(a1_2.viewportLength, a1_2.crossAxisLength)
        end
    end

    local function applyProgrammaticScrollOffset(a1_2)
        -- Line: 248
        -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), u16 (ref), setHostScrollOffset (val)
        -- upvalues: a1 (val), getViewportState (val), u23 (ref), getCurrent (val), ViewRecycler (upval), u17 (ref)
        -- upvalues: u18 (ref), FFlagViewRecyclerReact084 (upval), u21 (ref), u3 (ref), u22 (ref)
        -- types: a1_2: number
        if Disconnected ~= ScrollHostLifecyclePhase.Synchronized then
            return
        end

        local v1 = false

        if a1_2 == a1_2 then
            v1 = false

            if a1_2 ~= (1 / 0) then
                v1 = a1_2 ~= (-1 / 0)
            end
        end

        assert(v1, "ScrollHost: invalid offset")

        u16 = u16 + 1
        setHostScrollOffset(a1_2)

        v1 = getViewportState((a1.getInstance()))

        if v1 ~= nil then
            local v2 = v1.scrollOffset - u23
            local viewportLength = v1.viewportLength
            local v3 = math.clamp(v2, 0, (math.max(0, (getCurrent()).contentLength - viewportLength)))

            a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.Programmatic, offset = v3})

            u17 = v1.scrollOffset
            u18 = v3

            if FFlagViewRecyclerReact084 then
                u21 = v1.scrollOffset
                local onScrollOffsetChanged = u3.onScrollOffsetChanged

                if onScrollOffsetChanged ~= nil and v3 ~= u22 then
                    onScrollOffsetChanged(v3)

                    u22 = v3
                end
            end
        end

        u16 = u16 - 1
    end

    local function stopIdleObservation() -- Line: 265; upvalues: u25 (ref), u24 (ref)
        if u25 ~= nil then
            u25:Disconnect()

            u25 = nil
        end

        u24 = 0
    end

    local function stopRecentHostScroll() -- Line: 273; upvalues: u27 (ref), u29 (ref)
        u27 = false

        if u29 ~= nil then
            u29:Disconnect()

            u29 = nil
        end
    end

    local syncAnimationClock = nil
    local stopAnimation = nil

    if FFlagViewRecyclerReact084 then
        local function stopAnimationClock() -- Line: 283; upvalues: u37 (ref)
            if u37 ~= nil then
                u37:Disconnect()

                u37 = nil
            end
        end

        function syncAnimationClock(a1_2)
            -- Line: 290
            -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), stopAnimationClock (ref), u37 (ref)
            -- upvalues: RunService (upval), a1 (val)
            if a1_2.animatedScrollTarget ~= nil
                and Disconnected == ScrollHostLifecyclePhase.Synchronized then
                if u37 == nil then
                    u37 = RunService.Heartbeat:Connect(function(a1_2) -- Line: 294; upvalues: a1 (upval)
                        a1.stepAnimatedScroll(a1_2)
                    end)
                end

                return
            end

            stopAnimationClock()
        end

        function stopAnimation() -- Line: 301; upvalues: u37 (ref), a1 (val)
            if u37 ~= nil then
                a1.stopAnimatedScroll()
            end
        end
    end

    local function markRecentHostScroll() -- Line: 310; upvalues: u27 (ref), u28 (ref), u29 (ref), RunService (upval)
        u27 = true
        u28 = 0

        if u29 == nil then
            u29 = RunService.Heartbeat:Connect(function()
                -- Line: 314
                -- upvalues: u28 (upval), u27 (upval), u29 (upval)
                u28 = u28 + 1

                if u28 >= 2 then
                    u27 = false

                    if u29 ~= nil then
                        u29:Disconnect()

                        u29 = nil
                    end
                end
            end)
        end
    end

    local function getScrollVelocity(a1) -- Line: 323; upvalues: axisMap (upval), u3 (ref); types: a1: userdata
        return axisMap.mainOf(a1:GetScrollVelocity(), u3.axis)
    end

    local function isHostScrolling() -- Line: 327; upvalues: u26 (val), a1 (val), axisMap (upval), u3 (ref), u27 (ref)
        if next(u26) ~= nil then
            return true
        end

        local v1 = a1.getInstance()

        if v1 == nil then
            return false
        end

        if 0.5 <= (math.abs((axisMap.mainOf(v1:GetScrollVelocity(), u3.axis)))) then
            return true
        end

        return u27
    end

    local function isAtLeadingScrollBoundary() -- Line: 341; upvalues: a1 (val), axisMap (upval), u3 (ref)
        local v1 = a1.getInstance()
        local v2 = false

        if v1 ~= nil then
            v2 = (axisMap.mainOf(v1.CanvasPosition, u3.axis)) <= 0.5
        end

        return v2
    end

    local function settleCanvasOriginOffset(a1_2)
        -- Line: 346
        -- upvalues: u23 (ref), u25 (ref), u24 (ref), getViewportState (val), getCurrent (val), a1 (val)
        -- upvalues: applyProgrammaticScrollOffset (val), publishCanvas (val), u3 (ref), u22 (ref)
        -- types: a1_2: number?
        local v1

        if u23 == 0 then
            if u25 ~= nil then
                u25:Disconnect()

                u25 = nil
            end

            u24 = 0

            return
        end

        local v2 = getViewportState(nil)

        if v2 == nil then
            return
        end

        local v3 = a1_2

        if not v3 then
            v1 = v2.scrollOffset - u23
            local viewportLength = v2.viewportLength
            v3 = math.clamp(v1, 0, (math.max(0, (getCurrent()).contentLength - viewportLength)))
        end

        v1 = u23 > 0

        if u23 ~= 0 then
            u23 = 0
            local onCanvasOriginMoved = a1.onCanvasOriginMoved

            if onCanvasOriginMoved ~= nil then
                onCanvasOriginMoved()
            end
        end

        if not v1 then
            publishCanvas()
            applyProgrammaticScrollOffset(v3)
        else
            applyProgrammaticScrollOffset(v3)
            publishCanvas()
        end

        local onScrollOffsetChanged = u3.onScrollOffsetChanged

        if onScrollOffsetChanged ~= nil and v3 ~= u22 then
            onScrollOffsetChanged(v3)

            u22 = v3
        end

        if u25 ~= nil then
            u25:Disconnect()

            u25 = nil
        end

        u24 = 0
    end

    local function observeUntilIdle()
        -- Line: 371
        -- upvalues: u25 (ref), u23 (ref), RunService (upval), u26 (val), a1 (val), axisMap (upval), u3 (ref), u27 (ref)
        -- upvalues: u24 (ref), settleCanvasOriginOffset (val)
        if u25 == nil and u23 ~= 0 then
            u25 = RunService.Heartbeat:Connect(function()
                -- Line: 375
                -- upvalues: u26 (upval), a1 (upval), axisMap (upval), u3 (upval), u27 (upval), u24 (upval)
                -- upvalues: settleCanvasOriginOffset (upval)
                local v1

                if next(u26) == nil then
                    local v2 = a1.getInstance()
                    v1 = if v2 ~= nil then
                        if not (0.5
                            <= (math.abs((axisMap.mainOf(v2:GetScrollVelocity(), u3.axis))))) then
                            u27
                        else
                            true
                    else
                        false
                else
                    v1 = true
                end

                if v1 then
                    u24 = 0
                    return
                end

                u24 = u24 + 1

                if u24 >= 2 then
                    settleCanvasOriginOffset(nil)
                end
            end)
        end
    end

    local function disconnectHost()
        -- Line: 387
        -- upvalues: FFlagViewRecyclerReact084 (upval), stopAnimation (ref), u25 (ref), u24 (ref), u27 (ref), u29 (ref)
        -- upvalues: u15 (val), u26 (val), u8 (ref), u14 (ref), FFlagViewRecyclerReact08 (upval), u30 (ref), u31 (ref)
        -- upvalues: u32 (ref), u36 (ref), u17 (ref), u18 (ref), u21 (ref), u22 (ref), u23 (ref), a1 (val)
        if FFlagViewRecyclerReact084 then
            stopAnimation()
        end

        if u25 ~= nil then
            u25:Disconnect()

            u25 = nil
        end

        u24 = 0
        u27 = false

        if u29 ~= nil then
            u29:Disconnect()

            u29 = nil
        end

        local v1 = u15
        local v2 = nil
        local v3 = nil

        for i, j in v1, v2, v3 do
            j:Disconnect()
        end

        table.clear(u15)
        table.clear(u26)

        if not FFlagViewRecyclerReact084 then
            v1 = nil
            v2 = nil
        else
            v1 = u8
            v2 = u14
        end

        if not FFlagViewRecyclerReact084 then
            v3 = FFlagViewRecyclerReact08
        else
            v3 = false

            if v1 ~= nil then
                v3 = v2 ~= nil
            end
        end

        if v3 then
            if not FFlagViewRecyclerReact084 then
                v1 = u8
                v2 = u14

                if v1 ~= nil and v2 ~= nil then
                    v1.CanvasSize = v2
                end

                u14 = nil
            else
                v1.CanvasSize = v2
            end
        end

        if FFlagViewRecyclerReact084 then
            u14 = nil
        end

        u8 = nil
        u30 = nil
        u31 = nil
        u32 = nil

        if FFlagViewRecyclerReact084 then
            u36 = nil
        end

        u17 = nil
        u18 = nil

        if FFlagViewRecyclerReact084 then
            u21 = nil
        end

        u22 = nil

        if u23 == 0 then
            return
        end

        u23 = 0
        local onCanvasOriginMoved = a1.onCanvasOriginMoved

        if onCanvasOriginMoved ~= nil then
            onCanvasOriginMoved()
        end
    end

    local function synchronizeViewport(a1_2)
        -- Line: 442
        -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), getViewportState (val)
        -- upvalues: FFlagViewRecyclerReact084 (upval), publishViewportSize (ref), a1 (val)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u16 (ref), u23 (ref), getCurrent (val), ViewRecycler (upval)
        -- upvalues: u17 (ref), u18 (ref), u21 (ref), u3 (ref), u22 (ref)
        -- types: a1_2: userdata
        local v1, v2, v3

        if Disconnected ~= ScrollHostLifecyclePhase.Synchronized then
            return
        end

        local v4 = getViewportState(a1_2)

        if v4 == nil then
            return
        end

        if not FFlagViewRecyclerReact084 then
            a1.setViewportSize(v4.viewportLength, v4.crossAxisLength)

            v1 = nil

            if not FFlagViewRecyclerReact08 then
                v1 = getViewportState(a1_2)
            end

            if if not FFlagViewRecyclerReact08 then v1 ~= nil else u16 == 0 then
                if not FFlagViewRecyclerReact08 then
                    v4 = v1
                else
                    v1 = getViewportState(a1_2)

                    if v1 ~= nil then
                        v4 = v1
                    end

                    v3 = v4.scrollOffset - u23
                    local viewportLength = v4.viewportLength
                    v2 = math.clamp(v3, 0, (math.max(0, (getCurrent()).contentLength - viewportLength)))

                    a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.Programmatic, offset = v2})

                    u17 = v4.scrollOffset
                    u18 = v2

                    if FFlagViewRecyclerReact084 then
                        u21 = v4.scrollOffset
                        local onScrollOffsetChanged = u3.onScrollOffsetChanged

                        if onScrollOffsetChanged ~= nil and v2 ~= u22 then
                            onScrollOffsetChanged(v2)

                            u22 = v2
                        end
                    end
                end
            end
        else
            publishViewportSize(v4)
        end

        if if not FFlagViewRecyclerReact084 then not FFlagViewRecyclerReact08 else u16 == 0 then
            if FFlagViewRecyclerReact084 then
                v1 = getViewportState(a1_2)

                if v1 ~= nil then
                    v4 = v1
                end
            end

            v3 = v4.scrollOffset - u23
            local viewportLength_2 = v4.viewportLength
            v2 = math.clamp(v3, 0, (math.max(0, (getCurrent()).contentLength - viewportLength_2)))

            a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.Programmatic, offset = v2})

            u17 = v4.scrollOffset
            u18 = v2

            if FFlagViewRecyclerReact084 then
                u21 = v4.scrollOffset
                local onScrollOffsetChanged_2 = u3.onScrollOffsetChanged

                if onScrollOffsetChanged_2 ~= nil and v2 ~= u22 then
                    onScrollOffsetChanged_2(v2)

                    u22 = v2
                end
            end
        end

        local onViewportChanged = u3.onViewportChanged

        if onViewportChanged ~= nil then
            onViewportChanged(a1_2.AbsoluteWindowSize)
        end
    end

    local function synchronizeScrollOffset(a1_2, a2)
        -- Line: 494
        -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), getViewportState (val), u23 (ref)
        -- upvalues: getCurrent (val), FFlagViewRecyclerReact084 (upval), u21 (ref), u16 (ref), u17 (ref), u36 (ref)
        -- upvalues: axisMap (upval), u3 (ref), publishViewportSize (ref), ViewRecycler (upval), a1 (val), u18 (ref)
        -- upvalues: u22 (ref), setHostScrollOffset (val), u27 (ref), u28 (ref), u29 (ref), RunService (upval)
        -- upvalues: u24 (ref), settleCanvasOriginOffset (val)
        -- types: a1_2: userdata, a2: boolean?
        if Disconnected ~= ScrollHostLifecyclePhase.Synchronized then
            return
        end

        local v1 = getViewportState(a1_2)

        if v1 == nil then
            return
        end

        local v2 = v1.scrollOffset - u23
        local viewportLength = v1.viewportLength
        local v3 = math.clamp(v2, 0, (math.max(0, (getCurrent()).contentLength - viewportLength)))

        if FFlagViewRecyclerReact084 then
            u21 = v1.scrollOffset
        end

        local v4 = u16 == 0

        if v4 and u17 ~= nil then
            if not ((math.abs(v1.scrollOffset - u17)) < 0.5) then
                u17 = nil
            else
                v4 = false
            end
        end

        if FFlagViewRecyclerReact084 then
            v2 = u36

            if v4 and v2 ~= nil and v1.viewportLength ~= v2 then
                local v5
                local v6 = math.max(0, (axisMap.mainOf(a1_2.AbsoluteCanvasSize, u3.axis)) - v1.viewportLength)
                local v7 = false

                if v2 < v1.viewportLength then
                    v7 = (math.abs(v1.scrollOffset - v6)) < 0.5
                end

                local v8 = v1.scrollOffset - u23
                publishViewportSize(v1)

                v1 = getViewportState(a1_2) or v1

                if v7 then
                    local v9 = v1.scrollOffset - u23
                    local viewportLength_3 = v1.viewportLength
                    v5 = math.clamp(v9, 0, (math.max(0, (getCurrent()).contentLength - viewportLength_3)))

                    a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.Programmatic, offset = v5})

                    u17 = v1.scrollOffset
                    u18 = v5

                    if FFlagViewRecyclerReact084 then
                        u21 = v1.scrollOffset
                        local onScrollOffsetChanged = u3.onScrollOffsetChanged

                        if onScrollOffsetChanged ~= nil and v5 ~= u22 then
                            onScrollOffsetChanged(v5)

                            u22 = v5
                        end
                    end

                    v4 = false
                elseif v1.scrollOffset ~= v8 + u23 then
                    u16 = u16 + 1
                    setHostScrollOffset(v8 + u23)

                    u16 = u16 - 1
                    v1 = getViewportState(a1_2) or v1
                    u17 = v1.scrollOffset
                end

                v5 = v1.scrollOffset - u23
                local viewportLength_4 = v1.viewportLength
                v3 = math.clamp(v5, 0, (math.max(0, (getCurrent()).contentLength - viewportLength_4)))
            end
        end

        if v4 and a2 == true then
            u27 = true
            u28 = 0

            if u29 == nil then
                u29 = RunService.Heartbeat:Connect(function()
                    -- Line: 314
                    -- upvalues: u28 (upval), u27 (upval), u29 (upval)
                    u28 = u28 + 1

                    if u28 >= 2 then
                        u27 = false

                        if u29 ~= nil then
                            u29:Disconnect()

                            u29 = nil
                        end
                    end
                end)
            end
        end

        if v4 and v3 ~= u18 then
            a1.observeScrollOffset({kind = ViewRecycler.ScrollObservationKind.User, offset = v3})

            u18 = v3
        end

        if v4 and u23 ~= 0 then
            u24 = 0

            if v1.scrollOffset <= 0.5 then
                settleCanvasOriginOffset(nil)
            end
        end

        local onScrollOffsetChanged_2 = u3.onScrollOffsetChanged

        if onScrollOffsetChanged_2 ~= nil and v3 ~= u22 then
            onScrollOffsetChanged_2(v3)

            u22 = v3
        end
    end

    local function isPointerInput(a1) -- Line: 566; types: a1: userdata
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.Touch then
            v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
        end

        return v1
    end

    local function connectHost(a1_2)
        -- Line: 570
        -- upvalues: u8 (ref), disconnectHost (val), FFlagViewRecyclerReact084 (upval), u14 (ref)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u15 (val), u3 (ref), a1 (val), publishCanvas (val)
        -- upvalues: synchronizeViewport (val), synchronizeScrollOffset (val), RunService (upval), Disconnected (ref)
        -- upvalues: ScrollHostLifecyclePhase (upval), axisMap (upval), u21 (ref), u26 (val), stopAnimation (ref)
        -- upvalues: UserInputService (upval)
        -- types: a1_2: userdata?
        if u8 == a1_2 then
            return
        end

        disconnectHost()

        u8 = a1_2

        if a1_2 ~= nil and typeof(a1_2) == "Instance" then
            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                u14 = a1_2.CanvasSize
            end

            table.insert(
                u15,
                ((a1_2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                    -- Line: 589
                    -- upvalues: u3 (upval), a1 (upval), publishCanvas (upval), synchronizeViewport (upval), a1_2 (val)
                    u3 = a1.getConfiguration()
                    publishCanvas()
                    synchronizeViewport(a1_2)
                end))
            )

            table.insert(
                u15,
                ((a1_2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 597
                    -- upvalues: u3 (upval), a1 (upval), synchronizeScrollOffset (upval), a1_2 (val)
                    u3 = a1.getConfiguration()
                    synchronizeScrollOffset(a1_2, true)
                end))
            )

            table.insert(
                u15,
                ((if not FFlagViewRecyclerReact084 then a1_2.InputBegan else RunService.RenderStepped):Connect(
                    if not FFlagViewRecyclerReact084 then
                        function(a1) -- Line: 622; upvalues: u26 (upval)
                            local v1 = true

                            if a1.UserInputType ~= Enum.UserInputType.Touch then
                                v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
                            end

                            if v1 then
                                u26[a1] = true
                            end
                        end
                    else
                        function()
                            -- Line: 612
                            -- upvalues: Disconnected (upval), ScrollHostLifecyclePhase (upval), axisMap (upval)
                            -- upvalues: a1_2 (val), u3 (upval), u21 (upval), a1 (upval)
                            -- upvalues: synchronizeScrollOffset (upval)
                            if Disconnected == ScrollHostLifecyclePhase.Synchronized
                                and (axisMap.mainOf(a1_2.CanvasPosition, u3.axis)) ~= u21 then
                                u3 = a1.getConfiguration()
                                synchronizeScrollOffset(a1_2, true)
                            end
                        end
                ))
            )

            if FFlagViewRecyclerReact084 then
                table.insert(
                    u15,
                    (a1_2.InputBegan:Connect(function(a1) -- Line: 634; upvalues: u26 (upval), stopAnimation (upval)
                        local v1 = true

                        if a1.UserInputType ~= Enum.UserInputType.Touch then
                            v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
                        end

                        if v1 then
                            u26[a1] = true
                            stopAnimation()
                        end
                    end))
                )

                table.insert(
                    u15,
                    (a1_2.InputChanged:Connect(function(a1) -- Line: 643; upvalues: stopAnimation (upval)
                        if a1.UserInputType == Enum.UserInputType.MouseWheel then
                            stopAnimation()
                        end
                    end))
                )
            end

            table.insert(
                u15,
                (a1_2.InputEnded:Connect(function(a1) -- Line: 652; upvalues: u26 (upval)
                    u26[a1] = nil
                end))
            )

            table.insert(
                u15,
                (UserInputService.InputEnded:Connect(function(a1) -- Line: 658; upvalues: u26 (upval)
                    u26[a1] = nil
                end))
            )
        end
    end

    return {
        connect = function()
            -- Line: 692
            -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), u7 (ref), u3 (ref), a1 (val), axis (ref)
            -- upvalues: connectHost (val), publishCanvas (val), synchronizeViewport (val)
            -- upvalues: synchronizeScrollOffset (val), disconnectHost (val)
            assert(Disconnected == ScrollHostLifecyclePhase.Disconnected, "ScrollHost: already connected")

            u7 = u7 + 1
            local u11 = u7
            u3 = a1.getConfiguration()
            axis = u3.axis
            Disconnected = ScrollHostLifecyclePhase.Priming

            connectHost(a1.getInstance())

            local success, err = pcall(function()
                -- Line: 700
                -- upvalues: Disconnected (upval), ScrollHostLifecyclePhase (upval), publishCanvas (upval), a1 (upval)
                -- upvalues: synchronizeViewport (upval), synchronizeScrollOffset (upval)
                Disconnected = ScrollHostLifecyclePhase.Synchronized
                publishCanvas()

                local v1 = a1.getInstance()

                if v1 ~= nil then
                    synchronizeViewport(v1)
                    synchronizeScrollOffset(v1)
                end
            end)

            if not success then
                Disconnected = ScrollHostLifecyclePhase.Disconnected
                disconnectHost()
                error(err, 0)
            end

            local u36 = false

            return function()
                -- Line: 715
                -- upvalues: u36 (ref), Disconnected (upval), ScrollHostLifecyclePhase (upval), u7 (upval), u11 (val)
                -- upvalues: disconnectHost (upval)
                if u36 then
                    return
                end

                u36 = true

                if Disconnected ~= ScrollHostLifecyclePhase.Disconnected and u7 == u11 then
                    Disconnected = ScrollHostLifecyclePhase.Disconnected
                    disconnectHost()
                end
            end
        end,
        scrollingFrameChanged = function()
            -- Line: 664
            -- upvalues: Disconnected (ref), ScrollHostLifecyclePhase (upval), u3 (ref), a1 (val), connectHost (val)
            -- upvalues: publishCanvas (val), synchronizeViewport (val), synchronizeScrollOffset (val)
            if Disconnected == ScrollHostLifecyclePhase.Disconnected then
                return
            end

            u3 = a1.getConfiguration()
            local v1 = a1.getInstance()

            connectHost(v1)

            if v1 ~= nil then
                publishCanvas()
                synchronizeViewport(v1)
                synchronizeScrollOffset(v1)
            end
        end,
        configurationChanged = function()
            -- Line: 678
            -- upvalues: u3 (ref), a1 (val), axis (ref), Disconnected (ref), ScrollHostLifecyclePhase (upval)
            -- upvalues: publishCanvas (val), synchronizeViewport (val), synchronizeScrollOffset (val)
            u3 = a1.getConfiguration()
            local v1 = u3
            local v2 = v1.axis ~= axis
            axis = v1.axis

            if Disconnected ~= ScrollHostLifecyclePhase.Disconnected and v2 then
                local v3 = a1.getInstance()

                if v3 ~= nil then
                    publishCanvas()
                    synchronizeViewport(v3)
                    synchronizeScrollOffset(v3)
                end
            end
        end,
        applyRecord = function(a1_2, a2)
            -- Line: 727
            -- upvalues: FFlagViewRecyclerReact084 (upval), syncAnimationClock (ref), Disconnected (ref)
            -- upvalues: ScrollHostLifecyclePhase (upval), u3 (ref), a1 (val), u23 (ref), u26 (val), axisMap (upval)
            -- upvalues: u27 (ref), publishCanvas (val), u24 (ref), u25 (ref), RunService (upval)
            -- upvalues: settleCanvasOriginOffset (val), u18 (ref), u22 (ref), applyProgrammaticScrollOffset (val)
            -- types: a2: function
            local v1, v2, v3

            if FFlagViewRecyclerReact084 then
                syncAnimationClock(a1_2)
            end

            if Disconnected == ScrollHostLifecyclePhase.Disconnected then
                a2()
                return
            end

            u3 = a1.getConfiguration()
            local scrollCorrection = a1_2.scrollCorrection
            local scrollOffset = if not a1_2.scrollPositionChanged then
                nil
            else
                a1_2.scrollState.scrollOffset

            if scrollCorrection == 0 then
                v1 = false

                if u23 ~= 0 then
                    if next(u26) == nil then
                        v2 = a1.getInstance()
                        v1 = if v2 ~= nil then
                            if not (0.5
                                <= (math.abs((axisMap.mainOf(v2:GetScrollVelocity(), u3.axis))))) then
                                u27
                            else
                                true
                        else
                            false
                    else
                        v1 = true
                    end
                end
            elseif next(u26) == nil then
                v2 = a1.getInstance()
                v1 = if v2 ~= nil then
                    if not (0.5
                        <= (math.abs((axisMap.mainOf(v2:GetScrollVelocity(), u3.axis))))) then
                        u27
                    else
                        true
                else
                    false
            else
                v1 = true
            end

            local scrollPositionFollowsCorrection = false

            if scrollCorrection ~= 0 then
                scrollPositionFollowsCorrection = a1_2.scrollPositionFollowsCorrection

                if scrollPositionFollowsCorrection then
                    scrollPositionFollowsCorrection = v1

                    if scrollPositionFollowsCorrection then
                        local v4 = a1.getInstance()
                        v3 = false

                        if v4 ~= nil then
                            v3 = (axisMap.mainOf(v4.CanvasPosition, u3.axis)) <= 0.5
                        end

                        scrollPositionFollowsCorrection = not v3
                    end
                end
            end

            if not scrollPositionFollowsCorrection then
                a2()

                if u23 == 0 then
                    if a1_2.scrollPositionChanged or a1_2.contentLengthChanged then
                        publishCanvas()
                    end

                    if scrollOffset ~= nil then
                        applyProgrammaticScrollOffset(scrollOffset)
                    end
                elseif scrollOffset ~= nil then
                    settleCanvasOriginOffset(scrollOffset)
                elseif v1 then
                    if a1_2.scrollPositionChanged or a1_2.contentLengthChanged then
                        publishCanvas()
                    end

                    if scrollOffset ~= nil then
                        applyProgrammaticScrollOffset(scrollOffset)
                    end
                else
                    settleCanvasOriginOffset(scrollOffset)
                end
            else
                v3 = u23 - scrollCorrection

                if u23 ~= v3 then
                    u23 = v3

                    if a1.onCanvasOriginMoved ~= nil then end
                end

                a2()

                if a1.onCanvasOriginMoved ~= nil then
                    a1.onCanvasOriginMoved()
                end

                publishCanvas()

                u24 = 0

                if u25 == nil and u23 ~= 0 then
                    u25 = RunService.Heartbeat:Connect(function()
                        -- Line: 375
                        -- upvalues: u26 (upval), a1 (upval), axisMap (upval), u3 (upval), u27 (upval), u24 (upval)
                        -- upvalues: settleCanvasOriginOffset (upval)
                        local v1

                        if next(u26) == nil then
                            local v2 = a1.getInstance()
                            v1 = if v2 ~= nil then
                                if not (0.5
                                    <= (math.abs((axisMap.mainOf(v2:GetScrollVelocity(), u3.axis))))) then
                                    u27
                                else
                                    true
                            else
                                false
                        else
                            v1 = true
                        end

                        if v1 then
                            u24 = 0
                            return
                        end

                        u24 = u24 + 1

                        if u24 >= 2 then
                            settleCanvasOriginOffset(nil)
                        end
                    end)
                end

                if scrollOffset ~= nil then
                    u18 = scrollOffset
                    local onScrollOffsetChanged = u3.onScrollOffsetChanged

                    if onScrollOffsetChanged ~= nil and scrollOffset ~= u22 then
                        onScrollOffsetChanged(scrollOffset)

                        u22 = scrollOffset
                    end
                end
            end

            if a1_2.contentLengthChanged then
                local onContentLengthChanged = u3.onContentLengthChanged

                if onContentLengthChanged ~= nil then
                    onContentLengthChanged(a1_2.contentLength)
                end
            end

            if a1_2.startReached and u3.onStartReached ~= nil then
                u3.onStartReached()
            end

            if a1_2.endReached and u3.onEndReached ~= nil then
                u3.onEndReached()
            end
        end,
        getCanvasOriginOffset = function() -- Line: 797; upvalues: u23 (ref)
            return u23
        end,
        isReady = function() -- Line: 800; upvalues: u3 (ref), a1 (val), getViewportState (val)
            u3 = a1.getConfiguration()
            return getViewportState(nil) ~= nil
        end,
    }
end

return v1