-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ViewportUtils.ViewportUtils.useViewportBounds
-- Decompile time: 14.81 ms

local Parent = script:FindFirstAncestor("ViewportUtils").Parent
local Display = require(Parent.Display)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local intersectBounds = require(script.Parent.intersectBounds)
local useClipAncestorBounds = require(script.Parent.useClipAncestorBounds)
local u36 = game:DefineFastFlag("LuaAppFixFrameBoundsImpressions", false)
local FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold = SharedFlags.FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
local u43 = game:DefineFastFlag("LuaAppThrottleViewportBoundsScreenSize", false)
local FIntLuaAppViewportBoundsScreenSizeThreshold = SharedFlags.FIntLuaAppViewportBoundsScreenSizeThreshold
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppRespectClipAncestorImpressions = SharedFlags.FFlagLuaAppRespectClipAncestorImpressions
local u52 = game:DefineFastFlag("LuaAppUseViewportBoundsInsetFix", false)
local FFlagUnifyShortcutBarFixImpressions = SharedFlags.FFlagUnifyShortcutBarFixImpressions

local function boundsEqual(a1, a2) -- Line: 35; types: a1: table, a2: table
    local v1 = false

    if a1.min == a2.min then
        v1 = a1.max == a2.max
    end

    return v1
end

local function screenSizeBoundsEqual(a1, a2)
    -- Line: 39
    -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (val)
    -- types: a1: table, a2: table
    local v1 = false

    if math.abs(a1.max.X - a2.max.X) < FIntLuaAppViewportBoundsScreenSizeThreshold then
        v1 = false

        if math.abs(a1.max.Y - a2.max.Y)
            < FIntLuaAppViewportBoundsScreenSizeThreshold then
            v1 = false

            if a1.min.X == a2.min.X then
                v1 = a1.min.Y == a2.min.Y
            end
        end
    end

    return v1
end

local u56 = {min = Vector2.zero, max = Vector2.zero}

local function calculateClampedViewportBounds(a1, a2, a3)
    -- Line: 49
    -- upvalues: u36 (val), u56 (val)
    -- types: a1: userdata?, a2: userdata?, a3: table
    local zero = a1 or Vector2.zero
    local v1 = zero + (a2 or Vector2.zero)
    local v2 = math.max(a3.min.X, zero.X)
    local v3 = math.min(a3.max.X, v1.X)
    local v4 = math.max(a3.min.Y, zero.Y)
    local v5 = math.min(a3.max.Y, v1.Y)

    if not u36 then
        return {min = Vector2.new(v2, v4), max = Vector2.new(v3, v5)}
    end

    if not (v3 <= v2) and not (v5 <= v4) then
        return {min = Vector2.new(v2, v4), max = Vector2.new(v3, v5)}
    end

    return u56
end

