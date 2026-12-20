-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.NetworkChart
-- Decompile time: 11.61 ms

local Scale, new_4, v1
local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local ChartHeaderNames = Constants.NetworkFormatting.ChartHeaderNames
local ChartCellWidths = Constants.NetworkFormatting.ChartCellWidths
local CellPadding = Constants.NetworkFormatting.CellPadding
local HeaderFrameHeight = Constants.NetworkFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.NetworkFormatting.EntryFrameHeight
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local MainWindow = Constants.DefaultFontSize.MainWindow
local MainWindow_2 = Constants.Font.MainWindow
local ResponseStrHeight = Constants.NetworkFormatting.ResponseStrHeight
local ResponseWidthRatio = Constants.NetworkFormatting.ResponseWidthRatio
local Components = script.Parent.Parent.Parent.Components
local HeaderButton = require(Components.HeaderButton)
local NetworkChartEntry = require(script.Parent.NetworkChartEntry)
local v2 = 0

for k, v in pairs(ChartCellWidths) do
    v2 = v2 + v
end

local v3 = 0
local u70 = {}
local u71 = {}
local u72 = {}

for i, i2 in ipairs(ChartCellWidths) do
    table.insert(u70, (UDim2.new(0, v3 + CellPadding, 0, 0)))
    table.insert(u71, (UDim2.new(0, i2 - CellPadding, 0, HeaderFrameHeight)))
    table.insert(u72, (UDim2.new(0, i2 - CellPadding, 0, EntryFrameHeight)))

    v3 = v3 + i2
end

table.insert(u70, (UDim2.new(0, v3 + CellPadding, 0, 0)))
table.insert(u71, (UDim2.new(1, -v2 - CellPadding, 0, HeaderFrameHeight)))
table.insert(u72, (UDim2.new(1, -v2 - CellPadding, 0, EntryFrameHeight)))

local u123 = {}

for i3, j in ipairs(u70) do
    new_4 = UDim2.new
    Scale = j.X.Scale
    v1 = j.X.Offset - CellPadding
    u123[i3] = (new_4(Scale, v1, j.Y.Scale, j.Y.Offset))
end

local v4 = Roact.Component:extend("NetworkChart")

function v4.init(a1) -- Line: 57; upvalues: Roact (val)
    function a1.getOnExpandEntry(a1_2) -- Line: 58; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 59; upvalues: a1 (upval), a1_2 (val)
            local v1 = a1
            local v2 = {}
            local v3 = false

            if a1.state.expandIndex ~= a1_2 then
                v3 = a1_2
            end

            v2.expandIndex = v3
            v1:setState(v2)
        end
    end

    function a1.onCanvasPosChanged() -- Line: 66; upvalues: a1 (val)
        local CanvasPosition = a1.scrollingRef.current.CanvasPosition

        if a1.state.canvasPos ~= CanvasPosition then
            a1:setState({
                absScrollSize = a1.scrollingRef.current.AbsoluteSize,
                canvasPos = CanvasPosition,
            })
        end
    end

    a1.ref = Roact.createRef()
    a1.scrollingRef = Roact.createRef()
    a1.state = {expandIndex = false}
end

function v4.willUpdate(a1) -- Line: 84
    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()
    end
end

function v4.didUpdate(a1) -- Line: 90
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        local AbsoluteSize = a1.scrollingRef.current.AbsoluteSize

        if a1.state.absScrollSize ~= AbsoluteSize then
            a1:setState({absScrollSize = AbsoluteSize})
        end
    end
end

