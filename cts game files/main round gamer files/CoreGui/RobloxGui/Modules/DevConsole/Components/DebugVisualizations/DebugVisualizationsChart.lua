-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.DebugVisualizations.DebugVisualizationsChart
-- Decompile time: 21.12 ms

local Scale, TextService, new_6, v1
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol
local Components = script.Parent.Parent.Parent.Components
local BannerButton = require(Components.BannerButton)
local BoxButton = require(Components.BoxButton)
local CellCheckbox = require(Components.CellCheckbox)
local CellLabel = require(Components.CellLabel)
local DataConsumer = require(Components.DataConsumer)
local DropDown = require(Components.DropDown)
local HeaderButton = require(Components.HeaderButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local GeneralFormatting = Constants.GeneralFormatting
local LineWidth = GeneralFormatting.LineWidth
local LineColor = GeneralFormatting.LineColor
local DebugVisualizationsFormatting = Constants.DebugVisualizationsFormatting
local ChartHeaderNames = DebugVisualizationsFormatting.ChartHeaderNames
local ChartCellWidths = DebugVisualizationsFormatting.ChartCellWidths
local HeaderFrameHeight = DebugVisualizationsFormatting.HeaderFrameHeight
local EntryFrameHeight = DebugVisualizationsFormatting.EntryFrameHeight
local CellPadding = DebugVisualizationsFormatting.CellPadding
local MinFrameWidth = DebugVisualizationsFormatting.MinFrameWidth
local LearnMoreWidth = DebugVisualizationsFormatting.LearnMoreWidth
local MainWindow = Constants.DefaultFontSize.MainWindow
local MainWindow_2 = Constants.Font.MainWindow
local u68 = game:DefineFastFlag("SlimDevConsole2", false)

if not u68 then
    TextService = nil
else
    TextService = game:GetService("TextService")

    if not TextService then
        TextService = nil
    end
end

local function getDescriptionWidth(a1, a2) -- Line: 37; upvalues: LearnMoreWidth (val), CellPadding (val)
    if a2 ~= nil then
        return a1 - LearnMoreWidth - CellPadding * 2
    end

    return a1 - CellPadding * 2
end

local function getDescriptionHeight(a1, a2)
    -- Line: 43
    -- upvalues: TextService (val), MainWindow (val), MainWindow_2 (val), EntryFrameHeight (val)
    return (math.max((TextService:GetTextSize(a1, MainWindow, MainWindow_2, (Vector2.new(a2, (1 / 0))))).Y, EntryFrameHeight))
end

local v2 = 0

for i, v in ipairs(ChartCellWidths) do
    v2 = v2 + v
end

local u105 = {}
local u106 = {}
local u107 = {}
local v3 = -v2 / 2

table.insert(u105, (UDim2.fromOffset(CellPadding, 0)))
table.insert(u106, (UDim2.new(0.5, v3 - CellPadding, 0, HeaderFrameHeight)))
table.insert(u107, (UDim2.new(0.5, v3 - CellPadding, 0, EntryFrameHeight)))

for i2, i3 in ipairs(ChartCellWidths) do
    table.insert(u105, (UDim2.new(0.5, v3 + CellPadding, 0, 0)))
    table.insert(u106, (UDim2.fromOffset(i3 - CellPadding, HeaderFrameHeight)))
    table.insert(u107, (UDim2.fromOffset(i3 - CellPadding, EntryFrameHeight)))

    v3 = v3 + i3
end

table.insert(u105, (UDim2.new(0.5, v3 + CellPadding, 0, 0)))
table.insert(u106, (UDim2.new(0.5, -v2 / 2 - CellPadding, 0, HeaderFrameHeight)))
table.insert(u107, (UDim2.new(0.5, -v2 / 2 - CellPadding, 0, EntryFrameHeight)))
assert(#ChartCellWidths == 2, "DebugVisualizationsChart expected DebugVisualizationsFormatting CELL_WIDTHS to have a length of 2")
assert(#u105 == 4, "DebugVisualizationsChart expected cellOffset to have length " .. 4)
assert(#u106 == 4, "DebugVisualizationsChart expected headerCellSize to have length " .. 4)
assert(#u107 == 4, "DebugVisualizationsChart expected entryCellSize to have length " .. 4)

local u230 = {}

for i4, j in ipairs(u105) do
    new_6 = UDim2.new
    Scale = j.X.Scale
    v1 = j.X.Offset - CellPadding
    u230[i4] = (new_6(Scale, v1, j.Y.Scale, j.Y.Offset))
end

local v4 = Roact.Component:extend("DebugVisualizationsChart")

local function constructHeader(a1, a2)
    -- Line: 106
    -- upvalues: ChartHeaderNames (val), Roact (val), HeaderButton (val), u106 (val), u105 (val), LineWidth (val)
    -- upvalues: LineColor (val), u230 (val), HeaderFrameHeight (val)
    local createElement_5, v1, v2
    local v3 = {}

    for i, v in ipairs(ChartHeaderNames) do
        createElement_5 = Roact.createElement
        v1 = {text = v, size = u106[i], pos = u105[i], sortfunction = a1}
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
    local v4 = #u230

    for i2 = 2, v4 do
        v2 = string.format("VerticalLine_%d", i2)
        v3[v2] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = u230[i2],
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

local function constructEntry(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 148
    -- upvalues: u230 (val), Roact (val), LineWidth (val), LineColor (val), CellLabel (val), u107 (val), u105 (val)
    -- upvalues: u68 (val), DropDown (val), CellPadding (val), EntryFrameHeight (val), CellCheckbox (val)
    -- upvalues: LearnMoreWidth (val), BannerButton (val), BoxButton (val)
    local v1, v2
    local name = a1.name
    local settingInfo = a1.settingInfo
    local u12 = tostring(settingInfo.Name)
    local v3 = {}
    local v4 = #u230

    for i = 2, v4 do
        v2 = string.format("line_%d", i)
        v3[v2] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 1, 0),
                Position = u230[i],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    v3[name] = (Roact.createElement(
        CellLabel,
        {text = u12, size = u107[1], pos = u105[1]}
    ))

    if not u68 or settingInfo.Kind ~= "Dropdown" then
        v3.checkbox = Roact.createElement(
            CellCheckbox,
            {
                name = u12,
                isSelected = settingInfo.Value,
                size = u107[2],
                pos = u105[2],
                OnCheckboxClicked = a1.valueChangeCallback,
            }
        )
    else
        local EnumItems = settingInfo.EnumItems
        v1 = 1

        for i2, v in ipairs(EnumItems) do
            if v == settingInfo.Value then
                v1 = i2
                break
            end
        end

        v3.checkbox = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = u107[2], Position = u105[2]},
            {
                DropDown = Roact.createElement(
                    DropDown,
                    {
                        buttonSize = UDim2.new(1, -CellPadding, 0, EntryFrameHeight - 8),
                        position = UDim2.new(0, 0, 0, 4),
                        dropDownList = settingInfo.DropDownList,
                        selectedIndex = v1,
                        onSelection = function(a1_2) -- Line: 193; upvalues: a1 (val), u12 (val), EnumItems (val)
                            a1.valueChangeCallback(u12, EnumItems[a1_2])
                        end,
                    }
                ),
            }
        )
    end

    v3.visualType = Roact.createElement(
        CellLabel,
        {text = settingInfo.Type, size = u107[3], pos = u105[3]}
    )
    v3.tags = Roact.createElement(
        CellLabel,
        {text = tostring(settingInfo.Tagstring), size = u107[4], pos = u105[4]}
    )
    local createElement_8 = Roact.createElement
    local v5 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, LineWidth),
        Position = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = LineColor,
    }
    v3.lowerHorizontalLine = createElement_8("Frame", v5)
    local LearnMoreUrl = nil

    if not u68 then
        v1 = true
        v5 = UDim2.new(0, a2 - LearnMoreWidth - CellPadding * 2, 0, EntryFrameHeight)
    else
        LearnMoreUrl = settingInfo.LearnMoreUrl
        v1 = LearnMoreUrl ~= nil
        v5 = UDim2.new(0, if LearnMoreUrl == nil then a2 - CellPadding * 2 else a2 - LearnMoreWidth - CellPadding * 2, 0, a4)
    end

    local createElement_9 = Roact.createElement
    local v6 = {BackgroundTransparency = 1, Size = UDim2.new(0, a2, 0, a3), LayoutOrder = a5}
    local v7 = {}
    local createElement_10 = Roact.createElement
    local v8 = {
        size = UDim2.new(1, 0, 0, EntryFrameHeight),
        pos = UDim2.new(),
        isExpanded = a6,
        onButtonPress = a7(name),
    }
    v7.Button = createElement_10(BannerButton, v8, v3)
    v7.DescriptionText = a6
        and Roact.createElement(
            CellLabel,
            {
                pos = UDim2.new(0, CellPadding, 0, EntryFrameHeight + CellPadding),
                size = v5,
                text = tostring(settingInfo.Description),
            }
        )
    local v9 = a6

    if v9 then
        v9 = v1

        if v9 then
            local createElement_12 = Roact.createElement
            v8 = {
                text = "Learn More",
                size = UDim2.new(0, LearnMoreWidth, 0, EntryFrameHeight),
                pos = UDim2.new(0, a2 - LearnMoreWidth - CellPadding, 0, EntryFrameHeight + CellPadding),
            }
            local v10 = if not u68 then a8(name) else a8(name, LearnMoreUrl)
            v8.onClicked = v10
            v9 = createElement_12(BoxButton, v8)
        end
    end

    v7.LearnMoreButton = v9

    return createElement_9("Frame", v6, v7)
end

function populateEntries(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 269
    -- upvalues: Roact (val), EntryFrameHeight (val), u68 (val), LearnMoreWidth (val), CellPadding (val)
    -- upvalues: TextService (val), MainWindow (val), MainWindow_2 (val), constructEntry (val), LineColor (val)
    local v1 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v2 = {}

    for k, v in pairs(a2) do
        if v then
            table.insert(v2, k)
        end
    end

    local v3 = #a3
    local v4 = 0

    if a6 and a5 then
        local v5, v6, v7, v8, v9
        local v10 = -1
        local v11 = 0
        local v12 = 0
        local v13, v14, v15, v16, v17, v18, v19, v20 = a1, a8, a7, a5, a6, a4, a9, a10

        for i, i2 in ipairs(a3) do
            v5 = false

            if v13 then
                v5 = string.find((tostring(i2.settingInfo.Name)):lower(), v13:lower())
                    ~= nil
                    or string.find(i2.name:lower(), v13:lower()) ~= nil
            end

            if #v2 > 0 then
                v6 = false

                for k2, j in pairs(v2) do
                    if table.find(i2.settingInfo.Tags, j) ~= nil then
                        v6 = true
                        break
                    end
                end

                if v13 then
                    v5 = v5 and v6
                else
                    v13 = true
                    v5 = v6
                end
            end

            if not v13 or v5 then
                v6 = v14 == i2.name

                if not u68 then
                    v7 = v6 and EntryFrameHeight * 2 + CellPadding * 2 or EntryFrameHeight
                elseif not v6 then
                    v7 = EntryFrameHeight
                else
                    v9 = if i2.settingInfo.LearnMoreUrl == nil then
                        v15 - CellPadding * 2
                    else
                        v15 - LearnMoreWidth - CellPadding * 2
                    v7 = EntryFrameHeight
                        + (math.max((TextService:GetTextSize(tostring(i2.settingInfo.Description), MainWindow, MainWindow_2, (Vector2.new(v9, (1 / 0))))).Y, EntryFrameHeight))
                        + CellPadding * 2
                end

                v8 = v4 + EntryFrameHeight

                if v16.Y <= v8 then
                    if v11 < v17.Y then
                        v8 = v18 and v3 - i or i
                        v1[i] = (constructEntry(i2, v15, v7, EntryFrameHeight, v8 + 1, v6, v19, v20))
                    end

                    if not (v10 < 0) then
                        v11 = v11 + EntryFrameHeight
                    else
                        v10 = v4
                    end

                    v12 = v12 + 1
                end

                v4 = v4 + v7
            end
        end

        if v12 ~= 0 then
            v1.WindowingPadding = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, v10)}
            )
        else
            v1.NoneFound = Roact.createElement(
                "TextLabel",
                {
                    Text = "No DebugVisualizations Found",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = LineColor,
                }
            )
        end
    end

    return v1, v4
