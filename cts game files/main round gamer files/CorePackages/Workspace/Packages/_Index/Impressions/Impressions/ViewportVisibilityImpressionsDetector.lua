-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ViewportVisibilityImpressionsDetector
-- Decompile time: 2.62 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local React = require(Parent.React)
local useViewportBounds = require(Parent.ViewportUtils).useViewportBounds

return function(a1) -- Line: 21; upvalues: useViewportBounds (val), React (val); types: a1: table
    local u2 = useViewportBounds()
    local u4 = a1.threshold or 0.5
    local u8 = React.useRef(false)
    local u12 = React.useRef(nil)
    local useCallback = React.useCallback
    local v1 = {a1.targetRef, a1.onImpression, u4, u2}
    local u21 = useCallback(
        function() -- Line: 27; upvalues: u8 (val), a1 (val), u2 (val), u4 (val)
            if u8.current then
                return
            end

            local current = a1.targetRef.current

            if current
                and current.Visible
                and current.AbsoluteSize.X ~= 0
                and current.AbsoluteSize.Y ~= 0 then
                local X = current.AbsolutePosition.X

                if (math.max(0, (math.min(X + current.AbsoluteSize.X, u2.max.X)) - (math.max(X, u2.min.X))))
                    <= 0 then
                    return
                end

                local Y = current.AbsolutePosition.Y

                if u4
                    <= (math.max(0, (math.min(Y + current.AbsoluteSize.Y, u2.max.Y)) - (math.max(Y, u2.min.Y))))
                        / current.AbsoluteSize.Y then
                    u8.current = true
                    a1.onImpression()
                end
            end
        end,
        v1
    )
    local v2 = {u21}
    local u27 = React.useCallback(
        function() -- Line: 57; upvalues: u12 (val), u21 (val)
            if u12.current then
                task.cancel(u12.current)
            end

            u12.current = task.delay(
                0.2,
                function() -- Line: 61; upvalues: u12 (upval), u21 (upval)
                    u12.current = nil
                    u21()
                end
            )
        end,
        v2
    )
    local useEffect = React.useEffect
    local v3 = {a1.targetRef, u27}

    useEffect(
        function() -- Line: 68; upvalues: a1 (val), u27 (val), u12 (val)
            local current = a1.targetRef.current

            if not current then
                return nil
            end

            u27()

            local u13 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(u27)
            local u21 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(u27)
            local u29 = (current:GetPropertyChangedSignal("Visible")):Connect(u27)

            return function() -- Line: 79; upvalues: u12 (upval), u13 (val), u21 (val), u29 (val)
                if u12.current then
                    task.cancel(u12.current)

                    u12.current = nil
                end

                u13:Disconnect()
                u21:Disconnect()
                u29:Disconnect()
            end
        end,
        v3
    )

    return nil
end