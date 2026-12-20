-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Canvas.Canvas
-- Decompile time: 6.59 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local CanvasContext = require(Graphing.CanvasContext)
local CanvasUtil = require(Graphing.Util.CanvasUtil)
local StyleUtil = require(Graphing.Util.StyleUtil)

require(Graphing.Types)

local u31 = Rect.new(0, 0, 1, 1)

function Canvas(a1, a2)
    -- Line: 56
    -- upvalues: React (val), u31 (val), CanvasUtil (val), CanvasContext (val), StyleUtil (val), Dash (val)
    -- types: a1: table
    local v1 = React.useRef(nil)
    local Position = if not a1.Position then UDim2.fromOffset(0, 0) else a1.Position
    local Size = if not a1.Size then UDim2.fromScale(1, 1) else a1.Size
    local ViewportPaddingLeft = if not a1.ViewportPaddingLeft then
        UDim.new(0, 25)
    else
        a1.ViewportPaddingLeft
    local ViewportPaddingRight = if not a1.ViewportPaddingRight then
        UDim.new(0, 25)
    else
        a1.ViewportPaddingRight
    local ViewportPaddingTop = if not a1.ViewportPaddingTop then
        UDim.new(0, 25)
    else
        a1.ViewportPaddingTop
    local ViewportPaddingBottom = if not a1.ViewportPaddingBottom then
        UDim.new(0, 25)
    else
        a1.ViewportPaddingBottom
    local v2 = UDim2.new(ViewportPaddingLeft, ViewportPaddingTop)
    local v3 = UDim2.new(ViewportPaddingRight, ViewportPaddingBottom)
    local v4 = React.useRef(nil)

    if v4.current == nil then
        local GraphRect = a1.GraphRect or u31
        local v5, v6 = CanvasUtil.createStableContext(v1, GraphRect, if not a1.ViewportRect then GraphRect else a1.ViewportRect, a1.XAxisScaling, a1.YAxisScaling, a1.CullingEpsilon)
        v4.current = {context = v5, update = v6}
    end

    local current = v4.current
    local context = current.context
    local update = current.update
    local useRef = React.useRef
    local v7 = {}
    local GraphRect_2 = a1.GraphRect or u31
    v7.graphRect = GraphRect_2
    local ViewportRect_2 = a1.ViewportRect or a1.GraphRect or u31
    v7.viewportRect = ViewportRect_2
    v7.xAxisScaling = a1.XAxisScaling
    v7.yAxisScaling = a1.YAxisScaling
    v7.cullingEpsilon = a1.CullingEpsilon
    local u126 = useRef(v7)

    React.useImperativeHandle(
        a2,
        function() -- Line: 95; upvalues: u126 (val), update (val)
            return {
                setViewportRect = function(a1) -- Line: 97; upvalues: u126 (upval), update (upval); types: a1: UDim
                    local current = u126.current
                    current.viewportRect = a1

                    update(current.graphRect, a1, current.xAxisScaling, current.yAxisScaling, current.cullingEpsilon)
                end,
                setGraphRect = function(a1) -- Line: 102; upvalues: u126 (upval), update (upval); types: a1: UDim
                    local current = u126.current
                    current.graphRect = a1

                    update(a1, current.viewportRect, current.xAxisScaling, current.yAxisScaling, current.cullingEpsilon)
                end,
                update = function(a1, a2, a3, a4, a5)
                    -- Line: 107
                    -- upvalues: u126 (upval), update (upval)
                    -- types: a1: UDim, a2: UDim, a5: number?
                    local current = u126.current
                    current.graphRect = a1
                    current.viewportRect = a2
                    current.xAxisScaling = a3
                    current.yAxisScaling = a4
                    current.cullingEpsilon = a5

                    update(a1, a2, a3, a4, a5)
                end,
            }
        end,
        {}
    )

    local useLayoutEffect = React.useLayoutEffect
    local v8 = {
        a1.GraphRect,
        a1.ViewportRect,
        a1.XAxisScaling,
        a1.YAxisScaling,
        a1.CullingEpsilon,
    }

    useLayoutEffect(
        function() -- Line: 126; upvalues: a1 (val), u126 (val), update (val)
            if a1.GraphRect then
                local GraphRect = a1.GraphRect
                local ViewportRect = if not a1.ViewportRect then GraphRect else a1.ViewportRect
                u126.current.graphRect = GraphRect
                u126.current.viewportRect = ViewportRect
                u126.current.xAxisScaling = a1.XAxisScaling
                u126.current.yAxisScaling = a1.YAxisScaling
                u126.current.cullingEpsilon = a1.CullingEpsilon

                update(GraphRect, ViewportRect, a1.XAxisScaling, a1.YAxisScaling, a1.CullingEpsilon)
            end
        end,
        v8
    )

    local createElement = React.createElement
    local Provider = CanvasContext.Provider
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        BorderSizePixel = 0,
        Position = Position,
        Size = Size,
        LayoutOrder = a1.LayoutOrder,
        ZIndex = a1.ZIndex,
    }
    local CanvasBackgroundColor3 = a1.CanvasBackgroundColor3 or StyleUtil.CANVAS_BACKGROUND_COLOR3
    v10.BackgroundColor3 = CanvasBackgroundColor3
    local CanvasBackgroundTransparency = a1.CanvasBackgroundTransparency
        or StyleUtil.CANVAS_BACKGROUND_TRANSPARENCY
    v10.BackgroundTransparency = CanvasBackgroundTransparency
    local join = Dash.join
    local v11 = {}
    local createElement_3 = React.createElement
    local v12 = {
        BorderSizePixel = 0,
        ZIndex = 1,
        Position = v2,
        Size = (UDim2.fromScale(1, 1)) - (v2 + v3),
        ref = v1,
    }
    local ViewportBackgroundColor3 = a1.ViewportBackgroundColor3 or StyleUtil.VIEWPORT_BACKGROUND_COLOR3
    v12.BackgroundColor3 = ViewportBackgroundColor3
    local ViewportBackgroundTransparency = a1.ViewportBackgroundTransparency
        or StyleUtil.VIEWPORT_BACKGROUND_TRANSPARENCY
    v12.BackgroundTransparency = ViewportBackgroundTransparency
    v11.Viewport = createElement_3("CanvasGroup", v12, a1.children)
    v11.ViewportUnclipped = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Position = v2,
            Size = (UDim2.fromScale(1, 1)) - (v2 + v3),
        },
        a1.childrenUnclipped
    )
    v9.MainPanel = createElement_2("Frame", v10, join(v11))

    return createElement(
        Provider,
        {value = context},
        v9
    )
end

return React.forwardRef(Canvas)