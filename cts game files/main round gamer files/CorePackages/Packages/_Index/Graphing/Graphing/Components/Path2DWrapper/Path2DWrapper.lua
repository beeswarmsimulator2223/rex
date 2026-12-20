-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Path2DWrapper.Path2DWrapper
-- Decompile time: 4.52 ms

local Parent = script:FindFirstAncestor("Graphing").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local u12 = nil

local function getMaxPointsPerPath() -- Line: 42; upvalues: u12 (ref)
    if not u12 then
        local Path2D = Instance.new("Path2D")
        u12 = Path2D:GetMaxControlPoints()

        Path2D:Destroy()
    end

    assert(u12, "MAX_POINTS_PER_PATH was nil")

    return u12
end

function Path2DWrapper(a1) -- Line: 53; upvalues: React (val), u12 (ref), Signals (val); types: a1: table
    local v1
    local u4 = React.useRef(nil)

    if not u12 then
        local Path2D = Instance.new("Path2D")
        u12 = Path2D:GetMaxControlPoints()

        Path2D:Destroy()
    end

    assert(u12, "MAX_POINTS_PER_PATH was nil")

    local u19 = u12
    local PointCount = a1.PointCount or a1.ControlPoints and #a1.ControlPoints or 0

    local function applyControlPoints(a1) -- Line: 59; upvalues: u4 (val), u19 (val); types: a1: table
        local v1, v2, v3
        local current = u4.current

        if not current then
            return
        end

        local v4 = 1
        local v5 = a1

        for i, j in current:GetChildren() do
            v2 = {}
            v3 = #v5
            v1 = v4 + u19 - 1

            for k = v4, v1 do
                if v3 < k then
                    break
                end

                table.insert(v2, v5[k])
            end

            j:SetControlPoints(v2)

            v4 = v4 + (u19 - 1)
        end
    end

    local useLayoutEffect = React.useLayoutEffect
    local v2 = {a1.ObserveControlPoints, a1.ControlPoints}

    useLayoutEffect(
        function() -- Line: 84; upvalues: a1 (val), Signals (upval), applyControlPoints (val)
            if a1.ObserveControlPoints then
                local ObserveControlPoints = a1.ObserveControlPoints
                return Signals.createEffect(function(a1)
                    -- Line: 87
                    -- upvalues: applyControlPoints (upval), ObserveControlPoints (val)
                    applyControlPoints(ObserveControlPoints(a1))
                end)
            end

            if a1.ControlPoints then
                applyControlPoints(a1.ControlPoints)
            end

            return function() -- Line: 93
            end
        end,
        v2
    )

    local v3 = a1.Tag or ""
    local ClipContents = if a1.ClipContents == nil then true else a1.ClipContents
    v2 = {}
    local v4 = 1
    local v5 = u19 - 1

    for i = 2, PointCount, v5 do
        v1 = tostring(v4)
        v2[v1] = (React.createElement(
            "Path2D",
            {
                Color3 = a1.Color3,
                Thickness = a1.Thickness,
                ZIndex = a1.ZIndex,
                [React.Tag] = v3,
            }
        ))
        v4 = v4 + 1
    end

    return React.createElement(
        if not ClipContents then "Frame" else "CanvasGroup",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ref = u4,
            Size = UDim2.fromScale(1, 1),
            ZIndex = a1.ZIndex,
        },
        v2
    )
end

return Path2DWrapper