-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ActionBindings.ActionBindingsChart
-- Decompile time: 15.59 ms

local Scale, new_7, v1
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local HeaderButton = require(Components.HeaderButton)
local CellLabel = require(Components.CellLabel)
local Constants = require(script.Parent.Parent.Parent.Constants)
local GeneralFormatting = Constants.GeneralFormatting
local LineWidth = GeneralFormatting.LineWidth
local LineColor = GeneralFormatting.LineColor
local ActionBindingsFormatting = Constants.ActionBindingsFormatting
local ChartHeaderNames = ActionBindingsFormatting.ChartHeaderNames
local ChartCellWidths = ActionBindingsFormatting.ChartCellWidths
local HeaderFrameHeight = ActionBindingsFormatting.HeaderFrameHeight
local EntryFrameHeight = ActionBindingsFormatting.EntryFrameHeight
local CellPadding = ActionBindingsFormatting.CellPadding
local MinFrameWidth = ActionBindingsFormatting.MinFrameWidth
local v2 = 0

for i, v in ipairs(ChartCellWidths) do
    v2 = v2 + v
end

local u55 = {}
local u56 = {}
local u57 = {}
local v3 = -v2 / 2

table.insert(u55, (UDim2.new(0, CellPadding, 0, 0)))
table.insert(u56, (UDim2.new(0.5, v3 - CellPadding, 0, HeaderFrameHeight)))
table.insert(u57, (UDim2.new(0.5, v3 - CellPadding, 0, EntryFrameHeight)))

for i2, i3 in ipairs(ChartCellWidths) do
    table.insert(u55, (UDim2.new(0.5, v3 + CellPadding, 0, 0)))
    table.insert(u56, (UDim2.new(0, i3 - CellPadding, 0, HeaderFrameHeight)))
    table.insert(u57, (UDim2.new(0, i3 - CellPadding, 0, EntryFrameHeight)))

    v3 = v3 + i3
end

table.insert(u55, (UDim2.new(0.5, v3 + CellPadding, 0, 0)))
table.insert(u56, (UDim2.new(0.5, -v2 / 2 - CellPadding, 0, HeaderFrameHeight)))
table.insert(u57, (UDim2.new(0.5, -v2 / 2 - CellPadding, 0, EntryFrameHeight)))

local u141 = {}

for i4, j in ipairs(u55) do
    new_7 = UDim2.new
    Scale = j.X.Scale
    v1 = j.X.Offset - CellPadding
    u141[i4] = (new_7(Scale, v1, j.Y.Scale, j.Y.Offset))
end

local v4 = Roact.Component:extend("ActionBindingsChart")

local function constructHeader(a1, a2)
    -- Line: 61
    -- upvalues: ChartHeaderNames (val), Roact (val), HeaderButton (val), u56 (val), u55 (val), LineWidth (val)
    -- upvalues: LineColor (val), u141 (val), HeaderFrameHeight (val)
    local createElement_5, v1, v2
    local v3 = {}

    for i, v in ipairs(ChartHeaderNames) do
        createElement_5 = Roact.createElement
        v1 = {text = v, size = u56[i], pos = u55[i], sortfunction = a1}
        v3[v] = (createElement_5(HeaderButton, v1))
    end

    v3.upperHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v3.lowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, -LineWidth),
            BackgroundColor3 = LineColor,
        }
    )
    local v4 = #u141

    for i2 = 2, v4 do
        v2 = string.format("VerticalLine_%d", i2)
        v3[v2] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = u141[i2],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(0, a2, 0, HeaderFrameHeight)},
        v3
    )
end

local function constructEntry(a1, a2, a3)
    -- Line: 103
    -- upvalues: u141 (val), Roact (val), LineWidth (val), LineColor (val), CellLabel (val), u57 (val), u55 (val)
    -- upvalues: EntryFrameHeight (val)
    local v1
    local name = a1.name
    local actionInfo = a1.actionInfo
    local v2 = tostring(actionInfo.inputTypes[1])
    local v3 = "Developer"

    if actionInfo.isCore then
        v3 = "Core"
    end

    local v4 = {}
    local v5 = #u141

    for i = 2, v5 do
        v1 = string.format("line_%d", i)
        v4[v1] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = u141[i],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    v4[name] = (Roact.createElement(
        CellLabel,
        {text = v2, size = u57[1], pos = u55[1]}
    ))
    v4.priorityLevel = Roact.createElement(
        CellLabel,
        {text = actionInfo.priorityLevel, size = u57[2], pos = u55[2]}
    )
    v4.isCore = Roact.createElement(
        CellLabel,
        {text = v3, size = u57[3], pos = u55[3]}
    )
    v4.actionName = Roact.createElement(
        CellLabel,
        {text = name, size = u57[4], pos = u55[4]}
    )
    v4.inputTypes = Roact.createElement(
        CellLabel,
        {text = v2, size = u57[5], pos = u55[5]}
    )
    v4.lowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = LineColor,
        }
    )

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, a2, 0, EntryFrameHeight),
            LayoutOrder = a3,
        },
        v4
    )
