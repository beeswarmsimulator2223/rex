-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LineGraph
-- Decompile time: 15.25 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local LineGraphHoverDisplay = require(script.Parent.LineGraphHoverDisplay)
local Constants = require(script.Parent.Parent.Constants)
local Text = Constants.Color.Text
local HighlightBlue = Constants.Color.HighlightBlue
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local PointWidth = Constants.Graph.PointWidth
local PointOffset = Constants.Graph.PointOffset
local Padding = Constants.Graph.Padding
local Scale = Constants.Graph.Scale
local InnerPaddingY = Constants.Graph.InnerPaddingY
local InnerScaleY = Constants.Graph.InnerScaleY
local TextPadding = Constants.Graph.TextPadding
local v1 = Roact.Component:extend("LineGraph")

function v1.init(a1) -- Line: 24; upvalues: Roact (val)
    function a1.onGraphInputChanged(a1_2, a2) -- Line: 25; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseMovement
            and not a1.state.holdPos then
            a1:setState({inputPosition = a2.Position})
        end
    end

    function a1.onGraphInputEnded(a1_2, a2) -- Line: 35; upvalues: a1 (val)
        if a2.UserInputType ~= Enum.UserInputType.MouseMovement then
            if a2.UserInputType == Enum.UserInputType.MouseButton1 then
                a1:setState({holdPos = not a1.state.holdPos})
            end

            return
        end

        if a1.state.holdPos then
            return
        end

        a1:setState({inputPosition = false})
    end

    a1.graphRef = Roact.createRef()
    a1.state = {selectedTimeStamps = {}}
end

function v1.didUpdate(a1) -- Line: 55
    if a1.state.absGraphSize ~= a1.graphRef.current.AbsoluteSize then
        a1:setState({
            absGraphSize = a1.graphRef.current.AbsoluteSize,
            absGraphPos = a1.graphRef.current.AbsolutePosition,
        })
    end
end

function v1.didMount(a1) -- Line: 67
    a1:setState({
        absGraphSize = a1.graphRef.current.AbsoluteSize,
        absGraphPos = a1.graphRef.current.AbsolutePosition,
    })
end

