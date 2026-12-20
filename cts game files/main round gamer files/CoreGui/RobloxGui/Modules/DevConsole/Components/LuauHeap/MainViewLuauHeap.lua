-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.MainViewLuauHeap
-- Decompile time: 21.47 ms

local filterHeapReportGraph, filterNode
local CorePackages = game:GetService("CorePackages")

game:GetService("ScriptContext")

local HttpService = game:GetService("HttpService")
local HeapProfilerService = game:GetService("HeapProfilerService")
local Players = game:GetService("Players")
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local memoize = AppCommonLib.memoize
local Components = script.Parent.Parent.Parent.Components
local DataConsumer = require(Components.DataConsumer)
local UtilAndTab = require(Components.UtilAndTab)
local BoxButton = require(Components.BoxButton)
local LuauHeapView = require(script.Parent.LuauHeapView)

require(script.Parent.LuauHeapTypes)

local getLuauHeapSnapshot = require(script.Parent.getLuauHeapSnapshot)
local Foundation = require(CorePackages.Packages.Foundation)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FFlagLuauHeapProfilerFoundationUI = require(script.Parent.FFlagLuauHeapProfilerFoundationUI)
local Actions = script.Parent.Parent.Parent.Actions
local SetLuauHeapState = require(Actions.SetLuauHeapState)
local SetLuauHeapProfileTarget = require(Actions.SetLuauHeapProfileTarget)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local v1 = Roact.PureComponent:extend("MainViewLuauHeap")

game:GetService("CoreGui"):WaitForChild("RobloxGui")

function filterNode(a1, a2) -- Line: 40; upvalues: filterNode (val); types: a2: string?
    local v1, v2, v3, v4, v5, v6

    if a2 == nil then
        return false
    end

    local v7 = table.clone(a1)
    local v8 = false

    if v7.Name ~= nil then
        v8 = string.find(string.lower(v7.Name), string.lower(a2), 1, true) ~= nil
    end

    if v7.Source ~= nil then
        v4 = string.find(string.lower(v7.Source), string.lower(a2), 1, true)
            ~= nil
        v8 = v8 or v4
    end

    if v7.Paths == nil then
        v1 = a2
    else
        local v9
        local v10 = nil
        v5 = nil

        for i, j in v7.Paths, v10, v5 do
            v2 = nil
            v3 = nil

            for k, n in j, v2, v3 do
                v9 = string.find(string.lower(n), string.lower(a2), 1, true) ~= nil
                v8 = v8 or v9
            end
        end
    end

    if v7.Roots ~= nil then
        v4 = {}
        v5 = nil
        v6 = nil

        for m, i5 in v7.Roots, v5, v6 do
            v2 = table.clone(i5)
            v3 = filterNode(v2, v1)

            if v3 then
                table.insert(v4, v2)
            end

            v8 = v8 or v3
        end

        v7.Roots = v4
    end

    if v7.Children ~= nil then
        v4 = {}
        v5 = nil
        v6 = nil

        for i6, i7 in v7.Children, v5, v6 do
            v3 = filterNode(table.clone(i7), v1)

            if v3 then
                table.insert(v4, i7)
            end

            v8 = v8 or v3
        end

        v7.Children = v4
    end

    if v8 then
        return v7
    end

    return nil
end

local function filterHeapReportsStatEntryList(a1, a2) -- Line: 99; types: a1: table, a2: string?
    if a2 == nil then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        if string.find(string.lower(j.Name), string.lower(a2), 1, true) ~= nil then
            table.insert(v1, (table.clone(j)))
        end
    end

    return v1
end

function filterHeapReportGraph(a1, a2, a3)
    -- Line: 118
    -- upvalues: filterHeapReportGraph (val)
    -- types: a2: string?, a3: number
    local v1

    if a2 == nil then
        return a1
    end

    local v2 = table.clone(a1)
    local v3 = {}

    for i, j in v2.Children do
        v1 = filterHeapReportGraph(j, a2, a3 + 1)

        if v1 then
            table.insert(v3, v1)
        end
    end

    v2.Children = v3

    if a3 == 0 then
        return v2
    end

    local v4 = #v3 > 0

    if string.find(string.lower(v2.Name), string.lower(a2), 1, true) ~= nil then
        v4 = true
    end

    if v4 then
        return v2
    end

    return nil
