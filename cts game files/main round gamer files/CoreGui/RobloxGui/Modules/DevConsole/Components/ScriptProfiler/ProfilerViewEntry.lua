-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerViewEntry
-- Decompile time: 15.92 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

require(script.Parent.ProfilerDataFormatV2)

local ProfilerUtil = require(script.Parent.ProfilerUtil)
local getDurations = ProfilerUtil.getDurations
local getNativeFlag = ProfilerUtil.getNativeFlag
local getPluginFlag = ProfilerUtil.getPluginFlag
local standardizeChildren = ProfilerUtil.standardizeChildren
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local Tooltip = require(Components.Tooltip)
local Actions = script.Parent.Parent.Parent.Actions
local SetScriptProfilerRoot = require(Actions.SetScriptProfilerRoot)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local DepthIndent = Constants.ScriptProfilerFormatting.DepthIndent
local ValueCellWidth = Constants.ScriptProfilerFormatting.ValueCellWidth
local CellPadding = Constants.ScriptProfilerFormatting.CellPadding
local ValuePadding = Constants.ScriptProfilerFormatting.ValuePadding
local v1 = Roact.PureComponent:extend("ProfilerViewEntry")
local u81 = RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 39; upvalues: SetScriptProfilerRoot (val)
        return {
            dispatchSetScriptProfilerRoot = function(a1_2, a2, a3)
                -- Line: 41
                -- upvalues: a1 (val), SetScriptProfilerRoot (upval)
                -- types: a3: string?
                a1(SetScriptProfilerRoot(a1_2, a2, a3))
            end,
        }
    end
)(v1)

local function BorderedCellLabel(a1)
    -- Line: 59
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

local function getNodeName(a1) -- Line: 76
    local depth = a1.depth
    local data = a1.data
    local functionId = a1.functionId
    local v1 = data.Functions[functionId]
    local v2 = if depth ~= 0 then "<anonymous>" else if functionId ~= 0 then "<anonymous>" else "<root>"
    local nodeName = a1.nodeName

    if nodeName and #nodeName ~= 0 then
        return nodeName
    end

    return v2
end

function v1.init(a1) -- Line: 90
    local v1 = {showTooltip = false}
    local v2 = true

    if a1.props.depth ~= 0 then
        v2 = a1.props.expandedNodes[a1.props.nodeId]
    end

    v1.expanded = v2
    v1.tooltipPos = UDim2.fromOffset(0, 0)
    a1.state = v1

    function a1.onButtonPress() -- Line: 97; upvalues: a1 (val)
        a1.props.expandedNodes[a1.props.nodeId] = not a1.state.expanded
        a1:setState(function(a1_2) -- Line: 100; upvalues: a1 (upval)
            return {expanded = not a1.state.expanded}
        end)
    end

    function a1.onMouseEnter(a1_2, a2, a3) -- Line: 107; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseMove(a1_2, a2, a3) -- Line: 114; upvalues: a1 (val)
        a1:setState({showTooltip = true, tooltipPos = UDim2.fromOffset(a2, a3)})
    end

    function a1.onMouseLeave() -- Line: 121; upvalues: a1 (val)
        a1:setState({showTooltip = false})
    end

    function a1.onMouse2Click() -- Line: 127; upvalues: a1 (val)
        local dispatchSetScriptProfilerRoot = a1.props.dispatchSetScriptProfilerRoot
        local nodeId = a1.props.nodeId
        local functionId_2 = a1.props.functionId
        local props = a1.props
        local depth = props.depth
        local data = props.data
        local functionId = props.functionId
        local v1 = data.Functions[functionId]
        local v2 = if depth ~= 0 then "<anonymous>" else if functionId ~= 0 then "<anonymous>" else "<root>"
        local nodeName = props.nodeName

        if not nodeName or #nodeName == 0 then
            nodeName = v2
        end

        dispatchSetScriptProfilerRoot(nodeId, functionId_2, nodeName)
    end
