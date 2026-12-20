-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapView
-- Decompile time: 40.18 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)

require(CorePackages.Packages.React)

local Foundation = require(CorePackages.Packages.Foundation)
local LuauHeapHelpContainer = require(script.Parent.LuauHeapHelp.LuauHeapHelpContainer)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Components = script.Parent.Parent.Parent.Components
local HeaderButton = require(Components.HeaderButton)
local BannerButton = require(Components.BannerButton)
local CellLabel = require(Components.CellLabel)
local BoxButton = require(Components.BoxButton)
local LuauHeapViewEntry = require(script.Parent.LuauHeapViewEntry)
local LuauHeapViewStatEntry = require(script.Parent.LuauHeapViewStatEntry)
local LuauHeapViewRefEntry = require(script.Parent.LuauHeapViewRefEntry)

require(script.Parent.LuauHeapTypes)

local FoundationHeapCell = require(script.Parent.FoundationHeapCell)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Actions = script.Parent.Parent.Parent.Actions
local SetLuauHeapActiveSnapshot = require(Actions.SetLuauHeapActiveSnapshot)
local SetLuauHeapCompareSnapshot = require(Actions.SetLuauHeapCompareSnapshot)
local Constants = require(script.Parent.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local HeaderFrameHeight = Constants.GeneralFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.GeneralFormatting.EntryFrameHeight
local ValueCellWidth = Constants.LuauHeapFormatting.ValueCellWidth
local CellPadding = Constants.LuauHeapFormatting.CellPadding
local ValuePadding = Constants.LuauHeapFormatting.ValuePadding
local SnapshotWidth = Constants.LuauHeapFormatting.SnapshotWidth
local SnapshotHighlightSize = Constants.LuauHeapFormatting.SnapshotHighlightSize
local TabsHeight = Constants.LuauHeapFormatting.TabsHeight
local TabButtonWidth = Constants.LuauHeapFormatting.TabButtonWidth
local TabButtonHeight = Constants.LuauHeapFormatting.TabButtonHeight
local TabButtonPad = Constants.LuauHeapFormatting.TabButtonPad
local TabHighlightHeight = Constants.LuauHeapFormatting.TabHighlightHeight
local TableHintHeight = Constants.LuauHeapFormatting.TableHintHeight
local u122 = {}
u122.graph = {
    hint = "Graph displays the size of the objects in Luau VM aggregated by the shortest path from the root Engine references to them.\n\t\tMost important root references are ModuleScript tables and functions connected to signals or the task scheduler.",
    headers = {"Name", "Size", "Self"},
    initFragmentSource = function(a1) -- Line: 52
        return a1:renderChildren()
    end,
}
u122.tag = {
    hint = "This memory breakdown displays how much memory is used by Luau VM types.",
    headers = {"Name", "Size", "Count"},
    initFragmentSource = function(a1) -- Line: 60
        return a1:renderChildrenStats("TagBreakdown")
    end,
}
u122.memcat = {
    hint = "Memory separated by the category at the time of allocation.\n\t\tMemory category is assigned to the thread performing the allocation, not the script.\n\t\tDefault value is based on the script name. Custom value can be assigned using 'debug.setmemorycategory' API.",
    headers = {"Name", "Size", "Count"},
    initFragmentSource = function(a1) -- Line: 70
        return a1:renderChildrenStats("MemcatBreakdown")
    end,
}
u122.userdata = {
    hint = "This breakdown shows how much memory inside Luau VM is taken by custom Roblox engine classes.\n\t\tFor DataModel classes like 'Part' this does not include the memory taken inside the engine itself.",
    headers = {"Name", "Size", "Count"},
    initFragmentSource = function(a1) -- Line: 79
        return a1:renderChildrenStats("UserdataBreakdown")
    end,
}
local v1 = if not game:GetEngineFeature("UnparentedInstances") then "refs" else "UniqueRefs"
u122[v1] = {
    hint = "This view shows engine DataModel instances that are only referenced by Luau VM and are not directly parented to the DataModel.\n\t\tFor each instance, it will show the set of paths that make it accessible and prevent garbage collection.\n\t\tMost often, engine Luau references come from ModuleScript tables, active signal connections and active coroutines in the task scheduler.",
    headers = {"Name", "Count", "Total Instances"},
    initFragmentSource = function(a1) -- Line: 89
        return a1:renderChildrenRefs()
    end,
}

if game:GetEngineFeature("UnparentedInstances") then
    u122.UnparentedRefs = {
        hint = "This view shows engine DataModel instances that are not parented to any instance (and are also not unique references).\n\t\tFor each instance, it will show the set of paths that make it accessible and prevent garbage collection.\n\t\t",
        headers = {"Name", "Count", "Total Instances"},
        initFragmentSource = function(a1) -- Line: 102
            return a1:renderUnparentedRefs()
        end,
    }
end

v1 = Roact.PureComponent:extend("LuauHeapView")

local function getEmptyStateText(a1, a2, a3, a4) -- Line: 110; types: a3: string, a4: string?
    if not a1 then
        return "No snapshots yet. Create a snapshot to view heap details."
    end

    local v1 = false

    if a3 == "graph" then
        local v2 = true

        if not (#a1.Graph.Children > 0) then
            v2 = false

            if a2 ~= nil then
                v2 = #a2.Graph.Children > 0
            end
        end

        v1 = v2

        if not a4
            or a4 == ""
            or string.find(string.lower(a1.Graph.Name), string.lower(a4), 1, true) then
            v1 = true
        end
    elseif a3 == "tag" then
        v1 = #a1.TagBreakdown > 0
    elseif a3 == "memcat" then
        v1 = #a1.MemcatBreakdown > 0
    elseif a3 == "userdata" then
        v1 = #a1.UserdataBreakdown > 0
    elseif a1.Refs then
        local UnparentedReferences = if a3 ~= "UnparentedRefs" then
            a1.Refs.Roots
        else
            a1.Refs.UnparentedReferences
        local v3 = false

        if UnparentedReferences ~= nil then
            v3 = #UnparentedReferences > 0
        end

        v1 = v3
    end

    if v1 then
        return nil
    end

    if a4 and a4 ~= "" then
        return "No search results in this tab. Try another search or clear the search."
    end

    return "No entries in this snapshot for this tab."
end

function v1:renderSnapshotList()
    -- Line: 154
    -- upvalues: Roact (val), BannerButton (val), EntryFrameHeight (val), CellLabel (val), CellPadding (val)
    -- upvalues: SnapshotHighlightSize (val), LineColor (val), BoxButton (val)
    local createElement, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in self.props.data, v4, v5 do
        createElement = Roact.createElement
        v1 = {
            inset = 0,
            isExpanded = false,
            isExpandable = false,
            size = UDim2.new(1, 0, 0, EntryFrameHeight),
            layoutOrder = i,
            onButtonPress = function() -- Line: 166; upvalues: self (val), i (val)
                self.props.dispatchSetLuauHeapActiveSnapshot(i)
            end,
        }
        v2 = {
            name = Roact.createElement(
                CellLabel,
                {
                    text = ("Snapshot #%*"):format(i),
                    size = UDim2.new(UDim.new(1, 0), UDim.new(1, 0)),
                    pos = UDim2.new(0, CellPadding, 0, 0),
                }
            ),
            HorizontalHighlightTop = if self.props.activeSnapshot ~= i then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(1, 0, 0, SnapshotHighlightSize),
                        BackgroundColor3 = LineColor,
                    }
                ),
            HorizontalHighlightBottom = if self.props.activeSnapshot ~= i then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(1, 0, 0, SnapshotHighlightSize),
                        Position = UDim2.new(0, 0, 1, -SnapshotHighlightSize),
                        BackgroundColor3 = LineColor,
                    }
                ),
            HorizontalHighlightLeft = if self.props.activeSnapshot ~= i then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(0, SnapshotHighlightSize, 1, 0),
                        BackgroundColor3 = LineColor,
                    }
                ),
            HorizontalHighlightRight = if self.props.activeSnapshot ~= i then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.new(0, SnapshotHighlightSize, 1, 0),
                        Position = UDim2.new(1, -SnapshotHighlightSize, 0, 0),
                        BackgroundColor3 = LineColor,
                    }
                ),
            Compare = if self.props.activeSnapshot == i then
                nil
            else
                Roact.createElement(
                    BoxButton,
                    {
                        text = "Compare",
                        size = UDim2.new(0.3, -6, 1, -6),
                        pos = UDim2.new(0.7, 3, 0, 3),
                        onClicked = function() -- Line: 211; upvalues: self (val), i (val)
                            self.props.dispatchSetLuauHeapCompareSnapshot(i)
                        end,
                    }
                ),
        }
        v3[i] = (createElement(BannerButton, v1, v2))
    end

    return v3
