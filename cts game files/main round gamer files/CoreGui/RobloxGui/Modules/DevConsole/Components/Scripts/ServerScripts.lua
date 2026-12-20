-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Scripts.ServerScripts
-- Decompile time: 10.76 ms

local Scale, new, new_3, new_4, v1, v2
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(script.Parent.Parent.Parent.Components.DataConsumer)
local HeaderButton = require(Components.HeaderButton)
local ServerScriptsEntry = require(script.Parent.ServerScriptsEntry)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ChartCellWidths = Constants.ServerScriptsFormatting.ChartCellWidths
local ChartHeaderNames = Constants.ServerScriptsFormatting.ChartHeaderNames
local HeaderFrameHeight = Constants.ServerScriptsFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.ServerScriptsFormatting.EntryFrameHeight
local CellPadding = Constants.ServerScriptsFormatting.CellPadding
local LineGraphHeight = Constants.GeneralFormatting.LineGraphHeight
local NoResultSearchStr = Constants.GeneralFormatting.NoResultSearchStr
local u55 = {}
local u56 = {}
local u57 = {}
local v3 = 0

for i, v in ipairs(ChartCellWidths) do
    table.insert(u55, (UDim2.new(v3, CellPadding, 0, 0)))

    new_3 = UDim2.new
    v2 = -CellPadding

    table.insert(u56, (new_3(v, v2, 0, HeaderFrameHeight)))

    new_4 = UDim2.new
    v2 = -CellPadding

    table.insert(u57, (new_4(v, v2, 0, EntryFrameHeight)))

    v3 = v3 + v
end

local u71 = {}

for i2, i3 in ipairs(u55) do
    new = UDim2.new
    Scale = i3.X.Scale
    v1 = i3.X.Offset - CellPadding
    u71[i2] = (new(Scale, v1, i3.Y.Scale, i3.Y.Offset))
end

local v4 = Roact.Component:extend("ServerScripts")

local function constructHeader(a1)
    -- Line: 45
    -- upvalues: ChartHeaderNames (val), Roact (val), HeaderButton (val), u56 (val), u55 (val), LineWidth (val)
    -- upvalues: LineColor (val), u71 (val), HeaderFrameHeight (val)
    local v1
    local v2 = {}
    local v3 = #ChartHeaderNames

    for i = 1, v3 do
        v1 = ChartHeaderNames[i]
        v2[v1] = (Roact.createElement(
            HeaderButton,
            {
                text = ChartHeaderNames[i],
                size = u56[i],
                pos = u55[i],
                sortfunction = a1,
            }
        ))
    end

    v2.upperHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = LineColor,
        }
    )
    v2.verticalLine1 = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, LineWidth, 1, 0),
            Position = u71[2],
            BackgroundColor3 = LineColor,
        }
    )
    v2.verticalLine2 = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, LineWidth, 1, 0),
            Position = u71[3],
            BackgroundColor3 = LineColor,
        }
    )
    v2.lowerHorizontalLine = Roact.createElement(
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
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, HeaderFrameHeight)},
        v2
    )
end

local function getX(a1) -- Line: 91
    return a1.time
end

local function getActivity(a1) -- Line: 95
    return a1.data[1]
end

local function getRate(a1) -- Line: 99
    return a1.data[2]
end

local function formatScriptsData(a1) -- Line: 103
    return string.format("%.3f", a1)
end

function v4.init(a1, a2) -- Line: 107; upvalues: Roact (val)
    local v1 = a2.ServerScriptsData:getCurrentData()

    function a1.onSortChanged(a1_2) -- Line: 110; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.ServerScriptsData:getSortType() then
            a1:setState({reverseSort = not a1.state.reverseSort})
            return
        end

        a2.ServerScriptsData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.getOnButtonPress(a1_2) -- Line: 124; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 125; upvalues: a1 (upval), a1_2 (val)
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

    function a1.onCanvasPosChanged() -- Line: 132; upvalues: a1 (val)
        local CanvasPosition = a1.scrollingRef.current.CanvasPosition

        if a1.state.canvasPos ~= CanvasPosition then
            a1:setState({
                absScrollSize = a1.scrollingRef.current.AbsoluteSize,
                canvasPos = CanvasPosition,
            })
        end
    end

    a1.scrollingRef = Roact.createRef()
    a1.state = {serverScriptsData = v1}
end

function v4.willUpdate(a1) -- Line: 150
    if a1.canvasPosConnector then
        a1.canvasPosConnector:Disconnect()
    end
end

function v4.didUpdate(a1) -- Line: 156
    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
    end
end

