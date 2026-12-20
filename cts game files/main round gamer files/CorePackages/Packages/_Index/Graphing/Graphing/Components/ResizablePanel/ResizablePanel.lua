-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.ResizablePanel.ResizablePanel
-- Decompile time: 10.58 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local CanvasContext = require(Graphing.CanvasContext)
local InputDetector = require(Graphing.Components.InputDetector)
local Panel = require(Graphing.Components.Panel)
local Types = require(Graphing.Types)

local function onDrag(a1, a2, a3) -- Line: 44; types: a2: userdata, a3: userdata
    if not a1.SetRect then
        return
    end

    local MinSize = a1.MinSize or Vector2.zero
    local X = a1.Rect.Min.X
    local Y = a1.Rect.Min.Y
    local X_2 = a1.Rect.Max.X
    local Y_2 = a1.Rect.Max.Y

    if a3.X == 0 then
        X = math.min(a2.X, X_2 - MinSize.X)
    end

    if a3.X == 1 then
        X_2 = math.max(a2.X, X + MinSize.X)
    end

    if a3.Y == 0 then
        Y = math.min(a2.Y, Y_2 - MinSize.Y)
    end

    if a3.Y == 1 then
        Y_2 = math.max(a2.Y, Y + MinSize.Y)
    end

    assert(a1.SetRect ~= nil, "props.SetRect is nil")
    a1.SetRect(Rect.new(X, Y, X_2, Y_2))
end

function ResizablePanel(a1)
    -- Line: 75
    -- upvalues: React (val), CanvasContext (val), Types (val), onDrag (val), Panel (val), Dash (val)
    -- upvalues: InputDetector (val)
    local v1 = React.useContext(CanvasContext)
    local u11 = v1.getXAxisScaling().Direction == Types.DIRECTION_REVERSED
    local u19 = v1.getYAxisScaling().Direction == Types.DIRECTION_REVERSED
    local useCallback = React.useCallback
    local v2 = {a1.Rect, a1.SetRect}
    local v3 = useCallback(
        function(a1_2) -- Line: 81; upvalues: a1 (val); types: a1_2: userdata
            if not a1.SetRect then
                return
            end

            assert(a1.SetRect, "props.SetRect was nil")
            a1.SetRect(Rect.new(a1_2.X, a1_2.Y, a1_2.X + a1.Rect.Width, a1_2.Y + a1.Rect.Height))
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.Rect, a1.SetRect, a1.MinSize, u11}
    local v5 = useCallback_2(
        function(a1_2) -- Line: 92; upvalues: onDrag (upval), a1 (val), u11 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 0 else 1, 0.5))
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v6 = {a1.Rect, a1.SetRect, a1.MinSize, u11}
    v2 = useCallback_3(
        function(a1_2) -- Line: 96; upvalues: onDrag (upval), a1 (val), u11 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 1 else 0, 0.5))
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {a1.Rect, a1.SetRect, a1.MinSize, u19}
    v4 = useCallback_4(
        function(a1_2) -- Line: 100; upvalues: onDrag (upval), a1 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(0.5, if not u19 then 1 else 0))
        end,
        v7
    )
    local useCallback_5 = React.useCallback
    local v8 = {a1.Rect, a1.SetRect, a1.MinSize, u19}
    v6 = useCallback_5(
        function(a1_2) -- Line: 104; upvalues: onDrag (upval), a1 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(0.5, if not u19 then 0 else 1))
        end,
        v8
    )
    local useCallback_6 = React.useCallback
    local v9 = {a1.Rect, a1.SetRect, a1.MinSize, u11, u19}
    v7 = useCallback_6(
        function(a1_2) -- Line: 108; upvalues: onDrag (upval), a1 (val), u11 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 0 else 1, if not u19 then 1 else 0))
        end,
        v9
    )
    local useCallback_7 = React.useCallback
    local v10 = {a1.Rect, a1.SetRect, a1.MinSize, u11, u19}
    v8 = useCallback_7(
        function(a1_2) -- Line: 112; upvalues: onDrag (upval), a1 (val), u11 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 1 else 0, if not u19 then 1 else 0))
        end,
        v10
    )
    local useCallback_8 = React.useCallback
    local v11 = {a1.Rect, a1.SetRect, a1.MinSize, u11, u19}
    v9 = useCallback_8(
        function(a1_2) -- Line: 116; upvalues: onDrag (upval), a1 (val), u11 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 0 else 1, if not u19 then 0 else 1))
        end,
        v11
    )
    local useCallback_9 = React.useCallback
    local v12 = {a1.Rect, a1.SetRect, a1.MinSize, u11, u19}
    v10 = useCallback_9(
        function(a1_2) -- Line: 120; upvalues: onDrag (upval), a1 (val), u11 (val), u19 (val); types: a1_2: userdata
            onDrag(a1, a1_2, Vector2.new(if not u11 then 1 else 0, if not u19 then 0 else 1))
        end,
        v12
    )
    local createElement = React.createElement
    local join = Dash.join
    local v13 = {Rect = a1.Rect}
    local join_2 = Dash.join
    local children = a1.children
    local v14 = {}
    local DragEnabled = a1.DragEnabled
        and React.createElement(
            InputDetector,
            {
                ZIndex = 0,
                AnchorPoint = Vector2.new(0, 0),
                XSnap = a1.XSnap,
                YSnap = a1.YSnap,
                OnDragMoved = v3,
            }
        )
    v14.CenterInput = DragEnabled
    local EdgeLeftEnabled = a1.EdgeLeftEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(0, 1),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v5}
                ),
            }
        )
    v14.Left = EdgeLeftEnabled
    local EdgeRightEnabled = a1.EdgeRightEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.fromScale(0, 1),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v2}
                ),
            }
        )
    v14.Right = EdgeRightEnabled
    local EdgeTopEnabled = a1.EdgeTopEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v4}
                ),
            }
        )
    v14.Top = EdgeTopEnabled
    local EdgeBottomEnabled = a1.EdgeBottomEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.fromScale(1, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v6}
                ),
            }
        )
    v14.Bottom = EdgeBottomEnabled
    local CornerTopLeftEnabled = a1.CornerTopLeftEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(0, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v7}
                ),
            }
        )
    v14.TopLeft = CornerTopLeftEnabled
    local CornerTopRightEnabled = a1.CornerTopRightEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.fromScale(0, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v8}
                ),
            }
        )
    v14.TopRight = CornerTopRightEnabled
    local CornerBottomLeftEnabled = a1.CornerBottomLeftEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.fromScale(0, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v9}
                ),
            }
        )
    v14.BottomLeft = CornerBottomLeftEnabled
    local CornerBottomRightEnabled = a1.CornerBottomRightEnabled
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Position = UDim2.fromScale(1, 1),
                Size = UDim2.fromScale(0, 0),
            },
            {
                Input = React.createElement(
                    InputDetector,
                    {Inflate = 5, XSnap = a1.XSnap, YSnap = a1.YSnap, OnDragMoved = v10}
                ),
            }
        )
    v14.BottomRight = CornerBottomRightEnabled
    v13.children = join_2(children, v14)

    return createElement(Panel, join(a1, v13))
end

return ResizablePanel