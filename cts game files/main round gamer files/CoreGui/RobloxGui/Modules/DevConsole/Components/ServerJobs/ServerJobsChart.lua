-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ServerJobs.ServerJobsChart
-- Decompile time: 25.14 ms

local Scale, new, new_3, new_4, v1, v2
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local HeaderButton = require(Components.HeaderButton)
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local LineGraph = require(Components.LineGraph)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ChartHeaderNames = Constants.ServerJobsFormatting.ChartHeaderNames
local ValueCellWidth = Constants.ServerJobsFormatting.ValueCellWidth
local EntryFrameHeight = Constants.ServerJobsFormatting.EntryFrameHeight
local HeaderFrameHeight = Constants.ServerJobsFormatting.HeaderFrameHeight
local CellPadding = Constants.ServerJobsFormatting.CellPadding
local MinFrameWidth = Constants.ServerJobsFormatting.MinFrameWidth
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local u62 = {}

u62[1] = function(a1) -- Line: 27
    return a1 and string.format("%.4f%%", a1) or ""
end

u62[2] = function(a1) -- Line: 30
    return a1 and string.format("%.4f/s", a1) or ""
end

u62[3] = function(a1) -- Line: 33
    return a1 and string.format("%.4fms", a1) or ""
end

local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local v3 = 0
local u69 = {}
local u70 = {}
local v4 = EntryFrameHeight - LineWidth

for i, v in ipairs(ValueCellWidth) do
    table.insert(u69, (UDim2.new(v3, CellPadding, 0, 0)))

    new_3 = UDim2.new
    v2 = -CellPadding

    table.insert(u70, (new_3(v, v2, 0, HeaderFrameHeight)))

    new_4 = UDim2.new
    v2 = -CellPadding

    table.insert(
        {},
        (new_4(v, v2, 0, v4))
    )

    v3 = v3 + v
end

local u85 = {}

for i2, i3 in ipairs(u69) do
    new = UDim2.new
    Scale = i3.X.Scale
    v1 = i3.X.Offset - CellPadding
    u85[i2] = (new(Scale, v1, i3.Y.Scale, i3.Y.Offset))
end

local v5 = Roact.Component:extend("ServerJobsChart")

local function getX(a1) -- Line: 63
    return a1.time
end

local function getDutyCycle(a1) -- Line: 67
    return a1.data[1]
end

local function getStepsPerSec(a1) -- Line: 71
    return a1.data[2]
end

local function getStepTime(a1) -- Line: 75
    return a1.data[3]
end

function v5.init(a1, a2) -- Line: 79; upvalues: Roact (val)
    local v1 = a2.ServerJobsData:getCurrentData()

    function a1.getOnButtonPress(a1_2) -- Line: 82; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 83; upvalues: a1 (upval), a1_2 (val)
            local v1 = a1
            local v2 = {}
            local v3 = false

            if a1.state.expandIndex ~= a1_2 then
                v3 = a1_2
            end

            v2.expandIndex = v3
            v1:setState(v2)
        end
    end

    function a1.onSortChanged(a1_2) -- Line: 90; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.ServerJobsData:getSortType() then
            a1:setState({reverseSort = not a1.state.reverseSort})
            return
        end

        a2.ServerJobsData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.onCanvasPosChanged() -- Line: 104; upvalues: a1 (val)
        local CanvasPosition = a1.scrollingRef.current.CanvasPosition

        if a1.state.canvasPos ~= CanvasPosition then
            a1:setState({canvasPos = CanvasPosition})
        end
    end

    a1.scrollingRef = Roact.createRef()
    a1.state = {reverseSort = false, serverJobsList = v1}
end

function v5.willUpdate(a1) -- Line: 122
    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()
    end
end

function v5.didUpdate(a1) -- Line: 128
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        local AbsoluteSize = a1.scrollingRef.current.AbsoluteSize
        local absScrollSize = a1.state.absScrollSize

        if AbsoluteSize.X ~= absScrollSize.X or AbsoluteSize.Y ~= absScrollSize.Y then
            a1:setState({absScrollSize = AbsoluteSize})
        end
    end
end

