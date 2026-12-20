-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VariableItemWidthCarousel.VariableItemWidthCarousel.useVariableItemWidthScrollHandlers
-- Decompile time: 10.14 ms

local VariableItemWidthCarousel = script:FindFirstAncestor("VariableItemWidthCarousel")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local TweenService = game:GetService("TweenService")
local Parent = VariableItemWidthCarousel.Parent
local React = require(Parent.React)

local function clampTargetCanvasPosition(a1, a2) -- Line: 8; types: a1: userdata, a2: number
    return Vector2.new(math.round((math.clamp(a2, 0, a1.AbsoluteCanvasSize.X - a1.AbsoluteSize.X))), 0)
end

function useVariableItemWidthScrollHandlers(a1, a2, a3, a4, a5)
    -- Line: 15
    -- upvalues: React (val), UserGameSettings (val), TweenService (val), clampTargetCanvasPosition (val)
    -- types: a1: table, a2: number, a3: function, a4: table, a5: number?
    local u8 = React.useRef(nil)
    local u12 = React.useRef(0)
    local u16 = React.useRef(0)
    local v1, u21 = React.useState(false)
    local v2, u26 = React.useState(true)
    local u30, u31 = React.useState(Vector2.zero)
    local v3 = {a1, a3}
    local u38 = React.useMemo(
        function() -- Line: 28; upvalues: a1 (val), a3 (val)
            local v1 = {[0] = 0}

            for i, v in ipairs(a1) do
                v1[i] = (a3(i))
            end

            return v1
        end,
        v3
    )
    local v4 = {a4}

    React.useEffect(
        function() -- Line: 36; upvalues: a4 (val), u31 (val)
            local u16 = nil

            if a4.current then
                local current = a4.current
                u31(current.AbsoluteSize)

                u16 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 44
                    -- upvalues: u31 (upval), current (val)
                    u31(current.AbsoluteSize)
                end)
            end

            return function() -- Line: 49; upvalues: u16 (ref)
                if u16 then
                    u16:Disconnect()
                end
            end
        end,
        v4
    )

    local useCallback = React.useCallback
    v4 = {UserGameSettings.ReducedMotion, a5}
    local u52 = useCallback(
        function(a1, a2)
            -- Line: 57
            -- upvalues: u8 (val), u12 (val), UserGameSettings (upval), a5 (val), TweenService (upval)
            -- types: a1: userdata, a2: userdata
            if u8.current then
                u8.current:Cancel()
            end

            u12.current = a2.X

            if UserGameSettings.ReducedMotion then
                a1.CanvasPosition = a2
                return
            end

            local v1 = a5 or 0.75
            local v2 = TweenInfo.new(v1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
            u8.current = TweenService:Create(
                a1,
                v2,
                {CanvasPosition = a2}
            ):Play()
        end,
        v4
    )
    local v5 = {u21, u26, u30}
    local u60 = React.useCallback(
        function() -- Line: 73; upvalues: a4 (val), u21 (val), u12 (val), u26 (val), u30 (val)
            local current = a4.current

            if current then
                u21(0 < u12.current)
                u26(u12.current < current.AbsoluteCanvasSize.X - u30.X)

                return
            end

            u21(false)
            u26(false)
        end,
        v5
    )
    local v6 = {a1, u38, a2, u30}
    local u69 = React.useCallback(
        function(a1_2) -- Line: 84; upvalues: a1 (val), u38 (val), a2 (val), u30 (val); types: a1_2: userdata
            local v1
            local v2 = 0

            for i = #a1, 1, -1 do
                v1 = u38[i]
                v2 = v2 + (v1 + (v1 > 0 and a2 or 0))

                if u30.X <= v2 then
                    return i
                end
            end

            return 1
        end,
        v6
    )
    local v7 = {a1, u38, a2, clampTargetCanvasPosition, u69, u30}
    local u80 = React.useCallback(
        function(a1_2, a2_2)
            -- Line: 97
            -- upvalues: u30 (val), u16 (val), a1 (val), u38 (val), a2 (val), u69 (val)
            -- types: a1_2: userdata, a2_2: number
            local v1, v2
            local X = u30.X
            local v3 = 0
            local current = u16.current
            local v4 = 0
            local v5 = 0
            local v6 = math.max(current, 1)
            local v7 = #a1

            for i = v6, v7 do
                v1 = u38[i]
                v5 = v5 + (v1 + (v1 > 0 and a2 or 0))

                if X <= v5 then
                    break
                end

                v4 = v4 + 1
            end

            v7 = math.clamp(math.max(1, v4) * a2_2, -#a1, #a1)

            for j = 0, (math.clamp(current + v7, 0, #a1)) do
                v2 = u38[j]
                v3 = v3 + (v2 + (v2 > 0 and a2 or 0))
            end

            local v8 = math.clamp(current + v7, 0, (u69(a1_2)))

            return Vector2.new(math.round((math.clamp(v3, 0, a1_2.AbsoluteCanvasSize.X - a1_2.AbsoluteSize.X))), 0),
                v8
        end,
        v7
    )
    local v8 = {u52, u60, u80}
    v6 = React.useCallback(
        function() -- Line: 132; upvalues: a4 (val), u80 (val), u16 (val), u52 (val), u60 (val)
            local current = a4.current

            if current then
                local v1, v2 = u80(current, -1)
                u16.current = v2

                u52(current, v1)
                u60()
            end
        end,
        v8
    )
    local v9 = {u52, u60, u80}
    v7 = React.useCallback(
        function() -- Line: 149; upvalues: a4 (val), u80 (val), u16 (val), u52 (val), u60 (val)
            local current = a4.current

            if current then
                local v1, v2 = u80(current, 1)
                u16.current = v2

                u52(current, v1)
                u60()
            end
        end,
        v9
    )

    React.useEffect(
        u60,
        {u60}
    )

    return v6, v7, v1, v2, u60
end

return useVariableItemWidthScrollHandlers