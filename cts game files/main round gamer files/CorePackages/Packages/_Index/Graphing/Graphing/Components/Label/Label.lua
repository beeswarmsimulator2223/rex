-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Label.Label
-- Decompile time: 3.09 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local StyleUtil = require(Graphing.Util.StyleUtil)

require(Graphing.Types)

local useViewportBinding_2 = require(Graphing.Util.useViewportBinding)
local useViewportBinding = useViewportBinding_2.useViewportBinding
local useViewportVisibility = useViewportBinding_2.useViewportVisibility

local function anchorForAlignment(a1, a2) -- Line: 37
    local v1 = 0
    local v2 = 0

    if a1 == Enum.TextXAlignment.Left then
        v1 = 0
    elseif a1 == Enum.TextXAlignment.Center then
        v1 = 0.5
    elseif a1 == Enum.TextXAlignment.Right then
        v1 = 1
    end

    if a2 == Enum.TextYAlignment.Top then
        v2 = 0
    elseif a2 == Enum.TextYAlignment.Center then
        v2 = 0.5
    elseif a2 == Enum.TextYAlignment.Bottom then
        v2 = 1
    end

    return Vector2.new(v1, v2)
end

function Label(a1)
    -- Line: 60
    -- upvalues: React (val), anchorForAlignment (val), useViewportBinding (val), useViewportVisibility (val)
    -- upvalues: StyleUtil (val)
    -- types: a1: table
    local TextXAlignment = if not a1.TextXAlignment then
        Enum.TextXAlignment.Center
    else
        a1.TextXAlignment
    local TextYAlignment = if not a1.TextYAlignment then
        Enum.TextYAlignment.Center
    else
        a1.TextYAlignment
    local useMemo = React.useMemo
    local v1 = {a1.TextXAlignment, a1.TextYAlignment}
    local v2 = useMemo(
        function() -- Line: 64; upvalues: anchorForAlignment (upval), TextXAlignment (val), TextYAlignment (val)
            return anchorForAlignment(TextXAlignment, TextYAlignment)
        end,
        v1
    )
    local v3 = {a1.Position, a1.Offset}
    local v4 = useViewportBinding(
        function(a1_2) -- Line: 68; upvalues: a1 (val)
            local Offset = if not a1.Offset then Vector2.new(0, 0) else a1.Offset
            local v1 = a1_2.plotToView(a1.Position)

            return UDim2.new(v1.X, Offset.X, v1.Y, Offset.Y)
        end,
        v3
    )
    local v5 = {a1.Position}

    if not useViewportVisibility(
        function(a1_2) -- Line: 74; upvalues: a1 (val)
            return a1_2.isPointInViewport(a1.Position)
        end,
        v5
    ) then
        return nil
    end

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        AnchorPoint = v2,
        Position = v4,
        Text = a1.Text,
        TextXAlignment = TextXAlignment,
        TextYAlignment = TextYAlignment,
    }
    local Color3 = a1.Color3 or StyleUtil.GRID_LABEL_COLOR3
    v6.TextColor3 = Color3
    local FontSize = a1.FontSize or StyleUtil.GRID_LABEL_FONT_SIZE
    v6.TextSize = FontSize
    v6.ZIndex = a1.ZIndex

    return createElement("TextLabel", v6, a1.children)
end

return Label