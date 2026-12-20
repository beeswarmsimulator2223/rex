-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.NetworkView
-- Decompile time: 5.58 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local HeaderFrameHeight = Constants.NetworkFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.NetworkFormatting.EntryFrameHeight
local SummaryButtonHeight = Constants.NetworkFormatting.SummaryButtonHeight
local MinFrameWidth = Constants.NetworkFormatting.MinFrameWidth
local MainWindow = Constants.DefaultFontSize.MainWindow
local MainWindowHeader = Constants.Font.MainWindowHeader
local Components = script.Parent.Parent.Parent.Components
local BannerButton = require(Components.BannerButton)
local NetworkSummary = require(Components.Network.NetworkSummary)
local NetworkChart = require(Components.Network.NetworkChart)
local v1 = Roact.Component:extend("NetworkView")

function v1.init(a1, a2) -- Line: 22; upvalues: Roact (val)
    assert(a2.targetNetworkData, "Make sure the NetworkData is assigned for this NetworkView")

    local v1 = a2.targetNetworkData:getCurrentData()

    function a1.onSortChanged(a1_2) -- Line: 27; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.targetNetworkData:getSortType() then
            a1:setState({reverseSort = not a1.state.reverseSort})
            return
        end

        a2.targetNetworkData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.onSummaryButton(a1_2, a2) -- Line: 41; upvalues: a1 (val)
        a1:setState({summaryExpanded = not a1.state.summaryExpanded})
    end

    function a1.onDetailButton(a1_2, a2) -- Line: 47; upvalues: a1 (val)
        a1:setState({entriesExpanded = not a1.state.entriesExpanded})
    end

    a1.ref = Roact.createRef()
    a1.state = {
        summaryExpanded = true,
        entriesExpanded = true,
        indexOfEntryExpanded = 0,
        reverseSort = false,
        absWidth = 0,
        httpSummaryTable = v1.summaryTable,
        httpSummaryCount = v1.summaryCount,
        httpEntryList = v1.entryList,
    }
end

function v1.didUpdate(a1) -- Line: 67
    if a1.ref.current
        and a1.state.absWidth ~= a1.ref.current.AbsoluteSize.X then
        a1:setState({absWidth = a1.ref.current.AbsoluteSize.X})
    end
end

function v1.didMount(a1) -- Line: 77
    a1.httpEntryAddedConnector = (a1.props.targetNetworkData:Signal()):Connect(function(a1_2, a2, a3)
        -- Line: 79
        -- upvalues: a1 (val)
        a1:setState({httpSummaryTable = a1_2, httpSummaryCount = a2, httpEntryList = a3})
    end)

    if a1.ref.current then
        a1:setState({absWidth = a1.ref.current.AbsoluteSize.X})
    end
end

function v1.willUnmount(a1) -- Line: 94
    a1.httpEntryAddedConnector:Disconnect()

    a1.httpEntryAddedConnector = nil
end

function v1.render(a1)
    -- Line: 99
    -- upvalues: MinFrameWidth (val), SummaryButtonHeight (val), EntryFrameHeight (val), HeaderFrameHeight (val)
    -- upvalues: Roact (val), BannerButton (val), Constants (val), MainWindow (val), MainWindowHeader (val)
    -- upvalues: NetworkSummary (val), NetworkChart (val)
    local layoutOrder = a1.props.layoutOrder
    local searchTerm = a1.props.searchTerm
    local size = a1.props.size
    local summaryExpanded = a1.state.summaryExpanded
    local entriesExpanded = a1.state.entriesExpanded
    local reverseSort = a1.state.reverseSort
    local httpSummaryTable = a1.state.httpSummaryTable
    local httpEntryList = a1.state.httpEntryList
    local httpSummaryCount = a1.state.httpSummaryCount
    local v1 = math.max(MinFrameWidth, a1.state.absWidth)
    local v2 = SummaryButtonHeight * 2

    if summaryExpanded then
        v2 = v2 + httpSummaryCount * EntryFrameHeight + HeaderFrameHeight
    end

    local v3 = math.max(0, if not a1.ref.current then size.Y.Offset - v2 else a1.ref.current.AbsoluteSize.Y - v2)
    local createElement = Roact.createElement
    local v4 = {Size = size, BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = layoutOrder}
    v4[Roact.Ref] = a1.ref

    return createElement(
        "Frame",
        v4,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            SummaryButton = Roact.createElement(
                BannerButton,
                {
                    layoutOrder = 1,
                    size = UDim2.new(1, 0, 0, SummaryButtonHeight),
                    pos = UDim2.new(),
                    isExpanded = summaryExpanded,
                    onButtonPress = a1.onSummaryButton,
                },
                {
                    Text = Roact.createElement(
                        "TextLabel",
                        {
                            Text = "Summary",
                            BackgroundTransparency = 1,
                            TextColor3 = Constants.Color.Text,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextSize = MainWindow,
                            Font = MainWindowHeader,
                            Size = UDim2.new(1, -30, 0, SummaryButtonHeight),
                            Position = UDim2.new(0, 30, 0, 0),
                        }
                    ),
                }
            ),
            Summary = summaryExpanded
                and Roact.createElement(
                    NetworkSummary,
                    {layoutOrder = 2, width = v1, httpSummaryTable = httpSummaryTable}
                ),
            DetailsButton = Roact.createElement(
                BannerButton,
                {
                    layoutOrder = 3,
                    size = UDim2.new(1, 0, 0, SummaryButtonHeight),
                    pos = UDim2.new(),
                    isExpanded = entriesExpanded,
                    onButtonPress = a1.onDetailButton,
                },
                {
                    Text = Roact.createElement(
                        "TextLabel",
                        {
                            Text = "Details",
                            BackgroundTransparency = 1,
                            TextColor3 = Constants.Color.Text,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextSize = MainWindow,
                            Font = MainWindowHeader,
                            Size = UDim2.new(1, -30, 0, SummaryButtonHeight),
                            Position = UDim2.new(0, 30, 0, 0),
                        }
                    ),
                }
            ),
            Entries = entriesExpanded
                and Roact.createElement(
                    NetworkChart,
                    {
                        layoutOrder = 4,
                        httpEntryList = httpEntryList,
                        chartHeight = v3,
                        width = v1,
                        searchTerm = searchTerm,
                        reverseSort = reverseSort,
                        onSortChanged = a1.onSortChanged,
                    }
                ),
        }
    )
end

return v1