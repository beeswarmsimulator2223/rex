-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SwipeableToast.useSwipeableToastViewModel
-- Decompile time: 25.34 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Constants = require(script.Parent.Constants)

require(script.Parent.SwipeableToastView)

local createSwipeMachine = require(script.Parent.createSwipeMachine)
local swipeMath = require(script.Parent.swipeMath)
local pagerPressBlockers = require(Moments.Components.VerticalPager.pagerPressBlockers)
local snapMath = require(Moments.Components.VerticalPager.snapMath)
local useTouchScrollEnabled = require(Moments.Hooks.useTouchScrollEnabled)
local usePreferences = Foundation.Hooks.usePreferences

local function isWithin(a1, a2) -- Line: 63; types: a1: userdata, a2: vector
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
    -- Line: 72
    -- upvalues: usePreferences (val), useTouchScrollEnabled (val), React (val), swipeMath (val)
    -- upvalues: createSwipeMachine (val), RunService (val), snapMath (val), Constants (val), pagerPressBlockers (val)
    -- upvalues: UserInputService (val)
    -- types: a1: table
    local reducedMotion = usePreferences().reducedMotion
    local u5 = useTouchScrollEnabled()
    local u9, v1 = React.useState(nil)
    local v2, u15 = React.useState(0)
    local u23 = swipeMath.createLayout(a1.hostSize.X, a1.width, a1.restTop, v2)
    local u27 = React.useRef(u23)
    u27.current = u23
    local u31 = React.useRef(a1)
    u31.current = a1
    local u35 = React.useState(function() -- Line: 86; upvalues: createSwipeMachine (upval), reducedMotion (val)
        return createSwipeMachine(reducedMotion)
    end)

    u35.setReducedMotion(reducedMotion)

    local v3, u43 = React.useBinding(0)
    local v4, u48 = React.useBinding(false)
    local v5, u53 = React.useBinding(false)
    local u57, u58 = React.useBinding(false)
    local u62 = React.useRef(nil)
    local u66 = React.useRef(0)
    local v6 = {u9, u35}
    local u73 = React.useMemo(
        function()
            -- Line: 99
            -- upvalues: u27 (val), swipeMath (upval), RunService (upval), snapMath (upval), Constants (upval)
            -- upvalues: u43 (val), u35 (val), u9 (val), pagerPressBlockers (upval), u58 (val), u48 (val), u53 (val)
            -- upvalues: u66 (val), u31 (val)
            local u0 = false
            local u1 = nil
            local u2 = nil
            local u3 = nil
            local u4 = nil

            local function canvasFor(a1) -- Line: 106; upvalues: u27 (upval)
                local current = u27.current

                if a1 == "exit" then
                    return current.exit
                end

                return current.rest
            end

            local function offsetFor(a1) -- Line: 111; upvalues: swipeMath (upval), u27 (upval)
                local offsetForCanvas = swipeMath.offsetForCanvas
                local current = u27.current

                return offsetForCanvas(if a1 ~= "exit" then current.rest else current.exit, u27.current)
            end

            local function stopSpring() -- Line: 115; upvalues: u1 (ref)
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end
            end

            local function stopTimer() -- Line: 122; upvalues: u2 (ref)
                if u2 then
                    task.cancel(u2)

                    u2 = nil
                end
            end

            local function startSpring(a1, a2, a3)
                -- Line: 131
                -- upvalues: u1 (ref), swipeMath (upval), u27 (upval), RunService (upval), snapMath (upval)
                -- upvalues: Constants (upval), u43 (upval), u4 (ref), u35 (upval)
                -- types: a1: userdata, a3: number
                if u1 then
                    u1:Disconnect()

                    u1 = nil
                end

                local Y = a1.CanvasPosition.Y
                local u17 = swipeMath.offsetForCanvas(Y, u27.current)
                local u25 = a3 * swipeMath.offsetSlope(Y, u27.current)

                a1:ResetScrollVelocity()

                u1 = RunService.Heartbeat:Connect(function(a1_2)
                    -- Line: 137
                    -- upvalues: a1 (val), a2 (val), swipeMath (upval), u27 (upval), u17 (ref), u25 (ref)
                    -- upvalues: snapMath (upval), Constants (upval), u43 (upval), u1 (upval), u4 (upval), u35 (upval)
                    -- types: a1_2: number
                    local exit_2
                    a1:ResetScrollVelocity()

                    local offsetForCanvas = swipeMath.offsetForCanvas
                    local current = u27.current
                    local v1 = offsetForCanvas(if a2 ~= "exit" then current.rest else current.exit, u27.current)
                    local v2, v3 = snapMath.advanceCriticalDampedSpring(u17, u25, v1, math.min(a1_2, Constants.MAX_SPRING_DELTA), Constants.ANIMATION_SPEED)
                    u17 = v2
                    v2 = false

                    if (math.abs(v1 - u17)) < Constants.POSITION_THRESHOLD then
                        v2 = (math.abs(v3)) < Constants.VELOCITY_THRESHOLD
                    end

                    if v2 then
                        u17 = v1
                    end

                    if not v2 then
                        exit_2 = swipeMath.canvasForOffset(u17, u27.current)
                    else
                        local current_2 = u27.current
                        exit_2 = if a2 ~= "exit" then current_2.rest else current_2.exit
                    end

                    a1.CanvasPosition = Vector2.new(0, exit_2)
                    u43(a1.CanvasPosition.Y)

                    if v2 or a2 == "exit" and swipeMath.isOffscreen(exit_2, u27.current) then
                        if u1 then
                            u1:Disconnect()

                            u1 = nil
                        end

                        u4(u35.settled())
                    end
                end)
            end

            local function syncInteractive()
                -- Line: 167
                -- upvalues: u35 (upval), u3 (ref), u9 (upval), pagerPressBlockers (upval), u58 (upval)
                local v1 = u35.getPhase()
                local v2 = true

                if v1 ~= "resting" then
                    v2 = true

                    if v1 ~= "dragging" then
                        v2 = v1 == "settling"
                    end
                end

                if not v2 or u3 ~= nil then
                    if not v2 and u3 ~= nil then
                        u3()

                        u3 = nil
                    end
                elseif u9 then
                    u3 = pagerPressBlockers.register(u9)
                elseif not v2 and u3 ~= nil then
                    u3()

                    u3 = nil
                end

                u58(v2)
            end

            function u4(a1)
                -- Line: 179
                -- upvalues: u0 (ref), u48 (upval), u1 (ref), u53 (upval), u9 (upval), u27 (upval), u43 (upval)
                -- upvalues: u66 (upval), startSpring (val), u31 (upval), u2 (ref), syncInteractive (val)
                -- types: a1: table
                local current, current_2, kind, new, v1, v2

                if u0 then
                    return
                end

                local v3 = nil
                local v4 = nil

                for i, j in a1, v3, v4 do
                    kind = j.kind

                    if kind == "expand" then
                        u48(true)
                    elseif kind == "collapse" then
                        u48(false)
                    elseif kind == "jump" then
                        if u1 then
                            u1:Disconnect()

                            u1 = nil
                        end

                        u53(true)

                        if u9 then
                            u9:ResetScrollVelocity()

                            v2 = u9
                            new = Vector2.new
                            v1 = j.target or "rest"
                            current = u27.current
                            v2.CanvasPosition = new(0, if v1 ~= "exit" then current.rest else current.exit)

                            u43(u9.CanvasPosition.Y)
                        end
                    elseif kind == "spring" then
                        u53(true)

                        if u9 then
                            current_2 = if not j.carryVelocity then 0 else u66.current
                            startSpring(u9, j.target or "rest", current_2)
                        end
                    elseif kind ~= "stopSpring" then
                        if kind == "dismiss" then
                            u31.current.onDismiss()
                        elseif kind == "exited" then
                            u53(false)
                            u31.current.onExited()
                        elseif kind ~= "pauseTimer" then
                            if kind == "restartTimer" then
                                if u2 then
                                    task.cancel(u2)

                                    u2 = nil
                                end

                                u2 = task.delay(
                                    u31.current.duration,
                                    function() -- Line: 214; upvalues: u2 (upval), u0 (upval), u31 (upval)
                                        u2 = nil

                                        if not u0 then
                                            u31.current.onDismiss()
                                        end
                                    end
                                )
                            end
                        elseif u2 then
                            task.cancel(u2)

                            u2 = nil
                        end
                    elseif u1 then
                        u1:Disconnect()

                        u1 = nil
                    end
                end

                if not u0 then
                    syncInteractive()
                end
            end

            return {
                runActions = u4,
                syncInteractive = syncInteractive,
                dispose = function() -- Line: 230; upvalues: u0 (ref), u1 (ref), u2 (ref), u3 (ref)
                    u0 = true

                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end

                    if u2 then
                        task.cancel(u2)

                        u2 = nil
                    end

                    if u3 ~= nil then
                        u3()

                        u3 = nil
                    end
                end,
            }
        end,
        v6
    )
    local v7 = {u73}

    React.useEffect(
        function() -- Line: 242; upvalues: u73 (val)
            u73.syncInteractive()
            return u73.dispose
        end,
        v7
    )

    local u82 = v2 > 0
    local v8 = {u73, u35, u82, u9}

    React.useEffect(
        function() -- Line: 248; upvalues: u9 (val), u82 (val), u73 (val), u35 (val)
            if u9 and u82 then
                u73.runActions(u35.start())
            end
        end,
        v8
    )

    local useEffect_3 = React.useEffect
    v8 = {u73, u35, a1.isExiting}

    useEffect_3(
        function() -- Line: 254; upvalues: a1 (val), u73 (val), u35 (val)
            if a1.isExiting then
                u73.runActions(u35.requestExit())
            end
        end,
        v8
    )

    v8 = {u73, u35, u9}
    React.useEffect(
        function()
            -- Line: 260
            -- upvalues: u9 (val), UserInputService (upval), u62 (val), u57 (val), u73 (val), u35 (val), u66 (val)
            -- upvalues: u27 (val), swipeMath (upval)
            local u0 = u9

            if not u0 then
                return nil
            end

            local u7 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 268
                -- upvalues: u62 (upval), u57 (upval), u0 (val), u73 (upval), u35 (upval)
                -- types: a1: userdata
                if a1.UserInputType == Enum.UserInputType.Touch
                    and u62.current == nil
                    and u57:getValue() then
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
                        u62.current = {input = a1, canvasY = u0.CanvasPosition.Y}
                        u73.runActions(u35.press())
                    end
                end
            end)
            local u13 = UserInputService.InputEnded:Connect(function(a1)
                -- Line: 281
                -- upvalues: u62 (upval), u0 (val), u66 (upval), u27 (upval), swipeMath (upval), u73 (upval)
                -- upvalues: u35 (upval)
                -- types: a1: userdata
                local current = u62.current

                if current ~= nil and current.input == a1 then
                    u62.current = nil
                    local Y = u0:GetScrollVelocity().Y
                    u66.current = Y
                    local current_2 = u27.current
                    local Y_2 = u0.CanvasPosition.Y
                    local v1 = swipeMath.offsetForCanvas(Y_2, current_2)
                    local v2 = Y * swipeMath.offsetSlope(Y_2, current_2)

                    u73.runActions(u35.release(swipeMath.resolveRelease(v1, v2, current_2.cardHeight)))
                end
            end)

            return function()
                -- Line: 297
                -- upvalues: u7 (val), u13 (val), u62 (upval), u66 (upval), u73 (upval), u35 (upval)
                u7:Disconnect()
                u13:Disconnect()

                if u62.current ~= nil then
                    u62.current = nil
                    u66.current = 0

                    u73.runActions(u35.release("rest"))
                end
            end
        end,
        v8
    )

    v8 = {u73, u35}
    v6 = React.useCallback(
        function(a1)
            -- Line: 308
            -- upvalues: u43 (val), u62 (val), Constants (upval), u73 (val), u35 (val)
            -- types: a1: userdata
            local Y = a1.CanvasPosition.Y
            u43(Y)

            local current = u62.current

            if current ~= nil then
                local v1 = math.abs(Y - current.canvasY)

                if Constants.POSITION_THRESHOLD < v1 then
                    u73.runActions(u35.scroll())
                end
            end
        end,
        v8
    )
    v7 = React.useCallback(
        function(a1) -- Line: 317; upvalues: u15 (val); types: a1: userdata
            u15(a1.AbsoluteSize.Y)
        end,
        {}
    )

    return {
        scrollerRef = v1,
        scrollerPosition = v4:map(function(a1) -- Line: 323; upvalues: u23 (val); types: a1: boolean
            if a1 then
                return (UDim2.new())
            end

            return (UDim2.fromOffset(u23.restLeft, u23.restTop))
        end),
        scrollerSize = v4:map(function(a1) -- Line: 326; upvalues: u23 (val); types: a1: boolean
            if a1 then
                return (UDim2.fromScale(1, 1))
            end

            return (UDim2.fromOffset(u23.width, u23.cardHeight))
        end),
        canvasSize = UDim2.new(0, 0, 1, u23.exit),
        scrollingEnabled = u57:map(function(a1) -- Line: 332; upvalues: u5 (val); types: a1: boolean
            return a1 and u5
        end),
        onCanvasPositionChanged = v6,
        cardPosition = (React.joinBindings({canvasY = v3, expanded = v4})):map(function(a1)
            -- Line: 339
            -- upvalues: swipeMath (upval), u23 (val)
            -- types: a1: table
            local v1, v2 = swipeMath.cardCanvasPosition(a1.canvasY, a1.expanded, u23)
            return UDim2.fromOffset(v1, v2)
        end),
        cardVisible = v5,
        cardWidth = a1.width,
        onCardSizeChanged = v7,
        card = a1.card,
        ZIndex = a1.ZIndex,
    }
end