function v4.didMount(a1) -- Line: 104
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v4.render(a1)
    -- Line: 116
    -- upvalues: ChartHeaderNames (val), Roact (val), HeaderButton (val), u71 (val), u70 (val), u123 (val)
    -- upvalues: LineWidth (val), HeaderFrameHeight (val), LineColor (val), EntryFrameHeight (val)
    -- upvalues: ResponseStrHeight (val), ResponseWidthRatio (val), TextService (val), MainWindow (val)
    -- upvalues: MainWindow_2 (val), NetworkChartEntry (val), u72 (val), Constants (val)
    local createElement_11, v1, v2, v3, v4
    local httpEntryList = a1.props.httpEntryList or {}
    local chartHeight = a1.props.chartHeight
    local width = a1.props.width
    local searchTerm = a1.props.searchTerm
    local layoutOrder = a1.props.layoutOrder
    local reverseSort = a1.props.reverseSort
    local onSortChanged = a1.props.onSortChanged
    local expandIndex = a1.state.expandIndex
    local absScrollSize = a1.state.absScrollSize
    local canvasPos = a1.state.canvasPos
    local v5 = {}

    for i, v in ipairs(ChartHeaderNames) do
        createElement_11 = Roact.createElement
        v3 = {text = v, size = u71[i], pos = u70[i], sortfunction = onSortChanged}
        v5[v] = (createElement_11(HeaderButton, v3))
    end

    local v6 = #u123

    for i2 = 2, v6 do
        v2 = string.format("VerticalLine_%d", i2)
        v5[v2] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 0, HeaderFrameHeight),
                Position = u123[i2],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    v6 = {}
    local v7 = 0
    local v8 = -1
    v2 = 0
    local v9 = #httpEntryList
    local v10 = 0
    v6.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )

    if not canvasPos or not absScrollSize then
        v1 = a1
    else
        local createElement_4, v11, v12, v13, v14, v15
        v1 = a1

        for i3, j in ipairs(httpEntryList) do
            v11 = true

            if searchTerm ~= "" then
                v4 = true

                if string.find(j.RequestType:lower(), searchTerm:lower()) == nil then
                    v4 = string.find(j.Url:lower(), searchTerm:lower()) ~= nil
                end

                v11 = v4
            end

            if j.RequestType ~= "Default" and v11 then
                v10 = v10 + 1
                v4 = expandIndex == j.Num
                v12 = EntryFrameHeight
                v13 = 0

                if v4 then
                    v12 = v12 + ResponseStrHeight

                    if v1.ref.current then
                        v14 = Vector2.new(v1.ref.current.AbsoluteSize.X * ResponseWidthRatio, 100000000)
                        v13 = ResponseStrHeight
                            + (TextService:GetTextSize(j.Response, MainWindow, MainWindow_2, v14)).Y
                        v12 = v12 + v13
                    end
                end

                v14 = v7 + v12

                if canvasPos.Y <= v14 then
                    if v2 < absScrollSize.Y then
                        v14 = reverseSort and v9 - i3 or i3
                        createElement_4 = Roact.createElement
                        v15 = {
                            size = UDim2.new(1, 0, 0, v12),
                            entry = j,
                            entryCellSize = u72,
                            cellOffset = u70,
                            verticalOffsets = u123,
                            showResponse = v4,
                            responseBodyHeight = v13,
                            layoutOrder = v14 + 1,
                            onButtonPress = v1.getOnExpandEntry(j.Num),
                        }
                        v6[i3] = (createElement_4(NetworkChartEntry, v15))
                    end

                    if not (v8 < 0) then
                        v2 = v2 + v12
                    else
                        v8 = v7
                    end
                end

                v7 = v7 + v12
            end
        end

        if v10 > 0 then
            v6.WindowingPadding = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v8)}
            )
        end
    end

    if v9 == 0 or v10 == 0 then
        v6["NONE FOUND"] = Roact.createElement(
            "TextLabel",
            {
                Text = "No Network Entries Found",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, chartHeight),
                TextColor3 = Constants.Color.Text,
            }
        )
    end

    local createElement_6 = Roact.createElement
    local v16 = {
        Size = UDim2.new(1, 0, 0, chartHeight),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        LayoutOrder = layoutOrder,
    }
    v16[Roact.Ref] = v1.ref
    local v17 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        Header = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
            },
            v5
        ),
        HorizontalLine_1 = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, LineWidth),
                BackgroundColor3 = LineColor,
            }
        ),
    }
    local createElement_10 = Roact.createElement
    v4 = {
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        CanvasSize = UDim2.new(0, width, 0, v7),
        ScrollBarThickness = 6,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
    }
    v4[Roact.Ref] = v1.scrollingRef
    v17.scrollingFrameEntries = createElement_10("ScrollingFrame", v4, v6)

    return createElement_6("Frame", v16, v17)
end

return v4