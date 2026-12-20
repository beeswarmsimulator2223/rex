-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.GridLine.GridLine
-- Decompile time: 4.51 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local StyleUtil = require(Graphing.Util.StyleUtil)
local Types = require(Graphing.Types)
local useViewportBinding_2 = require(Graphing.Util.useViewportBinding)
local useViewportBinding = useViewportBinding_2.useViewportBinding
local useViewportVisibility = useViewportBinding_2.useViewportVisibility

function GridLine(a1)
    -- Line: 38
    -- upvalues: Types (val), StyleUtil (val), useViewportBinding (val), useViewportVisibility (val), React (val)
    -- types: a1: table
    local v1 = true

    if a1.Orientation ~= Types.ORIENTATION_VERTICAL then
        v1 = a1.Orientation == Types.ORIENTATION_HORIZONTAL
    end

    assert(v1, (("Invalid orientation %*"):format(a1.Orientation)))

    local Color3 = a1.Color3 or StyleUtil.GRID_LINE_COLOR3
    local Transparency = a1.Transparency or StyleUtil.GRID_LINE_TRANSPARENCY
    local Thickness = a1.Thickness

    if not Thickness then
        Thickness = StyleUtil.GRID_LINE_THICKNESS
    end

    local v2 = {a1.Orientation, a1.Position, a1.OppositeAxisBounds, Thickness}
    local v3 = useViewportBinding(
        function(a1_2) -- Line: 48; upvalues: a1 (val), Types (upval), Thickness (val)
            local v1, v2
            local v3 = if a1.Orientation ~= Types.ORIENTATION_VERTICAL then
                a1_2.plotToViewY(a1.Position)
            else
                a1_2.plotToViewX(a1.Position)
            local v4 = 0
            local v5 = 1

            if a1.OppositeAxisBounds then
                if a1.Orientation ~= Types.ORIENTATION_VERTICAL then
                    v4 = a1_2.plotToViewX(a1.OppositeAxisBounds.Min)
                    v5 = a1_2.plotToViewX(a1.OppositeAxisBounds.Max)
                else
                    v4 = a1_2.plotToViewY(a1.OppositeAxisBounds.Min)
                    v5 = a1_2.plotToViewY(a1.OppositeAxisBounds.Max)
                end
            end

            if a1.Orientation ~= Types.ORIENTATION_VERTICAL then
                v1 = UDim2.fromScale((v4 + v5) / 2, v3)
                v2 = UDim2.new(v5 - v4, 0, 0, Thickness)
            else
                v1 = UDim2.fromScale(v3, (v4 + v5) / 2)
                v2 = UDim2.new(0, Thickness, v5 - v4, 0)
            end

            return {position = v1, size = v2}
        end,
        v2
    )
    local v4 = {a1.Orientation, a1.Position, a1.OppositeAxisBounds}

    if not useViewportVisibility(
        function(a1_2) -- Line: 76; upvalues: a1 (val), Types (upval)
            if not a1.OppositeAxisBounds then
                if a1.Orientation ~= Types.ORIENTATION_VERTICAL then
                    return (a1_2.isPointInViewportY(a1.Position))
                else
                    return (a1_2.isPointInViewportX(a1.Position))
                end
            elseif a1.Orientation ~= Types.ORIENTATION_VERTICAL then
                return (a1_2.isRectInViewport(Rect.new(a1.OppositeAxisBounds.Min, a1.Position, a1.OppositeAxisBounds.Max, a1.Position)))
            else
                return (a1_2.isRectInViewport(Rect.new(a1.Position, a1.OppositeAxisBounds.Min, a1.Position, a1.OppositeAxisBounds.Max)))
            end
        end,
        v4
    ) then
        return nil
    end

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = v3:map(function(a1) -- Line: 98
                return a1.position
            end),
            Size = v3:map(function(a1) -- Line: 101
                return a1.size
            end),
            BackgroundColor3 = Color3,
            BackgroundTransparency = Transparency,
            ZIndex = a1.ZIndex,
        },
        a1.children
    )
end

return GridLine