end

function v1:renderChildren() -- Line: 222; upvalues: Roact (val), LuauHeapViewEntry (val)
    local v1 = self.props.data[self.props.activeSnapshot]
    local v2 = self.props.data[self.props.compareSnapshot]

    return Roact.createElement(
        LuauHeapViewEntry,
        {
            layoutOrder = 0,
            depth = 0,
            tokens = self.props.tokens,
            data = if not v1 then nil else v1.Graph,
            compare = if not v2 then nil else v2.Graph,
        }
    )
end

function v1:renderChildrenStats(a2) -- Line: 235; upvalues: Roact (val), LuauHeapViewStatEntry (val)
    local createElement, v1, v2
    local v3 = self.props.data[self.props.activeSnapshot]
    local v4 = self.props.data[self.props.compareSnapshot]
    local v5 = v3[a2]
    local v6 = if not v4 then nil else v4[a2]
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in v5, v8, v9 do
        v1 = nil

        if v6 then
            for i2, v in ipairs(v6) do
                if j.Name == v.Name then
                    v1 = v
                    break
                end
            end
        end

        createElement = Roact.createElement
        v2 = {
            depth = 0,
            tokens = self.props.tokens,
            layoutOrder = -j.Size,
            data = j,
            compare = v1,
        }
        v7[i] = (createElement(LuauHeapViewStatEntry, v2))
    end

    return v7
