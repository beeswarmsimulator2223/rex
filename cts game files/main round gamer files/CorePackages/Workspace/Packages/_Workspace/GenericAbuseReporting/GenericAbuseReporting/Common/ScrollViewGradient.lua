-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.ScrollViewGradient
-- Decompile time: 5.93 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(GenericAbuseReporting.Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local useLayerCollector = (require(Parent.UIBlox)).Core.Layout.LayerCollector.useLayerCollector

return (React.forwardRef(function(a1, a2)
    -- Line: 21
    -- upvalues: React (val), useLayerCollector (val), View (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local u5 = React.useRef(nil)
    local u9, u10 = React.useState(Vector2.zero)
    local u14, u15 = React.useState(Vector2.zero)
    local v1, u20 = React.useState(true)
    local v2, u25 = React.useState(false)
    local absoluteSize = useLayerCollector().absoluteSize
    local useLayoutEffect = React.useLayoutEffect
    local v3 = {u5.current, absoluteSize}

    useLayoutEffect(
        function() -- Line: 30; upvalues: u5 (val), u10 (val), u15 (val)
            if not u5.current then
                return function() -- Line: 51
                end
            end

            u10(u5.current.AbsoluteCanvasSize)
            u15(u5.current.AbsoluteWindowSize)

            local u21 = (u5.current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                -- Line: 37
                -- upvalues: u10 (upval), u5 (upval)
                u10(u5.current.AbsoluteCanvasSize)
            end)
            local u31 = (u5.current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                -- Line: 42
                -- upvalues: u15 (upval), u5 (upval)
                u15(u5.current.AbsoluteWindowSize)
            end)

            return function() -- Line: 46; upvalues: u21 (val), u31 (val)
                u21:Disconnect()
                u31:Disconnect()
            end
        end,
        v3
    )

    local useEffect = React.useEffect
    v3 = {u5.current, absoluteSize, u9, u14}

    useEffect(
        function() -- Line: 54; upvalues: u5 (val), u9 (val), u14 (val), u20 (val), u25 (val)
            if not u5.current then
                return function() -- Line: 75
                end
            end

            local u11 = (u5.current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 56
                -- upvalues: u5 (upval), u9 (upval), u14 (upval), u20 (upval), u25 (upval)
                local CanvasPosition = u5.current.CanvasPosition

                if u9.Y == u14.Y then
                    u20(true)
                    u25(true)

                    return
                end

                if CanvasPosition.Y <= 0 then
                    u20(true)
                    return
                end

                local Y = CanvasPosition.Y

                if u9.Y - u14.Y <= Y then
                    u25(true)
                    return
                end

                u20(false)
                u25(false)
            end)

            return function() -- Line: 71; upvalues: u11 (val)
                u11:Disconnect()
            end
        end,
        v3
    )

    local createElement = React.createElement
    local v4 = {
        TopGradient = React.createElement(
            View,
            {
                ZIndex = 2,
                Size = UDim2.new(1, -15, 0, a1.gradientHeight),
                tag = if v1 then nil else "bg-surface-300",
            },
            {
                UIGradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = 90,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            }
        ),
        BottomGradient = React.createElement(
            View,
            {
                ZIndex = 2,
                Position = UDim2.new(0, 0, 1, -a1.gradientHeight),
                Size = UDim2.new(1, -15, 0, a1.gradientHeight),
                tag = if v2 then nil else "bg-surface-300",
            },
            {
                UIGradient = React.createElement(
                    "UIGradient",
                    {
                        Rotation = 270,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            (NumberSequenceKeypoint.new(1, 1)),
                        }),
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v5 = {}
    local Size = a1.Size or UDim2.new(1, 0, 1, 0)
    v5.Size = Size
    v5.ZIndex = a1.ZIndex
    v5.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        scrollBarVisibility = ScrollBarVisibility.Always,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    v5.scrollingFrameRef = u5
    v5.ref = a2
    v4.ScrollView = createElement_6(ScrollView, v5, a1.children)

    return createElement(
        View,
        {tag = "size-full"},
        v4
    )
end))