-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapViewStatEntry
-- Decompile time: 5.86 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)

require(script.Parent.LuauHeapTypes)

local FoundationHeapRow = require(script.Parent.FoundationHeapRow)
local formatHeapComparisonValue = require(script.Parent.formatHeapComparisonValue)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local StatEntryFrameHeight = Constants.LuauHeapFormatting.StatEntryFrameHeight
local DepthIndent = Constants.LuauHeapFormatting.DepthIndent
local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
local CellPadding = Constants.LuauHeapFormatting.CellPadding
local ValuePadding = Constants.LuauHeapFormatting.ValuePadding
local v1 = Roact.PureComponent:extend("LuauHeapViewStatEntry")

local function BorderedCellLabel(a1)
    -- Line: 34
    -- upvalues: Roact (val), CellLabel (val), LineWidth (val), ValuePadding (val), LineColor (val)
    -- types: a1: table
    return Roact.createFragment({
        Label = Roact.createElement(
            CellLabel,
            {richText = true, text = a1.text, size = a1.size, pos = a1.pos}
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

function v1.renderValues(a1, a2)
    -- Line: 52
    -- upvalues: ValueCellWidth (val), ValuePadding (val), StatEntryFrameHeight (val), Roact (val)
    -- upvalues: BorderedCellLabel (val)
    local v1
    local v2 = {}
    local v3 = UDim2.new(ValueCellWidth, -ValuePadding, 0, StatEntryFrameHeight)
    local v4 = UDim2.new(1 - ValueCellWidth * #a2, ValuePadding, 0, 0)

    for i, j in a2 do
        v1 = tostring(i)
        v2[v1] = (Roact.createElement(
            BorderedCellLabel,
            {
                text = tostring(j),
                size = v3,
                pos = v4 + UDim2.fromScale(ValueCellWidth * (i - 1), 0),
            }
        ))
    end

    return v2
end

function v1.render(a1)
    -- Line: 67
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), FoundationHeapRow (val)
    -- upvalues: formatHeapComparisonValue (val), StatEntryFrameHeight (val), ValueCellWidth (val), BannerButton (val)
    -- upvalues: CellLabel (val), CellPadding (val)
    if FFlagLuauHeapProfilerFoundationUI then
        local data = a1.props.data
        local compare = a1.props.compare

        return Roact.createElement(
            FoundationHeapRow,
            {
                tokens = a1.props.tokens,
                name = data.Name,
                values = {
                    formatHeapComparisonValue(data.Size, if not compare then nil else compare.Size, a1.props.tokens),
                    (formatHeapComparisonValue(data.Count, if not compare then nil else compare.Count, a1.props.tokens)),
                },
                size = a1.props.size,
                layoutOrder = a1.props.layoutOrder,
            }
        )
    end

    local props = a1.props
    local size = props.size or UDim2.new(1, 0, 0, StatEntryFrameHeight)
    local v1 = props.layoutOrder or 0
    local data_2 = props.data
    local compare_2 = props.compare
    local v2 = string.format("%.0f", data_2.Size)
    local v3 = string.format("%.0f", data_2.Count)

    if compare_2 then
        if compare_2.Size ~= data_2.Size then
            v2 = string.format("%d <font color=\"#%s\">(%s%d)</font>", data_2.Size, if not (data_2.Size < compare_2.Size) then "f00" else "0f0", if not (data_2.Size < compare_2.Size) then "+" else "", data_2.Size - compare_2.Size)
        end

        if compare_2.Count ~= data_2.Count then
            v3 = string.format("%d <font color=\"#%s\">(%s%d)</font>", data_2.Count, if not (data_2.Count < compare_2.Count) then "f00" else "0f0", if not (data_2.Count < compare_2.Count) then "+" else "", data_2.Count - compare_2.Count)
        end
    end

    local v4 = {v2, v3}

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = size,
            LayoutOrder = v1,
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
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
                    isExpanded = false,
                    isExpandable = false,
                    layoutOrder = -1,
                    size = UDim2.new(1, 0, 0, StatEntryFrameHeight),
                },
                {
                    name = Roact.createElement(
                        CellLabel,
                        {
                            text = data_2.Name,
                            size = UDim2.new(UDim.new(1 - ValueCellWidth * #v4, 0), UDim.new(1, 0)),
                            pos = UDim2.new(0, CellPadding, 0, 0),
                        }
                    ),
                    values = Roact.createFragment(a1:renderValues(v4)),
                }
            ),
        }
    )
end

return v1