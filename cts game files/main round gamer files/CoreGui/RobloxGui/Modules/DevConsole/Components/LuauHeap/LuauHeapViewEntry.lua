-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapViewEntry
-- Decompile time: 22.74 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Foundation = require(CorePackages.Packages.Foundation)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local Tooltip = require(Components.Tooltip)

require(script.Parent.LuauHeapTypes)

local FoundationHeapRow = require(script.Parent.FoundationHeapRow)
local formatHeapComparisonValue = require(script.Parent.formatHeapComparisonValue)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local GraphEntryFrameHeight = Constants.LuauHeapFormatting.GraphEntryFrameHeight
local DepthIndent = Constants.LuauHeapFormatting.DepthIndent
local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
local CellPadding = Constants.LuauHeapFormatting.CellPadding
local ValuePadding = Constants.LuauHeapFormatting.ValuePadding
local u72 = Roact.PureComponent:extend("LuauHeapViewEntry")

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

function u72.init(a1) -- Line: 54; upvalues: FFlagLuauHeapProfilerFoundationUI (val)
    a1.state = {
        expandedEllipsis = false,
        showTooltip = false,
        expanded = a1.props.depth == 0,
        tooltipPos = UDim2.fromOffset(0, 0),
    }

    if FFlagLuauHeapProfilerFoundationUI then
        a1.state.nameSize = Vector2.zero
        a1.state.nameTruncated = false

        function a1.updateNameFits() -- Line: 65; upvalues: a1 (val)
            local nameLabel = a1.nameLabel

            if nameLabel and not (a1.state.nameSize.X <= 0) then
                local v1 = math.abs(nameLabel.AbsoluteSize.X - a1.state.nameSize.X)

                if not (v1 > 1) then
                    v1 = not nameLabel.TextFits

                    if v1 ~= a1.state.nameTruncated then
                        a1:setState({nameTruncated = v1})
                    end
                end
            end
        end

        function a1.onNameSizeChanged(a1_2) -- Line: 81; upvalues: a1 (val); types: a1_2: userdata
            if a1_2.AbsoluteSize ~= a1.state.nameSize then
                a1:setState({nameSize = a1_2.AbsoluteSize})
            end
        end

        function a1.onNameRefChanged(a1_2) -- Line: 87; upvalues: a1 (val); types: a1_2: userdata?
            if a1.nameFitsConnection then
                a1.nameFitsConnection:Disconnect()

                a1.nameFitsConnection = nil
            end

            a1.nameLabel = a1_2

            if a1_2 then
                a1.nameFitsConnection = a1_2.Changed:Connect(function(a1_2)
                    -- Line: 97
                    -- upvalues: a1 (upval)
                    -- types: a1_2: string
                    if a1_2 == "TextFits" or a1_2 == "AbsoluteSize" or a1_2 == "TextBounds" then
                        a1.updateNameFits()
                    end
                end)
                a1.updateNameFits()
            end
        end
    end

    function a1.onButtonPress() -- Line: 108; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 109
            return {expanded = not a1.expanded}
        end)
    end

    function a1.onExpandEllipsis() -- Line: 116; upvalues: a1 (val)
        a1:setState({expandedEllipsis = true})
    end

    function a1.onMouseEnter(a1_2, a2, a3) -- Line: 122; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseMove(a1_2, a2, a3) -- Line: 129; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseLeave() -- Line: 136; upvalues: a1 (val)
        a1:setState({showTooltip = false})
    end
end

function u72.willUnmount(a1) -- Line: 143
    if a1.nameFitsConnection then
        a1.nameFitsConnection:Disconnect()
    end
end

function u72.didUpdate(a1) -- Line: 149; upvalues: FFlagLuauHeapProfilerFoundationUI (val)
    if FFlagLuauHeapProfilerFoundationUI then
        a1.updateNameFits()
    end
end