end

function v1:renderChildren(a2) -- Line: 132; upvalues: getDurations (val), getPluginFlag (val), Roact (val), u81 (val)
    local v1 = {}

    if self.state.expanded then
        local v2, v3, v4
        local percentageRatio = self.props.percentageRatio
        local v5 = getDurations(self.props.data, self.props.nodeId)
        local v6 = self.props.depth + 1
        local average = self.props.average
        local searchTerm = self.props.searchTerm
        local searchFilter = self.props.searchFilter
        local showPlugins = self.props.showPlugins
        local showGC = self.props.showGC
        local gcNodeOffsets = self.props.gcNodeOffsets
        local expandedNodes = self.props.expandedNodes
        local data = self.props.data
        local GCFuncId = data.GCFuncId

        if a2 then
            local createElement, v7

            for k, v in pairs(a2) do
                if not (#searchFilter > 0) or searchFilter[v] then
                    if showGC or k ~= GCFuncId then
                        v2 = data.Nodes[v]
                        v3 = data.Functions[k]

                        if showPlugins or not getPluginFlag(data, v3) then
                            v4 = getDurations(data, v)
                            createElement = Roact.createElement
                            v7 = {
                                layoutOrder = (v5 - v4) * 1000000,
                                depth = v6,
                                data = data,
                                nodeId = v,
                                functionId = k,
                                nodeName = v3.Name,
                                average = average,
                                percentageRatio = percentageRatio,
                                searchTerm = searchTerm,
                                searchFilter = searchFilter,
                                showPlugins = showPlugins,
                                showGC = showGC,
                                gcNodeOffsets = gcNodeOffsets,
                                expandedNodes = expandedNodes,
                            }
                            v1[k] = (createElement(u81, v7))
                        end
                    end
                end
            end

            return v1
        end

        if self.props.nodeId == 0 then
            local createElement_2, v8, v9
            assert(a2 == nil)

            local v10 = nil
            local v11 = nil
            local v12 = self

            for i, j in data.Categories, v10, v11 do
                if not (#searchFilter > 0) or searchFilter[j.NodeId] then
                    v2 = data.Nodes[j.NodeId]
                    v3 = getDurations(data, j.NodeId)
                    v4 = v12.props.pluginOffsets[i]
                    v8 = v12.props.pluginGCOffsets[i]

                    if not showPlugins then
                        v3 = v3 - v4

                        if showGC then
                            v3 = v3 - v8
                        end
                    end

                    createElement_2 = Roact.createElement
                    v9 = {
                        layoutOrder = (v5 - v3) * 1000000,
                        depth = v6,
                        data = data,
                        nodeId = j.NodeId,
                        nodeName = j.Name,
                        average = average,
                        percentageRatio = percentageRatio,
                        searchTerm = searchTerm,
                        searchFilter = searchFilter,
                        showPlugins = showPlugins,
                        pluginOffset = v4,
                        pluginGCOffset = v8,
                        showGC = showGC,
                        gcNodeOffsets = gcNodeOffsets,
                        expandedNodes = expandedNodes,
                    }
                    v1[i] = (createElement_2(u81, v9))
                end
            end
        end
    end

    return v1
end

function v1.renderValues(a1, a2)
    -- Line: 231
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
    -- Line: 246
    -- upvalues: EntryFrameHeight (val), DepthIndent (val), getDurations (val), standardizeChildren (val)
    -- upvalues: ProfilerUtil (val), getNativeFlag (val), getPluginFlag (val), ValueCellWidth (val), Roact (val)
    -- upvalues: Tooltip (val), BannerButton (val), CellLabel (val), CellPadding (val)
    local v1, v2, v3
    local props = a1.props
    local size = props.size or UDim2.new(1, 0, 0, EntryFrameHeight)
    local depth = props.depth
    local v4 = props.layoutOrder or 0
    local v5 = depth * DepthIndent
    local percentageRatio = props.percentageRatio
    local data = props.data
    local showPlugins = props.showPlugins
    local showGC = props.showGC
    local nodeId = props.nodeId
    local v6 = data.Functions[props.functionId]
    local v7 = data.Nodes[nodeId]
    local v8, v9 = getDurations(data, nodeId)
    v8 = v8 / a1.props.average
    v9 = v9 / a1.props.average
    local v10 = standardizeChildren(data, v7)

    if not showPlugins then
        if nodeId ~= 0 then
            v8 = v8 - (a1.props.pluginOffset or 0)

            if showGC then
                v8 = v8 - (a1.props.pluginGCOffset or 0)
            end
        else
            v8 = v8 - (a1.props.pluginOffsets.Total or 0)

            if showGC then
                v8 = v8 - (a1.props.pluginGCOffsets.Total or 0)
            end
        end
    end

    if not showGC then
        local gcNodeOffsets = props.gcNodeOffsets
        v8 = if nodeId ~= 0 then
            v8 - (gcNodeOffsets[nodeId] or 0)
        else
            v8 - (gcNodeOffsets.Total or 0)
    end

    if not percentageRatio then
        v1 = string.format("%.3f", v8 * 1000)
        v2 = string.format("%.3f", v9 * 1000)
    elseif percentageRatio ~= 0 then
        v1 = string.format("%.3f%%", v8 / percentageRatio)
        v2 = string.format("%.3f%%", v9 / percentageRatio)
    else
        v1 = "N/A"
        v2 = "N/A"
    end

    local v11 = {v1, v2}
    local depth_2 = props.depth
    local data_2 = props.data
    local functionId_2 = props.functionId
    local v12 = data_2.Functions[functionId_2]
    local v13 = if depth_2 ~= 0 then "<anonymous>" else if functionId_2 ~= 0 then "<anonymous>" else "<root>"
    local nodeName = props.nodeName

    if not nodeName or #nodeName == 0 then
        nodeName = v13
    end

    local v14 = ProfilerUtil.getSourceLocationString(data, v6, nodeName)
    local v15 = getNativeFlag(data, v6)

    if getPluginFlag(data, v6) then
        nodeName = nodeName .. " <plugin>"
    end

    if v15 then
        nodeName = nodeName .. " <native>"
    end

    v12 = UDim.new(1 - ValueCellWidth * #v11, -v5)
    local createElement = Roact.createElement
    local v16 = {
        BackgroundTransparency = 1,
        Size = size,
        LayoutOrder = v4,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v17 = {
        tooltip = if not a1.state.showTooltip then
            nil
        else
            Roact.createElement(
                Tooltip,
                {text = v14, pos = a1.state.tooltipPos}
            ),
        layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_4 = Roact.createElement
    local v18 = {
        layoutOrder = -1,
        size = UDim2.new(1, 0, 0, EntryFrameHeight),
        inset = v5,
        isExpanded = a1.state.expanded,
    }

    if not v10 then
        v3 = depth == 0
    else
        v3 = true

        if next(v10) == nil then
            v3 = depth == 0
        end
    end

    v18.isExpandable = v3
    v18.onButtonPress = a1.onButtonPress
    v18.onMouseEnter = a1.onMouseEnter
    v18.onMouseLeave = a1.onMouseLeave
    v18.onMouseMove = a1.onMouseMove
    v18.onMouse2Click = a1.onMouse2Click
    v17.button = createElement_4(
        BannerButton,
        v18,
        {
            name = Roact.createElement(
                CellLabel,
                {
                    text = nodeName,
                    size = UDim2.new(v12, UDim.new(1, 0)),
                    pos = UDim2.new(0, CellPadding + v5, 0, 0),
                }
            ),
            values = Roact.createFragment(a1:renderValues(v11)),
        }
    )
    v17.children = Roact.createFragment(a1:renderChildren(v10))

    return createElement("Frame", v16, v17)
end

return u81