-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapViewPathEntry
-- Decompile time: 5.91 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationHeapRow = require(script.Parent.FoundationHeapRow)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)

require(script.Parent.LuauHeapTypes)

local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local PathEntryFrameHeight = Constants.LuauHeapFormatting.PathEntryFrameHeight
local DepthIndent = Constants.LuauHeapFormatting.DepthIndent
local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
local CellPadding = Constants.LuauHeapFormatting.CellPadding
local ValuePadding = Constants.LuauHeapFormatting.ValuePadding
local v1 = Roact.PureComponent:extend("LuauHeapViewPathEntry")

function v1.init(a1) -- Line: 28
    a1.state = {expanded = false}

    function a1.onButtonPress() -- Line: 33; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 34
            return {expanded = not a1.expanded}
        end)
    end
end

function v1:renderChildren(a2)
    -- Line: 42
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), FoundationHeapRow (val), DepthIndent (val)
    -- upvalues: CellPadding (val), CellLabel (val), PathEntryFrameHeight (val)
    local v1

    if FFlagLuauHeapProfilerFoundationUI then
        v1 = {}

        if self.state.expanded and a2 then
            local createElement, v2

            for i2, j in a2 do
                createElement = Roact.createElement
                v2 = {
                    reserveChevron = true,
                    hasDivider = false,
                    tokens = self.props.tokens,
                    name = j,
                    depth = self.props.depth + 1,
                    layoutOrder = i2,
                }
                v1[i2] = (createElement(FoundationHeapRow, v2))
            end
        end

        return v1
    end

    v1 = {}
    local v3 = 2 * DepthIndent + CellPadding

    if self.state.expanded and a2 and #a2 then
        local createElement_2, v4

        for i, v in ipairs(a2) do
            createElement_2 = Roact.createElement
            v4 = {
                text = v,
                layoutOrder = i,
                size = UDim2.new(UDim.new(1, -v3), UDim.new(0, PathEntryFrameHeight)),
                pos = UDim2.new(0, v3, 0, 0),
            }
            v1[i] = (createElement_2(CellLabel, v4))
        end
    end

    return v1
end

function v1.render(a1)
    -- Line: 77
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), Foundation (val), FoundationHeapRow (val)
    -- upvalues: PathEntryFrameHeight (val), DepthIndent (val), BannerButton (val), CellLabel (val), CellPadding (val)
    if FFlagLuauHeapProfilerFoundationUI then
        local v1 = #a1.props.data > 0
        return Roact.createElement(
            Foundation.View,
            {
                tag = "col size-full-0 auto-y",
                Size = a1.props.size,
                LayoutOrder = a1.props.layoutOrder,
            },
            {
                Row = Roact.createElement(
                    FoundationHeapRow,
                    {
                        reserveChevron = true,
                        layoutOrder = -1,
                        tokens = a1.props.tokens,
                        name = a1.props.name,
                        depth = a1.props.depth,
                        isExpandable = v1,
                        isExpanded = a1.state.expanded,
                        onActivated = if not v1 then nil else a1.onButtonPress,
                    }
                ),
                Children = Roact.createFragment(a1:renderChildren(a1.props.data)),
            }
        )
    end

    local props_2 = a1.props
    local size = props_2.size or UDim2.new(1, 0, 0, PathEntryFrameHeight)
    local v2 = props_2.layoutOrder or 0
    local name = props_2.name
    local data_2 = props_2.data
    local v3 = props_2.depth * DepthIndent

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = size,
            LayoutOrder = v2,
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
                    layoutOrder = -1,
                    size = UDim2.new(1, 0, 0, PathEntryFrameHeight),
                    inset = v3,
                    isExpanded = a1.state.expanded,
                    isExpandable = #data_2 ~= 0,
                    onButtonPress = a1.onButtonPress,
                },
                {
                    name = Roact.createElement(
                        CellLabel,
                        {
                            text = name,
                            size = UDim2.new(UDim.new(1, -v3), UDim.new(1, 0)),
                            pos = UDim2.new(0, CellPadding + v3, 0, 0),
                        }
                    ),
                }
            ),
            children = Roact.createFragment(a1:renderChildren(data_2)),
        }
    )
end

return v1