end

function v1:renderUnparentedRefs() -- Line: 268; upvalues: Roact (val), LuauHeapViewRefEntry (val)
    local createElement, v1
    local Refs = self.props.data[self.props.activeSnapshot].Refs

    if not Refs then
        return {}
    end

    local UnparentedReferences = Refs.UnparentedReferences

    if not UnparentedReferences then
        return {}
    end

    local v2 = {}

    for i, j in UnparentedReferences do
        createElement = Roact.createElement
        v1 = {
            depth = 0,
            tokens = self.props.tokens,
            layoutOrder = -j.Instances,
            data = j,
        }
        v2[i] = (createElement(LuauHeapViewRefEntry, v1))
    end

    return v2
end

function v1:renderChildrenRefs() -- Line: 294; upvalues: Roact (val), LuauHeapViewRefEntry (val)
    local createElement, v1
    local Refs = self.props.data[self.props.activeSnapshot].Refs

    if not Refs then
        return {}
    end

    assert(Refs)

    local v2 = {}

    for i, j in Refs.Roots do
        createElement = Roact.createElement
        v1 = {
            depth = 0,
            tokens = self.props.tokens,
            layoutOrder = -j.Instances,
            data = j,
        }
        v2[i] = (createElement(LuauHeapViewRefEntry, v1))
    end

    return v2
end