end

local function filterUniqueRefEntryPath(a1, a2) -- Line: 152; types: a2: string?
    if a2 == nil then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        if string.find(string.lower(j), string.lower(a2), 1, true) ~= nil then
            table.insert(v1, j)
        end
    end

    if #v1 > 0 then
        return v1
    end

    return nil
end

local function filterUniqueRefEntryPathList(a1, a2)
    -- Line: 173
    -- upvalues: filterUniqueRefEntryPath (val)
    -- types: a1: table, a2: string?
    local v1

    if a2 == nil then
        return a1
    end

    local v2 = {}

    for i, j in a1 do
        v1 = filterUniqueRefEntryPath(j, a2)

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

local function filterUniqueRefEntry(a1, a2)
    -- Line: 189
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), filterUniqueRefEntryPathList (val)
    -- types: a2: string?
    local v1, v2, v3

    if a2 == nil then
        return a1
    end

    if not FFlagLuauHeapProfilerFoundationUI then
        v1 = table.clone(a1)
        v2 = false

        if string.find(string.lower(v1.Name), string.lower(a2), 1, true) ~= nil then
            v2 = true
        end

        v3 = filterUniqueRefEntryPathList(v1.Paths, a2)
        v1.Paths = v3

        if #v3 > 0 then
            v2 = true
        end

        if v2 then
            return v1
        end

        return nil
    end

    v1 = string.lower(a2)

    if string.find(string.lower(a1.Name), v1, 1, true) ~= nil then
        return a1
    end

    v2 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1.Paths, v4, v5 do
        for k, n in j do
            if string.find(string.lower(n), v1, 1, true) ~= nil then
                table.insert(v2, j)
                break
            end
        end
    end

    if #v2 == 0 then
        return nil
    end

    v3 = table.clone(a1)
    v3.Paths = v2

    return v3
end

local function filterUniqueRefReport(a1, a2)
    -- Line: 238
    -- upvalues: filterUniqueRefEntry (val), FFlagLuauHeapProfilerFoundationUI (val)
    -- types: a2: string?
    if a2 ~= nil and a1 ~= nil then
        local v1
        local v2 = table.clone(a1)
        local v3 = {}

        for i, j in v2.Roots do
            v1 = filterUniqueRefEntry(j, a2)

            if v1 then
                table.insert(v3, v1)
            end
        end

        v2.Roots = v3

        if FFlagLuauHeapProfilerFoundationUI and v2.UnparentedReferences then
            local v4
            local v5 = {}

            for k, n in v2.UnparentedReferences do
                v4 = filterUniqueRefEntry(n, a2)

                if v4 then
                    table.insert(v5, v4)
                end
            end

            v2.UnparentedReferences = v5
        end

        return v2
    end

    return a1
end

local function filterSnapshots(a1, a2, a3)
    -- Line: 268
    -- upvalues: filterHeapReportsStatEntryList (val), filterHeapReportGraph (val), filterUniqueRefReport (val)
    -- types: a1: table, a2: string?, a3: number
    local v1

    if a2 == nil then
        return a1
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = table.clone(j)
        v1.TagBreakdown = filterHeapReportsStatEntryList(v1.TagBreakdown, v5)
        v1.MemcatBreakdown = filterHeapReportsStatEntryList(v1.MemcatBreakdown, v5)
        v1.UserdataBreakdown = filterHeapReportsStatEntryList(v1.UserdataBreakdown, v5)
        v1.Graph = filterHeapReportGraph(v1.Graph, v5, 0)

        if v1.Refs then
            v1.Refs = filterUniqueRefReport(v1.Refs, v5)
        end

        table.insert(v2, v1)
    end

    return v2
end

function v1:getState(a2) -- Line: 300; types: self: table, a2: boolean
    if a2 then
        return self.props.client
    end

    return self.props.server
end

function v1:getActiveState() -- Line: 304
    return self.props.isClientView, self:getState(self.props.isClientView)
end

