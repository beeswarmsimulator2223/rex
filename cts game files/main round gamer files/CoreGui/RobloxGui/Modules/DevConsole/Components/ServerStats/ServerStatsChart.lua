-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ServerStats.ServerStatsChart
-- Decompile time: 8.89 ms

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
local ChartHeaderNames = Constants.ServerStatsFormatting.ChartHeaderNames
local ValueCellWidth = Constants.ServerStatsFormatting.ValueCellWidth
local CellPadding = Constants.ServerStatsFormatting.CellPadding
local ExpandArrowPadding = Constants.ServerStatsFormatting.ExpandArrowPadding
local HeaderFrameHeight = Constants.ServerStatsFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.ServerStatsFormatting.EntryFrameHeight
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)
local v1 = Roact.Component:extend("ServerStats")

local function formatData(a1) -- Line: 29
    return string.format("%.3f", a1)
end

local function getX(a1) -- Line: 32
    return a1.time
end

local function getY(a1) -- Line: 36
    return a1.value
end

function v1.init(a1) -- Line: 40
    local v1 = a1.props.ServerStatsData:getCurrentData()

    function a1.getOnButtonPress(a1_2) -- Line: 43; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 44; upvalues: a1 (upval), a1_2 (val)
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

    a1.state = {serverStatsData = v1}
end

function v1.didMount(a1) -- Line: 56
    a1.statsConnector = (a1.props.ServerStatsData:Signal()):Connect(function(a1_2) -- Line: 57; upvalues: a1 (val)
        a1:setState({serverStatsData = a1_2})
    end)
end

function v1.willUnmount(a1) -- Line: 64
    a1.statsConnector:Disconnect()

    a1.statsConnector = nil
end

function v1.render(a1)
    -- Line: 69
    -- upvalues: EntryFrameHeight (val), LineGraphHeight (val), Roact (val), BannerButton (val), CellLabel (val)
    -- upvalues: ValueCellWidth (val), CellPadding (val), ExpandArrowPadding (val), LineWidth (val), LineColor (val)
    -- upvalues: LineGraph (val), getX (val), getY (val), convertTimeStamp (val), formatData (val), Constants (val)
    -- upvalues: NoResultSearchStr (val), HeaderFrameHeight (val), ChartHeaderNames (val)
    local v1
    local v2 = {}
    local searchTerm = a1.props.searchTerm
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local expandedEntry = a1.state.expandedEntry
    local serverStatsData = a1.state.serverStatsData
    local v3 = 1
    local v4 = 0
    local v5 = 0

    if serverStatsData then
        local createElement, createElement_2, createElement_3, v6, v7, v8, v9, v10

        for k, v in pairs(serverStatsData) do
            v4 = v4 + 1

            if not searchTerm or string.find(k:lower(), searchTerm:lower()) ~= nil then
                v3 = v3 + 1
                v5 = v6 and v5 + 1 or v5
                createElement = Roact.createElement
                v1 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, expandedEntry == k and EntryFrameHeight + LineGraphHeight or EntryFrameHeight),
                    LayoutOrder = v3,
                }
                v7 = {}
                createElement_2 = Roact.createElement
                v8 = {
                    size = UDim2.new(1, 0, 0, EntryFrameHeight),
                    pos = UDim2.new(),
                    isExpanded = v6,
                    onButtonPress = a1.getOnButtonPress(k),
                }
                v9 = {}
                createElement_3 = Roact.createElement
                v10 = {
                    text = k,
                    size = UDim2.new(1 - ValueCellWidth, -CellPadding - ExpandArrowPadding, 1, 0),
                    pos = UDim2.new(0, CellPadding + ExpandArrowPadding, 0, 0),
                }
                v9[k] = (createElement_3(CellLabel, v10))
                v9.Data = Roact.createElement(
                    CellLabel,
                    {
                        text = string.format("%.3f", (v.dataSet:back()).value),
                        size = UDim2.new(ValueCellWidth, -CellPadding, 1, 0),
                        pos = UDim2.new(1 - ValueCellWidth, CellPadding, 0, 0),
                    }
                )
                v9.VerticalLine = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, LineWidth, 1, 0),
                        Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
                        BackgroundColor3 = LineColor,
                    }
                )
                v9.HorizontalAlignment = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, LineWidth),
                        Position = UDim2.new(0, 0, 1, 0),
                        BackgroundColor3 = LineColor,
                    }
                )
                v7.DataButton = createElement_2(BannerButton, v8, v9)
                v7.Graph = v6
                    and Roact.createElement(
                        LineGraph,
                        {
                            axisLabelX = "Timestamp",
                            pos = UDim2.new(0, 0, 0, EntryFrameHeight),
                            size = UDim2.new(1, 0, 1, -EntryFrameHeight),
                            graphData = v.dataSet,
                            minY = v.min,
                            maxY = v.max,
                            getX = getX,
                            getY = getY,
                            axisLabelY = k,
                            stringFormatX = convertTimeStamp,
                            stringFormatY = formatData,
                        }
                    )
                v2[k] = (createElement("Frame", v1, v7))
            end
        end
    end

    if v3 == 1 then
        if v4 == 0 then
            return Roact.createElement(
                "TextLabel",
                {
                    Text = "Awaiting Server Stats",
                    BackgroundTransparency = 1,
                    Size = size,
                    Position = UDim2.new(0, 0, 0, 0),
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        end

        v2.emptyResult = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = size,
                Text = string.format(NoResultSearchStr, searchTerm),
                TextColor3 = Constants.Color.Text,
            }
        )
    end

    v2.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local v11 = v4 * EntryFrameHeight + v5 * LineGraphHeight
    local createElement_11 = Roact.createElement
    local v12 = {}
    local createElement_12 = Roact.createElement
    local v13 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, HeaderFrameHeight)}
    local v14 = {}
    v1 = ChartHeaderNames[1]
    v14[v1] = (Roact.createElement(
        CellLabel,
        {
            text = ChartHeaderNames[1],
            size = UDim2.new(1 - ValueCellWidth, -CellPadding - ExpandArrowPadding, 1, 0),
            pos = UDim2.new(0, CellPadding + ExpandArrowPadding, 0, 0),
        }
    ))
    v1 = ChartHeaderNames[2]
    v14[v1] = (Roact.createElement(
        CellLabel,
        {
            text = ChartHeaderNames[2],
            size = UDim2.new(ValueCellWidth, -CellPadding, 1, 0),
            pos = UDim2.new(1 - ValueCellWidth, CellPadding, 0, 0),
        }
    ))
    v14.upperHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            BackgroundColor3 = LineColor,
        }
    )
    v14.VerticalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, LineWidth, 1, 0),
            Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v14.lowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v12.Header = createElement_12("Frame", v13, v14)
    v12.mainFrame = Roact.createElement(
        "ScrollingFrame",
        {
            ScrollBarThickness = 5,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
            Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
            CanvasSize = UDim2.new(1, 0, 0, v11),
        },
        v2
    )

    return createElement_11(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        v12
    )
end

return DataConsumer(v1, "ServerStatsData")