end

function v4.init(a1, a2) -- Line: 393; upvalues: LinkingProtocol (val), u68 (val), Roact (val)
    local v1 = a2.DebugVisualizationsData:getCurrentData()

    function a1.getOnButtonPress(a1_2) -- Line: 396; upvalues: a1 (val)
        return function(a1_3, a2) -- Line: 397; upvalues: a1 (upval), a1_2 (val)
            local v1 = a1
            local v2 = {}
            local v3 = false

            if a1.state.expandedEntry ~= a1_2 then
                v3 = a1_2
            end

            v2.expandedEntry = v3
            v1:setState(v2)
        end
    end

    function a1.getLearnMorePress(a1, a2) -- Line: 404; upvalues: LinkingProtocol (upval), u68 (upval)
        return function(a1_2, a2_2) -- Line: 405; upvalues: LinkingProtocol (upval), u68 (upval), a2 (val), a1 (val)
            LinkingProtocol.default:openURL(if not u68 then "https://create.roblox.com/docs/reference/engine/classes/PhysicsSettings#" .. a1 else a2)
        end
    end

    function a1.onSortChanged(a1_2) -- Line: 413; upvalues: a2 (val), a1 (val)
        if a1_2 == a2.DebugVisualizationsData:getSortType() then
            a1:setState(function(a1) -- Line: 416
                return {reverseSort = not a1.reverseSort}
            end)
            return
        end

        a2.DebugVisualizationsData:setSortType(a1_2)
        a1:setState({reverseSort = false})
    end

    function a1.onCanvasPosChanged() -- Line: 430; upvalues: a1 (val)
        a1:setState({canvasPos = a1.scrollingRef.current.CanvasPosition})
    end

    a1.scrollingRef = Roact.createRef()
    a1.state = {reverseSort = false, visualizationEntries = v1}
