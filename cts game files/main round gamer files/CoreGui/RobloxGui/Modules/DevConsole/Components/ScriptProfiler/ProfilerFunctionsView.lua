-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerFunctionsView
-- Decompile time: 7.25 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

require(script.Parent.ProfilerDataFormatV2)

local ProfilerUtil = require(script.Parent.ProfilerUtil)
local getDurations = ProfilerUtil.getDurations
local formatSessionLength = ProfilerUtil.formatSessionLength
local getPluginFlag = ProfilerUtil.getPluginFlag
local Components = script.Parent.Parent.Parent.Components
local HeaderButton = require(Components.HeaderButton)
local ProfilerFunctionViewEntry = require(script.Parent.ProfilerFunctionViewEntry)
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

function v1:renderChildren()
    -- Line: 29
    -- upvalues: getDurations (val), getPluginFlag (val), Roact (val), ProfilerFunctionViewEntry (val)
    local createElement, v1
    local data = self.props.data

    assert(data.Version == 2)

    local v2 = getDurations(data, 0)
    local v3 = {}
    local searchFilter = self.props.searchFilter
    local showPlugins = self.props.showPlugins
    local showGC = self.props.showGC
    local gcFunctionOffsets = self.props.gcFunctionOffsets
    local v4 = 1

    if 0 < self.props.average and self.props.sessionLength then
        v4 = self.props.sessionLength / 1000 / self.props.average
    end

    for i, v in ipairs(data.Functions) do
        if not (#searchFilter > 0) or searchFilter[i] then
            if showPlugins or not getPluginFlag(data, v) then
                createElement = Roact.createElement
                v1 = {
                    layoutOrder = (v2 - v.TotalDuration) * 1000000,
                    data = data,
                    functionId = i,
                    nodeName = v.Name,
                    average = v4,
                    gcOffset = if showGC then nil else gcFunctionOffsets[i],
                    percentageRatio = if not self.props.showAsPercentages then nil else v2 / 100,
                }
                v3[i] = (createElement(ProfilerFunctionViewEntry, v1))
            end
        end
    end

    return v3
end

function v1.render(a1)
    -- Line: 70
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
                            pos = UDim2.new(1 - ValueCellWidth * 1, ValuePadding, 0, 0),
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
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    Children = if not v1 then Roact.createFragment(a1:renderChildren()) else v1,
                }
            ),
        }
    )
end

return v1