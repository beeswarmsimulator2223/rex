-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.MemoryViewEntry
-- Decompile time: 4.17 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local LineGraph = require(Components.LineGraph)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ValueCellWidth = Constants.MemoryFormatting.ValueCellWidth
local CellPadding = Constants.MemoryFormatting.CellPadding
local ValuePadding = Constants.MemoryFormatting.ValuePadding
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local DepthIndent = Constants.MemoryFormatting.DepthIndent
local convertTimeStamp = require(script.Parent.Parent.Parent.Util.convertTimeStamp)

return function(a1)
    -- Line: 22
    -- upvalues: DepthIndent (val), ValueCellWidth (val), Roact (val), BannerButton (val), EntryFrameHeight (val)
    -- upvalues: CellLabel (val), CellPadding (val), LineWidth (val), LineColor (val), ValuePadding (val)
    -- upvalues: LineGraph (val), convertTimeStamp (val)
    local size = a1.size
    local depth = a1.depth
    local showGraph = a1.showGraph
    local dataStats = a1.dataStats
    local layoutOrder = a1.layoutOrder
    local onButtonPress = a1.onButtonPress
    local formatValueStr = a1.formatValueStr
    local getX = a1.getX
    local getY = a1.getY
    local v1 = depth * DepthIndent
    local name = a1.name
    local value = a1.value

    if dataStats then
        value = dataStats.dataSet:back().data
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        {
            button = Roact.createElement(
                BannerButton,
                {
                    size = UDim2.new(1, -v1, 0, EntryFrameHeight),
                    pos = UDim2.new(0, v1, 0, 0),
                    isExpanded = showGraph,
                    onButtonPress = onButtonPress,
                },
                {
                    name = Roact.createElement(
                        CellLabel,
                        {
                            text = name,
                            size = UDim2.new(UDim.new(1 - ValueCellWidth, -v1), UDim.new(1, 0)),
                            pos = UDim2.new(0, CellPadding, 0, 0),
                        }
                    ),
                    horizonal1 = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, -v1, 0, LineWidth),
                            Position = UDim2.new(0, v1, 0, 0),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                    horizonal2 = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, -v1, 0, LineWidth),
                            Position = UDim2.new(0, v1, 1, 0),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                }
            ),
            value = value
                and Roact.createElement(
                    CellLabel,
                    {
                        text = formatValueStr(value),
                        size = UDim2.new(ValueCellWidth, -ValuePadding, 0, EntryFrameHeight),
                        pos = UDim2.new(1 - ValueCellWidth, ValuePadding, 0, 0),
                    }
                ),
            vertical = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 1, 0, EntryFrameHeight),
                    Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
                    BackgroundColor3 = LineColor,
                }
            ),
            Graph = showGraph
                and Roact.createElement(
                    LineGraph,
                    {
                        axisLabelX = "Timestamp",
                        pos = UDim2.new(0, 0, 0, EntryFrameHeight),
                        size = UDim2.new(1, 0, 1, -EntryFrameHeight),
                        graphData = dataStats.dataSet,
                        maxY = dataStats.max,
                        minY = dataStats.min,
                        getX = getX,
                        getY = getY,
                        stringFormatX = convertTimeStamp,
                        stringFormatY = formatValueStr,
                        axisLabelY = name,
                    }
                ),
        }
    )
end