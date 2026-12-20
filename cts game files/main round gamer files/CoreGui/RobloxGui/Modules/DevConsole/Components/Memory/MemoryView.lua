-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.MemoryView
-- Decompile time: 11.11 ms

local FFlagDevConsoleKeyCollisionFix = require(script.Parent.Flags.FFlagDevConsoleKeyCollisionFix)
local CorePackages = game:GetService("CorePackages")
local TweenService = game:GetService("TweenService")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local HeaderButton = require(Components.HeaderButton)
local MemoryViewEntry = require(script.Parent.MemoryViewEntry)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ChartHeaderNames = Constants.MemoryFormatting.ChartHeaderNames
local HeaderFrameHeight = Constants.GeneralFormatting.HeaderFrameHeight
local ValueCellWidth = Constants.MemoryFormatting.ValueCellWidth
local CellPadding = Constants.MemoryFormatting.CellPadding
local ValuePadding = Constants.MemoryFormatting.ValuePadding
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local u67 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0)
local v1 = Roact.Component:extend("MemoryView")

local function getX(a1) -- Line: 39
    return a1.time
end

local function getY(a1) -- Line: 43
    return a1.data
end

local function formatValueStr(a1) -- Line: 47
    return string.format("%.3f", a1)
end

function v1.init(a1, a2) -- Line: 51; upvalues: EntryFrameHeight (val), TweenService (val), u67 (val), Roact (val)
    function a1.getOnButtonPress(a1_2, a2)
        -- Line: 52
        -- upvalues: a1 (val), EntryFrameHeight (upval), TweenService (upval), u67 (upval)
        return function(a1_3, a2_2)
            -- Line: 53
            -- upvalues: a1 (upval), a1_2 (val), a2 (val), EntryFrameHeight (upval), TweenService (upval), u67 (upval)
            if a1.state.expandIndex ~= a1_2 and a1_2 then
                local current = a1.scrollingRef.current

                if current then
                    local v1 = (a2 - 2.4) * EntryFrameHeight
                    TweenService:Create(
                        current,
                        u67,
                        {CanvasPosition = Vector2.new(0, v1)}
                    ):Play()
                end
            end

            local v2 = a1
            local v3 = {}
            local v4 = false

            if a1.state.expandIndex ~= a1_2 then
                v4 = a1_2
            end

            v3.expandIndex = v4
            v2:setState(v3)
        end
    end

    function a1.onSortChanged(a1_2) -- Line: 73; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.targetMemoryData:getSortType() then
            a2.targetMemoryData:setSortType(a1_2)
            a1:setState({reverseSort = not a1.state.reverseSort})

            return
        end

        a2.targetMemoryData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.onCanvasPosChanged() -- Line: 89; upvalues: a1 (val)
        local CanvasPosition = a1.scrollingRef.current.CanvasPosition

        if a1.state.canvasPos ~= CanvasPosition then
            a1:setState({
                absScrollSize = a1.scrollingRef.current.AbsoluteSize,
                canvasPos = CanvasPosition,
            })
        end
    end

    a1.scrollingRef = Roact.createRef()
    a1.state = {
        reverseSort = false,
        expandIndex = false,
        memoryData = a2.targetMemoryData:getMemoryData(),
    }
end

function v1.willUpdate(a1) -- Line: 108
    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()
    end
end

function v1.didUpdate(a1) -- Line: 114
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
    end
end

function v1.didMount(a1) -- Line: 121
    a1.treeViewItemConnector = (a1.props.targetMemoryData:treeUpdatedSignal()):Connect(function(a1_2)
        -- Line: 123
        -- upvalues: a1 (val)
        a1:setState({memoryData = a1_2})
    end)

    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v1.willUnmount(a1) -- Line: 140
    a1.treeViewItemConnector:Disconnect()
end

function v1:appendAdditionTabInformation(a2, a3, a4, a5, a6)
    -- Line: 144
    -- upvalues: FFlagDevConsoleKeyCollisionFix (val), EntryFrameHeight (val), Roact (val), MemoryViewEntry (val)
    -- upvalues: formatValueStr (val)
    local name, v1, v2, v3, v4, v5, value
    local v6 = a4

    for i, v in ipairs(a3) do
        name = v.name
        value = v.value
        v3 = v6 .. name

        if FFlagDevConsoleKeyCollisionFix then
            v3 = if not v.id then
                ("%*_%*_%*"):format(v6, name, i)
            else
                ("%*_%*"):format(v6, v.id)
        end

        v5.layoutOrder = v5.layoutOrder + 1

        if self.scrollingRef.current.CanvasPosition.Y
                <= v5.scrollingFrameHeight + EntryFrameHeight
            and v5.usedFrameSpace < self.scrollingRef.current.AbsoluteSize.Y then
            if not FFlagDevConsoleKeyCollisionFix then
                v3 = v6 .. name
            end

            v2[v3] = (Roact.createElement(
                MemoryViewEntry,
                {
                    showGraph = false,
                    size = UDim2.new(1, 0, 0, EntryFrameHeight),
                    depth = v4,
                    name = name,
                    value = value,
                    formatValueStr = formatValueStr,
                    layoutOrder = v5.layoutOrder,
                }
            ))

            if not (v5.paddingHeight < 0) then
                v5.usedFrameSpace = v5.usedFrameSpace + EntryFrameHeight
            else
                v5.paddingHeight = v5.scrollingFrameHeight
            end
        end

        v5.scrollingFrameHeight = v5.scrollingFrameHeight + EntryFrameHeight

        if v.moreInfo and type(v.moreInfo) == "table" then
            v1:appendAdditionTabInformation(v2, v.moreInfo, v3, v4 + 1, v5)
        end
    end
