-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.ScaleTick.ScaleTick
-- Decompile time: 3.30 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local Types = require(Graphing.Types)
local SidePositioner = require(Graphing.Components.SidePositioner)
local GridUtil = require(Graphing.Util.GridUtil)
local StyleUtil = require(Graphing.Util.StyleUtil)

local function isX(a1) -- Line: 39; upvalues: Types (val)
    local v1 = true

    if a1 ~= Types.SIDE_TOP then
        v1 = a1 == Types.SIDE_BOTTOM
    end

    return v1
end

function ScaleTick(a1)
    -- Line: 43
    -- upvalues: StyleUtil (val), GridUtil (val), Types (val), React (val), SidePositioner (val)
    -- types: a1: table
    local Length = a1.Length
    local Thickness = a1.Thickness or StyleUtil.SCALE_TICK_THICKNESS
    local TextPadding = a1.TextPadding or StyleUtil.SCALE_TICK_LABEL_PADDING
    local HasLabel = true

    if a1.HasLabel ~= nil then
        HasLabel = a1.HasLabel
    end

    local v1 = GridUtil.getAnchorPointForSide(a1.Side)
    local v2, v3 = GridUtil.getTextAlignmentsFromAnchorPoint(v1)
    local Side = a1.Side
    local v4 = true

    if Side ~= Types.SIDE_TOP then
        v4 = Side == Types.SIDE_BOTTOM
    end

    local v5 = if not v4 then
        UDim2.fromOffset(Length, Thickness)
    else
        UDim2.fromOffset(Thickness, Length)
    v4 = Length + TextPadding
    local v6 = UDim2.fromOffset(-2 * v4 * v1.X + v4, -2 * v4 * v1.Y + v4)
    local createElement = React.createElement
    local v7 = {Side = a1.Side, Position = a1.Position, ZIndex = a1.ZIndex}
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {BorderSizePixel = 0, AnchorPoint = v1, Size = v5}
    local Color3 = a1.Color3 or StyleUtil.SCALE_TICK_COLOR3
    v9.BackgroundColor3 = Color3
    v8.Tick = createElement_2("Frame", v9, a1.children)
    local v10 = HasLabel

    if v10 then
        local createElement_3 = React.createElement
        v9 = {BackgroundTransparency = 1, AnchorPoint = v1, Position = v6}
        local v11 = if not a1.Formatter then
            tostring(a1.Position)
        else
            a1.Formatter(a1.Position)
        v9.Text = v11
        v9.TextXAlignment = v2
        v9.TextYAlignment = v3
        local Color3_2 = a1.Color3 or StyleUtil.SCALE_TICK_LABEL_COLOR3
        v9.TextColor3 = Color3_2
        local TextSize = a1.TextSize or StyleUtil.SCALE_TICK_LABEL_SIZE
        v9.TextSize = TextSize
        v10 = createElement_3("TextLabel", v9)
    end

    v8.Label = v10

    return createElement(SidePositioner, v7, v8)
end

return ScaleTick