function v4.didMount(a1) -- Line: 163
    a1.statsConnector = (a1.props.ServerScriptsData:Signal()):Connect(function(a1_2) -- Line: 164; upvalues: a1 (val)
        a1:setState({serverScriptsData = a1_2})
    end)

    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v4.willUnmount(a1) -- Line: 181
    a1.statsConnector:Disconnect()

    a1.statsConnector = nil
end

function v4.render(a1)
    -- Line: 186
    -- upvalues: Roact (val), Constants (val), EntryFrameHeight (val), LineGraphHeight (val), ServerScriptsEntry (val)
    -- upvalues: u57 (val), u55 (val), u71 (val), formatScriptsData (val), getX (val), getActivity (val), getRate (val)
    -- upvalues: NoResultSearchStr (val), constructHeader (val), HeaderFrameHeight (val)
    local searchTerm = a1.props.searchTerm
    local scriptFilters = a1.props.scriptFilters
    local layoutOrder = a1.props.layoutOrder
    local size = a1.props.size
    local serverScriptsData = a1.state.serverScriptsData
    local reverseSort = a1.state.reverseSort
    local absScrollSize = a1.state.absScrollSize
    local canvasPos = a1.state.canvasPos
    local v1 = {}
    local v2 = #serverScriptsData

    if v2 == 0 then
        return Roact.createElement(
            "TextLabel",
            {
                Text = "Awaiting Server Scripts Information.",
                BackgroundTransparency = 1,
                Size = size,
                Position = UDim2.new(0, 0, 0, 0),
                TextColor3 = Constants.Color.Text,
                LayoutOrder = layoutOrder,
            }
        )
    end

    local v3 = 0
    local v4 = -1
    local v5 = 0
    local v6 = 0

    if canvasPos and absScrollSize then
        local Active, ActiveBox, Inactive, createElement_4, v7, v8, v9, v10, v11, v12

        for k, v in pairs(serverScriptsData) do
            if not searchTerm or string.find(v.name:lower(), searchTerm:lower()) ~= nil then
                v6 = v6 + 1
                v7 = true
                Active = scriptFilters.Active
                Inactive = scriptFilters.Inactive
                v8 = v.dataStats.dataSet:back()

                if Active ~= Inactive then
                    if not (0 < v8.data[1]) then
                        if v8.data[1] == 0 and Active then
                            v7 = false
                        end
                    elseif Inactive or v8.data[1] == 0 and Active then
                        v7 = false
                    end
                end

                if v7 then
                    v10 = a1.state.expandIndex == v.name
                        and EntryFrameHeight + 2 * LineGraphHeight
                        or EntryFrameHeight

                    if canvasPos.Y <= v3 + v10 then
                        if v5 < absScrollSize.Y then
                            ActiveBox = 0 < v8.data[1] and Constants.Color.ActiveBox
                                or Constants.Color.InactiveBox
                            v11 = reverseSort and v2 - k or k
                            createElement_4 = Roact.createElement
                            v12 = {
                                scriptData = v,
                                frameHeight = v10,
                                showGraph = v9,
                                layoutOrder = v11,
                                activityBoxColor = ActiveBox,
                                entryCellSize = u57,
                                cellOffset = u55,
                                verticalOffsets = u71,
                                onButtonPress = a1.getOnButtonPress(v.name),
                                formatScriptsData = formatScriptsData,
                                getX = getX,
                                getActivity = getActivity,
                                getRate = getRate,
                                stringFormatY = formatScriptsData,
                            }
                            v1[k] = (createElement_4(ServerScriptsEntry, v12))
                        end

                        if not (v4 < 0) then
                            v5 = v5 + v10
                        else
                            v4 = v3
                        end
                    end

                    v3 = v3 + v10
                end
            end
        end

        if not (v6 > 0) then
            v1.emptySearch = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Size = size,
                    Text = string.format(NoResultSearchStr, searchTerm),
                    TextColor3 = Constants.Color.Text,
                }
            )
        else
            v1.WindowingPadding = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v4)}
            )
        end
    end

    v1.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_6 = Roact.createElement
    local v13 = {Header = constructHeader(a1.onSortChanged)}
    local createElement_7 = Roact.createElement
    local v14 = {
        Position = UDim2.new(0, 0, 0, HeaderFrameHeight),
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        BackgroundTransparency = 1,
        VerticalScrollBarInset = 1,
        ScrollBarThickness = 5,
        CanvasSize = UDim2.new(1, 0, 0, v3),
    }
    v14[Roact.Ref] = a1.scrollingRef
    v13.Entries = createElement_7("ScrollingFrame", v14, v1)

    return createElement_6(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        v13
    )
end

return DataConsumer(v4, "ServerScriptsData")