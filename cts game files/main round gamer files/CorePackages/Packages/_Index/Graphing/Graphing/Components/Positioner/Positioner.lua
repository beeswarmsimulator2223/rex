-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Positioner.Positioner
-- Decompile time: 2.98 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)

require(Graphing.Types)

local useViewportBinding_2 = require(Graphing.Util.useViewportBinding)
local useViewportBinding = useViewportBinding_2.useViewportBinding
local useViewportVisibility = useViewportBinding_2.useViewportVisibility

function Positioner(a1, a2)
    -- Line: 34
    -- upvalues: useViewportBinding (val), useViewportVisibility (val), React (val)
    -- types: a1: table
    if typeof(a1.Position) ~= "Vector2" then
        local createElement_2 = React.createElement
        local v1 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = a1.Position,
            Size = UDim2.fromOffset(0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = a1.ZIndex,
            ref = a2,
        }
        v1[React.Tag] = a1.Tag

        return createElement_2("Frame", v1, a1.children)
    end

    local Position = a1.Position
    local v2 = {Position}
    local v3 = useViewportBinding(
        function(a1) -- Line: 38; upvalues: Position (val)
            local v1 = a1.plotToView(Position)
            return UDim2.fromScale(v1.X, v1.Y)
        end,
        v2
    )
    local v4 = {Position}

    if not useViewportVisibility(
        function(a1) -- Line: 43; upvalues: Position (val)
            return a1.isPointInViewport(Position)
        end,
        v4
    ) then
        return nil
    end

    local createElement = React.createElement
    local v5 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = v3,
        Size = UDim2.fromOffset(0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = a1.ZIndex,
        ref = a2,
    }
    v5[React.Tag] = a1.Tag

    return createElement("Frame", v5, a1.children)
end

return React.forwardRef(Positioner)