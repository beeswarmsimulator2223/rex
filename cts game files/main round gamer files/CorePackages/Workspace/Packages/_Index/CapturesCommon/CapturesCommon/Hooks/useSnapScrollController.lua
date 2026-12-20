-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Hooks.useSnapScrollController
-- Decompile time: 7.05 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactUtils = require(Parent.ReactUtils)
local NavigationType = require(Parent_2.Enums.NavigationType)
local isPointWithinBounds = require(Parent_2.Utils.isPointWithinBounds)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useEventConnection = ReactUtils.useEventConnection
local useMotor = ReactOtter.useMotor
local useRef = React.useRef
local useState = React.useState

return function(a1, a2, a3, a4)
    -- Line: 26
    -- upvalues: useRef (val), useState (val), useCallback (val), useMotor (val), React (val), ReactOtter (val)
    -- upvalues: NavigationType (val), useEffect (val), useEventConnection (val), UserInputService (val)
    -- upvalues: isPointWithinBounds (val)
    -- types: a1: boolean, a2: number, a3: userdata, a4: number
    local u6 = useRef(nil)
    local u9, u10 = useState(a2)
    local u13 = useRef(nil)
    local u16 = useRef(false)
    local u19 = useRef(nil)
    local u22 = useRef(nil)
    local u25 = useRef(nil)
    local u28 = useRef(nil)
    local u31 = useRef(false)
    local v1 = useCallback(
        function(a1) -- Line: 42; upvalues: u13 (val)
            if not u13.current then
                return
            end

            u13.current.Position = UDim2.new(0.5, 0, 0, a1)
        end,
        {}
    )
    local v2 = useCallback(
        function() -- Line: 50; upvalues: u16 (val)
            u16.current = false
        end,
        {}
    )
    local u47 = useMotor((a2 - 1) * -a3.Y, v1, v2)
    local v3 = {a1, a3, a4, u47}
    local u56 = React.useCallback(
        function(a1_2, a2)
            -- Line: 57
            -- upvalues: a1 (val), u13 (val), u6 (val), u16 (val), u31 (val), a4 (val), a3 (val), u47 (val)
            -- upvalues: ReactOtter (upval), u10 (val)
            -- types: a1_2: number, a2: boolean?
            if a1
                and u13.current
                and u6.current
                and not u16.current
                and not u31.current
                and not (a4 < 1) then
                assert(u13.current ~= nil, "motionRef.current is nil")

                u16.current = true
                local v1 = math.clamp(a1_2, 1, a4)
                local v2 = (v1 - 1) * -a3.Y

                if not a2 then
                    u47(
                        ReactOtter.spring(
                            v2,
                            {frequency = 8}
                        )
                    )
                else
                    u47(ReactOtter.instant(v2))
                end

                u10(v1)
            end
        end,
        v3
    )
    local v4 = {u9, u56}
    local u63 = React.useCallback(
        function(a1, a2) -- Line: 86; upvalues: NavigationType (upval), u56 (val), u9 (val); types: a2: boolean?
            if a1 == NavigationType.Previous then
                u56(u9 - 1, a2)
                return
            end

            if a1 == NavigationType.Next then
                u56(u9 + 1, a2)
                return
            end

            u56(u9, a2)
        end,
        v4
    )
    local v5 = {a3, u63}

    useEffect(
        function() -- Line: 96; upvalues: u13 (val), u19 (val), a3 (val), u16 (val), u63 (val), NavigationType (upval)
            if u13.current and u19.current ~= a3 then
                u16.current = false
                u63(NavigationType.Current, true)

                u19.current = a3
            end
        end,
        v5
    )

    v5 = {u63}
    useEventConnection(
        UserInputService.TouchPinch,
        (React.useCallback(
            function(a1, a2, a3, a4, a5)
                -- Line: 106
                -- upvalues: u63 (val), NavigationType (upval), u31 (val), u25 (val)
                if a4 == Enum.UserInputState.Begin then
                    u63(NavigationType.Current)

                    u31.current = true

                    return
                end

                if a4 == Enum.UserInputState.End then
                    u31.current = false
                    u25.current = nil
                end
            end,
            v5
        ))
    )

    local v6 = {a1, u47}
    useEventConnection(
        UserInputService.TouchStarted,
        (React.useCallback(
            function(a1_2)
                -- Line: 118
                -- upvalues: a1 (val), u13 (val), u6 (val), u25 (val), isPointWithinBounds (upval), u22 (val), u28 (val)
                -- upvalues: u47 (val), ReactOtter (upval)
                -- types: a1_2: userdata
                if a1 and u13.current and u6.current and not u25.current then
                    if not isPointWithinBounds(Vector2.new(a1_2.Position.X, a1_2.Position.Y), u6.current.AbsolutePosition, u6.current.AbsoluteSize) then
                        return
                    end

                    u22.current = u13.current.Position.Y.Offset
                    u28.current = a1_2.Position.Y
                    u25.current = a1_2

                    u47(ReactOtter.instant(u13.current.Position.Y.Offset))
                end
            end,
            v6
        ))
    )

    local v7 = {a1, a3, a4, u47}
    useEventConnection(
        UserInputService.TouchMoved,
        (React.useCallback(
            function(a1_2)
                -- Line: 140
                -- upvalues: a1 (val), u13 (val), u6 (val), u25 (val), u22 (val), u28 (val), u31 (val), a4 (val)
                -- upvalues: a3 (val), u47 (val), ReactOtter (upval)
                -- types: a1_2: userdata
                if a1
                    and u13.current
                    and u6.current
                    and u25.current == a1_2
                    and u22.current
                    and u28.current
                    and not u31.current then
                    local v1 = math.clamp(u22.current + (a1_2.Position.Y - u28.current), (a4 - 1) * -a3.Y - 100, 100)
                    u47(ReactOtter.instant(v1))
                end
            end,
            v7
        ))
    )

    local v8 = {a1, u63}
    useEventConnection(
        UserInputService.TouchSwipe,
        (React.useCallback(
            function(a1_2)
                -- Line: 166
                -- upvalues: a1 (val), u13 (val), u6 (val), u25 (val), u31 (val), u16 (val), u63 (val)
                -- upvalues: NavigationType (upval)
                if a1
                    and u13.current
                    and u6.current
                    and u25.current
                    and not u31.current
                    and not u16.current then
                    if a1_2 == Enum.SwipeDirection.Up then
                        u63(NavigationType.Next)
                        return
                    end

                    if a1_2 == Enum.SwipeDirection.Down then
                        u63(NavigationType.Previous)
                        return
                    end

                    u63(NavigationType.Current)
                end
            end,
            v8
        ))
    )

    local v9 = {a1, a3, u63}
    useEventConnection(
        UserInputService.TouchEnded,
        (React.useCallback(
            function(a1_2)
                -- Line: 190
                -- upvalues: a1 (val), u13 (val), u6 (val), u25 (val), u22 (val), u16 (val), a3 (val), u63 (val)
                -- upvalues: NavigationType (upval)
                -- types: a1_2: userdata
                if a1
                    and u13.current
                    and u6.current
                    and u25.current == a1_2
                    and u22.current
                    and not u16.current then
                    local v1 = u13.current.Position.Y.Offset - u22.current
                    local v2 = -v1

                    if a3.Y * 0.25 < v2 then
                        u63(NavigationType.Next)
                    elseif not (a3.Y * 0.25 < v1) then
                        u63(NavigationType.Current)
                    else
                        u63(NavigationType.Previous)
                    end

                    u25.current = nil
                    u22.current = nil
                end
            end,
            v9
        ))
    )

    local v10 = {a1, u63}
    useEventConnection(
        UserInputService.PointerAction,
        (React.useCallback(
            function(a1_2, a2)
                -- Line: 218
                -- upvalues: a1 (val), u63 (val), NavigationType (upval)
                -- types: a1_2: number, a2: userdata
                if not a1 then
                    return
                end

                if not (a1_2 < 0) and not (a2.Y < -0.1) then
                    if a1_2 > 0 or 0.1 < a2.Y then
                        u63(NavigationType.Previous)
                    end

                    return
                end

                u63(NavigationType.Next)
            end,
            v10
        ))
    )

    return u9, u6, u13, u56, u63
end