function v1:captureSnapshot() -- Line: 308; upvalues: getLuauHeapSnapshot (val)
    local isClientView = self.props.isClientView
    local u4 = if not isClientView then "Server" else "Client"
    local u7 = if not isClientView then "serverCapture" else "clientCapture"

    if self.captureRequests[u4] then
        return
    end

    local u14 = {}
    self.captureRequests[u4] = u14

    self:setState({[u7] = {isLoading = true}})

    task.defer(function()
        -- Line: 320
        -- upvalues: self (val), u4 (val), u14 (val), getLuauHeapSnapshot (upval), isClientView (val), u7 (val)
        if self.captureRequests[u4] ~= u14 then
            return
        end

        local success, err = pcall(getLuauHeapSnapshot, isClientView)

        if self.captureRequests[u4] ~= u14 then
            return
        end

        self.captureRequests[u4] = nil

        if not success then
            local v1 = {}
            v1[u7] = {
                isLoading = false,
                error = ("Could not capture the %* snapshot: %*. Try again."):format(u4, (tostring(err))),
            }

            self:setState(v1)

            return
        end

        local v2 = table.clone(self:getState(isClientView))
        v2.snapshots = table.clone(v2.snapshots)

        table.insert(v2.snapshots, err)

        v2.active = #v2.snapshots
        self.dispatchSetLuauHeapState(isClientView, v2)
        self:setState({[u7] = {isLoading = false}})
    end)
end

function v1.init(a1)
    -- Line: 349
    -- upvalues: memoize (val), filterSnapshots (val), FFlagLuauHeapProfilerFoundationUI (val)
    -- upvalues: HeapProfilerService (val), Players (val), HttpService (val), Roact (val)
    function a1.onUtilTabHeightChanged(a1_2) -- Line: 350; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    a1.version = 0

    function a1.dispatchSetLuauHeapState(a1_2, a2) -- Line: 358; upvalues: a1 (val); types: a1_2: boolean
        a1.version = a1.version + 1
        a1.props.dispatchSetLuauHeapState(a1_2, a2)
    end

    function a1.onClientButton() -- Line: 362; upvalues: a1 (val)
        a1.props.dispatchSetLuauHeapProfileTarget(true)
    end

    function a1.onServerButton() -- Line: 366; upvalues: a1 (val)
        a1.props.dispatchSetLuauHeapProfileTarget(false)
    end

    a1.filterSnapshots = memoize(filterSnapshots)

    function a1.onCreateSnapshot()
        -- Line: 372
        -- upvalues: FFlagLuauHeapProfilerFoundationUI (upval), a1 (val), HeapProfilerService (upval), Players (upval)
        -- upvalues: HttpService (upval)
        local v1, v2

        if FFlagLuauHeapProfilerFoundationUI then
            a1:captureSnapshot()
            return
        end

        local v3, v4 = a1:getActiveState()

        if not v3 then
            local v5 = HeapProfilerService
            local success_2, err_2 = pcall(HeapProfilerService.ServerRequestDataAsync, v5)
            v1 = success_2
            v2 = err_2
        else
            local success, err = pcall(HeapProfilerService.ClientRequestDataAsync, HeapProfilerService, Players.LocalPlayer)
            v1 = success
            v2 = err
        end

        if not v1 then
            warn(v2)
            return
        end

        local v6 = HttpService:JSONDecode(v2)
        local Report = v6.Report
        Report.Refs = v6.Refs
        local v7 = table.clone(v4)

        table.insert(v7.snapshots, Report)

        v7.active = #v7.snapshots
        a1.dispatchSetLuauHeapState(v3, v7)
    end

    function a1.onClearSnapshots() -- Line: 405; upvalues: a1 (val), FFlagLuauHeapProfilerFoundationUI (upval)
        local v1, v2 = a1:getActiveState()
        local v3 = table.clone(v2)

        if not FFlagLuauHeapProfilerFoundationUI then
            table.clear(v3.snapshots)
        else
            v3.snapshots = {}
            v3.compare = 0
        end

        v3.active = 0
        a1.dispatchSetLuauHeapState(v1, v3)
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}

    if FFlagLuauHeapProfilerFoundationUI then
        a1.foundationRootRef = Roact.createRef()
        a1.captureRequests = {}
        a1.state.clientCapture = {isLoading = false}
        a1.state.serverCapture = {isLoading = false}
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 434; upvalues: a1 (val), Roact (upval); types: a1_2: string?
        if a1_2 ~= nil and a1_2 ~= "" then
            a1:setState({searchTerm = a1_2})
            return
        end

        a1:setState({searchTerm = Roact.None})
    end
