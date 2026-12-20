-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Scale.Scale
-- Decompile time: 5.39 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CanvasContext = require(Graphing.CanvasContext)
local Types = require(Graphing.Types)
local ScaleTick = require(Graphing.Components.ScaleTick)
local GridUtil = require(Graphing.Util.GridUtil)
local StyleUtil = require(Graphing.Util.StyleUtil)

local function isX(a1) -- Line: 44; upvalues: Types (val)
    local v1 = true

    if a1 ~= Types.SIDE_TOP then
        v1 = a1 == Types.SIDE_BOTTOM
    end

    return v1
end

function Scale(a1)
    -- Line: 48
    -- upvalues: StyleUtil (val), React (val), CanvasContext (val), SignalsReact (val), Types (val), GridUtil (val)
    -- upvalues: ScaleTick (val)
    -- types: a1: table
    local v1
    local Size = a1.Size or StyleUtil.SCALE_SIZE
    local v2 = React.useContext(CanvasContext)

    SignalsReact.useSignalState(v2.viewportRectGetter)

    local Side = a1.Side
    local v3 = true

    if Side ~= Types.SIDE_TOP then
        v3 = Side == Types.SIDE_BOTTOM
    end

    local AXIS_X = if not v3 then Types.AXIS_Y else Types.AXIS_X
    v3 = UDim2.fromScale(0, 0)

    if a1.Side == Types.SIDE_LEFT then
        v3 = UDim2.new(-Size, UDim.new(0, 0))
    elseif a1.Side == Types.SIDE_RIGHT then
        v3 = UDim2.fromScale(1, 0)
    elseif a1.Side == Types.SIDE_TOP then
        v3 = UDim2.new(UDim.new(0, 0), -Size)
    elseif a1.Side ~= Types.SIDE_BOTTOM then
        assert(false, (("Invalid side %*"):format(a1.Side)))
    else
        v3 = UDim2.fromScale(0, 1)
    end

    local Side_3 = a1.Side
    local v4 = true

    if Side_3 ~= Types.SIDE_TOP then
        v4 = Side_3 == Types.SIDE_BOTTOM
    end

    local v5 = if not v4 then
        UDim2.new(Size, UDim.new(1, 0))
    else
        UDim2.new(UDim.new(1, 0), Size)
    v4 = GridUtil.getValues(AXIS_X, a1.Schema, v2)
    local v6 = if not a1.SchemaMinor then
        {}
    else
        GridUtil.getValues(AXIS_X, a1.SchemaMinor, v2, v4)
    local Formatter = a1.Formatter or GridUtil.trimRoundingError
    local TickLength = a1.TickLength or StyleUtil.SCALE_TICK_LENGTH
    local TickLengthMinor = a1.TickLengthMinor or StyleUtil.SCALE_TICK_LENGTH_MINOR
    local v7 = {}

    for i, j in v4 do
        v1 = ("Tick%*"):format(j)
        v7[v1] = (React.createElement(
            ScaleTick,
            {
                Side = a1.Side,
                Position = j,
                Length = TickLength,
                Thickness = a1.TickThickness,
                TextPadding = a1.TickTextPadding,
                TextSize = a1.TickTextSize,
                Color3 = a1.TickColor,
                Formatter = Formatter,
            }
        ))
    end

    for k, n in v6 do
        v1 = ("TickM%*"):format(n)
        v7[v1] = (React.createElement(
            ScaleTick,
            {
                HasLabel = false,
                Side = a1.Side,
                Position = n,
                Length = TickLengthMinor,
                Thickness = a1.TickThickness,
                TextPadding = a1.TickTextPadding,
                Color3 = a1.TickColor,
            }
        ))
    end

    local createElement = React.createElement
    local v8 = {BorderSizePixel = 0, ZIndex = -1, Position = v3, Size = v5}
    local BackgroundColor3 = a1.BackgroundColor3 or StyleUtil.SCALE_BACKGROUND_COLOR3
    v8.BackgroundColor3 = BackgroundColor3
    local BackgroundTransparency = a1.BackgroundTransparency or StyleUtil.SCALE_BACKGROUND_TRANSPARENCY
    v8.BackgroundTransparency = BackgroundTransparency
    v7.Body = createElement("Frame", v8, a1.children)

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = a1.ZIndex},
        v7
    )
end

return Scale