end

function v4.init(a1, a2) -- Line: 172; upvalues: Roact (val)
    local v1 = a2.ActionBindingsData:getCurrentData()

    function a1.onSortChanged(a1_2) -- Line: 175; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.ActionBindingsData:getSortType() then
            a1:setState({reverseSort = not a1.state.reverseSort})
            return
        end

        a2.ActionBindingsData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.onCanvasPosChanged() -- Line: 189; upvalues: a1 (val)
        local CanvasPosition = a1.scrollingRef.current.CanvasPosition

        if a1.state.canvasPos ~= CanvasPosition then
            a1:setState({canvasPos = CanvasPosition})
        end
    end

    a1.scrollingRef = Roact.createRef()
    a1.state = {reverseSort = false, actionBindingEntries = v1}
end

function v4.willUpdate(a1) -- Line: 206
    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()
    end
end

function v4.didUpdate(a1) -- Line: 212
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        local AbsoluteSize = a1.scrollingRef.current.AbsoluteSize
        local absScrollSize = a1.state.absScrollSize

        if AbsoluteSize.X ~= absScrollSize.X or AbsoluteSize.Y ~= absScrollSize.Y then
            a1:setState({absScrollSize = AbsoluteSize})
        end
    end
end

function v4.didMount(a1) -- Line: 227
    a1.bindingsUpdated = (a1.props.ActionBindingsData:Signal()):Connect(function(a1_2)
        -- Line: 228
        -- upvalues: a1 (val)
        a1:setState({actionBindingEntries = a1_2})
    end)

    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v4.willUnmount(a1) -- Line: 245
    a1.bindingsUpdated:Disconnect()

    a1.bindingsUpdated = nil
    a1.canvasPosConnector:Disconnect()

    a1.canvasPosConnector = nil
end

function v4.render(a1)
    -- Line: 252
    -- upvalues: MinFrameWidth (val), Roact (val), EntryFrameHeight (val), constructEntry (val), LineColor (val)
    -- upvalues: constructHeader (val), HeaderFrameHeight (val), Constants (val)
    local v1 = {}
    local searchTerm = a1.props.searchTerm
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local actionBindingEntries = a1.state.actionBindingEntries
    local reverseSort = a1.state.reverseSort
    local canvasPos = a1.state.canvasPos
    local absScrollSize = a1.state.absScrollSize
    local v2 = absScrollSize and math.max(absScrollSize.X, MinFrameWidth) or MinFrameWidth
    local createElement = Roact.createElement
    local v3 = {
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v1.UIListLayout = createElement("UIListLayout", v3)
    local v4 = #actionBindingEntries
    local v5 = 0

    if absScrollSize and canvasPos then
        local v6, v7
        v3 = -1
        local v8 = 0
        local v9 = 0

        for i, v in ipairs(actionBindingEntries) do
            v6 = false

            if searchTerm then
                v6 = string.find((tostring(v.actionInfo.inputTypes[1])):lower(), searchTerm:lower())
                    ~= nil
                    or string.find(v.name:lower(), searchTerm:lower()) ~= nil
            end

            if not searchTerm or v6 then
                v7 = v5 + EntryFrameHeight

                if canvasPos.Y <= v7 then
                    if v8 < absScrollSize.Y then
                        v7 = reverseSort and v4 - i or i
                        v1[i] = (constructEntry(v, v2, v7 + 1))
                    end

                    if not (v3 < 0) then
                        v8 = v8 + EntryFrameHeight
                    else
                        v3 = v5
                    end

                    v9 = v9 + 1
                end

                v5 = v5 + EntryFrameHeight
            end
        end

        if v9 ~= 0 then
            v1.WindowingPadding = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v3)}
            )
        else
            v1.NoneFound = Roact.createElement(
                "TextLabel",
                {
                    Text = "No ActionBindings Found",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    TextColor3 = LineColor,
                }
            )
        end
    end

    local createElement_4 = Roact.createElement
    local v10 = {Header = constructHeader(a1.onSortChanged, v2)}
    local createElement_5 = Roact.createElement
    local v11 = {
        Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        CanvasSize = UDim2.new(0, v2, 0, v5),
        ScrollBarThickness = 6,
        BackgroundColor3 = Constants.Color.BaseGray,
        BackgroundTransparency = 1,
    }
    v11[Roact.Ref] = a1.scrollingRef
    v10.MainChart = createElement_5("ScrollingFrame", v11, v1)

    return createElement_4(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = size,
            LayoutOrder = layoutOrder,
        },
        v10
    )
end

return DataConsumer(v4, "ActionBindingsData")