function v1.createTabSelector(a1, a2, a3)
    -- Line: 320
    -- upvalues: Roact (val), BoxButton (val), TabButtonWidth (val), TabButtonHeight (val), TabHighlightHeight (val)
    -- upvalues: Constants (val)
    local function onTabSelected(a1_2) -- Line: 321; upvalues: a1 (val)
        a1:setState({activeTab = a1_2})
    end

    local function createButton(a1_2, a2, a3)
        -- Line: 327
        -- upvalues: Roact (upval), BoxButton (upval), TabButtonWidth (upval), TabButtonHeight (upval), a1 (val)
        return Roact.createElement(
            BoxButton,
            {
                text = a2,
                size = UDim2.new(0, TabButtonWidth, 0, TabButtonHeight),
                pos = UDim2.new(0, TabButtonWidth * a3, 0, 0),
                onClicked = function() -- Line: 332; upvalues: a1_2 (val), a1 (upval)
                    a1:setState({activeTab = a1_2})
                end,
            }
        )
    end

    local function createHighlight(a1_2, a2)
        -- Line: 338
        -- upvalues: a1 (val), Roact (upval), TabButtonWidth (upval), TabHighlightHeight (upval)
        -- upvalues: TabButtonHeight (upval), Constants (upval)
        if a1.state.activeTab == a1_2 then
            return (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    Size = UDim2.new(0, TabButtonWidth, 0, TabHighlightHeight),
                    Position = UDim2.new(0, TabButtonWidth * a2, 0, TabButtonHeight - TabHighlightHeight),
                    BackgroundColor3 = Constants.Color.HighlightBlue,
                }
            ))
        end

        return nil
    end

    if game:GetEngineFeature("UnparentedInstances") then
        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = a2, Position = a3},
            {
                Graph = createButton("graph", "Graph", 0),
                GraphHighlight = createHighlight("graph", 0),
                Tags = createButton("tag", "Object Tags", 1),
                TagHighlight = createHighlight("tag", 1),
                Memcat = createButton("memcat", "Memory Categories", 2),
                MemcatHighlight = createHighlight("memcat", 2),
                Userdata = createButton("userdata", "Object Classes", 3),
                UserdataHighlight = createHighlight("userdata", 3),
                Refs = createButton("UniqueRefs", "Unique References", 4),
                RefHighlight = createHighlight("UniqueRefs", 4),
                UnparentedInstances = createButton("UnparentedRefs", "Unparented Instances", 5),
                UnparentedHighlight = createHighlight("UnparentedRefs", 5),
            }
        )
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = a2, Position = a3},
        {
            Graph = createButton("graph", "Graph", 0),
            GraphHighlight = createHighlight("graph", 0),
            Tags = createButton("tag", "Object Tags", 1),
            TagHighlight = createHighlight("tag", 1),
            Memcat = createButton("memcat", "Memory Categories", 2),
            MemcatHighlight = createHighlight("memcat", 2),
            Userdata = createButton("userdata", "Object Classes", 3),
            UserdataHighlight = createHighlight("userdata", 3),
            Refs = createButton("refs", "Unique References", 4),
            RefHighlight = createHighlight("refs", 4),
            UnparentedInstances = createButton("UnparentedRefs", "Unparented Instances", 5),
            UnparentedHighlight = createHighlight("UnparentedRefs", 5),
        }
    )
end

function v1:createStatsTableHeader(a2, a3, a4)
    -- Line: 401
    -- upvalues: Roact (val), SnapshotWidth (val), HeaderFrameHeight (val), HeaderButton (val), ValueCellWidth (val)
    -- upvalues: ValuePadding (val), CellPadding (val), LineColor (val), LineWidth (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1 - SnapshotWidth, 0, 0, HeaderFrameHeight),
            Position = UDim2.new(SnapshotWidth, 0, a2, a3),
        },
        {
            First = if not a4[1] then
                nil
            else
                Roact.createElement(
                    HeaderButton,
                    {
                        text = a4[1],
                        size = UDim2.new(1 - ValueCellWidth * 2, -ValuePadding - CellPadding, 0, HeaderFrameHeight),
                        pos = UDim2.new(0, CellPadding, 0, 0),
                        sortfunction = self.onSortChanged,
                    }
                ),
            Second = if not a4[2] then
                nil
            else
                Roact.createElement(
                    HeaderButton,
                    {
                        text = a4[2],
                        size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
                        pos = UDim2.new(1 - ValueCellWidth * 2, ValuePadding, 0, 0),
                        sortfunction = self.onSortChanged,
                    }
                ),
            Third = if not a4[3] then
                nil
            else
                Roact.createElement(
                    HeaderButton,
                    {
                        text = a4[3],
                        size = UDim2.new(ValueCellWidth, -CellPadding, 0, HeaderFrameHeight),
                        pos = UDim2.new(1 - ValueCellWidth, ValuePadding, 0, 0),
                        sortfunction = self.onSortChanged,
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
            Vertical1 = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, LineWidth, 1, 0),
                    Position = UDim2.new(1 - ValueCellWidth, 0, 0, 0),
                    BackgroundColor3 = LineColor,
                }
            ),
            Vertical2 = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, LineWidth, 1, 0),
                    Position = UDim2.new(1 - ValueCellWidth * 2, 0, 0, 0),
                    BackgroundColor3 = LineColor,
                }
            ),
        }
    )
