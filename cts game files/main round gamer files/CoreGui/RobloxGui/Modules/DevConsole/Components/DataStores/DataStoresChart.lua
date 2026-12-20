-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DataStores.DataStoresChart
-- Decompile time: 9.23 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local LineGraph = require(Components.LineGraph)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ChartHeaderNames = Constants.DataStoresFormatting.ChartHeaderNames
local ValueCellWidth = Constants.DataStoresFormatting.ValueCellWidth
local CellPadding = Constants.DataStoresFormatting.CellPadding
local ExpandArrowPadding = Constants.DataStoresFormatting.ExpandArrowPadding
local HeaderFrameHeight = Constants.DataStoresFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.DataStoresFormatting.EntryFrameHeight
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local v1 = Roact.Component:extend("DataStoresChart")

local function getX(a1) -- Line: 30
    return a1.time
end

local function getY(a1) -- Line: 34
    return a1.value
end

local function stringFormatY(a1) -- Line: 38
    return (math.ceil(a1))
end

function v1.init(a1, a2) -- Line: 42
    local v1, v2 = a2.DataStoresData:getCurrentData()

    function a1.getOnButtonPress(a1_2) -- Line: 45; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 46; upvalues: a1 (upval), a1_2 (val)
            local v1 = a1
            local v2 = {}
            local v3 = false

            if a1.state.expandedEntry ~= a1_2 then
                v3 = a1_2
            end

            v2.expandedEntry = v3
            v1:setState(v2)
        end
    end

    a1.state = {dataStoresData = v1, dataStoresDataCount = v2}
end

function v1.didMount(a1) -- Line: 60
    a1.statsConnector = (a1.props.DataStoresData:Signal()):Connect(function(a1_2, a2) -- Line: 61; upvalues: a1 (val)
        a1:setState({dataStoresData = a1_2, dataStoresDataCount = a2})
    end)
end

function v1.willUnmount(a1) -- Line: 69
    a1.statsConnector:Disconnect()

    a1.statsConnector = nil
end

function v1.render(a1)
    -- Line: 74
    -- upvalues: Roact (val), HeaderFrameHeight (val), EntryFrameHeight (val), LineGraphHeight (val), BannerButton (val)
    -- upvalues: CellLabel (val), ValueCellWidth (val), CellPadding (val), ExpandArrowPadding (val), LineWidth (val)
    -- upvalues: LineColor (val), LineGraph (val), getX (val), getY (val), convertTimeStamp (val), stringFormatY (val)
    -- upvalues: Constants (val), NoResultSearchStr (val), ChartHeaderNames (val)
    local v1 = {}
    local searchTerm = a1.props.searchTerm
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local expandedEntry = a1.state.expandedEntry
    v1.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local v2 = HeaderFrameHeight
    local dataStoresData = a1.state.dataStoresData
    local v3 = 0
    local v4 = 1

    if dataStoresData then
        local createElement_2, createElement_3, createElement_4, v5, v6, v7, v8, v9, v10

        for k, v in pairs(dataStoresData) do
            v3 = v3 + 1

            if not searchTerm or string.find(k:lower(), searchTerm:lower()) ~= nil then
                v4 = v4 + 1
                createElement_2 = Roact.createElement
                v6 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, expandedEntry == k and EntryFrameHeight + LineGraphHeight or EntryFrameHeight),
                    LayoutOrder = v4,
                }
                v7 = {}
                createElement_3 = Roact.createElement
                v8 = {
                    size = UDim2.new(1, 0, 0, EntryFrameHeight),
                    pos = UDim2.new(),
                    isExpanded = v5,
                    onButtonPress = a1.getOnButtonPress(k),
                }
                v9 = {}
                createElement_4 = Roact.createElement
                v10 = {
                    text = k,
                    size = UDim2.new(1 - ValueCellWidth, -CellPadding - ExpandArrowPadding, 1, 0),
                    pos = UDim2.new(0, CellPadding + ExpandArrowPadding, 0, 0),
                }
                v9[k] = (createElement_4(CellLabel, v10))
                v9.Data = Roact.createElement(
                    CellLabel,
                    {
                        text = v.dataSet:back().value,
                        size = UDim2.new(ValueCellWidth, -CellPadding, 1, 0),
                        pos = UDim2.new(1 - ValueCellWidth, CellPadding, 0, 0),
                    }
                )
                v9.VerticalLine = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, LineWidth, 0, EntryFrameHeight),
                        Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
                        BackgroundColor3 = LineColor,
                    }
                )
                v9.lowerHorizontalLine = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, LineWidth),
                        Position = UDim2.new(0, 0, 1, 0),
                        BackgroundColor3 = LineColor,
                    }
                )
                v7.DataButton = createElement_3(BannerButton, v8, v9)
                v7.Graph = v5
                    and Roact.createElement(
                        LineGraph,
                        {
                            axisLabelX = "Timestamp",
                            pos = UDim2.new(0, 0, 0, EntryFrameHeight),
                            size = UDim2.new(1, 0, 1, -EntryFrameHeight),
                            graphData = v.dataSet,
                            maxY = v.max,
                            minY = v.min,
                            getX = getX,
                            getY = getY,
                            axisLabelY = k,
                            stringFormatX = convertTimeStamp,
                            stringFormatY = stringFormatY,
                        }
                    )
                v1[k] = (createElement_2("Frame", v6, v7))
                v2 = v2 + EntryFrameHeight
            end
        end
    end

    if v4 == 1 then
        if v3 == 0 then
            return Roact.createElement(
                "TextLabel",
                {
                    Text = "Initialize DataStoresService to view DataStore Budget.",
                    BackgroundTransparency = 1,
                    Size = size,
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        end

        v1.emptyResult = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = size,
                Text = string.format(NoResultSearchStr, searchTerm),
                TextColor3 = Constants.Color.Text,
            }
        )
    end

    local createElement_11 = Roact.createElement
    local v11 = {}
    local createElement_12 = Roact.createElement
    local v12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
    }
    local v13 = {}
    local v14 = ChartHeaderNames[1]
    v13[v14] = (Roact.createElement(
        CellLabel,
        {
            text = ChartHeaderNames[1],
            size = UDim2.new(1 - ValueCellWidth, -CellPadding - ExpandArrowPadding, 1, 0),
            pos = UDim2.new(0, CellPadding + ExpandArrowPadding, 0, 0),
        }
    ))
    v14 = ChartHeaderNames[2]
    v13[v14] = (Roact.createElement(
        CellLabel,
        {
            text = ChartHeaderNames[2],
            size = UDim2.new(ValueCellWidth, -CellPadding, 1, 0),
            pos = UDim2.new(1 - ValueCellWidth, CellPadding, 0, 0),
        }
    ))
    v13.upperHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            BackgroundColor3 = LineColor,
        }
    )
    v13.vertical = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, LineWidth, 1, 0),
            Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v13.lowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v11.Header = createElement_12("Frame", v12, v13)
    v11.mainFrame = Roact.createElement(
        "ScrollingFrame",
        {
            ScrollBarThickness = 5,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
            Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
            CanvasSize = UDim2.new(1, 0, 0, v2),
        },
        v1
    )

    return createElement_11(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        v11
    )
end

return DataConsumer(v1, "DataStoresData")