end

function v1.didMount(a1) -- Line: 447; upvalues: FFlagLuauHeapProfilerFoundationUI (val)
    if FFlagLuauHeapProfilerFoundationUI then
        local v1 = a1.foundationRootRef.current:FindFirstAncestorWhichIsA("ScreenGui")

        if v1 then
            a1.screenGui = v1
            a1.previousZIndexBehavior = v1.ZIndexBehavior
            v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

            a1:setState({overlayGui = v1})
        end

        a1.utilSizeConnection = (a1.utilRef.current:GetPropertyChangedSignal("Size")):Connect(function()
            -- Line: 459
            -- upvalues: a1 (val)
            a1.onUtilTabHeightChanged(a1.utilRef.current.Size.Y.Offset)
        end)
    end

    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})
end

function v1.willUnmount(a1) -- Line: 469; upvalues: FFlagLuauHeapProfilerFoundationUI (val)
    if FFlagLuauHeapProfilerFoundationUI then
        table.clear(a1.captureRequests)

        if a1.screenGui then
            a1.screenGui.ZIndexBehavior = a1.previousZIndexBehavior
        end

        if a1.utilSizeConnection then
            a1.utilSizeConnection:Disconnect()
        end
    end
end

function v1.didUpdate(a1) -- Line: 481
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

function v1.render(a1)
    -- Line: 490
    -- upvalues: FFlagLuauHeapProfilerFoundationUI (val), Roact (val), Foundation (val), UtilAndTab (val)
    -- upvalues: LuauHeapView (val), Constants (val), MainRowPadding (val), BoxButton (val)
    if FFlagLuauHeapProfilerFoundationUI then
        local v1, v2 = a1:getActiveState()
        local clientCapture = if not v1 then
            a1.state.serverCapture
        else
            a1.state.clientCapture

        return Roact.createElement(
            Foundation.OverlayProvider,
            {gui = a1.state.overlayGui},
            {
                OverlayStyle = if not a1.state.overlayGui then
                    nil
                else
                    Roact.createElement(
                        Roact.Portal,
                        {target = a1.state.overlayGui},
                        {
                            Style = Roact.createElement(
                                "StyleLink",
                                {
                                    Name = "LuauHeapOverlayStyle",
                                    StyleSheet = a1.props.styleSheet,
                                }
                            ),
                        }
                    ),
                Content = Roact.createElement(
                    Foundation.View,
                    {
                        tag = "col gap-small padding-small bg-surface-100",
                        LayoutOrder = 3,
                        testId = "--luau-heap-profiler",
                        Size = a1.props.size,
                        ref = a1.foundationRootRef,
                    },
                    {
                        UtilAndTab = Roact.createElement(
                            UtilAndTab,
                            {
                                layoutOrder = 1,
                                windowWidth = a1.props.size.X.Offset
                                    - a1.props.tokens.Gap.Small * 2,
                                formFactor = a1.props.formFactor,
                                tabList = a1.props.tabList,
                                isClientView = v1,
                                onClientButton = a1.onClientButton,
                                onServerButton = a1.onServerButton,
                                onSearchTermChanged = a1.onSearchTermChanged,
                                searchTerm = a1.state.searchTerm,
                                refForParent = a1.utilRef,
                                onHeightChanged = a1.onUtilTabHeightChanged,
                            }
                        ),
                        LuauHeapView = Roact.createElement(
                            LuauHeapView,
                            {
                                layoutOrder = 2,
                                size = UDim2.fromScale(1, 0),
                                data = a1.filterSnapshots(v2.snapshots, a1.state.searchTerm, a1.version),
                                activeSnapshot = v2.active,
                                compareSnapshot = v2.compare,
                                onCreateSnapshot = a1.onCreateSnapshot,
                                onClearSnapshots = a1.onClearSnapshots,
                                captureTarget = if not clientCapture.isLoading then
                                    nil
                                else
                                    if not v1 then "Server" else "Client",
                                captureError = clientCapture.error,
                                searchTerm = a1.state.searchTerm,
                                tokens = a1.props.tokens,
                            }
                        ),
                    }
                ),
            }
        )
    end

    local size = a1.props.size
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local utilTabHeight = a1.state.utilTabHeight
    local v3, v4 = a1:getActiveState()

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = size,
            BackgroundColor3 = Constants.Color.BaseGray,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, MainRowPadding),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            UtilAndTab = Roact.createElement(
                UtilAndTab,
                {
                    layoutOrder = 1,
                    windowWidth = size.X.Offset,
                    formFactor = formFactor,
                    tabList = tabList,
                    isClientView = v3,
                    onClientButton = a1.onClientButton,
                    onServerButton = a1.onServerButton,
                    refForParent = a1.utilRef,
                    onHeightChanged = a1.onUtilTabHeightChanged,
                    onSearchTermChanged = a1.onSearchTermChanged,
                },
                {
                    Roact.createElement(
                        BoxButton,
                        {text = "Create Snapshot", onClicked = a1.onCreateSnapshot}
                    ),
                    (Roact.createElement(
                        BoxButton,
                        {text = "Clear Snapshots", onClicked = a1.onClearSnapshots}
                    )),
                }
            ),
            LuauHeapView = Roact.createElement(
                LuauHeapView,
                {
                    layoutOrder = 2,
                    size = UDim2.new(1, 0, 1, -utilTabHeight),
                    data = a1.filterSnapshots(v4.snapshots, a1.state.searchTerm, a1.version),
                    activeSnapshot = v4.active,
                    compareSnapshot = v4.compare,
                }
            ),
        }
    )