end

function v1.init(a1) -- Line: 457; upvalues: FFlagLuauHeapProfilerFoundationUI (val)
    a1.state = {activeTab = "graph"}

    if FFlagLuauHeapProfilerFoundationUI then
        a1.state.viewportSize = Vector2.zero

        function a1.onViewportSizeChanged(a1_2) -- Line: 464; upvalues: a1 (val); types: a1_2: userdata
            a1:setState({viewportSize = a1_2.AbsoluteSize})
        end

        a1.state.detailsSize = Vector2.zero
        a1.state.tabRowHeight = 0

        function a1.onTabRowSizeChanged(a1_2) -- Line: 469; upvalues: a1 (val); types: a1_2: userdata
            a1:setState({tabRowHeight = a1_2.AbsoluteSize.Y})
        end

        function a1.onDetailsSizeChanged(a1_2) -- Line: 472; upvalues: a1 (val); types: a1_2: userdata
            a1:setState({detailsSize = a1_2.AbsoluteSize})
        end

        function a1.onTabActivated(a1_2) -- Line: 475; upvalues: a1 (val)
            a1:setState({activeTab = a1_2})
        end

        function a1.onExitComparison() -- Line: 478; upvalues: a1 (val)
            a1.props.dispatchSetLuauHeapCompareSnapshot(0)
        end
    end
end

function v1:renderFoundationSnapshotList() -- Line: 484; upvalues: Roact (val), Foundation (val)
    local Button, Button_2, SoftEmphasis, Standard, View, createElement, createElement_2, createElement_3, v1, v2, v3,
        v4, v5, v6, v7
    local v8 = {}
    local v9 = nil
    local v10 = nil

    for i in self.props.data, v9, v10 do
        v5 = self.props.activeSnapshot == i
        v6 = self.props.compareSnapshot == i
        v7 = tostring(i)
        createElement = Roact.createElement
        View = Foundation.View
        v1 = {
            tag = "col gap-xsmall size-full-0 auto-y padding-small radius-small",
            backgroundStyle = if not v5 then nil else self.props.tokens.Color.Surface.Surface_300,
            LayoutOrder = i,
            testId = ("--luau-heap-snapshot-%*"):format(i),
        }
        v2 = {}
        createElement_2 = Roact.createElement
        Button = Foundation.Button
        v4 = {LayoutOrder = 1, text = ("Snapshot #%*"):format(i)}
        SoftEmphasis = if not v5 then
            Foundation.Enums.ButtonVariant.Utility
        else
            Foundation.Enums.ButtonVariant.SoftEmphasis
        v4.variant = SoftEmphasis
        v4.size = Foundation.Enums.InputSize.XSmall
        v4.width = UDim.new(1, 0)

        function v4.onActivated() -- Line: 503; upvalues: self (val), i (val)
            self.props.dispatchSetLuauHeapActiveSnapshot(i)
        end

        v4.testId = ("--luau-heap-select-%*"):format(i)
        v2.Select = createElement_2(Button, v4)
        v2.Role = if not v5 then
            nil
        else
            Roact.createElement(
                Foundation.Text,
                {
                    Text = "Active",
                    tag = "size-full-0 auto-y text-caption-small text-align-x-center content-emphasis",
                    LayoutOrder = 2,
                }
            )

        if v6 then
            createElement_3 = Roact.createElement
            Button_2 = Foundation.Button
            v4 = {LayoutOrder = 3, text = if not v6 then "Compare" else "Baseline - Exit"}
            Standard = if not v6 then
                Foundation.Enums.ButtonVariant.Utility
            else
                Foundation.Enums.ButtonVariant.Standard
            v4.variant = Standard
            v4.size = Foundation.Enums.InputSize.XSmall
            v4.width = UDim.new(1, 0)
            v4.onActivated = if not v6 then
                function() -- Line: 526; upvalues: self (val), i (val)
                    self.props.dispatchSetLuauHeapCompareSnapshot(i)
                end
            else
                self.onExitComparison
            v4.testId = if not v6 then ("--luau-heap-compare-%*"):format(i) else "--luau-heap-exit-comparison"
            v3 = createElement_3(Button_2, v4)
        elseif v5 then
            v3 = nil
        else
            createElement_3 = Roact.createElement
            Button_2 = Foundation.Button
            v4 = {LayoutOrder = 3, text = if not v6 then "Compare" else "Baseline - Exit"}
            Standard = if not v6 then
                Foundation.Enums.ButtonVariant.Utility
            else
                Foundation.Enums.ButtonVariant.Standard
            v4.variant = Standard
            v4.size = Foundation.Enums.InputSize.XSmall
            v4.width = UDim.new(1, 0)
            v4.onActivated = if not v6 then
                function() -- Line: 526; upvalues: self (val), i (val)
                    self.props.dispatchSetLuauHeapCompareSnapshot(i)
                end
            else
                self.onExitComparison
            v4.testId = if not v6 then ("--luau-heap-compare-%*"):format(i) else "--luau-heap-exit-comparison"
            v3 = createElement_3(Button_2, v4)
        end

        v2.Compare = v3
        v8[v7] = (createElement(View, v1, v2))
    end

    return v8
