-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.useHorizontalWindowStartIndex
-- Decompile time: 2.48 ms

local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4) -- Line: 7; upvalues: React (val); types: a1: table, a3: number, a4: boolean
    local v1, u8 = React.useState(1)
    local v2 = {a4, a1, a2, a3}
    local u17 = React.useCallback(
        function() -- Line: 17; upvalues: a4 (val), a1 (val), a2 (val), a3 (val), u8 (val)
            if not a4 then
                u8(1)
                return
            end

            if a1.current == nil then
                return
            end

            local X = a1.current.CanvasPosition.X
            local v1 = a2:getValue().X + a3

            if v1 > 0 then
                u8((math.max(1, (math.floor(X / v1)))))
                return
            end

            u8(1)
        end,
        v2
    )
    local v3 = {u17}

    React.useEffect(
        function() -- Line: 42; upvalues: u17 (val)
            u17()
        end,
        v3
    )

    v3 = {a1, u17, a4}
    React.useEffect(
        function() -- Line: 50; upvalues: a4 (val), a1 (val), u17 (val)
            if not a4 then
                return nil
            end

            local u2 = {}

            if a1.current ~= nil then
                u17()
                table.insert(u2, ((a1.current:GetPropertyChangedSignal("CanvasPosition")):Connect(u17)))
                table.insert(u2, ((a1.current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(u17)))
            end

            return function() -- Line: 66; upvalues: u2 (val)
                for i, j in u2 do
                    j:Disconnect()
                end
            end
        end,
        v3
    )

    return v1
end