function v1.render(a1)
    -- Line: 77
    -- upvalues: InnerScaleY (val), Roact (val), LineWidth (val), InnerPaddingY (val), HighlightBlue (val)
    -- upvalues: PointWidth (val), PointOffset (val), LineGraphHoverDisplay (val), TextPadding (val), LineColor (val)
    -- upvalues: Text (val), Padding (val), Scale (val)
    local v1, v2, v3, v4
    local size = a1.props.size
    local pos = a1.props.pos
    local graphData = a1.props.graphData
    local getX = a1.props.getX
    local getY = a1.props.getY
    local stringFormatX = a1.props.stringFormatX
    local stringFormatY = a1.props.stringFormatY
    local axisLabelX = a1.props.axisLabelX
    local axisLabelY = a1.props.axisLabelY
    local layoutOrder = a1.props.layoutOrder
    local inputPosition = a1.state.inputPosition
    local absGraphSize = a1.state.absGraphSize
    local absGraphPos = a1.state.absGraphPos
    local v5 = getX(graphData:back())
    local v6 = getX(graphData:front())
    local maxY = a1.props.maxY
    local minY = a1.props.minY
    local v7 = nil
    local v8 = {}

    if absGraphSize then
        local createElement_2, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24
        v1 = {}
        local v25 = graphData:iterator()
        local v26 = v25:next()

        while v26 do
            v2 = getY(v26)
            v3 = getX(v26)
            v9 = v5 - v6
            v4 = maxY - minY

            table.insert(
                v1,
                {
                    X = v9 > 0 and (v3 - v6) / v9 or 0,
                    Y = v4 > 0 and (v2 - minY) / v4 or 1,
                    data = v26,
                }
            )

            v26 = v25:next()
        end

        v2 = #v1

        for i = 2, v2 do
            v10 = v1[i].X * absGraphSize.X
            v4 = v1[i].Y * absGraphSize.Y * InnerScaleY
            v11 = v1[i - 1].X * absGraphSize.X
            v12 = v1[i - 1].Y * absGraphSize.Y * InnerScaleY

            if v10 ~= v11 then
                v13 = (v10 + v11) / 2
                v14 = (v4 + v12) / 2
                v15 = v10 - v11
                v16 = v4 - v12
                v17 = math.sqrt(v15 * v15 + v16 * v16)
                v18 = math.deg((math.atan2(v16, v15)))

                table.insert(
                    v8,
                    (Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, v17, 0, LineWidth),
                            Position = UDim2.new(0, v13 - v17 / 2, 1 - InnerPaddingY, -v14),
                            BackgroundColor3 = HighlightBlue,
                            Rotation = -v18,
                        }
                    ))
                )

                createElement_2 = Roact.createElement
                v23 = {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, PointWidth, 0, PointWidth),
                    Position = UDim2.new(0, v10, 1 - InnerPaddingY, -v4 - PointOffset),
                    BackgroundColor3 = HighlightBlue,
                }

                table.insert(v8, (createElement_2("Frame", v23)))

                if inputPosition then
                    v19 = inputPosition.X - absGraphPos.X

                    if v19 < v10 and v11 < v19 then
                        v20 = getX(v1[i].data)
                        v21 = getX(v1[i - 1].data)
                        v22 = getY(v1[i].data)
                        v23 = getY(v1[i - 1].data)
                        v24 = (v19 - v11) / v15
                        v8.HoverDetails = Roact.createElement(
                            LineGraphHoverDisplay,
                            {
                                hoverLineX = v19,
                                hoverLineY = v12 + v16 * v24,
                                hoverValX = (v20 - v21) * v24 + v21,
                                hoverValY = (v22 - v23) * v24 + v23,
                                stringFormatX = stringFormatX,
                                stringFormatY = stringFormatY,
                            }
                        )
                    end
                end
            end
        end

        if #v1 > 0 then
            v2 = v1[#v1].Y * absGraphSize.Y * InnerScaleY
            v3 = getY(v1[#v1].data)
            v9 = not (v7 and (math.abs(v2 - v7)) < 10)
            v11 = v7 and (math.abs(v7)) < 10 or (math.abs(v2)) < 10

            if v9 then
                v8.LatestEntryLine = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 0.5,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, TextPadding, 0, LineWidth),
                        Position = UDim2.new(0, -TextPadding, 1 - InnerPaddingY, -v2),
                        BackgroundColor3 = LineColor,
                    }
                )
                local createElement_5 = Roact.createElement
                v13 = {
                    BackgroundTransparency = 1,
                    Text = stringFormatY and stringFormatY(v3) or v3,
                    TextColor3 = Text,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
                v13.Position = UDim2.new(0, -TextPadding - 2, 1 - InnerPaddingY, -v2)
                v8.LatestEntryText = createElement_5("TextLabel", v13)
            end

            if not v11 then
                local createElement_6 = Roact.createElement
                v13 = {
                    BackgroundTransparency = 1,
                    Text = stringFormatY and stringFormatY(minY) or minY,
                    TextColor3 = Text,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
                v13.Position = UDim2.new(0, -TextPadding - 2, 1 - InnerPaddingY, 0)
                v8.AxisTextY0 = createElement_6("TextLabel", v13)
            end

            v8.AxisX = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, LineWidth),
                    Position = UDim2.new(0, 0, 1, 0),
                    BackgroundColor3 = LineColor,
                }
            )
            v8.AxisY = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, LineWidth, 1, 0),
                    BackgroundColor3 = LineColor,
                }
            )
        end
    end

    v1 = 2 * TextPadding + 2
    local createElement_9 = Roact.createElement
    v2 = {BackgroundTransparency = 1}
    v2.Size = size
    v2.Position = pos
    v2.LayoutOrder = layoutOrder
    v3 = {}
    v3.name = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = axisLabelY,
            TextColor3 = Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Position = UDim2.new(Padding, 0, Padding, -TextPadding),
        }
    )
    local createElement_11 = Roact.createElement
    v4 = {
        BackgroundTransparency = 1,
        Text = stringFormatX and stringFormatX(v6) or v6,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
    v4.Position = UDim2.new(Padding, 0, Padding + Scale, v1)
    v3.minX = createElement_11("TextLabel", v4)
    local createElement_12 = Roact.createElement
    v4 = {
        BackgroundTransparency = 1,
        Text = stringFormatX and stringFormatX(v5) or v5,
        TextColor3 = Text,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
    v4.Position = UDim2.new(Padding + Scale, 0, Padding + Scale, v1)
    v3.maxX = createElement_12("TextLabel", v4)
    v3.axisLabelX = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = axisLabelX,
            TextColor3 = Text,
            TextXAlignment = Enum.TextXAlignment.Center,
            Position = UDim2.new(0.5, 0, Padding + Scale, v1),
        }
    )
    local createElement_14 = Roact.createElement
    v4 = {
        Position = UDim2.new(Padding, 0, Padding, 0),
        Size = UDim2.new(Scale, 0, Scale, 0),
        BackgroundTransparency = 1,
    }
    v4[Roact.Ref] = a1.graphRef
    v4[Roact.Event.InputChanged] = a1.onGraphInputChanged
    v4[Roact.Event.InputEnded] = a1.onGraphInputEnded
    v3.graph = createElement_14("Frame", v4, v8)

    return createElement_9("Frame", v2, v3)
end

return v1