-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.SidePositioner.SidePositioner
-- Decompile time: 2.72 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local Types = require(Graphing.Types)
local useViewportBinding_2 = require(Graphing.Util.useViewportBinding)
local useViewportBinding = useViewportBinding_2.useViewportBinding
local useViewportVisibility = useViewportBinding_2.useViewportVisibility

local function isX(a1) -- Line: 31; upvalues: Types (val)
    local v1 = true

    if a1 ~= Types.SIDE_TOP then
        v1 = a1 == Types.SIDE_BOTTOM
    end

    return v1
end

function SidePositioner(a1)
    -- Line: 35
    -- upvalues: useViewportBinding (val), Types (val), useViewportVisibility (val), React (val)
    -- types: a1: table
    local v1 = {a1.Side, a1.Position}
    local v2 = useViewportBinding(
        function(a1_2) -- Line: 36; upvalues: a1 (val), Types (upval)
            local v1 = 0
            local v2 = 0
            local Side = a1.Side
            local v3 = true

            if Side ~= Types.SIDE_TOP then
                v3 = Side == Types.SIDE_BOTTOM
            end

            if not v3 then
                v2 = a1_2.plotToViewY(a1.Position)

                if a1.Side == Types.SIDE_RIGHT then
                    v1 = 1
                end
            else
                v1 = a1_2.plotToViewX(a1.Position)

                if a1.Side == Types.SIDE_BOTTOM then
                    v2 = 1
                end
            end

            return UDim2.fromScale(v1, v2)
        end,
        v1
    )
    local v3 = {a1.Side, a1.Position}

    if not useViewportVisibility(
        function(a1_2) -- Line: 54; upvalues: a1 (val), Types (upval)
            local Side = a1.Side
            local v1 = true

            if Side ~= Types.SIDE_TOP then
                if Side == Types.SIDE_BOTTOM then
                    v1 = true
                else
                    v1 = false
                end
            end

            if not v1 then
                return (a1_2.isPointInViewportY(a1.Position))
            else
                return (a1_2.isPointInViewportX(a1.Position))
            end
        end,
        v3
    ) then
        return nil
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = v2,
            Size = UDim2.fromOffset(0, 0),
            ZIndex = a1.ZIndex,
        },
        a1.children
    )
end

return SidePositioner