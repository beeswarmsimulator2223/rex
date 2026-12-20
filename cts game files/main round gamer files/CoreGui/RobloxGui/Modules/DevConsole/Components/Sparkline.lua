-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Sparkline
-- Decompile time: 5.12 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local HighlightBlue = Constants.Color.HighlightBlue
local u22 = UDim2.fromOffset(52, 13)
local v1 = Roact.Component:extend("Sparkline")

function v1.init(a1) -- Line: 23; upvalues: Roact (val)
    a1.graphRef = Roact.createRef()
    a1.state = {}
end

function v1.didMount(a1) -- Line: 30
    a1:setState({absSize = a1.graphRef.current.AbsoluteSize})
end

function v1.didUpdate(a1) -- Line: 34
    local AbsoluteSize = a1.graphRef.current.AbsoluteSize

    if a1.state.absSize ~= AbsoluteSize then
        a1:setState({absSize = AbsoluteSize})
    end
end

function v1.render(a1) -- Line: 41; upvalues: HighlightBlue (val), Roact (val), LineWidth (val), u22 (val)
    local v1, v2
    local dataSet = a1.props.dataSet
    local getY = a1.props.getY
    local minY = a1.props.minY
    local maxY = a1.props.maxY
    local color = a1.props.color or HighlightBlue
    local absSize = a1.state.absSize
    local v3 = {}

    if not absSize or not dataSet then
        v1 = a1
    else
        local v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local v15 = {}
        local v16 = dataSet:iterator()
        v2 = v16:next()

        while v2 do
            table.insert(v15, (getY(v2)))

            v2 = v16:next()
        end

        local v17 = maxY - minY
        local v18 = #v15
        v1 = a1

        for i = 2, v18 do
            v4 = v17 > 0 and (v15[i] - minY) / v17 or 0.5
            v5 = v17 > 0 and (v15[i - 1] - minY) / v17 or 0.5
            v6 = (i - 1) / (v18 - 1) * absSize.X
            v7 = (i - 2) / (v18 - 1) * absSize.X
            v4 = v4 * absSize.Y
            v5 = v5 * absSize.Y
            v8 = (v6 + v7) / 2
            v9 = (v4 + v5) / 2
            v10 = v6 - v7
            v11 = v4 - v5
            v12 = math.sqrt(v10 * v10 + v11 * v11)
            v13 = math.deg((math.atan2(v11, v10)))
            v14 = "seg" .. i
            v3[v14] = (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, v12, 0, LineWidth),
                    Position = UDim2.new(0, v8 - v12 / 2, 1, -v9),
                    BackgroundColor3 = color,
                    Rotation = -v13,
                }
            ))
        end
    end

    local createElement_2 = Roact.createElement
    v2 = {}
    local size = v1.props.size or u22
    v2.Size = size
    v2.Position = v1.props.pos
    v2.LayoutOrder = v1.props.layoutOrder
    v2.BackgroundTransparency = 1
    v2[Roact.Ref] = v1.graphRef

    return createElement_2("Frame", v2, v3)
end

return v1