end

function v1.render(a1)
    -- Line: 538
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), u122 (val), getEmptyStateText (val), Roact (val)
    -- upvalues: FoundationHeapCell (val), Foundation (val), SnapshotWidth (val), LuauHeapHelpContainer (val)
    -- upvalues: Constants (val), HeaderButton (val), CellPadding (val), HeaderFrameHeight (val), TabsHeight (val)
    -- upvalues: TableHintHeight (val)
    local v1

    if not FFlagLuauHeapProfilerFoundationUI then
        local layoutOrder = a1.props.layoutOrder
        local size = a1.props.size
        local v2 = nil
        local v3 = u122[a1.state.activeTab]

        if not a1.props.data or #a1.props.data == 0 then
            v2 = Roact.createElement(
                "TextLabel",
                {
                    Text = "Capture a Snapshot to view details",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    TextColor3 = Constants.Color.Text,
                    LayoutOrder = layoutOrder,
                }
            )
        end

        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
            {
                SnapshotHeader = Roact.createElement(
                    HeaderButton,
                    {
                        text = "Snapshots",
                        size = UDim2.new(SnapshotWidth, -CellPadding, 0, HeaderFrameHeight),
                        pos = UDim2.new(0, CellPadding, 0, 0),
                    }
                ),
                Snapshots = Roact.createElement(
                    "ScrollingFrame",
                    {
                        BackgroundTransparency = 1,
                        ScrollBarThickness = 5,
                        Size = UDim2.new(SnapshotWidth, -4, 1, -HeaderFrameHeight),
                        Position = UDim2.new(0, 2, 0, HeaderFrameHeight),
                        VerticalScrollBarInset = Enum.ScrollBarInset.None,
                        CanvasSize = UDim2.fromScale(0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                        Stroke = Roact.createElement(
                            "UIStroke",
                            {Thickness = 2, Color = Color3.new(0.6, 0.6, 0.6)}
                        ),
                        Children = Roact.createFragment(a1:renderSnapshotList()),
                    }
                ),
                Tabs = a1:createTabSelector(UDim2.new(1 - SnapshotWidth, 0, 0, TabsHeight), (UDim2.new(SnapshotWidth, 0, 0, 0))),
                Hint = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1 - SnapshotWidth, 0, 0, TableHintHeight),
                        Position = UDim2.new(SnapshotWidth, 0, 0, TabsHeight),
                        Text = v3.hint,
                        TextColor3 = Constants.Color.Text,
                    }
                ),
                Headers = a1:createStatsTableHeader(0, TabsHeight + TableHintHeight, v3.headers),
                Entries = Roact.createElement(
                    "ScrollingFrame",
                    {
                        BackgroundTransparency = 1,
                        ScrollBarThickness = 5,
                        Size = UDim2.new(1 - SnapshotWidth, 0, 1, -(TabsHeight + TableHintHeight + HeaderFrameHeight)),
                        Position = UDim2.new(SnapshotWidth, 0, 0, TabsHeight + TableHintHeight + HeaderFrameHeight),
                        VerticalScrollBarInset = Enum.ScrollBarInset.None,
                        CanvasSize = UDim2.fromScale(0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = Roact.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                        Children = if not v2 then
                            Roact.createFragment(v3.initFragmentSource(a1))
                        else
                            v2,
                    }
                ),
            }
        )
    end

    local tokens = a1.props.tokens
    local v4 = u122[a1.state.activeTab]
    local v5 = getEmptyStateText(a1.props.data[a1.props.activeSnapshot], a1.props.data[a1.props.compareSnapshot], a1.state.activeTab, a1.props.searchTerm)
    local v6 = {
        {id = "graph", text = "Graph"},
        {id = "tag", text = "Object Tags"},
        {id = "memcat", text = "Memory Categories"},
        {id = "userdata", text = "Object Classes"},
        {
            text = "Unique References",
            id = if not game:GetEngineFeature("UnparentedInstances") then "refs" else "UniqueRefs",
        },
    }

    if game:GetEngineFeature("UnparentedInstances") then
        table.insert(
            v6,
            {id = "UnparentedRefs", text = "Unparented Instances"}
        )
    end

    local text = "Heap view"

    for i, j in v6 do
        if j.id == a1.state.activeTab then
            text = j.text
            break
        end
    end

    local v7 = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
    }
    local v8 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v9 = {}

    for k, n in v4.headers do
        v1 = tostring(k)
        v9[v1] = (Roact.createElement(
            FoundationHeapCell,
            {isHeader = true, text = n, column = k, columnCount = #v4.headers}
        ))
    end

    return Roact.createElement(
        Foundation.View,
        {
            tag = "row fill gap-small clip",
            testId = "--luau-heap-content",
            Size = a1.props.size,
            LayoutOrder = a1.props.layoutOrder,
            onAbsoluteSizeChanged = a1.onViewportSizeChanged,
        },
        {
            Sidebar = Roact.createElement(
                Foundation.View,
                {
                    tag = "col gap-small padding-small radius-small bg-surface-200",
                    LayoutOrder = 1,
                    testId = "--luau-heap-sidebar",
                    Size = UDim2.fromScale(SnapshotWidth, 1),
                    sizeConstraint = {
                        MinSize = Vector2.new(tokens.Size.Size_2400 + tokens.Size.Size_1600, 0),
                        MaxSize = Vector2.new(tokens.Size.Size_2400 * 3, (1 / 0)),
                    },
                },
                {
                    Title = Roact.createElement(
                        Foundation.Text,
                        {
                            Text = "Snapshots",
                            tag = "size-full-0 auto-y text-label-small content-default",
                            LayoutOrder = 1,
                        }
                    ),
                    Create = Roact.createElement(
                        Foundation.Button,
                        {
                            text = "Create Snapshot",
                            LayoutOrder = 2,
                            testId = "--luau-heap-capture",
                            isLoading = a1.props.captureTarget ~= nil,
                            onActivated = a1.props.onCreateSnapshot,
                            variant = Foundation.Enums.ButtonVariant.Emphasis,
                            size = Foundation.Enums.InputSize.XSmall,
                            width = UDim.new(1, 0),
                        }
                    ),
                    Error = if not a1.props.captureError then
                        nil
                    else
                        Roact.createElement(
                            Foundation.ScrollView,
                            {
                                LayoutOrder = 3,
                                testId = "--luau-heap-capture-error",
                                Size = UDim2.new(1, 0, 0, (math.min(tokens.Size.Size_1600, a1.state.viewportSize.Y * 0.2))),
                                scroll = v7,
                            },
                            {
                                Text = Roact.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "size-full-0 auto-y text-caption-small text-wrap text-align-y-top content-alert",
                                        Text = a1.props.captureError,
                                    }
                                ),
                            }
                        ),
                    Snapshots = Roact.createElement(
                        Foundation.ScrollView,
                        {
                            tag = "fill size-full-0",
                            LayoutOrder = 4,
                            testId = "--luau-heap-snapshots",
                            scroll = v7,
                            layout = v8,
                        },
                        a1:renderFoundationSnapshotList()
                    ),
                    Clear = Roact.createElement(
                        Foundation.Button,
                        {
                            text = "Clear Snapshots",
                            LayoutOrder = 5,
                            testId = "--luau-heap-clear",
                            onActivated = a1.props.onClearSnapshots,
                            isDisabled = #a1.props.data == 0,
                            variant = Foundation.Enums.ButtonVariant.Standard,
                            size = Foundation.Enums.InputSize.XSmall,
                            width = UDim.new(1, 0),
                        }
                    ),
                }
            ),
            Details = Roact.createElement(
                Foundation.View,
                {
                    tag = "col fill gap-small size-0-full clip",
                    LayoutOrder = 2,
                    testId = "--luau-heap-details",
                    onAbsoluteSizeChanged = a1.onDetailsSizeChanged,
                },
                {
                    TabRow = Roact.createElement(
                        Foundation.View,
                        {
                            tag = "row align-y-center gap-small size-full-0 auto-y",
                            LayoutOrder = 1,
                            testId = "--luau-heap-tab-row",
                            onAbsoluteSizeChanged = a1.onTabRowSizeChanged,
                        },
                        {
                            TabsContainer = Roact.createElement(
                                Foundation.View,
                                {tag = "fill size-0-0 auto-y", LayoutOrder = 1},
                                {
                                    Tabs = Roact.createElement(
                                        Foundation.Tabs,
                                        {
                                            LayoutOrder = 1,
                                            testId = "--luau-heap-tabs",
                                            tabs = v6,
                                            activeTabId = a1.state.activeTab,
                                            onActivated = a1.onTabActivated,
                                            size = Foundation.Enums.InputSize.XSmall,
                                            fillBehavior = Foundation.Enums.FillBehavior.Fit,
                                        }
                                    ),
                                }
                            ),
                            HelpContainer = Roact.createElement(
                                Foundation.View,
                                {tag = "auto-xy", LayoutOrder = 2},
                                {
                                    Help = Roact.createElement(
                                        LuauHeapHelpContainer,
                                        {
                                            key = a1.state.activeTab,
                                            title = text,
                                            text = v4.hint,
                                            viewportSize = Vector2.new(a1.state.detailsSize.X, (math.max(0, a1.state.detailsSize.Y - a1.state.tabRowHeight - tokens.Gap.Small))),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Headers = Roact.createElement(
                        Foundation.View,
                        {
                            tag = "row size-full-600 bg-surface-200",
                            LayoutOrder = 3,
                            testId = "--luau-heap-headers",
                        },
                        v9
                    ),
                    Entries = Roact.createElement(
                        Foundation.ScrollView,
                        {
                            tag = "fill size-full-0",
                            LayoutOrder = 4,
                            testId = "--luau-heap-entries",
                            scroll = v7,
                            layout = v8,
                        },
                        if not v5 then
                            v4.initFragmentSource(a1)
                        else
                            {
                                Empty = Roact.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "size-full-0 auto-y padding-small text-body-small text-wrap text-align-x-center content-muted",
                                        Text = v5,
                                    }
                                ),
                            }
                    ),
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 802; upvalues: SetLuauHeapActiveSnapshot (val), SetLuauHeapCompareSnapshot (val)
        return {
            dispatchSetLuauHeapActiveSnapshot = function(a1_2) -- Line: 804; upvalues: a1 (val), SetLuauHeapActiveSnapshot (upval); types: a1_2: number
                a1(SetLuauHeapActiveSnapshot(a1_2))
            end,
            dispatchSetLuauHeapCompareSnapshot = function(a1_2) -- Line: 807; upvalues: a1 (val), SetLuauHeapCompareSnapshot (upval); types: a1_2: number
                a1(SetLuauHeapCompareSnapshot(a1_2))
            end,
        }
    end
)(v1)