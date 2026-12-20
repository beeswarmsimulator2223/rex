-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapViewRefEntry
-- Decompile time: 6.93 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Foundation = require(CorePackages.Packages.Foundation)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)

require(script.Parent.LuauHeapTypes)

local FoundationHeapRow = require(script.Parent.FoundationHeapRow)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local RefEntryFrameHeight = Constants.LuauHeapFormatting.RefEntryFrameHeight
local DepthIndent = Constants.LuauHeapFormatting.DepthIndent
local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
local CellPadding = Constants.LuauHeapFormatting.CellPadding
local ValuePadding = Constants.LuauHeapFormatting.ValuePadding
local LuauHeapViewPathEntry = require(script.Parent.LuauHeapViewPathEntry)
local v1 = Roact.PureComponent:extend("LuauHeapViewRefEntry")

local function BorderedCellLabel(a1)
    -- Line: 36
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

function v1.init(a1) -- Line: 54
    a1.state = {expanded = false}

    function a1.onButtonPress() -- Line: 59; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 60
            return {expanded = not a1.expanded}
        end)
    end
end

function v1.renderValues(a1, a2)
    -- Line: 68
    -- upvalues: ValueCellWidth (val), ValuePadding (val), RefEntryFrameHeight (val), Roact (val)
    -- upvalues: BorderedCellLabel (val)
    local v1
    local v2 = {}
    local v3 = UDim2.new(ValueCellWidth, -ValuePadding, 0, RefEntryFrameHeight)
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

function v1:renderChildren(a2)
    -- Line: 83
    -- upvalues: Roact (val), LuauHeapViewPathEntry (val)
    -- types: self: table, a2: table
    local v1 = {}

    if self.state.expanded and a2 and #a2 then
        local createElement, v2

        for i, v in ipairs(a2) do
            createElement = Roact.createElement
            v2 = {
                depth = 1,
                tokens = self.props.tokens,
                layoutOrder = i,
                name = ("Path #%*"):format(i),
                data = v,
            }
            v1[i] = (createElement(LuauHeapViewPathEntry, v2))
        end
    end

    return v1
end

function v1.render(a1)
    -- Line: 101
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), Foundation (val), FoundationHeapRow (val)
    -- upvalues: RefEntryFrameHeight (val), ValueCellWidth (val), BannerButton (val), CellLabel (val), CellPadding (val)
    if FFlagLuauHeapProfilerFoundationUI then
        local data = a1.props.data
        local v1 = false

        if data.Paths ~= nil then
            v1 = #data.Paths > 0
        end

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
                        name = data.Name,
                        values = {("%*"):format(data.Count), (("%*"):format(data.Instances))},
                        isExpandable = v1,
                        isExpanded = a1.state.expanded,
                        onActivated = if not v1 then nil else a1.onButtonPress,
                    }
                ),
                Children = Roact.createFragment(a1:renderChildren(data.Paths)),
            }
        )
    end

    local props = a1.props
    local size = props.size or UDim2.new(1, 0, 0, RefEntryFrameHeight)
    local v2 = props.layoutOrder or 0
    local data_2 = props.data
    local v3 = {("%*"):format(data_2.Count), (("%*"):format(data_2.Instances))}
    local v4 = UDim.new(1 - ValueCellWidth * #v3, 0)
    local createElement_3 = Roact.createElement
    local v5 = {
        BackgroundTransparency = 1,
        Size = size,
        LayoutOrder = v2,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v6 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_5 = Roact.createElement
    local v7 = {
        inset = 0,
        layoutOrder = -1,
        size = UDim2.new(1, 0, 0, RefEntryFrameHeight),
        isExpanded = a1.state.expanded,
    }
    local Paths_2 = data_2.Paths and #data_2.Paths ~= 0
    v7.isExpandable = Paths_2
    v7.onButtonPress = a1.onButtonPress
    v6.button = createElement_5(
        BannerButton,
        v7,
        {
            name = Roact.createElement(
                CellLabel,
                {
                    text = data_2.Name,
                    size = UDim2.new(v4, UDim.new(1, 0)),
                    pos = UDim2.new(0, CellPadding, 0, 0),
                }
            ),
            values = Roact.createFragment(a1:renderValues(v3)),
        }
    )
    v6.children = Roact.createFragment(a1:renderChildren(data_2.Paths))

    return createElement_3("Frame", v5, v6)
end

return v1