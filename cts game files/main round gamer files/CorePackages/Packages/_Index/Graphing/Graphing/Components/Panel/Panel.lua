-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Panel.Panel
-- Decompile time: 4.42 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local StyleUtil = require(Graphing.Util.StyleUtil)

require(Graphing.Types)

local useViewportBinding_2 = require(Graphing.Util.useViewportBinding)
local useViewportBinding = useViewportBinding_2.useViewportBinding
local useViewportVisibility = useViewportBinding_2.useViewportVisibility

function Panel(a1)
    -- Line: 38
    -- upvalues: useViewportBinding (val), useViewportVisibility (val), React (val), StyleUtil (val)
    -- types: a1: table
    local v1
    local v2 = {a1.Rect}
    local v3 = useViewportBinding(
        function(a1_2) -- Line: 39; upvalues: a1 (val)
            local v1 = a1_2.plotToView(a1.Rect.Min)
            local v2 = a1_2.plotToView(a1.Rect.Max)

            return {
                position = UDim2.fromScale(v1.X, v1.Y),
                size = UDim2.fromScale(v2.X - v1.X, v2.Y - v1.Y),
            }
        end,
        v2
    )
    local v4 = {a1.Rect}

    if not useViewportVisibility(
        function(a1_2) -- Line: 48; upvalues: a1 (val)
            return a1_2.isRectInViewport(a1.Rect)
        end,
        v4
    ) then
        return nil
    end

    if a1.Image then
        local createElement = React.createElement
        v1 = {
            Position = v3:map(function(a1) -- Line: 58
                return a1.position
            end),
            Size = v3:map(function(a1) -- Line: 61
                return a1.size
            end),
            Image = a1.Image,
            ImageColor3 = a1.ImageColor3,
            ImageTransparency = a1.ImageTransparency,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = a1.ZIndex,
        }
        v1[React.Tag] = a1.Tag

        return createElement("ImageLabel", v1, a1.children)
    end

    local createElement_2 = React.createElement
    v1 = {
        Position = v3:map(function(a1) -- Line: 76
            return a1.position
        end),
        Size = v3:map(function(a1) -- Line: 79
            return a1.size
        end),
    }
    local BackgroundColor3 = a1.BackgroundColor3 or StyleUtil.GRID_BOX_BACKGROUND_COLOR3
    v1.BackgroundColor3 = BackgroundColor3
    local BackgroundTransparency = a1.BackgroundTransparency
        or StyleUtil.GRID_BOX_BACKGROUND_TRANSPARENCY
    v1.BackgroundTransparency = BackgroundTransparency
    local BorderColor3 = a1.BorderColor3 or StyleUtil.GRID_BOX_BORDER_COLOR3
    v1.BorderColor3 = BorderColor3
    local BorderThickness = a1.BorderThickness or StyleUtil.GRID_BOX_BORDER_THICKNESS
    v1.BorderSizePixel = BorderThickness
    v1.ZIndex = a1.ZIndex
    v1[React.Tag] = a1.Tag

    return createElement_2("Frame", v1, a1.children)
end

return Panel