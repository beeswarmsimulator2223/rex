-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Components.Grid.Grid
-- Decompile time: 4.53 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CanvasContext = require(Graphing.CanvasContext)
local Types = require(Graphing.Types)
local GridLine = require(Graphing.Components.GridLine)
local GridUtil = require(Graphing.Util.GridUtil)
local StyleUtil = require(Graphing.Util.StyleUtil)

function Grid(a1)
    -- Line: 34
    -- upvalues: React (val), CanvasContext (val), SignalsReact (val), GridUtil (val), Types (val), GridLine (val)
    -- upvalues: StyleUtil (val)
    -- types: a1: table
    local v1
    local v2 = React.useContext(CanvasContext)

    SignalsReact.useSignalState(v2.viewportRectGetter)

    local v3 = a1.ZIndex or -1
    local v4 = if not a1.XAxis then
        {}
    else
        GridUtil.getValues(Types.AXIS_X, a1.XAxis, v2)
    local v5 = if not a1.YAxis then
        {}
    else
        GridUtil.getValues(Types.AXIS_Y, a1.YAxis, v2)
    local v6 = if not a1.XAxisMinor then
        {}
    else
        GridUtil.getValues(Types.AXIS_X, a1.XAxisMinor, v2, v4)
    local v7 = if not a1.YAxisMinor then
        {}
    else
        GridUtil.getValues(Types.AXIS_Y, a1.YAxisMinor, v2, v5)
    local v8 = {}

    for i, j in v4 do
        v1 = ("X%*"):format(j)
        v8[v1] = (React.createElement(
            GridLine,
            {
                Orientation = "Vertical",
                Position = j,
                Tag = a1.Tag,
                Color3 = StyleUtil.GRID_COLOR3,
                Thickness = StyleUtil.GRID_THICKNESS,
                Transparency = StyleUtil.GRID_TRANSPARENCY,
            }
        ))
    end

    for k, n in v6 do
        v1 = ("Xm%*"):format(n)
        v8[v1] = (React.createElement(
            GridLine,
            {
                Orientation = "Vertical",
                Position = n,
                Tag = a1.Tag,
                Color3 = StyleUtil.GRID_COLOR3_MINOR,
                Thickness = StyleUtil.GRID_THICKNESS_MINOR,
                Transparency = StyleUtil.GRID_TRANSPARENCY_MINOR,
            }
        ))
    end

    for m, i5 in v5 do
        v1 = ("Y%*"):format(i5)
        v8[v1] = (React.createElement(
            GridLine,
            {
                Orientation = "Horizontal",
                Position = i5,
                Tag = a1.Tag,
                Color3 = StyleUtil.GRID_COLOR3,
                Thickness = StyleUtil.GRID_THICKNESS,
                Transparency = StyleUtil.GRID_TRANSPARENCY,
            }
        ))
    end

    for i6, i7 in v7 do
        v1 = ("Ym%*"):format(i7)
        v8[v1] = (React.createElement(
            GridLine,
            {
                Orientation = "Horizontal",
                Position = i7,
                Tag = a1.Tag,
                Color3 = StyleUtil.GRID_COLOR3_MINOR,
                Thickness = StyleUtil.GRID_THICKNESS_MINOR,
                Transparency = StyleUtil.GRID_TRANSPARENCY_MINOR,
            }
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            ZIndex = v3,
        },
        v8
    )
end

return Grid