end

function v4.didUpdate(a1) -- Line: 446
    if a1.scrollingRef.current then
        local AbsoluteSize = a1.scrollingRef.current.AbsoluteSize

        if AbsoluteSize ~= a1.state.absScrollSize then
            a1:setState({absScrollSize = AbsoluteSize})
        end
    end
end

function v4.didMount(a1) -- Line: 458
    a1.visualizationsUpdated = (a1.props.DebugVisualizationsData:Signal()):Connect(function(a1_2)
        -- Line: 459
        -- upvalues: a1 (val)
        a1:setState({visualizationEntries = a1_2})
    end)

    if a1.scrollingRef.current then
        a1.canvasPosConnector = (a1.scrollingRef.current:GetPropertyChangedSignal("CanvasPosition")):Connect(a1.onCanvasPosChanged)
        a1:setState({
            absScrollSize = a1.scrollingRef.current.AbsoluteSize,
            canvasPos = a1.scrollingRef.current.CanvasPosition,
        })
    end
end

function v4.willUnmount(a1) -- Line: 476
    a1.visualizationsUpdated:Disconnect()

    a1.visualizationsUpdated = nil
    a1.canvasPosConnector:Disconnect()

    a1.canvasPosConnector = nil
end

function v4.render(a1)
    -- Line: 483
    -- upvalues: MinFrameWidth (val), Roact (val), constructHeader (val), HeaderFrameHeight (val), Constants (val)
    local absScrollSize = a1.state.absScrollSize
    local v1 = absScrollSize and math.max(absScrollSize.X, MinFrameWidth) or MinFrameWidth
    local v2, v3 = populateEntries(a1.props.searchTerm, a1.props.typeFilters, a1.state.visualizationEntries, a1.state.reverseSort, a1.state.canvasPos, absScrollSize, v1, a1.state.expandedEntry, a1.getOnButtonPress, a1.getLearnMorePress)
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local createElement = Roact.createElement
    local v4 = {Header = constructHeader(a1.onSortChanged, v1)}
    local createElement_2 = Roact.createElement
    local v5 = {
        Position = UDim2.fromOffset(0, HeaderFrameHeight),
        Size = UDim2.new(1, 0, 1, -HeaderFrameHeight),
        CanvasSize = UDim2.fromOffset(v1, v3),
        ScrollBarThickness = 6,
        BackgroundColor3 = Constants.Color.BaseGray,
        BackgroundTransparency = 1,
    }
    v5[Roact.Ref] = a1.scrollingRef
    v4.MainChart = createElement_2("ScrollingFrame", v5, v2)

    return createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = size,
            LayoutOrder = layoutOrder,
        },
        v4
    )
end

return DataConsumer(v4, "DebugVisualizationsData")