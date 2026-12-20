-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useAnimatedHighlightByOrientation
-- Decompile time: 4.25 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Orientation = require(Foundation.Enums.Orientation)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)
local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

return function(a1, a2, a3, a4, a5)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), ReactOtter (val), Orientation (val), Signal (val), Instance (val)
    -- upvalues: Connection (val)
    -- types: a4: table, a5: table?
    local u6 = useTokens()
    local v1 = {u6}
    local u12 = React.useMemo(
        function() -- Line: 30; upvalues: u6 (val)
            return {easingStyle = u6.Ease.StandardOut, duration = u6.Time.Time_200}
        end,
        v1
    )
    local u16 = React.useRef(a2)
    local u20 = React.useRef(a2)
    local v2 = React.useCallback(
        function() -- Line: 42; upvalues: u20 (val), u16 (val)
            u20.current = u16.current
        end,
        {}
    )
    local v3, u31 = ReactOtter.useAnimatedBinding(0, v2)
    local v4, u36 = ReactOtter.useAnimatedBinding(0)
    local v5, u41 = React.useBinding(0)
    local v6 = {u12, a2, a1}
    local u49 = React.useCallback(
        function(a1_2)
            -- Line: 50
            -- upvalues: a3 (val), a1 (val), Orientation (upval), a2 (val), u20 (val), u36 (val), ReactOtter (upval)
            -- upvalues: u31 (val), u12 (val), u41 (val)
            if a1_2.current and a3.current then
                local v1 = a1_2.current.AbsolutePosition - a3.current.AbsolutePosition
                local AbsoluteSize = a1_2.current.AbsoluteSize

                if a1 == Orientation.Vertical then
                    v1 = Vector2.new(v1.Y, v1.X)
                    AbsoluteSize = Vector2.new(AbsoluteSize.Y, AbsoluteSize.X)
                end

                if a2 ~= u20.current then
                    u31(ReactOtter.ease(v1.X, u12))
                    u36(ReactOtter.ease(AbsoluteSize.X, u12))
                else
                    u36((ReactOtter.instant(AbsoluteSize.X)))
                    u31((ReactOtter.instant(v1.X)))
                end

                u41(AbsoluteSize.Y)
            end
        end,
        v6
    )
    local v7 = {a2, a4, u49}

    React.useEffect(
        function()
            -- Line: 71
            -- upvalues: a2 (val), a4 (val), u49 (val), a3 (val), Signal (upval), Instance (upval), Connection (upval)
            if a2 then
                local u3 = a4[a2]

                local function animateHighlight() -- Line: 74; upvalues: u3 (val), u49 (upval)
                    if u3 then
                        u49(u3)
                    end
                end

                if u3 and u3.current and a3.current then
                    local u16 = Signal.Connect(Instance.GetPropertyChangedSignal(u3.current, "AbsoluteSize"), animateHighlight)
                    local u25 = Signal.Connect(Instance.GetPropertyChangedSignal(u3.current, "AbsolutePosition"), animateHighlight)
                    local u35 = Signal.Connect(Instance.GetPropertyChangedSignal(a3.current, "AbsoluteSize"), animateHighlight)

                    return function() -- Line: 94; upvalues: Connection (upval), u16 (val), u25 (val), u35 (val)
                        Connection.Disconnect(u16)
                        Connection.Disconnect(u25)
                        Connection.Disconnect(u35)
                    end
                end
            end

            return function() -- Line: 102
            end
        end,
        v7
    )

    local useEffect_2 = React.useEffect
    v7 = {
        a2,
        a4,
        u49,
        table.unpack(
            a5 or {}
        ),
    }

    useEffect_2(
        function() -- Line: 105; upvalues: a2 (val), a4 (val), a3 (val), u49 (val), u16 (val)
            if a2 then
                local v1 = a4[a2]

                if v1 and v1.current and a3.current then
                    u49(v1)
                end

                u16.current = a2
            end
        end,
        v7
    )

    return {crossSize = v5, position = v3, size = v4}
end