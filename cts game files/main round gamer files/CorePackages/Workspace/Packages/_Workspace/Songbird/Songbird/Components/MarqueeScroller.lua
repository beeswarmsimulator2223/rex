-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.MarqueeScroller
-- Decompile time: 8.12 ms

local Songbird = script:FindFirstAncestor("Songbird")
local RunService = game:GetService("RunService")
local Cryo = require(Songbird.Parent.Cryo)
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local useCallback = React.useCallback
local useBinding = React.useBinding
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local useEventConnection = ReactUtils.useEventConnection
local u32 = {speed = 20, direction = Enum.TextDirection.LeftToRight}

local function calculateInstances(a1, a2) -- Line: 31; types: a1: number, a2: number
    if a1 == 0 then
        return 2
    end

    local v1 = math.max(math.ceil(a2 / a1) + 1, 2)

    if v1 ~= v1 then
        return 2
    end

    return v1
end

return function(a1)
    -- Line: 45
    -- upvalues: Cryo (val), u32 (val), useTokens (val), useBinding (val), useState (val), useCallback (val)
    -- upvalues: React (val), Foundation (val), useEventConnection (val), RunService (val)
    -- types: a1: table
    local v1, v2
    local u6 = Cryo.Dictionary.join(u32, a1)
    local v3 = useTokens()
    local padding = if not u6.padding then v3.Margin.Large else u6.padding
    local u156 = u6.direction == Enum.TextDirection.LeftToRight
    local u112, u120 = useBinding(0)
    local v4, u28 = useState(Vector2.new((1 / 0), (1 / 0)))
    local v5, u35 = useState(Vector2.new((1 / 0), (1 / 0)))
    local u116 = v4.X + padding
    local v6 = useCallback(
        function(a1) -- Line: 57; upvalues: u28 (val); types: a1: userdata
            u28(a1.AbsoluteSize)
        end,
        {}
    )
    local v7 = useCallback(
        function(a1) -- Line: 61; upvalues: u35 (val); types: a1: userdata
            u35(a1.AbsoluteSize)
        end,
        {}
    )
    local v8 = {}
    local X = v4.X
    local X_2 = v5.X

    if X ~= 0 then
        local v9 = math.max(math.ceil(X_2 / X) + 1, 2)
        v1 = if v9 == v9 then v9 else 2
    else
        v1 = 2
    end

    for i = 1, v1 do
        v2 = ("Content%*"):format(i)
        v8[v2] = (React.createElement(
            Foundation.View,
            {
                tag = "auto-xy",
                onAbsoluteSizeChanged = if i ~= 1 then nil else v6,
                LayoutOrder = i,
            },
            u6.children
        ))
    end

    local Heartbeat = RunService.Heartbeat
    v2 = {u6.speed, u116}

    useEventConnection(
        Heartbeat,
        function(a1) -- Line: 76; upvalues: u6 (val), u112 (val), u116 (val), u120 (val)
            if 0 < u6.speed then
                local v1 = (u112:getValue()) + u6.speed * a1

                if u116 <= v1 then
                    v1 = v1 - u116
                end

                u120(v1)
            end
        end,
        v2
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "size-full auto-y clip",
            onAbsoluteSizeChanged = v7,
            LayoutOrder = u6.LayoutOrder,
        },
        {
            Scroller = React.createElement(
                Foundation.View,
                {
                    tag = "auto-xy row data-testid=scroller",
                    layout = {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, padding),
                    },
                    Position = u112:map(function(a1) -- Line: 97; upvalues: u156 (val); types: a1: number
                        if u156 then
                            return UDim2.new(0, a1 * -1, 0, 0)
                        end

                        return UDim2.new(-1, a1, 0, 0)
                    end),
                },
                v8
            ),
        }
    )
end