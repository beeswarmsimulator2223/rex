-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.usePaginationAnimatedHighlight
-- Decompile time: 7.39 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

require(Foundation.Enums.PaginationSize)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

require(script.Parent.paginationSlotsUtils)

return function(a1, a2, a3, a4, a5)
    -- Line: 32
    -- upvalues: useTokens (val), ReactOtter (val), React (val), Signal (val), Instance (val), Connection (val)
    -- types: a1: string?, a3: table, a5: table
    local Time_100 = useTokens().Time.Time_100
    local v1, u13 = ReactOtter.useAnimatedBinding(0)
    local v2, u18 = ReactOtter.useAnimatedBinding(0)
    local v3, u23 = React.useBinding(0)
    local v4, u28 = React.useBinding(false)
    local u32 = React.useRef(a1)
    local u36 = React.useRef(false)
    local u40 = React.useRef(false)
    local u44 = React.useRef(nil)
    local u48 = React.useRef(nil)

    local function resetTransitionState(a1)
        -- Line: 59
        -- upvalues: u44 (val), u36 (val), u40 (val)
        -- types: a1: boolean
        if u44.current then
            task.cancel(u44.current)

            u44.current = nil
        end

        u36.current = false

        if a1 then
            u40.current = false
        end
    end

    local v5 = {Time_100}
    local u55 = React.useCallback(
        function() -- Line: 70; upvalues: u44 (val), u36 (val), Time_100 (val), u40 (val), u48 (val)
            if u44.current then
                task.cancel(u44.current)
            end

            u36.current = true
            u44.current = task.delay(
                Time_100,
                function() -- Line: 76; upvalues: u44 (upval), u36 (upval), u40 (upval), u48 (upval)
                    u44.current = nil
                    u36.current = false

                    if u40.current then
                        u40.current = false
                        local current = u48.current

                        if current then
                            current()
                        end
                    end
                end
            )
        end,
        v5
    )
    local v6 = {Time_100, a2, u55}
    local u63 = React.useCallback(
        function(a1, a2_2)
            -- Line: 90
            -- upvalues: a2 (val), u28 (val), u36 (val), u40 (val), u18 (val), ReactOtter (upval), u13 (val), u55 (val)
            -- upvalues: Time_100 (val), u23 (val)
            -- types: a2_2: boolean?
            if a1.current and a2.current then
                local v1 = a1.current.AbsolutePosition.X
                    - a2.current.AbsolutePosition.X
                local X = a1.current.AbsoluteSize.X
                local Y = a1.current.AbsoluteSize.Y

                if not (X <= 0) and not (Y <= 0) then
                    if a2_2 and u36.current then
                        u40.current = true
                        return false
                    end

                    if not a2_2 then
                        u40.current = false
                        u55()

                        local v2 = {easingStyle = Enum.EasingStyle.Linear, duration = Time_100}
                        u13(ReactOtter.ease(v1, v2))
                        u18(ReactOtter.ease(X, v2))
                    else
                        u18(ReactOtter.instant(X))
                        u13(ReactOtter.instant(v1))
                    end

                    u23(Y)
                    u28(true)

                    return true
                end

                u28(false)

                return false
            end

            u28(false)

            return false
        end,
        v6
    )
    local v7 = {a1, a3, u63}
    local u71 = React.useCallback(
        function() -- Line: 138; upvalues: a1 (val), a3 (val), u63 (val)
            if a1 then
                local v1 = a3[a1]

                if v1 then
                    u63(v1, true)
                end
            end
        end,
        v7
    )
    local v8 = {a1, a3, u63, a4, a5}

    React.useLayoutEffect(
        function()
            -- Line: 148
            -- upvalues: a1 (val), a3 (val), u32 (val), u44 (val), u36 (val), u40 (val), a2 (val), u63 (val), u28 (val)
            if not a1 then
                u28(false)

                u32.current = nil

                return
            end

            local v1 = a3[a1]

            if not (a1 == u32.current) then
                if u44.current then
                    task.cancel(u44.current)

                    u44.current = nil
                end

                u36.current = false
                u40.current = false
            end

            if not v1 or not v1.current or not a2.current then
                u28(false)
            else
                local v2
                u63(v1, v2)
            end

            u32.current = a1
        end,
        v8
    )

    v8 = {a1, a3, u71}
    React.useEffect(
        function()
            -- Line: 171
            -- upvalues: a1 (val), a3 (val), a2 (val), Signal (upval), Instance (upval), u71 (val), Connection (upval)
            if a1 then
                local v1 = a3[a1]

                if v1 and v1.current and a2.current then
                    local u15 = Signal.Connect(Instance.GetPropertyChangedSignal(v1.current, "AbsoluteSize"), u71)
                    local u24 = Signal.Connect(Instance.GetPropertyChangedSignal(v1.current, "AbsolutePosition"), u71)
                    local u34 = Signal.Connect(Instance.GetPropertyChangedSignal(a2.current, "AbsoluteSize"), u71)
                    local u44 = Signal.Connect(Instance.GetPropertyChangedSignal(a2.current, "AbsolutePosition"), u71)

                    return function()
                        -- Line: 193
                        -- upvalues: Connection (upval), u15 (val), u24 (val), u34 (val), u44 (val)
                        Connection.Disconnect(u15)
                        Connection.Disconnect(u24)
                        Connection.Disconnect(u34)
                        Connection.Disconnect(u44)
                    end
                end
            end

            return function() -- Line: 202
            end
        end,
        v8
    )

    v8 = {u71}
    React.useEffect(
        function() -- Line: 206; upvalues: u48 (val), u71 (val)
            u48.current = u71
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 210; upvalues: u44 (val)
            return function() -- Line: 211; upvalues: u44 (upval)
                if u44.current then
                    task.cancel(u44.current)

                    u44.current = nil
                end
            end
        end,
        {}
    )

    return {
        activeItemHeight = v3,
        highlightPosition = v1,
        highlightWidth = v2,
        isVisible = v4,
        updateHighlight = u63,
    }
end