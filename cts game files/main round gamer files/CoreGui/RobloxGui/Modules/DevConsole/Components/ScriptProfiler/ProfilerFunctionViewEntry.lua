-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerFunctionViewEntry
-- Decompile time: 5.82 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ProfilerUtil = require(script.Parent.ProfilerUtil)
local getDurations = ProfilerUtil.getDurations
local getSourceName = ProfilerUtil.getSourceName
local getLine = ProfilerUtil.getLine
local getNativeFlag = ProfilerUtil.getNativeFlag
local getPluginFlag = ProfilerUtil.getPluginFlag
local standardizeChildren = ProfilerUtil.standardizeChildren
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local Tooltip = require(Components.Tooltip)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local DepthIndent = Constants.ScriptProfilerFormatting.DepthIndent
local ValueCellWidth = Constants.ScriptProfilerFormatting.ValueCellWidth
local CellPadding = Constants.ScriptProfilerFormatting.CellPadding
local ValuePadding = Constants.ScriptProfilerFormatting.ValuePadding
local v1 = Roact.PureComponent:extend("ProfilerFunctionViewEntry")

local function BorderedCellLabel(a1)
    -- Line: 42
    -- upvalues: Roact (val), CellLabel (val), LineWidth (val), ValuePadding (val), LineColor (val)
    -- types: a1: table
    return Roact.createFragment({
        Label = Roact.createElement(
            CellLabel,
            {text = a1.text, size = a1.size, pos = a1.pos}
        ),
        LeftBorder = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(UDim.new(0, LineWidth), a1.size.Y),
                Position = (UDim2.fromOffset(-ValuePadding, 0)) + a1.pos,
                AnchorPoint = Vector2.new(0, 0),
                BackgroundColor3 = LineColor,
            }
        ),
    })
end

function v1.init(a1) -- Line: 59
    a1.state = {
        showTooltip = false,
        expanded = a1.props.depth == 0,
        tooltipPos = UDim2.fromOffset(0, 0),
    }

    function a1.onButtonPress() -- Line: 66; upvalues: a1 (val)
        a1:setState(function(a1_2) -- Line: 67; upvalues: a1 (upval)
            return {expanded = not a1.state.expanded}
        end)
    end

    function a1.onMouseEnter(a1_2, a2, a3) -- Line: 74; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseMove(a1_2, a2, a3) -- Line: 81; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseLeave() -- Line: 88; upvalues: a1 (val)
        a1:setState({showTooltip = false})
    end
end

function v1.renderValues(a1, a2)
    -- Line: 95
    -- upvalues: ValueCellWidth (val), ValuePadding (val), EntryFrameHeight (val), Roact (val), BorderedCellLabel (val)
    local v1
    local v2 = {}
    local v3 = UDim2.new(ValueCellWidth, -ValuePadding, 0, EntryFrameHeight)
    local v4 = UDim2.new(1 - ValueCellWidth * #a2, ValuePadding, 0, 0)

    for i, v in ipairs(a2) do
        v1 = tostring(i)
        v2[v1] = (Roact.createElement(
            BorderedCellLabel,
            {
                text = tostring(v),
                size = v3,
                pos = v4 + UDim2.fromScale(ValueCellWidth * (i - 1), 0),
            }
        ))
    end

    return v2
end

function v1.render(a1)
    -- Line: 110
    -- upvalues: EntryFrameHeight (val), getNativeFlag (val), getPluginFlag (val), ProfilerUtil (val)
    -- upvalues: ValueCellWidth (val), Roact (val), Tooltip (val), BannerButton (val), CellLabel (val)
    -- upvalues: CellPadding (val)
    local props = a1.props
    local size = props.size or UDim2.new(1, 0, 0, EntryFrameHeight)
    local v1 = props.layoutOrder or 0
    local percentageRatio = props.percentageRatio
    local data = props.data
    local v2 = data.Functions[props.functionId]
    local v3 = v2.TotalDuration / a1.props.average - (a1.props.gcOffset or 0)
    local v4 = getNativeFlag(data, v2)
    local v5 = getPluginFlag(data, v2)
    local v6 = {
        if not percentageRatio then
            string.format("%.3f", v3 * 1000)
        else
            if percentageRatio ~= 0 then string.format("%.3f%%", v3 / percentageRatio) else "N/A",
    }
    local nodeName = props.nodeName

    if not nodeName or #nodeName == 0 then
        nodeName = "<anonymous>"
    end

    local v7 = ProfilerUtil.getSourceLocationString(data, v2, nodeName)

    if nodeName == "<anonymous>" then
        nodeName = v7
        v7 = ""
    end

    if v5 then
        nodeName = nodeName .. " <plugin>"
    end

    if v4 then
        nodeName = nodeName .. " <native>"
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = size,
            LayoutOrder = v1,
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            tooltip = if not a1.state.showTooltip then
                nil
            else
                Roact.createElement(
                    Tooltip,
                    {text = v7, pos = a1.state.tooltipPos}
                ),
            layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            button = Roact.createElement(
                BannerButton,
                {
                    inset = 0,
                    isExpandable = false,
                    layoutOrder = -1,
                    size = UDim2.new(1, 0, 0, EntryFrameHeight),
                    isExpanded = a1.state.expanded,
                    onButtonPress = a1.onButtonPress,
                    onMouseEnter = a1.onMouseEnter,
                    onMouseLeave = a1.onMouseLeave,
                    onMouseMove = a1.onMouseMove,
                },
                {
                    name = Roact.createElement(
                        CellLabel,
                        {
                            text = nodeName,
                            size = UDim2.new(UDim.new(1 - ValueCellWidth * #v6, -0), UDim.new(1, 0)),
                            pos = UDim2.new(0, CellPadding + 0, 0, 0),
                        }
                    ),
                    values = Roact.createFragment(a1:renderValues(v6)),
                }
            ),
        }
    )
end

return v1