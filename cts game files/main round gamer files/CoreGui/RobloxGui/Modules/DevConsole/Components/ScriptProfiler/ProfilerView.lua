-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerView
-- Decompile time: 5.67 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ProfilerUtil = require(script.Parent.ProfilerUtil)
local getDurations = ProfilerUtil.getDurations
local formatSessionLength = ProfilerUtil.formatSessionLength

require(script.Parent.ProfilerDataFormatV2)

local Components = script.Parent.Parent.Parent.Components
local HeaderButton = require(Components.HeaderButton)
local ProfilerViewEntry = require(script.Parent.ProfilerViewEntry)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local HeaderFrameHeight = Constants.GeneralFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local HeaderNames = Constants.ScriptProfilerFormatting.HeaderNames
local ValueCellWidth = Constants.ScriptProfilerFormatting.ValueCellWidth
local CellPadding = Constants.ScriptProfilerFormatting.CellPadding
local ValuePadding = Constants.ScriptProfilerFormatting.ValuePadding
local v1 = Roact.PureComponent:extend("ProfilerView")

function v1:renderChildren() -- Line: 29; upvalues: getDurations (val), Roact (val), ProfilerViewEntry (val)
    local data = self.props.data
    assert(data.Version == 2)

    local v1 = getDurations(data, 0)
    local v2 = 1

    if 0 < self.props.average and self.props.sessionLength then
        v2 = self.props.sessionLength / 1000 / self.props.average
    end

    return Roact.createElement(
        ProfilerViewEntry,
        {
            layoutOrder = 0,
            depth = 0,
            data = data,
            nodeId = self.props.rootNode,
            functionId = self.props.rootFunc,
            nodeName = self.props.rootNodeName,
            average = v2,
            searchTerm = self.props.searchTerm,
            searchFilter = self.props.searchFilter,
            showPlugins = self.props.showPlugins,
            pluginOffsets = self.props.pluginOffsets,
            showGC = self.props.showGC,
            gcNodeOffsets = self.props.gcNodeOffsets,
            pluginGCOffsets = self.props.pluginGCOffsets,
            expandedNodes = self.props.expandedNodes,
            percentageRatio = if not self.props.showAsPercentages then nil else v1 / 100,
        }
    )
end

function v1.render(a1)
    -- Line: 62
    -- upvalues: Roact (val), Constants (val), formatSessionLength (val), HeaderFrameHeight (val), HeaderButton (val)
    -- upvalues: ValueCellWidth (val), ValuePadding (val), CellPadding (val), LineColor (val), HeaderNames (val)
    -- upvalues: LineWidth (val)
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local v1 = nil

    if not a1.props.profiling then
        if not a1.props.data then
            v1 = Roact.createElement(
                "TextLabel",
                {
                    Text = "Start Profiling to View Data",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        end
    elseif not a1.props.data then
        v1 = Roact.createElement(
            "TextLabel",
            {
                Text = "Press Stop to Finish Profiling",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                TextColor3 = Constants.Color.Text,
                LayoutOrder = layoutOrder,
            }
        )
    elseif not a1.props.data then
        v1 = Roact.createElement(
            "TextLabel",
            {
                Text = "Start Profiling to View Data",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                TextColor3 = Constants.Color.Text,
                LayoutOrder = layoutOrder,
            }
        )
    end

    local v2 = formatSessionLength(a1.props.sessionLength)

    if v2 then
        v2 = "Session Duration: " .. v2
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        {
            SessionInfo = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, HeaderFrameHeight)},
                {
                    Name = Roact.createElement(
                        HeaderButton,
                        {
                            text = v2 or "Session Info",
                            size = UDim2.new(1 - ValueCellWidth * 2, -ValuePadding - CellPadding, 0, HeaderFrameHeight),
                            pos = UDim2.new(0, CellPadding, 0, 0),
                        }
                    ),
                    TopHorizontal = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 1),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                }
            ),
            Header = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
                    Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
                },
                {
                    Name = Roact.createElement(
                        HeaderButton,
                        {
                            text = HeaderNames[1],
                            size = UDim2.new(1 - ValueCellWidth * 2, -ValuePadding - CellPadding, 0, HeaderFrameHeight),
                            pos = UDim2.new(0, CellPadding, 0, 0),
                            sortfunction = a1.onSortChanged,
                        }
                    ),
                    Inclusive = Roact.createElement(
                        HeaderButton,
                        {
                            text = HeaderNames[2],
                            size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
                            pos = UDim2.new(1 - ValueCellWidth * 2, ValuePadding, 0, 0),
                            sortfunction = a1.onSortChanged,
                        }
                    ),
                    Self = Roact.createElement(
                        HeaderButton,
                        {
                            text = HeaderNames[3],
                            size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
                            pos = UDim2.new(1 - ValueCellWidth, ValuePadding, 0, 0),
                            sortfunction = a1.onSortChanged,
                        }
                    ),
                    TopHorizontal = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 1),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                    LowerHorizontal = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, LineWidth),
                            Position = UDim2.new(0, 0, 1, 0),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                    Vertical1 = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, LineWidth, 1, 0),
                            Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                    Vertical2 = Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, LineWidth, 1, 0),
                            Position = UDim2.new(1 - ValueCellWidth * 2, 0, 0, 0),
                            BackgroundColor3 = LineColor,
                        }
                    ),
                }
            ),
            Entries = Roact.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 5,
                    Size = UDim2.new(1, 0, 1, -HeaderFrameHeight * 2),
                    Position = UDim2.new(0, 0, 0, HeaderFrameHeight * 2),
                    VerticalScrollBarInset = Enum.ScrollBarInset.None,
                    CanvasSize = UDim2.fromScale(0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                },
                {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {FillDirection = Enum.FillDirection.Vertical}
                    ),
                    Children = if not v1 then Roact.createFragment(a1:renderChildren()) else v1,
                }
            ),
        }
    )
end

return v1