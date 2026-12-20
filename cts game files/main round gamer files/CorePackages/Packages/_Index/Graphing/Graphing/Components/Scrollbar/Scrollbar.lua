-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Scrollbar.Scrollbar
-- Decompile time: 12.51 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local CanvasContext = require(Graphing.CanvasContext)
local ScrollbarButton = require(Graphing.Components.ScrollbarButton)
local StyleUtil = require(Graphing.Util.StyleUtil)
local Types = require(Graphing.Types)
local useViewportBinding = (require(Graphing.Util.useViewportBinding)).useViewportBinding

local function getDim(a1, a2) -- Line: 43; upvalues: Types (val)
    if a2 == Types.AXIS_X then
        return a1.X
    end

    return a1.Y
end

local function makeUDim2(a1, a2, a3) -- Line: 47; upvalues: Types (val); types: a1: userdata, a2: userdata
    if a3 == Types.AXIS_X then
        return (UDim2.new(a1, a2))
    end

    return (UDim2.new(a2, a1))
end

function Scrollbar(a1)
    -- Line: 51
    -- upvalues: StyleUtil (val), React (val), CanvasContext (val), useViewportBinding (val), Types (val)
    -- upvalues: ScrollbarButton (val)
    -- types: a1: table
    local Distance = a1.Distance or StyleUtil.SCROLLBAR_DISTANCE
    local Size = a1.Size or StyleUtil.SCROLLBAR_SIZE
    local ScrollButtonSize = a1.ScrollButtonSize or StyleUtil.SCROLLBAR_SCROLL_BUTTON_SIZE
    local ZoomButtonSize = a1.ZoomButtonSize or StyleUtil.SCROLLBAR_ZOOM_BUTTON_SIZE
    local u19 = React.useContext(CanvasContext)
    local v1 = {a1.Axis}
    local v2 = useViewportBinding(
        function(a1_2) -- Line: 59; upvalues: a1 (val), Types (upval)
            local plotToGraphX = if a1.Axis ~= Types.AXIS_X then
                a1_2.plotToGraphY
            else
                a1_2.plotToGraphX
            local v1 = a1_2.getViewportRect()
            local Min = v1.Min
            local v2 = plotToGraphX(if a1.Axis ~= Types.AXIS_X then Min.Y else Min.X)
            local Max = v1.Max
            local v3 = plotToGraphX(if a1.Axis ~= Types.AXIS_X then Max.Y else Max.X)
            local v4 = {}
            local v5 = UDim.new(v2, 0)
            local v6 = UDim.new(0, 0)
            v4.position = if a1.Axis ~= Types.AXIS_X then
                UDim2.new(v6, v5)
            else
                UDim2.new(v5, v6)
            v5 = UDim.new(v3 - v2)
            v6 = UDim.new(1, 0)
            v4.size = if a1.Axis ~= Types.AXIS_X then
                UDim2.new(v6, v5)
            else
                UDim2.new(v5, v6)

            return v4
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {a1.OnViewChanged, a1.Axis, a1.ExpandedBounds}
    local u33 = useCallback(
        function(a1_2) -- Line: 72; upvalues: a1 (val), Types (upval), u19 (val); types: a1_2: number
            if a1.OnViewChanged then
                local plotToGraphX = if a1.Axis ~= Types.AXIS_X then
                    u19.plotToGraphY
                else
                    u19.plotToGraphX
                local graphToPlotX = if a1.Axis ~= Types.AXIS_X then
                    u19.graphToPlotY
                else
                    u19.graphToPlotX
                local v1 = u19.getViewportRect()
                local Min = v1.Min
                local v2 = plotToGraphX(if a1.Axis ~= Types.AXIS_X then Min.Y else Min.X)
                local Max = v1.Max
                local v3 = plotToGraphX(if a1.Axis ~= Types.AXIS_X then Max.Y else Max.X)
                local v4 = if not a1.ExpandedBounds then
                    0
                else
                    plotToGraphX(a1.ExpandedBounds.Min)
                local v5 = if not a1.ExpandedBounds then
                    1
                else
                    plotToGraphX(a1.ExpandedBounds.Max)
                local v6 = v2 + a1_2
                local v7 = v3 + a1_2
                local v8 = 0
                local v9 = math.min(v6, v7)
                local v10 = math.max(v6, v7)

                if v9 < v4 then
                    v8 = v4 - v9
                elseif v5 < v10 then
                    v8 = v5 - v10
                end

                v6 = v6 + v8
                v7 = v7 + v8
                v6 = graphToPlotX(v6)
                v7 = graphToPlotX(v7)

                a1.OnViewChanged(v6, v7)
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {u33, a1.Axis}
    v1 = useCallback_2(
        function(a1_2) -- Line: 109; upvalues: a1 (val), Types (upval), u19 (val), u33 (val); types: a1_2: userdata
            local plotToGraphX = if a1.Axis ~= Types.AXIS_X then
                u19.plotToGraphY
            else
                u19.plotToGraphX
            local Min = u19.getViewportRect().Min
            local v1 = plotToGraphX(if a1.Axis ~= Types.AXIS_X then Min.Y else Min.X)
            local v2 = u19.plotToView(a1_2)

            u33((if a1.Axis ~= Types.AXIS_X then v2.Y else v2.X) - v1)
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.OnViewChanged, a1.Axis, a1.MinZoom}
    v3 = useCallback_3(
        function(a1_2) -- Line: 119; upvalues: a1 (val), u19 (val), Types (upval); types: a1_2: userdata
            if a1.OnViewChanged then
                local v1 = u19.graphToPlot((u19.plotToView(a1_2)))
                local Min = u19.getGraphRect().Min
                local X = if a1.Axis ~= Types.AXIS_X then Min.Y else Min.X
                local Max = u19.getViewportRect().Max
                local X_2 = if a1.Axis ~= Types.AXIS_X then Max.Y else Max.X

                a1.OnViewChanged(math.max(math.min(if a1.Axis ~= Types.AXIS_X then v1.Y else v1.X, X_2 - a1.MinZoom), X), X_2)
            end
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {a1.OnViewChanged, a1.Axis, a1.MinZoom}
    v4 = useCallback_4(
        function(a1_2) -- Line: 137; upvalues: a1 (val), u19 (val), Types (upval); types: a1_2: userdata
            if a1.OnViewChanged then
                local v1 = u19.graphToPlot((u19.plotToView(a1_2)))
                local Max = u19.getGraphRect().Max
                local X = if a1.Axis ~= Types.AXIS_X then Max.Y else Max.X
                local Min = u19.getViewportRect().Min
                local X_2 = if a1.Axis ~= Types.AXIS_X then Min.Y else Min.X

                a1.OnViewChanged(X_2, (math.min(math.max(if a1.Axis ~= Types.AXIS_X then v1.Y else v1.X, X_2 + a1.MinZoom), X)))
            end
        end,
        v6
    )
    local v7 = {u33}
    v5 = React.useCallback(
        function() -- Line: 155; upvalues: u33 (val)
            u33(-0.04)
        end,
        v7
    )
    local v8 = {u33}
    v6 = React.useCallback(
        function() -- Line: 159; upvalues: u33 (val)
            u33(0.04)
        end,
        v8
    )
    v8 = UDim.new(0, -ScrollButtonSize - ZoomButtonSize)
    local v9 = UDim.new(1, 0) + Distance
    v7 = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(v9, v8)
    else
        UDim2.new(v8, v9)
    v9 = UDim.new(1, 0)
    v8 = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(Size, v9)
    else
        UDim2.new(v9, Size)
    local v10 = UDim.new(0, (ScrollButtonSize + ZoomButtonSize) * 2)
    local v11 = UDim.new(0, 0)
    v9 = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(v11, v10)
    else
        UDim2.new(v10, v11)
    v11 = UDim.new(0, ScrollButtonSize)
    local v12 = UDim.new(1, 0)
    v10 = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(v12, v11)
    else
        UDim2.new(v11, v12)
    v12 = UDim.new(0, ZoomButtonSize)
    local v13 = UDim.new(1, 0)
    v11 = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(v13, v12)
    else
        UDim2.new(v12, v13)
    v12 = if a1.Axis ~= Types.AXIS_X then 90 else 0
    local createElement = React.createElement
    local v14 = {Position = v7, Size = v8 + v9}
    local OutlineThickness = a1.OutlineThickness or StyleUtil.SCROLLBAR_OUTLINE_THICKNESS
    v14.BorderSizePixel = OutlineThickness
    local OutlineColor3 = a1.OutlineColor3 or StyleUtil.SCROLLBAR_OUTLINE_COLOR3
    v14.BorderColor3 = OutlineColor3
    local Color3 = a1.Color3 or StyleUtil.SCROLLBAR_COLOR3
    v14.BackgroundColor3 = Color3
    v14.ZIndex = a1.ZIndex
    v14[React.Tag] = "ScrollbarFrame"
    local v15 = {
        MinScrollButton = React.createElement(
            ScrollbarButton,
            {
                Position = UDim2.fromScale(0, 0),
                Rotation = v12,
                Size = v10,
                Image = StyleUtil.SCROLLBAR_LEFT_SCROLL_BUTTON_IMAGE,
                OnClick = v5,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v16 = {}
    local v17 = if a1.Axis ~= Types.AXIS_X then
        Vector2.new(0, 1)
    else
        Vector2.new(1, 0)
    v16.AnchorPoint = v17
    local v18 = UDim.new(1, 0)
    local v19 = UDim.new(0, 0)
    v16.Position = if a1.Axis ~= Types.AXIS_X then
        UDim2.new(v19, v18)
    else
        UDim2.new(v18, v19)
    v16.Rotation = v12
    v16.Size = v10
    v16.Image = StyleUtil.SCROLLBAR_RIGHT_SCROLL_BUTTON_IMAGE
    v16.OnClick = v6
    v15.MaxScrollButton = createElement_3(ScrollbarButton, v16)
    local createElement_4 = React.createElement
    v16 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1) - v9,
    }
    v17 = {}
    local createElement_5 = React.createElement
    local v20 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = v2:map(function(a1) -- Line: 204
            return a1.position
        end),
        Size = v2:map(function(a1) -- Line: 207
            return a1.size
        end),
    }
    local v21 = {}
    local createElement_6 = React.createElement
    local v22 = {}
    local v23 = if a1.Axis ~= Types.AXIS_X then
        Vector2.new(0, 1)
    else
        Vector2.new(0, 0)
    v22.AnchorPoint = v23
    v23 = if a1.Axis ~= Types.AXIS_X then
        UDim2.fromScale(0, 1)
    else
        UDim2.fromScale(0, 0)
    v22.Position = v23
    v22.Size = UDim2.fromScale(1, 1)
    v22.OnMoved = v1
    v21.MainButton = createElement_6(ScrollbarButton, v22)
    local createElement_7 = React.createElement
    v22 = {}
    v23 = if a1.Axis ~= Types.AXIS_X then Vector2.new(0, 0) else Vector2.new(1, 0)
    v22.AnchorPoint = v23
    v23 = if a1.Axis ~= Types.AXIS_X then
        UDim2.fromScale(0, 1)
    else
        UDim2.fromScale(0, 0)
    v22.Position = v23
    v22.Rotation = v12
    v22.Size = v11
    v22.Image = StyleUtil.SCROLLBAR_LEFT_ZOOM_BUTTON_IMAGE
    v22.OnMoved = v3
    v21.LeftButton = createElement_7(ScrollbarButton, v22)
    local createElement_8 = React.createElement
    v22 = {}
    v23 = if a1.Axis ~= Types.AXIS_X then Vector2.new(0, 1) else Vector2.new(0, 0)
    v22.AnchorPoint = v23
    v23 = if a1.Axis ~= Types.AXIS_X then
        UDim2.fromScale(0, 0)
    else
        UDim2.fromScale(1, 0)
    v22.Position = v23
    v22.Rotation = v12
    v22.Size = v11
    v22.Image = StyleUtil.SCROLLBAR_RIGHT_ZOOM_BUTTON_IMAGE
    v22.OnMoved = v4
    v21.RightButton = createElement_8(ScrollbarButton, v22)
    v17.Body = createElement_5("Frame", v20, v21)
    v15.Inner = createElement_4("Frame", v16, v17)

    return createElement("Frame", v14, v15)
end

return Scrollbar