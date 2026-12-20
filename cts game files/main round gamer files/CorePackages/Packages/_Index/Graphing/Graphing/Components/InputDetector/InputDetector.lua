-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.InputDetector.InputDetector
-- Decompile time: 9.34 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)

require(Graphing.Types)

local CanvasContext = require(Graphing.CanvasContext)
local MathUtil = require(Graphing.Util.MathUtil)

function InputDetector(a1) -- Line: 53; upvalues: React (val), CanvasContext (val), MathUtil (val); types: a1: table
    local u16
    local u4 = React.useContext(CanvasContext)
    local v1 = a1.Inflate or 0
    local u10, u11 = React.useState(false)
    _, u16 = React.useState(false)
    local u20, u21 = React.useState(false)
    local u25, u26 = React.useState(false)
    local u30, u31 = React.useState(Vector2.zero)
    local useCallback = React.useCallback
    local v2 = {a1.XSnap, a1.YSnap}
    local u38 = useCallback(
        function(a1_2) -- Line: 64; upvalues: a1 (val), MathUtil (upval); types: a1_2: userdata
            local X = a1_2.X
            local Y = a1_2.Y

            if a1.XSnap then
                X = MathUtil.roundToNearest(X, a1.XSnap)
            end

            if a1.YSnap then
                Y = MathUtil.roundToNearest(Y, a1.YSnap)
            end

            return Vector2.new(X, Y)
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, v1 * 2, 1, v1 * 2),
            BackgroundTransparency = if a1.DebugColor3 == nil then 1 else 0,
            BackgroundColor3 = a1.DebugColor3,
            BorderSizePixel = 0,
            ZIndex = a1.ZIndex,
            [React.Event.InputBegan] = React.useCallback(
                function(a1_2, a2)
                    -- Line: 77
                    -- upvalues: u38 (val), u4 (val), u11 (val), a1 (val), u21 (val), u26 (val)
                    -- types: a1_2: userdata
                    local v1 = u38(u4.mouseToPlot(a2.Position))

                    if a2.UserInputType == Enum.UserInputType.MouseMovement then
                        u11(true)

                        if not a1.OnHoverStart then
                            return
                        end

                        a1.OnHoverStart(u4.mouseToPlot(a2.Position), a2)

                        return
                    end

                    if a2.UserInputType ~= Enum.UserInputType.MouseButton1
                        and a2.UserInputType ~= Enum.UserInputType.Touch then
                        if a2.UserInputType == Enum.UserInputType.MouseButton2 then
                            u26(false)

                            if a1.OnRightPress then
                                a1.OnRightPress(v1, a2)
                            end
                        end

                        return
                    end

                    u21(false)

                    if not a1.OnPress then
                        return
                    end

                    a1.OnPress(v1, a2)
                end,
                {
                    u11,
                    u21,
                    u26,
                    u4,
                    a1.OnHoverStart,
                    a1.OnPress,
                    a1.OnRightPress,
                    u38,
                }
            ),
            [React.Event.InputChanged] = React.useCallback(
                function(a1_2, a2)
                    -- Line: 115
                    -- upvalues: a1 (val), u10 (val), u38 (val), u4 (val)
                    -- types: a2: userdata
                    if a1.OnHoverMoved
                        and u10
                        and a2.UserInputType == Enum.UserInputType.MouseMovement then
                        a1.OnHoverMoved(u38(u4.mouseToPlot(a2.Position)), a2)
                        return
                    end

                    if a1.OnScroll and a2.UserInputType == Enum.UserInputType.MouseWheel then
                        a1.OnScroll(a2.Position.Z, a2)
                    end
                end,
                {u10, u4, a1.OnHoverMoved, a1.OnScroll, u38}
            ),
            [React.Event.InputEnded] = React.useCallback(
                function(a1_2, a2)
                    -- Line: 124
                    -- upvalues: u38 (val), u4 (val), u11 (val), a1 (val), u10 (val), u20 (val), u25 (val)
                    -- types: a2: userdata
                    local v1 = u38(u4.mouseToPlot(a2.Position))

                    if a2.UserInputType == Enum.UserInputType.MouseMovement then
                        u11(false)

                        if not a1.OnHoverEnded then
                            return
                        end

                        a1.OnHoverEnded(v1, a2)

                        return
                    end

                    if a2.UserInputType ~= Enum.UserInputType.MouseButton1
                        and a2.UserInputType ~= Enum.UserInputType.Touch then
                        if a2.UserInputType == Enum.UserInputType.MouseButton2 then
                            if a1.OnRightRelease then
                                a1.OnRightRelease(v1, a2)
                            end

                            if a1.OnRightClick and u10 and not u25 then
                                a1.OnRightClick(v1, a2)
                            end
                        end

                        return
                    end

                    if a1.OnRelease then
                        a1.OnRelease(v1, a2)
                    end

                    if a1.OnClick and u10 and not u20 then
                        a1.OnClick(v1, a2)
                    end
                end,
                {
                    u11,
                    u10,
                    u20,
                    u25,
                    u4,
                    a1.OnHoverEnded,
                    a1.OnClick,
                    a1.OnRightClick,
                    a1.OnRelease,
                    a1.OnRightRelease,
                    u38,
                }
            ),
        },
        {
            DragDetector = React.createElement(
                "UIDragDetector",
                {
                    DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                    ReferenceUIInstance = u4.getViewport(),
                    [React.Event.DragStart] = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 168
                            -- upvalues: u16 (val), a1 (val), u4 (val), u31 (val), u38 (val)
                            -- types: a1_2: userdata, a2: userdata
                            u16(true)

                            local zero = Vector2.zero
                            local Parent = if not a1_2.Parent then nil else a1_2.Parent.Parent

                            if Parent and Parent:IsA("GuiObject") then
                                local AnchorPoint = a1.AnchorPoint or Parent.AnchorPoint
                                zero = Parent.AbsolutePosition + Parent.AbsoluteSize * AnchorPoint
                            end

                            local zero_2 = (u4.absToView(a2)) - u4.absToView(zero)

                            if a1.TreatMouseAsAnchor then
                                zero_2 = Vector2.zero
                            end

                            u31(zero_2)

                            if a1.OnDragStart then
                                local v1 = u4.absToView(a2) - zero_2
                                v1 = Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))

                                a1.OnDragStart(u38(u4.viewToPlot(v1)), a2)
                            end
                        end,
                        {
                            u4,
                            u31,
                            u16,
                            a1.OnDragStart,
                            a1.AnchorPoint,
                            a1.TreatMouseAsAnchor,
                            u38,
                        }
                    ),
                    [React.Event.DragContinue] = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 201
                            -- upvalues: u21 (val), u26 (val), a1 (val), u4 (val), u30 (val), u38 (val)
                            -- types: a1_2: userdata, a2: userdata
                            u21(true)
                            u26(true)

                            if a1.OnDragMoved then
                                local v1 = (u4.absToView(a2)) - u30
                                v1 = Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))

                                a1.OnDragMoved(u38(u4.viewToPlot(v1)), a2)
                            end
                        end,
                        {u4, u21, u26, u30, a1.OnDragMoved, u38}
                    ),
                    [React.Event.DragEnd] = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 212
                            -- upvalues: u16 (val), a1 (val), u4 (val), u30 (val), u38 (val)
                            -- types: a1_2: userdata, a2: userdata
                            u16(false)

                            if a1.OnDragEnded then
                                local v1 = (u4.absToView(a2)) - u30
                                v1 = Vector2.new(math.clamp(v1.X, 0, 1), (math.clamp(v1.Y, 0, 1)))

                                a1.OnDragEnded(u38(u4.viewToPlot(v1)), a2)
                            end
                        end,
                        {u4, u16, a1.OnDragEnded, u30, u38}
                    ),
                }
            ),
        }
    )
end

return InputDetector