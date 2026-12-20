-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useAnimatedHighlight
-- Decompile time: 5.52 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Flags = require(Foundation.Utility.Flags)
local Orientation = require(Foundation.Enums.Orientation)

require(Foundation.Components.Types)

local useAnimatedHighlightByOrientation = require(Foundation.Utility.useAnimatedHighlightByOrientation)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

return function(a1, a2, a3, ...)
    -- Line: 23
    -- upvalues: Flags (val), useAnimatedHighlightByOrientation (val), Orientation (val), useTokens (val), React (val)
    -- upvalues: ReactOtter (val), Signal (val), Instance (val), Connection (val)
    if Flags.FoundationAnimatedHighlightByOrientation then
        local v1 = useAnimatedHighlightByOrientation(
            Orientation.Horizontal,
            a1,
            a2,
            a3,
            {...}
        )
        return {
            activeItemHeight = v1.crossSize,
            highlightPosition = v1.position,
            highlightWidth = v1.size,
        }
    end

    local u19 = useTokens()
    local v2 = {u19}
    local u25 = React.useMemo(
        function() -- Line: 40; upvalues: u19 (val)
            return {easingStyle = u19.Ease.StandardOut, duration = u19.Time.Time_200}
        end,
        v2
    )
    local u29 = React.useRef(a1)
    local u33 = React.useRef(a1)
    local v3 = React.useCallback(
        function() -- Line: 52; upvalues: u33 (val), u29 (val)
            u33.current = u29.current
        end,
        {}
    )
    local v4, u44 = ReactOtter.useAnimatedBinding(0, v3)
    local v5, u49 = ReactOtter.useAnimatedBinding(0)
    local v6, u54 = React.useBinding(0)
    local v7 = {u25, a1}
    local u61 = React.useCallback(
        function(a1_2)
            -- Line: 60
            -- upvalues: a2 (val), a1 (val), u33 (val), u49 (val), ReactOtter (upval), u44 (val), u25 (val), u54 (val)
            if a1_2.current and a2.current then
                local v1 = a1_2.current.AbsolutePosition.X
                    - a2.current.AbsolutePosition.X
                local X = a1_2.current.AbsoluteSize.X

                if a1 ~= u33.current then
                    u44(ReactOtter.ease(v1, u25))
                    u49(ReactOtter.ease(X, u25))
                else
                    u49((ReactOtter.instant(X)))
                    u44((ReactOtter.instant(v1)))
                end

                u54(a1_2.current.AbsoluteSize.Y)
            end
        end,
        v7
    )
    local v8 = {a1}

    React.useEffect(
        function()
            -- Line: 81
            -- upvalues: a1 (val), a3 (val), u61 (val), a2 (val), Signal (upval), Instance (upval), Connection (upval)
            if a1 then
                local u3 = a3[a1]

                local function animateHighlight() -- Line: 84; upvalues: u3 (val), u61 (upval)
                    if u3 then
                        u61(u3)
                    end
                end

                if u3 and u3.current and a2.current then
                    local u16 = Signal.Connect(Instance.GetPropertyChangedSignal(u3.current, "AbsoluteSize"), animateHighlight)
                    local u25 = Signal.Connect(Instance.GetPropertyChangedSignal(u3.current, "AbsolutePosition"), animateHighlight)
                    local u35 = Signal.Connect(Instance.GetPropertyChangedSignal(a2.current, "AbsoluteSize"), animateHighlight)

                    return function() -- Line: 104; upvalues: Connection (upval), u16 (val), u25 (val), u35 (val)
                        Connection.Disconnect(u16)
                        Connection.Disconnect(u25)
                        Connection.Disconnect(u35)
                    end
                end
            end

            return function() -- Line: 112
            end
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    v8 = {a1, ...}

    useEffect_2(
        function() -- Line: 116; upvalues: a1 (val), a3 (val), a2 (val), u61 (val), u29 (val)
            if a1 then
                local v1 = a3[a1]

                if v1 and v1.current and a2.current then
                    u61(v1)
                end

                u29.current = a1
            end
        end,
        v8
    )

    return {activeItemHeight = v6, highlightPosition = v4, highlightWidth = v5}
end