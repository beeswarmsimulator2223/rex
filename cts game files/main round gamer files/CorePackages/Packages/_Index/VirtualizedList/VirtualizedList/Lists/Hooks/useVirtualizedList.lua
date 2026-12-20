-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Lists.Hooks.useVirtualizedList
-- Decompile time: 5.09 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)

local function calculateBounds(a1, a2, a3) -- Line: 17; types: a1: table, a2: number, a3: number
    local v1 = math.max(a3, 0)
    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if v2 <= v1 then
            v3 = i
        end

        v2 = v2 + j.height

        if v1 <= v2 then
            v4 = i
        end

        if v1 + v7 <= v2 then
            break
        end
    end

    return (Vector3.new(v3, v4))
end

return function(a1) -- Line: 56; upvalues: React (val), calculateBounds (val); types: a1: table
    local v1
    local u4, u5 = React.useState(0)
    local v2, u10 = React.useState(function() -- Line: 58; upvalues: calculateBounds (upval), a1 (val), u4 (val)
        return (calculateBounds(a1.virtualizedItems, u4, 0))
    end)
    local u14 = React.useRef(0)
    local useCallback = React.useCallback
    local v3 = {u4, a1.virtualizedItems}
    local u21 = useCallback(
        function(a1_2)
            -- Line: 63
            -- upvalues: u14 (val), u10 (val), calculateBounds (upval), a1 (val), u4 (val)
            -- types: a1_2: number
            if u14.current == a1_2 then
                return
            end

            u14.current = a1_2
            u10((calculateBounds(a1.virtualizedItems, u4, a1_2)))
        end,
        v3
    )
    local v4 = {u21}

    React.useEffect(
        function() -- Line: 72; upvalues: a1 (val), u5 (val), u21 (val)
            local current = a1.scrollingFrameRef.current

            if current == nil then
                return
            end

            u5(current.AbsoluteWindowSize.Y)
            u21(current.CanvasPosition.Y)

            local u18 = (current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                -- Line: 85
                -- upvalues: u5 (upval), current (val)
                u5(current.AbsoluteWindowSize.Y)
            end)
            local u26 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 91
                -- upvalues: u21 (upval), current (val)
                u21(current.CanvasPosition.Y)
            end)

            return function() -- Line: 95; upvalues: u18 (val), u26 (val)
                u18:Disconnect()
                u26:Disconnect()
            end
        end,
        v4
    )

    local useMemo = React.useMemo
    v4 = {a1.virtualizedItems}
    local u33 = useMemo(
        function() -- Line: 102; upvalues: a1 (val)
            local v1 = 0

            for i, j in a1.virtualizedItems do
                v1 = v1 + j.height
            end

            return v1
        end,
        v4
    )
    local v5 = {u33}

    React.useEffect(
        function() -- Line: 113; upvalues: a1 (val), u33 (val)
            local current = a1.scrollingFrameRef.current

            if current then
                current.CanvasSize = UDim2.new(1, 0, 0, u33)
            end
        end,
        v5
    )

    local useLayoutEffect = React.useLayoutEffect
    v5 = {u4, a1.virtualizedItems}

    useLayoutEffect(
        function() -- Line: 120; upvalues: u10 (val), calculateBounds (upval), a1 (val), u4 (val), u14 (val)
            u10((calculateBounds(a1.virtualizedItems, u4, u14.current)))
        end,
        v5
    )

    local useCallback_2 = React.useCallback
    v5 = {a1.virtualizedItems}
    v3 = useCallback_2(
        function(a1_2) -- Line: 124; upvalues: a1 (val); types: a1_2: string
            local current = a1.scrollingFrameRef.current
            assert(current ~= nil, "VirtualizedList has not been mounted yet")

            local v1 = 0

            for i, j in a1.virtualizedItems do
                if j.key == a1_2 then
                    current.CanvasPosition = Vector2.new(0, v1)
                    return
                end

                v1 = v1 + j.height
            end
        end,
        v5
    )
    v4 = {}
    v5 = 0
    local v6 = v2.X - 1

    for i = 1, v6 do
        v1 = a1.virtualizedItems[i]

        if v1 == nil then
            break
        end

        v5 = v5 + v1.height
    end

    local X = v2.X
    local Y = v2.Y

    for j = X, Y do
        v1 = a1.virtualizedItems[j]

        if v1 == nil then
            break
        end

        v4[v1.key] = (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.fromOffset(0, v5),
                Size = UDim2.new(1, 0, 0, v1.height),
            },
            a1.renderItem(v1)
        ))
        v5 = v5 + v1.height
    end

    return v4, v3
end