return function(a1, a2, a3, a4)
    -- Line: 70
    -- upvalues: FFlagUnifyShortcutBarFixImpressions (val), u43 (val), React (val), Signals (val), Display (val)
    -- upvalues: u52 (val), screenSizeBoundsEqual (val), SignalsReact (val)
    -- upvalues: FFlagLuaAppRespectClipAncestorImpressions (val), useClipAncestorBounds (val), u56 (val), u36 (val)
    -- upvalues: intersectBounds (val), calculateClampedViewportBounds (val)
    -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (val)
    -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (val)
    -- upvalues: FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (val)
    -- types: a1: table?, a2: boolean?, a3: boolean?, a4: number?
    local u79, v1
    local u7 = if not FFlagUnifyShortcutBarFixImpressions then nil else a4 or 0

    if not u43 then
        local u33 = SignalsReact.useSignalState(function(a1) -- Line: 103; upvalues: Display (upval)
            return Display.GetDisplayStore(a1).getViewportSize(a1)
        end)
        local u37 = SignalsReact.useSignalState(function(a1) -- Line: 106; upvalues: Display (upval)
            return Display.GetDisplayStore(a1).getTopBarHeight(a1)
        end)
        local u43_2 = if not u52 then
            SignalsReact.useSignalState(function(a1) -- Line: 111; upvalues: Display (upval)
                return Display.GetDisplayStore(a1).getGuiInset(a1)
            end)
        else
            nil
        local v2 = {
            u37,
            u33,
            if not u52 then u43_2 else nil,
            a2,
            if not FFlagUnifyShortcutBarFixImpressions then nil else u7,
        }
        u79 = React.useMemo(
            function()
                -- Line: 116
                -- upvalues: u37 (val), u33 (val), u52 (upval), a2 (val), u43_2 (val)
                -- upvalues: FFlagUnifyShortcutBarFixImpressions (upval), u7 (val)
                local v1 = {min = Vector2.new(0, u37)}
                v1.max = (Vector2.new(u33.X, if u52 then u33.Y else if not a2 then u33.Y - u43_2.bottom else u33.Y))
                    - (if not FFlagUnifyShortcutBarFixImpressions then
                        Vector2.zero
                    else
                        Vector2.new(0, u7))

                return v1
            end,
            v2
        )
    else
        local v3 = {a2, if not FFlagUnifyShortcutBarFixImpressions then nil else u7}
        u79 = SignalsReact.useSignalState(
            (React.useMemo(
                function()
                    -- Line: 80
                    -- upvalues: Signals (upval), Display (upval), u52 (upval), a2 (val)
                    -- upvalues: FFlagUnifyShortcutBarFixImpressions (upval), u7 (val), screenSizeBoundsEqual (upval)
                    return Signals.createComputed(
                        function(a1)
                            -- Line: 81
                            -- upvalues: Display (upval), u52 (upval), a2 (upval)
                            -- upvalues: FFlagUnifyShortcutBarFixImpressions (upval), u7 (upval)
                            local v1 = Display.GetDisplayStore(a1)
                            local v2 = v1.getViewportSize(a1)
                            local v3 = v1.getTopBarHeight(a1)
                            local v4 = if not u52 then v1.getGuiInset(a1) else nil
                            local v5 = {min = Vector2.new(0, v3)}
                            v5.max = (Vector2.new(v2.X, if u52 then v2.Y else if not a2 then v2.Y - v4.bottom else v2.Y))
                                - (if not FFlagUnifyShortcutBarFixImpressions then
                                    Vector2.zero
                                else
                                    Vector2.new(0, u7))

                            return v5
                        end,
                        screenSizeBoundsEqual
                    )
                end,
                v3
            ))
        )
    end

    local u99 = if not FFlagLuaAppRespectClipAncestorImpressions then
        nil
    else
        useClipAncestorBounds(if not a3 then nil else a1)
    local u103, u104 = React.useState(u56)
    local u111 = if not u36 then
        u104
    else
        React.useCallback(
            function(a1) -- Line: 145; upvalues: u104 (val); types: a1: table
                u104(function(a1_2) -- Line: 146; upvalues: a1 (val); types: a1_2: table
                    local v1 = false

                    if a1_2.min == a1.min then
                        v1 = a1_2.max == a1.max
                    end

                    if v1 then
                        return a1_2
                    end

                    return a1
                end)
            end,
            {}
        )
    local useEffect = React.useEffect
    local v4 = {}
    local v5 = u79
    v4[1] = a1
    v4[2] = v5
    v4[3] = if not FFlagLuaAppRespectClipAncestorImpressions then nil else u111

    useEffect(
        function()
            -- Line: 156
            -- upvalues: a1 (val), u36 (upval), u43 (upval), u111 (val)
            -- upvalues: FFlagLuaAppRespectClipAncestorImpressions (upval), intersectBounds (upval), u79 (ref)
            -- upvalues: calculateClampedViewportBounds (upval)
            -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval)
            -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (upval)
            local u0 = {}
            local current = nil

            if a1 then
                current = a1.current
            end

            if not current then
                u111(u79)
            else
                local AbsolutePosition = current.AbsolutePosition
                local AbsoluteSize = current.AbsoluteSize
                local u10 = if not u36 then nil else AbsolutePosition
                local u14 = if not u43 then nil else AbsoluteSize

                u111(
                    if not FFlagLuaAppRespectClipAncestorImpressions then
                        calculateClampedViewportBounds(AbsolutePosition, AbsoluteSize, u79)
                    else
                        intersectBounds(
                            {min = AbsolutePosition, max = AbsolutePosition + AbsoluteSize},
                            u79
                        )
                )

                table.insert(
                    u0,
                    ((current:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                        -- Line: 188
                        -- upvalues: AbsolutePosition (ref), current (ref), u36 (upval)
                        -- upvalues: FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold (upval), u10 (ref)
                        -- upvalues: u111 (upval), FFlagLuaAppRespectClipAncestorImpressions (upval)
                        -- upvalues: intersectBounds (upval), AbsoluteSize (ref), u79 (upval)
                        -- upvalues: calculateClampedViewportBounds (upval)
                        AbsolutePosition = current.AbsolutePosition

                        if u36 then
                            local v1 = FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
                            local v2 = AbsolutePosition - u10

                            if math.abs(v2.X) < v1 and math.abs(v2.Y) < v1 then
                                return
                            end

                            u10 = AbsolutePosition
                        end

                        u111(
                            if not FFlagLuaAppRespectClipAncestorImpressions then
                                calculateClampedViewportBounds(AbsolutePosition, AbsoluteSize, u79)
                            else
                                intersectBounds(
                                    {
                                        min = AbsolutePosition,
                                        max = AbsolutePosition + AbsoluteSize,
                                    },
                                    u79
                                )
                        )
                    end))
                )

                table.insert(
                    u0,
                    ((current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 216
                        -- upvalues: AbsoluteSize (ref), current (ref), u43 (upval)
                        -- upvalues: FIntLuaAppViewportBoundsScreenSizeThreshold (upval), u14 (ref), u111 (upval)
                        -- upvalues: FFlagLuaAppRespectClipAncestorImpressions (upval), intersectBounds (upval)
                        -- upvalues: AbsolutePosition (ref), u79 (upval), calculateClampedViewportBounds (upval)
                        AbsoluteSize = current.AbsoluteSize

                        if u43 then
                            local v1 = FIntLuaAppViewportBoundsScreenSizeThreshold
                            local v2 = AbsoluteSize - u14

                            if math.abs(v2.X) < v1 and math.abs(v2.Y) < v1 then
                                return
                            end

                            u14 = AbsoluteSize
                        end

                        u111(
                            if not FFlagLuaAppRespectClipAncestorImpressions then
                                calculateClampedViewportBounds(AbsolutePosition, AbsoluteSize, u79)
                            else
                                intersectBounds(
                                    {
                                        min = AbsolutePosition,
                                        max = AbsolutePosition + AbsoluteSize,
                                    },
                                    u79
                                )
                        )
                    end))
                )
            end

            return function() -- Line: 240; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v4
    )

    if not FFlagLuaAppRespectClipAncestorImpressions then
        v1 = u103
    else
        v4 = {u103, u99}
        v1 = React.useMemo(
            function() -- Line: 254; upvalues: u99 (val), intersectBounds (upval), u103 (val)
                if u99 then
                    return (intersectBounds(u103, u99))
                end

                return u103
            end,
            v4
        )
    end

    return if not FFlagLuaAppRespectClipAncestorImpressions then u103 else v1,
        if not FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then nil else u79
end