function v5.didMount(a1) -- Line: 143
    a1.statsConnector = (a1.props.ServerJobsData:Signal()):Connect(function(a1_2) -- Line: 144; upvalues: a1 (val)
        a1:setState({serverJobsList = a1_2})
    end)

    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v5.willUnmount(a1) -- Line: 161
    a1.statsConnector:Disconnect()

    a1.statsConnector = nil

    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()

        a1.canvasPosConnector = nil
    end
end

function v5.render(a1)
    -- Line: 170
    -- upvalues: MinFrameWidth (val), Roact (val), Constants (val), EntryFrameHeight (val), LineGraphHeight (val)
    -- upvalues: CellPadding (val), CellLabel (val), u70 (val), u69 (val), ChartHeaderNames (val), u62 (val), u85 (val)
    -- upvalues: LineWidth (val), LineColor (val), BannerButton (val), LineGraph (val), getX (val), getDutyCycle (val)
    -- upvalues: convertTimeStamp (val), getStepsPerSec (val), getStepTime (val), NoResultSearchStr (val)
    -- upvalues: HeaderButton (val), HeaderFrameHeight (val)
    local v1, v2, v3
    local v4 = {}
    local searchTerm = a1.props.searchTerm
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local serverJobsList = a1.state.serverJobsList
    local reverseSort = a1.state.reverseSort
    local expandIndex = a1.state.expandIndex
    local canvasPos = a1.state.canvasPos
    local absScrollSize = a1.state.absScrollSize
    local v5 = absScrollSize and math.max(absScrollSize.X, MinFrameWidth) or MinFrameWidth
    local v6 = #serverJobsList

    if v6 == 0 then
        return Roact.createElement(
            "TextLabel",
            {
                Text = "Awaiting Server Jobs Information",
                BackgroundTransparency = 1,
                Size = size,
                Position = UDim2.new(0, 0, 0, 0),
                TextColor3 = Constants.Color.Text,
                LayoutOrder = layoutOrder,
            }
        )
    end

    local v7 = 0

    if absScrollSize then
        local dataStats, find, name, v8, v9, v10, v11, v12, v13, v14, v15
        v1 = -1
        v2 = 0

        for k, v in pairs(serverJobsList) do
            name = v.name

            if not searchTerm then
                dataStats = v.dataStats
                v8 = dataStats.dataSet:back()
                v10 = expandIndex == name
                    and EntryFrameHeight + 3 * LineGraphHeight / 2 + CellPadding * 4
                    or EntryFrameHeight
                v11 = v7 + v10

                if canvasPos.Y <= v11 then
                    if v2 < absScrollSize.Y then
                        v11 = reverseSort and v6 - k or k
                        v12 = {}
                        v12[name] = (Roact.createElement(
                            CellLabel,
                            {text = name, size = u70[1], pos = u69[1]}
                        ))

                        for k2, i in pairs(v8.data) do
                            v15 = ChartHeaderNames[k2]
                            v12[v15] = (Roact.createElement(
                                CellLabel,
                                {
                                    text = u62[k2](i),
                                    size = u70[k2 + 1],
                                    pos = u69[k2 + 1],
                                }
                            ))
                        end

                        v13 = #u85

                        for j = 2, v13 do
                            v14 = string.format("VerticalLine_%d", j)
                            v12[v14] = (Roact.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    Size = UDim2.new(0, LineWidth, 1, 0),
                                    Position = u85[j],
                                    BackgroundColor3 = LineColor,
                                }
                            ))
                        end

                        v12.lowerHorizontalLine = Roact.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                Size = UDim2.new(1, 0, 0, LineWidth),
                                Position = UDim2.new(0, 0, 1, 0),
                                BackgroundColor3 = LineColor,
                            }
                        )
                        v4[name] = (Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, v5, 0, v10),
                                LayoutOrder = v11 + 1,
                            },
                            {
                                Button = Roact.createElement(
                                    BannerButton,
                                    {
                                        size = UDim2.new(1, 0, 0, EntryFrameHeight),
                                        pos = UDim2.new(),
                                        isExpanded = v9,
                                        onButtonPress = a1.getOnButtonPress(name),
                                    },
                                    v12
                                ),
                                DutyCycleGraph = v9
                                    and Roact.createElement(
                                        LineGraph,
                                        {
                                            axisLabelX = "Timestamp",
                                            pos = UDim2.new(0, 0, 0, EntryFrameHeight + CellPadding),
                                            size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                            graphData = dataStats.dataSet,
                                            maxY = dataStats.max[1],
                                            minY = dataStats.min[1],
                                            getX = getX,
                                            getY = getDutyCycle,
                                            stringFormatX = convertTimeStamp,
                                            stringFormatY = u62[1],
                                            axisLabelY = name .. " " .. ChartHeaderNames[2],
                                        }
                                    ),
                                StepsPerSecGraph = v9
                                    and Roact.createElement(
                                        LineGraph,
                                        {
                                            axisLabelX = "Timestamp",
                                            pos = UDim2.new(0, 0, 0, EntryFrameHeight + LineGraphHeight / 2 + CellPadding * 2),
                                            size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                            graphData = dataStats.dataSet,
                                            maxY = dataStats.max[2],
                                            minY = dataStats.min[2],
                                            getX = getX,
                                            getY = getStepsPerSec,
                                            stringFormatX = convertTimeStamp,
                                            stringFormatY = u62[2],
                                            axisLabelY = name .. " " .. ChartHeaderNames[3],
                                        }
                                    ),
                                StepTimeGraph = v9
                                    and Roact.createElement(
                                        LineGraph,
                                        {
                                            axisLabelX = "Timestamp",
                                            pos = UDim2.new(0, 0, 0, EntryFrameHeight + LineGraphHeight + CellPadding * 3),
                                            size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                            graphData = dataStats.dataSet,
                                            maxY = dataStats.max[3],
                                            minY = dataStats.min[3],
                                            getX = getX,
                                            getY = getStepTime,
                                            stringFormatX = convertTimeStamp,
                                            stringFormatY = u62[3],
                                            axisLabelY = name .. " " .. ChartHeaderNames[4],
                                        }
                                    ),
                            }
                        ))
                    end

                    if not (v1 < 0) then
                        v2 = v2 + v10
                    else
                        v1 = v7
                    end
                end

                v7 = v7 + v10
            else
                find = string.find
                v8 = name:lower()

                if find(v8, searchTerm:lower()) ~= nil then
                    dataStats = v.dataStats
                    v8 = dataStats.dataSet:back()
                    v10 = expandIndex == name
                        and EntryFrameHeight + 3 * LineGraphHeight / 2 + CellPadding * 4
                        or EntryFrameHeight
                    v11 = v7 + v10

                    if canvasPos.Y <= v11 then
                        if v2 < absScrollSize.Y then
                            v11 = reverseSort and v6 - k or k
                            v12 = {}
                            v12[name] = (Roact.createElement(
                                CellLabel,
                                {text = name, size = u70[1], pos = u69[1]}
                            ))

                            for k3, k4 in pairs(v8.data) do
                                v15 = ChartHeaderNames[k3]
                                v12[v15] = (Roact.createElement(
                                    CellLabel,
                                    {
                                        text = u62[k3](k4),
                                        size = u70[k3 + 1],
                                        pos = u69[k3 + 1],
                                    }
                                ))
                            end

                            v13 = #u85

                            for n = 2, v13 do
                                v14 = string.format("VerticalLine_%d", n)
                                v12[v14] = (Roact.createElement(
                                    "Frame",
                                    {
                                        BorderSizePixel = 0,
                                        Size = UDim2.new(0, LineWidth, 1, 0),
                                        Position = u85[n],
                                        BackgroundColor3 = LineColor,
                                    }
                                ))
                            end

                            v12.lowerHorizontalLine = Roact.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    Size = UDim2.new(1, 0, 0, LineWidth),
                                    Position = UDim2.new(0, 0, 1, 0),
                                    BackgroundColor3 = LineColor,
                                }
                            )
                            v4[name] = (Roact.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(0, v5, 0, v10),
                                    LayoutOrder = v11 + 1,
                                },
                                {
                                    Button = Roact.createElement(
                                        BannerButton,
                                        {
                                            size = UDim2.new(1, 0, 0, EntryFrameHeight),
                                            pos = UDim2.new(),
                                            isExpanded = v9,
                                            onButtonPress = a1.getOnButtonPress(name),
                                        },
                                        v12
                                    ),
                                    DutyCycleGraph = v9
                                        and Roact.createElement(
                                            LineGraph,
                                            {
                                                axisLabelX = "Timestamp",
                                                pos = UDim2.new(0, 0, 0, EntryFrameHeight + CellPadding),
                                                size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                                graphData = dataStats.dataSet,
                                                maxY = dataStats.max[1],
                                                minY = dataStats.min[1],
                                                getX = getX,
                                                getY = getDutyCycle,
                                                stringFormatX = convertTimeStamp,
                                                stringFormatY = u62[1],
                                                axisLabelY = name .. " " .. ChartHeaderNames[2],
                                            }
                                        ),
                                    StepsPerSecGraph = v9
                                        and Roact.createElement(
                                            LineGraph,
                                            {
                                                axisLabelX = "Timestamp",
                                                pos = UDim2.new(0, 0, 0, EntryFrameHeight + LineGraphHeight / 2 + CellPadding * 2),
                                                size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                                graphData = dataStats.dataSet,
                                                maxY = dataStats.max[2],
                                                minY = dataStats.min[2],
                                                getX = getX,
                                                getY = getStepsPerSec,
                                                stringFormatX = convertTimeStamp,
                                                stringFormatY = u62[2],
                                                axisLabelY = name .. " " .. ChartHeaderNames[3],
                                            }
                                        ),
                                    StepTimeGraph = v9
                                        and Roact.createElement(
                                            LineGraph,
                                            {
                                                axisLabelX = "Timestamp",
                                                pos = UDim2.new(0, 0, 0, EntryFrameHeight + LineGraphHeight + CellPadding * 3),
                                                size = UDim2.new(0, v5, 0, LineGraphHeight / 2),
                                                graphData = dataStats.dataSet,
                                                maxY = dataStats.max[3],
                                                minY = dataStats.min[3],
                                                getX = getX,
                                                getY = getStepTime,
                                                stringFormatX = convertTimeStamp,
                                                stringFormatY = u62[3],
                                                axisLabelY = name .. " " .. ChartHeaderNames[4],
                                            }
                                        ),
                                }
                            ))
                        end

                        if not (v1 < 0) then
                            v2 = v2 + v10
                        else
                            v1 = v7
                        end
                    end

                    v7 = v7 + v10
                end
            end
        end

        if v1 ~= -1 then
            v4.WindowingPadding = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v1)}
            )
        else
            v4.emptyResult = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = size,
                    Text = string.format(NoResultSearchStr, searchTerm),
                    TextColor3 = Constants.Color.Text,
                }
            )
        end
    end

    v1 = {}
    v2 = #ChartHeaderNames

    for m = 1, v2 do
        v3 = ChartHeaderNames[m]
        v1[v3] = (Roact.createElement(
            HeaderButton,
            {
                text = ChartHeaderNames[m],
                size = u70[m],
                pos = u69[m],
                sortfunction = a1.onSortChanged,
            }
        ))
    end

    v1.upperHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v1.lowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, -LineWidth),
            BackgroundColor3 = LineColor,
        }
    )
    v2 = #u85

    for i5 = 2, v2 do
        v3 = string.format("VerticalLine_%d", i5)
        v1[v3] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = u85[i5],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    v4.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_18 = Roact.createElement
    v3 = {
        Header = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, v5, 0, HeaderFrameHeight)},
            v1
        ),
    }
    local createElement_20 = Roact.createElement
    local v16 = {
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
        BackgroundTransparency = 1,
        VerticalScrollBarInset = 1,
        ScrollBarThickness = 5,
        CanvasSize = UDim2.new(0, v5, 0, v7),
    }
    v16[Roact.Ref] = a1.scrollingRef
    v3.MainChart = createElement_20("ScrollingFrame", v16, v4)

    return createElement_18(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = size,
            LayoutOrder = layoutOrder,
        },
        v3
    )
end

return DataConsumer(v5, "ServerJobsData")