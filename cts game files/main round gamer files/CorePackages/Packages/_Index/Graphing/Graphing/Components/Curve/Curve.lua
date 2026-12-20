-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Curve.Curve
-- Decompile time: 12.50 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local CanvasContext = require(Graphing.CanvasContext)
local StyleUtil = require(Graphing.Util.StyleUtil)

require(Graphing.Types)

local useViewportVisibility = (require(Graphing.Util.useViewportBinding)).useViewportVisibility
local u27 = nil

local function getMaxPointsPerPath() -- Line: 41; upvalues: u27 (ref)
    if not u27 then
        local Path2D = Instance.new("Path2D")
        u27 = Path2D:GetMaxControlPoints()

        Path2D:Destroy()
    end

    assert(u27, "MAX_POINTS_PER_PATH was nil")

    return u27
end

local function curvePointsToControlPoints(a1, a2) -- Line: 51; types: a2: table
    local LeftTangent, RightTangent, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a2, v5, v6 do
        v2 = v7.plotToView(j.Position)
        LeftTangent = if not j.LeftTangent then Vector2.new(0, 0) else j.LeftTangent
        RightTangent = if not j.RightTangent then Vector2.new(0, 0) else j.RightTangent
        v3 = v7.plotToView(j.Position + LeftTangent) - v2
        v1 = v7.plotToView(j.Position + RightTangent) - v2

        table.insert(v4, (Path2DControlPoint.new(UDim2.fromScale(v2.X, v2.Y), UDim2.fromScale(v3.X, v3.Y), (UDim2.fromScale(v1.X, v1.Y)))))
    end

    return v4
end

local function applyControlPoints(a1, a2, a3) -- Line: 75; types: a1: userdata, a2: table, a3: number
    local v1, v2, v3
    local v4 = 1
    local v5, v6 = a2, a3

    for i, j in a1:GetChildren() do
        v3 = {}
        v1 = #v5
        v2 = v4 + v6 - 1

        for k = v4, v2 do
            if v1 < k then
                break
            end

            table.insert(v3, v5[k])
        end

        j:SetControlPoints(v3)

        v4 = v4 + (v6 - 1)
    end
end

function Curve(a1)
    -- Line: 94
    -- upvalues: React (val), CanvasContext (val), u27 (ref), Signals (val), curvePointsToControlPoints (val)
    -- upvalues: applyControlPoints (val), useViewportVisibility (val), StyleUtil (val)
    -- types: a1: table
    local Color3, Thickness, createElement, v1, v2
    local u4 = React.useContext(CanvasContext)

    if not u27 then
        local Path2D = Instance.new("Path2D")
        u27 = Path2D:GetMaxControlPoints()

        Path2D:Destroy()
    end

    assert(u27, "MAX_POINTS_PER_PATH was nil")

    local u19 = u27
    local v3 = React.useRef(nil)

    if v3.current == nil then
        local v4, v5 = Signals.createSignal(nil)
        v3.current = {get = v4, set = v5}
    end

    local current = v3.current
    local PointCount = a1.PointCount or a1.Points and #a1.Points or 0
    local useLayoutEffect = React.useLayoutEffect
    local v6 = {u4, a1.ObservePoints, a1.Points, a1.ObserveThickness}

    useLayoutEffect(
        function()
            -- Line: 107
            -- upvalues: a1 (val), Signals (upval), u4 (val), curvePointsToControlPoints (upval), current (val)
            -- upvalues: applyControlPoints (upval), u19 (val)
            local u18

            if not a1.ObservePoints then
                local Points = a1.Points

                if not Points then
                    Points = {}
                end

                u18 = Signals.createComputed(function(a1)
                    -- Line: 117
                    -- upvalues: u4 (upval), curvePointsToControlPoints (upval), Points (val)
                    u4.viewportRectGetter(a1)
                    return (curvePointsToControlPoints(u4, Points))
                end)
            else
                local ObservePoints = a1.ObservePoints
                u18 = Signals.createComputed(function(a1)
                    -- Line: 111
                    -- upvalues: u4 (upval), curvePointsToControlPoints (upval), ObservePoints (val)
                    u4.viewportRectGetter(a1)
                    return (curvePointsToControlPoints(u4, ObservePoints(a1)))
                end)
            end

            return (Signals.createEffect(function(a1_2)
                -- Line: 123
                -- upvalues: u18 (ref), a1 (upval), current (upval), applyControlPoints (upval), u19 (upval)
                local v1 = u18(a1_2)
                local v2 = if not a1.ObserveThickness then nil else a1.ObserveThickness(a1_2)
                local v3 = current.get(a1_2)

                if v3 then
                    applyControlPoints(v3, v1, u19)

                    if v2 then
                        for i, j in v3:GetChildren() do
                            j.Thickness = v2
                        end
                    end
                end
            end))
        end,
        v6
    )

    v6 = {a1.Points}

    if not useViewportVisibility(
        function(a1_2) -- Line: 138; upvalues: a1 (val)
            local Points = a1.Points

            if Points then
                if #Points ~= 0 then
                    local v1, v2, v3
                    local X = (1 / 0)
                    local Y = (1 / 0)
                    local X_2 = (-1 / 0)
                    local Y_2 = (-1 / 0)
                    local v4 = nil
                    local v5 = nil

                    for i, j in Points, v4, v5 do
                        v1 = {j.Position}

                        if j.LeftTangent then
                            table.insert(v1, j.Position + j.LeftTangent)
                        end

                        if j.RightTangent then
                            table.insert(v1, j.Position + j.RightTangent)
                        end

                        v2 = nil
                        v3 = nil

                        for k, n in v1, v2, v3 do
                            if n.X < X then
                                X = n.X
                            end

                            if n.Y < Y then
                                Y = n.Y
                            end

                            if X_2 < n.X then
                                X_2 = n.X
                            end

                            if Y_2 < n.Y then
                                Y_2 = n.Y
                            end
                        end
                    end

                    return a1_2.isRectInViewport(Rect.new(X, Y, X_2, Y_2))
                end
            end

            return true
        end,
        v6
    ) then
        return nil
    end

    local v7 = a1.Tag or ""
    local ClipContents = if a1.ClipContents == nil then false else a1.ClipContents
    local v8 = {}
    local v9 = 1
    local v10 = u19 - 1

    for i = 2, PointCount, v10 do
        v1 = tostring(v9)
        createElement = React.createElement
        v2 = {}
        Color3 = a1.Color3 or StyleUtil.CURVE_COLOR3
        v2.Color3 = Color3
        Thickness = a1.Thickness or StyleUtil.CURVE_THICKNESS
        v2.Thickness = Thickness
        v2.ZIndex = a1.ZIndex
        v2[React.Tag] = v7
        v8[v1] = (createElement("Path2D", v2))
        v9 = v9 + 1
    end

    return React.createElement(
        if not ClipContents then "Frame" else "CanvasGroup",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ref = current.set,
            Size = UDim2.fromScale(1, 1),
            ZIndex = a1.ZIndex,
        },
        v8
    )
end

return Curve