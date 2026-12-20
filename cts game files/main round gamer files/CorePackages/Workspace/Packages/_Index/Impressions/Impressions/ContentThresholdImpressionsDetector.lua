-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ContentThresholdImpressionsDetector
-- Decompile time: 4.80 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local React = require(Parent.React)
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds

return function(a1) -- Line: 24; upvalues: useViewportBounds (val), React (val); types: a1: table
    local u2 = useViewportBounds()
    local u6 = React.useRef({})
    local u10 = React.useRef(0)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(a1.impressionsTag)
    local useCallback = React.useCallback
    local v1 = {
        a1.containerRef,
        a1.fullContentHeight,
        a1.thresholds,
        a1.viewportBoundsOffset,
        a1.sendImpressions,
        u2,
    }
    local u29 = useCallback(
        function() -- Line: 32; upvalues: a1 (val), u2 (val), u10 (val), u6 (val)
            local current = a1.containerRef.current

            if not current then
                return
            end

            local v1 = math.floor(a1.fullContentHeight)

            if v1 <= 0 or current.AbsoluteSize.Y == 0 then
                return
            end

            local Y = current.AbsolutePosition.Y
            local v2 = Y + current.AbsoluteSize.Y
            local Y_2 = (if not a1.viewportBoundsOffset then u2 else {
                min = u2.min + a1.viewportBoundsOffset.min,
                max = u2.max + a1.viewportBoundsOffset.max,
            }).max.Y

            if Y_2 <= 0 then
                return
            end

            u10.current = math.max(u10.current, (math.clamp((math.min(v2, Y_2)) - Y, 0, v1)) / v1)
            local v3 = {}

            for i, j in a1.thresholds do
                if not u6.current[i] and j <= u10.current then
                    u6.current[i] = true
                    table.insert(v3, a1.thresholds[i])
                end
            end

            if #v3 > 0 then
                a1.sendImpressions(v3)
            end
        end,
        v1
    )
    local v2 = {u29}
    local u35 = React.useCallback(
        function() -- Line: 89; upvalues: u14 (val), u29 (val)
            if u14.current then
                task.cancel(u14.current)
            end

            u14.current = task.delay(
                0.2,
                function() -- Line: 93; upvalues: u14 (upval), u29 (upval)
                    u14.current = nil
                    u29()
                end
            )
        end,
        v2
    )
    local useEffect = React.useEffect
    local v3 = {a1.impressionsTag, u35}

    useEffect(
        function() -- Line: 99; upvalues: u18 (val), a1 (val), u6 (val), u10 (val), u35 (val)
            if u18.current ~= a1.impressionsTag then
                u18.current = a1.impressionsTag
                u6.current = {}
                u10.current = 0

                u35()
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {a1.containerRef, u35}

    useEffect_2(
        function() -- Line: 108; upvalues: a1 (val), u35 (val), u14 (val)
            local current = a1.containerRef.current

            if not current then
                return nil
            end

            u35()

            local u13 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(u35)
            local u21 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(u35)

            return function() -- Line: 118; upvalues: u14 (upval), u13 (val), u21 (val)
                if u14.current then
                    task.cancel(u14.current)

                    u14.current = nil
                end

                u13:Disconnect()
                u21:Disconnect()
            end
        end,
        v3
    )

    return nil
end