function u72:renderChildren(a2, a3)
    -- Line: 155
    -- upvalues: Roact (val), u72 (val)
    -- types: self: table, a2: table, a3: table?
    local v1

    if not self.state.expanded then
        return {}
    end

    local v2 = true

    if #a2 == 0 then
        v2 = false

        if a3 ~= nil then
            v2 = #a3 ~= 0
        end
    end

    if not v2 then
        return {}
    end

    local v3 = {}
    local TotalSize = self.props.data.TotalSize
    local v4 = self.props.depth + 1
    local v5 = 0
    local v6 = 0
    local v7 = 0

    local function getCompareInfo(a1) -- Line: 179; upvalues: a3 (val)
        if a3 then
            for i, v in ipairs(a3) do
                if a1.Name == v.Name then
                    return v
                end
            end
        end

        return nil
    end

    local v8, v9 = self, a2

    for i, v in ipairs(a2) do
        if a3 then
            for i2, i3 in ipairs(a3) do
                if v.Name == i3.Name then
                    v1 = i3

                    if not (v.TotalSize <= 128)
                        or not (#v9 > 4)
                        or v8.state.expandedEllipsis then
                        v7 = v7 + 1
                        v3[v7] = (Roact.createElement(
                            u72,
                            {
                                tokens = v8.props.tokens,
                                layoutOrder = TotalSize - v.TotalSize,
                                depth = v4,
                                data = v,
                                compare = v1,
                            }
                        ))
                    else
                        v5 = v5 + v.TotalSize

                        if v1 then
                            v6 = v6 + v1.TotalSize
                        end
                    end

                    break
                end
            end
        end

        v1 = nil

        if not (v.TotalSize <= 128) or not (#v9 > 4) or v8.state.expandedEllipsis then
            v7 = v7 + 1
            v3[v7] = (Roact.createElement(
                u72,
                {
                    tokens = v8.props.tokens,
                    layoutOrder = TotalSize - v.TotalSize,
                    depth = v4,
                    data = v,
                    compare = v1,
                }
            ))
        else
            v5 = v5 + v.TotalSize

            if v1 then
                v6 = v6 + v1.TotalSize
            end
        end
    end

    if v5 > 0 then
        v7 = v7 + 1
        local createElement = Roact.createElement
        local v10 = {tokens = v8.props.tokens, layoutOrder = TotalSize, depth = v4}
        local v11 = {Name = "...", Size = v5, TotalSize = v5, Children = {}}
        v10.data = v11

        if not a3 then
            v11 = nil
        else
            v11 = {Name = "...", Size = v6, TotalSize = v6}
            v11.Children = {}
        end

        v10.compare = v11
        v10.customButtonPress = v8.onExpandEllipsis
        v3[v7] = (createElement(u72, v10))
    end

    if a3 then
        local v12

        for i4, j in ipairs(a3) do
            v1 = false

            for i5, k in ipairs(v9) do
                if k.Name == j.Name then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v12 = {
                    Size = 0,
                    TotalSize = 0,
                    Name = j.Name,
                    Source = j.Source,
                    Children = {},
                }
                v7 = v7 + 1
                v3[v7] = (Roact.createElement(
                    u72,
                    {
                        tokens = v8.props.tokens,
                        layoutOrder = TotalSize,
                        depth = v4,
                        data = v12,
                        compare = j,
                    }
                ))
            end
        end
    end

    return v3
end

function u72.renderValues(a1, a2)
    -- Line: 288
    -- upvalues: ValueCellWidth (val), ValuePadding (val), GraphEntryFrameHeight (val), Roact (val)
    -- upvalues: BorderedCellLabel (val)
    local v1
    local v2 = {}
    local v3 = UDim2.new(ValueCellWidth, -ValuePadding, 0, GraphEntryFrameHeight)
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

function u72.render(a1)
    -- Line: 303
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), Foundation (val), FoundationHeapRow (val)
    -- upvalues: formatHeapComparisonValue (val), GraphEntryFrameHeight (val), DepthIndent (val), ValueCellWidth (val)
    -- upvalues: CellPadding (val), Tooltip (val), BannerButton (val), CellLabel (val)
    local v1, v2, v3

    if FFlagLuauHeapProfilerFoundationUI then
        local props = a1.props
        local data = props.data
        local compare = props.compare
        local tokens = props.tokens
        local Name = if not data.Name then
            if props.depth ~= 0 then "<anonymous>" else "<root>"
        else
            if data.Name == "" then
                if props.depth ~= 0 then "<anonymous>" else "<root>"
            else
                data.Name
        local Source = if not data.Source then
            Name
        else
            if data.Source == "" then Name else data.Source
        local v4 = true

        if not (#data.Children > 0) then
            if compare == nil then
                v4 = props.customButtonPress ~= nil
            else
                v4 = true

                if not (#compare.Children > 0) then
                    v4 = props.customButtonPress ~= nil
                end
            end
        end

        local createElement = Roact.createElement
        local View = Foundation.View
        v1 = {
            tag = "col size-full-0 auto-y",
            Size = props.size,
            LayoutOrder = props.layoutOrder,
        }
        v2 = {}
        local createElement_2 = Roact.createElement
        v3 = {reserveChevron = true, layoutOrder = -1, tokens = tokens, name = Name}
        v3.values = {
            formatHeapComparisonValue(data.TotalSize, if not compare then nil else compare.TotalSize, tokens),
            (formatHeapComparisonValue(data.Size, if not compare then nil else compare.Size, tokens)),
        }
        v3.depth = props.depth
        v3.isExpandable = v4
        v3.isExpanded = a1.state.expanded
        v3.onActivated = if not v4 then nil else props.customButtonPress or a1.onButtonPress
        v3.tooltipText = if Source ~= Name then
            Source
        else
            if not a1.state.nameTruncated then nil else Source
        v3.nameSize = a1.state.nameSize
        v3.onNameSizeChanged = a1.onNameSizeChanged
        v3.nameRef = a1.onNameRefChanged
        v2.Row = createElement_2(FoundationHeapRow, v3)
        v2.Children = Roact.createFragment(a1:renderChildren(data.Children, if not compare then nil else compare.Children))

        return createElement(View, v1, v2)
    end

    local props_2 = a1.props
    local size = props_2.size or UDim2.new(1, 0, 0, GraphEntryFrameHeight)
    local depth = props_2.depth
    local v5 = props_2.layoutOrder or 0
    local v6 = depth * DepthIndent
    local data_2 = props_2.data
    local compare_2 = props_2.compare
    v1 = {
        if not compare_2 or compare_2.TotalSize == data_2.TotalSize then
            string.format("%.0f", data_2.TotalSize)
        else
            string.format("%d <font color=\"#%s\">(%s%d)</font>", data_2.TotalSize, if not (data_2.TotalSize < compare_2.TotalSize) then "f00" else "0f0", if not (data_2.TotalSize < compare_2.TotalSize) then "+" else "", data_2.TotalSize - compare_2.TotalSize),
        if not compare_2 or compare_2.Size == data_2.Size then
            string.format("%.0f", data_2.Size)
        else
            string.format("%d <font color=\"#%s\">(%s%d)</font>", data_2.Size, if not (data_2.Size < compare_2.Size) then "f00" else "0f0", if not (data_2.Size < compare_2.Size) then "+" else "", data_2.Size - compare_2.Size),
    }
    v2 = if depth ~= 0 then "<anonymous>" else "<root>"
    local Name_2 = if not data_2.Name then
        v2
    else
        if #data_2.Name ~= 0 then data_2.Name else v2
    local Source_2 = if not data_2.Source then
        Name_2
    else
        if #data_2.Source ~= 0 then data_2.Source else Name_2
    v3 = UDim.new(1 - ValueCellWidth * #v1, -(CellPadding + v6))
    local v7 = true

    if #data_2.Children == 0 then
        if compare_2 == nil then
            v7 = props_2.customButtonPress ~= nil
        else
            v7 = true

            if #compare_2.Children == 0 then
                v7 = props_2.customButtonPress ~= nil
            end
        end
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = size,
            LayoutOrder = v5,
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            tooltip = if not a1.state.showTooltip then
                nil
            else
                Roact.createElement(
                    Tooltip,
                    {text = Source_2, pos = a1.state.tooltipPos}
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
                    layoutOrder = -1,
                    size = UDim2.new(1, 0, 0, GraphEntryFrameHeight),
                    inset = v6,
                    isExpanded = a1.state.expanded,
                    isExpandable = v7,
                    onButtonPress = if not props_2.customButtonPress then
                        a1.onButtonPress
                    else
                        props_2.customButtonPress,
                    onMouseEnter = a1.onMouseEnter,
                    onMouseLeave = a1.onMouseLeave,
                    onMouseMove = a1.onMouseMove,
                },
                {
                    name = Roact.createElement(
                        CellLabel,
                        {
                            textWrapped = false,
                            text = Name_2,
                            size = UDim2.new(v3, UDim.new(1, 0)),
                            pos = UDim2.new(0, CellPadding + v6, 0, 0),
                            textTruncate = Enum.TextTruncate.SplitWord,
                        }
                    ),
                    values = Roact.createFragment(a1:renderValues(v1)),
                }
            ),
            children = Roact.createFragment(a1:renderChildren(data_2.Children, if not compare_2 then nil else compare_2.Children)),
        }
    )
end

return u72