end

local u153 = RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 598
        return {
            isClientView = a1.LuauHeap.isClientView,
            client = a1.LuauHeap.client,
            server = a1.LuauHeap.server,
        }
    end,
    function(a1) -- Line: 607; upvalues: SetLuauHeapState (val), SetLuauHeapProfileTarget (val)
        return {
            dispatchSetLuauHeapState = function(a1_2, a2) -- Line: 609; upvalues: a1 (val), SetLuauHeapState (upval); types: a1_2: boolean
                a1(SetLuauHeapState(a1_2, a2))
            end,
            dispatchSetLuauHeapProfileTarget = function(a1_2) -- Line: 612; upvalues: a1 (val), SetLuauHeapProfileTarget (upval); types: a1_2: boolean
                a1(SetLuauHeapProfileTarget(a1_2))
            end,
        }
    end
)(if not FFlagLuauHeapProfilerFoundationUI then DataConsumer(v1, "LuauHeapData") else v1)

local function ThemedMainView(a1)
    -- Line: 629
    -- upvalues: Foundation (val), Roact (val), u153 (val)
    -- types: a1: table
    return Roact.createElement(
        u153,
        {
            size = a1.size,
            formFactor = a1.formFactor,
            tabList = a1.tabList,
            tokens = Foundation.Hooks.useTokens(),
            styleSheet = Foundation.Hooks.useStyleSheet(),
        }
    )
end

if FFlagLuauHeapProfilerFoundationUI then
    return function(a1)
        -- Line: 641
        -- upvalues: React (val), ReactFocusNavigation (val), Roact (val), Foundation (val), FocusNavigationUtils (val)
        -- upvalues: ThemedMainView (val)
        -- types: a1: table
        local v1, u5 = React.useState(nil)
        React.useEffect(
            function() -- Line: 643; upvalues: ReactFocusNavigation (upval), u5 (val)
                local u6 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
                u5(u6)

                return function() -- Line: 646; upvalues: u6 (val)
                    u6:teardown()
                end
            end,
            {}
        )

        return Roact.createElement(
            Foundation.FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                FocusNavigation = Roact.createElement(
                    ReactFocusNavigation.FocusNavigationContext.Provider,
                    {value = v1},
                    {
                        Registry = Roact.createElement(
                            FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
                            nil,
                            {View = Roact.createElement(ThemedMainView, a1)}
                        ),
                    }
                ),
            }
        )
    end
end

return u153