end

function v1:recursiveConstructEntries(a2, a3, a4, a5, a6)
    -- Line: 192
    -- upvalues: FFlagDevConsoleKeyCollisionFix (val), EntryFrameHeight (val), LineGraphHeight (val), Roact (val)
    -- upvalues: MemoryViewEntry (val), formatValueStr (val), getX (val), getY (val)
    local v1
    assert(self.scrollingRef.current, "ScrollingFrame not initialized yet")

    local expandIndex = self.state.expandIndex
    local v2 = self.props.searchTerm or ""
    local reverseSort = self.state.reverseSort
    local CanvasPosition = self.scrollingRef.current.CanvasPosition
    local AbsoluteSize = self.scrollingRef.current.AbsoluteSize
    local name = a3.name
    local v3 = if not a6 then name else ("%*/%*"):format(a6, name)
    local find = string.find
    local v4 = name:lower()

    if find(v4, v2:lower()) then
        local v5 = expandIndex == (if not FFlagDevConsoleKeyCollisionFix then name else v3)
            and EntryFrameHeight + LineGraphHeight
            or EntryFrameHeight
        a5.layoutOrder = a5.layoutOrder + 1

        if CanvasPosition.Y <= a5.scrollingFrameHeight + v5
            and a5.usedFrameSpace < AbsoluteSize.Y then
            a2[v4] = (Roact.createElement(
                MemoryViewEntry,
                {
                    size = UDim2.new(1, 0, 0, v5),
                    depth = a4,
                    name = a3.name,
                    showGraph = v1,
                    dataStats = a3.dataStats,
                    onButtonPress = self.getOnButtonPress(v4, a5.layoutOrder),
                    formatValueStr = formatValueStr,
                    getX = getX,
                    getY = getY,
                    layoutOrder = a5.layoutOrder,
                }
            ))

            if not (a5.paddingHeight < 0) then
                a5.usedFrameSpace = a5.usedFrameSpace + v5
            else
                a5.paddingHeight = a5.scrollingFrameHeight
            end
        end

        a5.scrollingFrameHeight = a5.scrollingFrameHeight + v5

        if v1 and a3.dataStats.additionalInfoFunc then
            self:appendAdditionTabInformation(a2, a3.dataStats.additionalInfoFunc(), v4, a4 + 1, a5)
        end
    end

    local sortedChildren = a3.dataStats.sortedChildren

    if sortedChildren then
        local v6

        if reverseSort then
            v1 = #sortedChildren

            for i2 = 1, v1 do
                self:recursiveConstructEntries(a2, sortedChildren[v1 - i2 + 1], a4 + 1, a5, v3)
            end

            return
        end

        for i, v in ipairs(sortedChildren) do
            v6 = a4 + 1
            self:recursiveConstructEntries(a2, v, v6, a5, v3)
        end
    end
end

function v1.render(a1)
    -- Line: 273
    -- upvalues: Roact (val), Constants (val), NoResultSearchStr (val), HeaderFrameHeight (val), HeaderButton (val)
    -- upvalues: ChartHeaderNames (val), ValueCellWidth (val), ValuePadding (val), CellPadding (val), LineColor (val)
    -- upvalues: LineWidth (val)
    local v1 = {}
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local v2 = a1.props.searchTerm or ""
    local v3 = {scrollingFrameHeight = 0, paddingHeight = -1, usedFrameSpace = 0, layoutOrder = 1}

    if a1.scrollingRef.current then
        for i, v in ipairs(a1.state.memoryData) do
            a1:recursiveConstructEntries(v1, v, 0, v3)
        end

        v1.UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        )
        v1.WindowingPadding = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, v3.paddingHeight),
            }
        )
    end

    if v3.layoutOrder == 1 then
        if v2 ~= "" then
            local v4 = string.format(NoResultSearchStr, v2)
            v1.noDataMessage = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    Text = v4,
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        else
            v1.noDataMessage = Roact.createElement(
                "TextLabel",
                {
                    Text = "Awaiting Memory Stats",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        end
    end

    local createElement_5 = Roact.createElement
    local v5 = {
        Header = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, HeaderFrameHeight)},
            {
                Name = Roact.createElement(
                    HeaderButton,
                    {
                        text = ChartHeaderNames[1],
                        size = UDim2.new(1 - ValueCellWidth, -ValuePadding - CellPadding, 0, HeaderFrameHeight),
                        pos = UDim2.new(0, CellPadding, 0, 0),
                        sortfunction = a1.onSortChanged,
                    }
                ),
                ValueMB = Roact.createElement(
                    HeaderButton,
                    {
                        text = ChartHeaderNames[2],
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
                vertical = Roact.createElement(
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
    }
    local createElement_12 = Roact.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
        BackgroundTransparency = 1,
        VerticalScrollBarInset = 1,
        ScrollBarThickness = 5,
        CanvasSize = UDim2.new(1, 0, 0, v3.scrollingFrameHeight),
    }
    v6[Roact.Ref] = a1.scrollingRef
    v5.Entries = createElement_12("ScrollingFrame", v6, v1)

    return createElement_5(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        v5
    )
end

return v1