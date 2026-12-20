-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.MainViewScriptProfiler
-- Decompile time: 29.47 ms

local annotateSearchFilterNodes, getGCOverhead
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ScriptProfilerService = game:GetService("ScriptProfilerService")
local Players = game:GetService("Players")
local Immutable = require(script.Parent.Parent.Parent.Immutable)
local Components = script.Parent.Parent.Parent.Components
local UtilAndTab = require(Components.UtilAndTab)
local BoxButton = require(Components.BoxButton)
local DropDown = require(Components.DropDown)
local ProfilerView = require(script.Parent.ProfilerView)
local ProfilerFunctionsView = require(script.Parent.ProfilerFunctionsView)

require(script.Parent.ProfilerDataFormatV2)

local ProfilerExportView = require(script.Parent.ProfilerExportView)
local MobileSettingsView = require(script.Parent.MobileSettingsView)
local ProfilerUtil = require(script.Parent.ProfilerUtil)
local getPluginFlag = ProfilerUtil.getPluginFlag
local getDurations = ProfilerUtil.getDurations
local formatFrequency = ProfilerUtil.formatFrequency
local Actions = script.Parent.Parent.Parent.Actions
local SetScriptProfilerState = require(Actions.SetScriptProfilerState)
local SetIsProfiling = require(script.Parent.Actions.SetIsProfiling)
local SetData = require(script.Parent.Actions.SetData)
local SetThreads = require(script.Parent.Actions.SetThreads)
local SetTimerState = require(script.Parent.Actions.SetTimerState)
local ClearStateForNewProfilingSession = require(script.Parent.Actions.ClearStateForNewProfilingSession)
local SetAverage = require(script.Parent.Actions.SetAverage)
local SetFrequency = require(script.Parent.Actions.SetFrequency)
local SetDataView = require(script.Parent.Actions.SetDataView)
local SetLiveUpdate = require(script.Parent.Actions.SetLiveUpdate)
local SetShowPlugins = require(script.Parent.Actions.SetShowPlugins)
local SetShowGC = require(script.Parent.Actions.SetShowGC)
local SetSearchData = require(script.Parent.Actions.SetSearchData)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local SmallFrameHeight = Constants.UtilityBarFormatting.SmallFrameHeight
local MainWindowHeader = Constants.Font.MainWindowHeader
local MainWindowHeader_2 = Constants.DefaultFontSize.MainWindowHeader
local Text = Constants.Color.Text
local UnselectedGray = Constants.Color.UnselectedGray
local v1 = Roact.PureComponent:extend("MainViewScriptProfiler")
local u186 = game:DefineFastFlag("ScriptProfilerShowPlugins2", false)
local u192 = game:DefineFastInt("ScriptProfilerLiveUpdateIntervalMS", 1000)
local u193 = {"Callgraph", "Functions"}

function annotateSearchFilterNodes(a1, a2, a3, a4, a5, a6)
    -- Line: 64
    -- upvalues: annotateSearchFilterNodes (val)
    -- types: a2: table, a3: table, a4: number, a5: number, a6: boolean
    local v1
    local v2 = a1.Nodes[a5]

    if not v2.Children then
        a3[a5] = a4 > 0 and a2[a4] or a6
        local v3 = false

        if a4 > 0 then
            v3 = a2[a4]
        end

        return v3
    end

    local Children = v2.Children
    local v4 = false

    if a4 > 0 and a2[a4] then
        a3[a5] = true

        for k, v in pairs(Children) do
            a3[v] = true
            annotateSearchFilterNodes(a1, a2, a3, k, v, true)
        end

        return true
    end

    for k2, i in pairs(Children) do
        v1 = annotateSearchFilterNodes(a1, a2, a3, k2, i, a6)
        v4 = v4 or v1
    end

    if v4 or a6 then
        a3[a5] = true
    end

    return v4
end

local function generateSearchFilters(a1, a2)
    -- Line: 109
    -- upvalues: ProfilerUtil (val), annotateSearchFilterNodes (val)
    -- types: a2: string
    local NodeId, v1, v2, v3, v4

    if a2 == "" then
        return nil, nil
    end

    local data = a1.data

    if not data then
        return nil, nil
    end

    local v5 = table.create(#data.Functions, false)

    for i, j in data.Functions do
        v4 = ProfilerUtil.getName(data, j)

        if v4 and string.find(v4, a2, 1, true) then
            v5[i] = true
        end
    end

    local v6 = table.create(#data.Nodes, false)
    local v7 = nil
    local v8 = nil

    for k, n in data.Categories, v7, v8 do
        NodeId = n.NodeId
        v1 = data.Nodes[NodeId]

        if v1.Children then
            v2 = false

            for k2, v in pairs(v1.Children) do
                v3 = annotateSearchFilterNodes(data, v5, v6, k2, v, false)
                v2 = v2 or v3
            end

            if v2 then
                v6[NodeId] = true
            end
        else
            v6[NodeId] = false
        end
    end

    for m, i5 in data.Functions do
        if v5[m] ~= true and not ProfilerUtil.getName(data, i5) then
            v1 = ProfilerUtil.getSourceName(data, i5)

            if v1 and string.find(v1, a2, 1, true) then
                v5[m] = true
            end
        end
    end

    return v5, v6
end

local function generatePluginDurationOffsets(a1, a2)
    -- Line: 153
    -- upvalues: getPluginFlag (val), getDurations (val)
    -- types: a1: table
    local Children, v1, v2, v3, v4

    if not a2 then
        return {}, {}
    end

    assert(a2.Version == 2)

    local v5 = table.create(#a2.Categories, 0)
    local v6 = table.create(#a2.Categories, 0)
    local v7 = 0
    local v8 = 0
    local Categories = a2.Categories
    local v9 = nil
    local v10 = nil
    local v11, v12 = a2, a1

    for i, j in Categories, v9, v10 do
        v1 = v11.Nodes[j.NodeId]
        v2 = 0
        v3 = 0
        Children = v1.Children

        if Children then
            for k, v in pairs(Children) do
                v4 = v11.Functions[k]

                if getPluginFlag(v11, v11.Functions[k]) then
                    v2 = v2 + getDurations(v11, v)

                    if #v12 > 0 then
                        v3 = v3 + v12[v]
                    end
                end
            end
        end

        v5[i] = v2
        v6[i] = v3
        v7 = v7 + v2
        v8 = v8 + v3
    end

    v5.Total = v7
    v6.Total = v7

    return v5, v6
end

function getGCOverhead(a1, a2, a3, a4, a5) -- Line: 203; upvalues: getGCOverhead (val); types: a1: table, a2: table
    local v1 = a3.Nodes[a4]
    local v2 = 0

    if v1.Children then
        local TotalDuration
        local v3, v4, v5, v6 = a5, a3, a1, a2

        for k, v in pairs(v1.Children) do
            TotalDuration = if k ~= v3 then
                getGCOverhead(v5, v6, v4, v, v3)
            else
                v4.Nodes[v].TotalDuration
            v5[k] = v5[k] + TotalDuration
            v6[v] = TotalDuration
            v2 = v2 + TotalDuration
        end
    end

    return v2
end

local function generateGCOverheadOffsets(a1) -- Line: 231; upvalues: getGCOverhead (val)
    if a1 and a1.GCFuncId then
        local NodeId, v1
        local GCFuncId = a1.GCFuncId
        local v2 = table.create(#a1.Functions, 0)
        local v3 = table.create(#a1.Nodes, 0)
        local v4 = 0

        for i, j in a1.Categories do
            NodeId = j.NodeId
            v1 = getGCOverhead(v2, v3, a1, NodeId, GCFuncId)
            v4 = v4 + v1
            v3[NodeId] = v1
        end

        v3.Total = v4

        return v2, v3
    end

    return {}, {}
end

function v1:getActiveState() -- Line: 259
    local isClientView = self.props.isClientView

    if self.props.isClientView then
        return isClientView, self.props.client
    end

    return isClientView, self.props.server
end

function v1:getState(a2) -- Line: 263
    if a2 then
        return self.props.client
    end

    return self.props.server
end

function v1.UpdateState(a1, a2, a3) -- Line: 267
    if a2 then
        a1.props.dispatchSetScriptProfilerState(nil, nil, a3, nil)
        return
    end

    a1.props.dispatchSetScriptProfilerState(nil, nil, nil, a3)
end

local function OnNewProfilingData(a1, a2, a3)
    -- Line: 275
    -- upvalues: ScriptProfilerService (val), generateGCOverheadOffsets (val), u186 (val)
    -- upvalues: generatePluginDurationOffsets (val)
    -- types: a3: string?
    a1.serializedData = a3
    a1.data = ScriptProfilerService:DeserializeJSON(a3)
    local v1, v2 = generateGCOverheadOffsets(a1.data)
    a1.gcFunctionOffsets = v1
    a1.gcNodeOffsets = v2

    if u186 then
        v1, v2 = generatePluginDurationOffsets(a1.gcNodeOffsets, a1.data)
        a1.pluginOffsets = v1
        a1.pluginGCOffsets = v2
    end

    v1 = if not a1.data then 0 else #a1.data.Nodes
    v2 = if not a2.data then 0 else #a2.data.Nodes
    local v3 = table.create(v1, false)

    table.move(a2.expandedNodes, 1, v2, 1, v3)

    a1.expandedNodes = v3
end

function v1.init(a1)
    -- Line: 293
    -- upvalues: ScriptProfilerService (val), Players (val), u192 (val), generateSearchFilters (val), Roact (val)
    local function StartScriptProfiling(a1, a2) -- Line: 294; upvalues: ScriptProfilerService (upval), Players (upval)
        if a1 then
            ScriptProfilerService:ClientStart(Players.LocalPlayer, a2.frequency)
            return
        end

        ScriptProfilerService:ServerStart(a2.frequency)
    end

    local function StopScriptProfiling(a1) -- Line: 302; upvalues: ScriptProfilerService (upval), Players (upval)
        if not a1 then
            ScriptProfilerService:ServerStop()
        else
            ScriptProfilerService:ClientStop(Players.LocalPlayer)
        end

        return nil
    end

    local function RequestNewData(a1) -- Line: 311; upvalues: ScriptProfilerService (upval), Players (upval)
        if a1 then
            ScriptProfilerService:ClientRequestData(Players.LocalPlayer)
            return
        end

        ScriptProfilerService:ServerRequestData()
    end

    local function StopTimedProfiling(a1_2)
        -- Line: 319
        -- upvalues: a1 (val), ScriptProfilerService (upval), Players (upval)
        if a1:getState(a1_2).isProfiling then
            if not a1_2 then
                ScriptProfilerService:ServerStop()
            else
                ScriptProfilerService:ClientStop(Players.LocalPlayer)
            end

            a1.props.dispatchSetIsProfiling(a1_2, false)

            if a1_2 then
                ScriptProfilerService:ClientRequestData(Players.LocalPlayer)
                return
            end

            ScriptProfilerService:ServerRequestData()
        end
    end

    function a1.onUtilTabHeightChanged(a1_2) -- Line: 331; upvalues: a1 (val)
        a1:setState({utilTabHeight = a1_2})
    end

    local function UpdateTimedProfilingTimer(a1_2) -- Line: 337; upvalues: a1 (val)
        local timedProfilingCountdown

        while task.wait(0.5) do
            timedProfilingCountdown = a1:getState(a1_2).timedProfilingCountdown

            if timedProfilingCountdown <= 0 then
                break
            end

            a1.props.dispatchSetTimer(
                a1_2,
                {timedProfilingCountdown = timedProfilingCountdown - 0.5}
            )
        end
    end

    local function LiveUpdate(a1_2)
        -- Line: 352
        -- upvalues: u192 (upval), a1 (val), ScriptProfilerService (upval), Players (upval)
        while task.wait(u192 / 1000) do
            if a1:getState(a1_2).liveUpdate then
                if not a1_2 then
                    ScriptProfilerService:ServerRequestData()
                else
                    ScriptProfilerService:ClientRequestData(Players.LocalPlayer)
                end
            end
        end
    end

    function a1.onBeginProfile()
        -- Line: 362
        -- upvalues: a1 (val), ScriptProfilerService (upval), Players (upval), UpdateTimedProfilingTimer (val)
        -- upvalues: LiveUpdate (val)
        local u3, v1 = a1:getActiveState()

        if not u3 then
            ScriptProfilerService:ServerStart(v1.frequency)
        else
            ScriptProfilerService:ClientStart(Players.LocalPlayer, v1.frequency)
        end

        a1.props.dispatchSetIsProfiling(u3, true)
        a1.props.dispatchClearStateForNewSession(u3)

        local v2 = {}

        if 0 < v1.timedProfilingDuration then
            a1.props.dispatchSetTimer(
                u3,
                {timedProfilingCountdown = v1.timedProfilingDuration}
            )

            v2.timedProfilingThread = task.delay(
                v1.timedProfilingDuration,
                function()
                    -- Line: 375
                    -- upvalues: u3 (val), a1 (upval), ScriptProfilerService (upval), Players (upval)
                    local v1 = u3

                    if a1:getState(v1).isProfiling then
                        if not v1 then
                            ScriptProfilerService:ServerStop()
                        else
                            ScriptProfilerService:ClientStop(Players.LocalPlayer)
                        end

                        a1.props.dispatchSetIsProfiling(v1, false)

                        if v1 then
                            ScriptProfilerService:ClientRequestData(Players.LocalPlayer)
                            return
                        end

                        ScriptProfilerService:ServerRequestData()
                    end
                end
            )
            v2.timedProfilingTimerThread = task.spawn(function()
                -- Line: 379
                -- upvalues: UpdateTimedProfilingTimer (upval), u3 (val)
                UpdateTimedProfilingTimer(u3)
            end)
        end

        v2.liveUpdateThread = task.spawn(LiveUpdate, u3)
        a1.props.dispatchSetThreads(u3, v2)
    end

    function a1.onEndProfile() -- Line: 389; upvalues: a1 (val), ScriptProfilerService (upval), Players (upval)
        local v1, v2 = a1:getActiveState()

        if not v1 then
            ScriptProfilerService:ServerStop()
        else
            ScriptProfilerService:ClientStop(Players.LocalPlayer)
        end

        local v3 = {}

        if v2.timedProfilingThread then
            task.cancel(v2.timedProfilingThread)

            v3.timedProfilingThread = nil
        end

        if v2.timedProfilingTimerThread then
            task.cancel(v2.timedProfilingTimerThread)

            v3.timedProfilingTimerThread = nil
        end

        if v2.liveUpdateThread then
            task.cancel(v2.liveUpdateThread)

            v3.liveUpdateThread = nil
        end

        a1.props.dispatchSetThreads(
            v1,
            {}
        )

        a1.props.dispatchSetIsProfiling(v1, false)

        if v1 then
            ScriptProfilerService:ClientRequestData(Players.LocalPlayer)
            return
        end

        ScriptProfilerService:ServerRequestData()
    end

    function a1.toggleTimedProfiling() -- Line: 417; upvalues: a1 (val)
        local v1, v2 = a1:getActiveState()
        local timedProfilingDuration = v2.timedProfilingDuration

        a1.props.dispatchSetTimer(
            v1,
            {
                timedProfilingDuration = if timedProfilingDuration ~= 0 then
                    if timedProfilingDuration ~= 60 then
                        if timedProfilingDuration ~= 300 then 0 else 600
                    else
                        300
                else
                    60,
            }
        )
    end

    function a1.toggleAverage() -- Line: 435; upvalues: a1 (val)
        local v1, v2 = a1:getActiveState()
        local average = v2.average

        a1.props.dispatchSetAverage(v1, if average ~= 0 then if average ~= 1 then if average ~= 60 then if average ~= 300 then 0 else 600 else 300 else 60 else 1)
    end

    function a1.toggleUnits() -- Line: 455; upvalues: a1 (val)
        a1.props.dispatchSetScriptProfilerState(nil, not a1.props.usePercentages, nil, nil)
    end

    function a1.toggleFrequency() -- Line: 459; upvalues: a1 (val)
        local v1, v2 = a1:getActiveState()
        a1.props.dispatchSetFrequency(v1, if v2.frequency ~= 1000 then 1000 else 10000)
    end

    function a1.onClientButton() -- Line: 473; upvalues: a1 (val)
        a1.props.dispatchSetScriptProfilerState(true)
    end

    function a1.onServerButton() -- Line: 477; upvalues: a1 (val)
        a1.props.dispatchSetScriptProfilerState(false)
    end

    function a1.dataViewDropDownCallback(a1_2) -- Line: 481; upvalues: a1 (val)
        local v1, v2 = a1:getActiveState()
        local isFunctionsView = v2.isFunctionsView

        if a1_2 == 1 then
            isFunctionsView = false
        elseif a1_2 == 2 then
            isFunctionsView = true
        end

        a1.props.dispatchSetDataView(v1, isFunctionsView)
    end

    function a1.onCheckboxChanged(a1_2, a2) -- Line: 495; upvalues: a1 (val)
        local isClientView = a1.props.isClientView

        if a1_2 == "Live" then
            a1.props.dispatchSetLiveUpdate(isClientView, a2)
            return
        end

        if a1_2 == "Plugins" then
            a1.props.dispatchSetShowPlugins(isClientView, a2)
            return
        end

        if a1_2 == "GC" then
            a1.props.dispatchSetShowGC(isClientView, a2)
        end
    end

    function a1.onSearchTermChanged(a1_2) -- Line: 507; upvalues: a1 (val), generateSearchFilters (upval)
        local v1, v2 = a1:getActiveState()
        local v3, v4 = generateSearchFilters(v2, a1_2)

        a1.props.dispatchSetSearchData(
            v1,
            {searchTerm = a1_2, searchFilterFlat = v3 or {}, searchFilterGraph = v4 or {}}
        )
    end

    a1.utilRef = Roact.createRef()
    a1.state = {utilTabHeight = 0}
end

function v1.didMount(a1) -- Line: 525; upvalues: ScriptProfilerService (val), OnNewProfilingData (val)
    a1:setState({utilTabHeight = a1.utilRef.current.Size.Y.Offset})

    a1.scriptProfilerConnection = ScriptProfilerService.OnNewData:Connect(function(a1_2, a2)
        -- Line: 531
        -- upvalues: a1 (val), OnNewProfilingData (upval)
        local v1
        local v2 = a1:getState(a1_2 ~= nil)
        local v3 = {}

        OnNewProfilingData(v3, v2, a2)
        a1.props.dispatchSetData(v1, v3)
    end)
end

function v1.willUnmount(a1) -- Line: 543
    a1.scriptProfilerConnection:Disconnect()

    a1.scriptProfilerConnection = nil
end

function v1.didUpdate(a1) -- Line: 548
    local Size = a1.utilRef.current.Size

    if Size.Y.Offset ~= a1.state.utilTabHeight then
        a1:setState({utilTabHeight = Size.Y.Offset})
    end
end

local function formatTimer(a1) -- Line: 557; upvalues: ProfilerUtil (val); types: a1: number?
    local v1 = ProfilerUtil.formatTimer(a1)

    if v1 ~= "" then
        return ": " .. v1
    end

    return v1
end

function v1:renderUtilButtons(a2, a3, a4)
    -- Line: 567
    -- upvalues: Roact (val), BoxButton (val), formatFrequency (val), MainWindowHeader_2 (val), Text (val)
    -- upvalues: MainWindowHeader (val), Constants (val), UnselectedGray (val), ProfilerUtil (val), DropDown (val)
    -- upvalues: SmallFrameHeight (val), u193 (val)
    local v1
    local isProfiling = a2.isProfiling
    local v2 = {}
    local createElement = Roact.createElement
    local v3 = {text = if not isProfiling then "Start" else "Stop"}
    local onEndProfile = isProfiling and self.onEndProfile or self.onBeginProfile
    v3.onClicked = onEndProfile

    table.insert(v2, (createElement(BoxButton, v3)))

    if not a4 then
        table.insert(
            v2,
            (Roact.createElement(
                BoxButton,
                {
                    text = if not self.props.usePercentages then "Unit: ms" else "Unit: %",
                    onClicked = self.toggleUnits,
                }
            ))
        )
    end

    if not a4 then
        local createElement_3 = Roact.createElement
        v3 = {
            Text = "Freq: " .. formatFrequency(a2.frequency),
            TextSize = MainWindowHeader_2,
            TextColor3 = Text,
            Font = MainWindowHeader,
            AutoButtonColor = true,
            BackgroundColor3 = if not isProfiling then UnselectedGray else Constants.Color.InactiveBox,
            BackgroundTransparency = 0,
        }

        v3[Roact.Event.Activated] = function() -- Line: 608; upvalues: isProfiling (val), self (val)
            if not isProfiling then
                self.toggleFrequency()
            end
        end

        table.insert(v2, (createElement_3("TextButton", v3)))
    end

    if not a4 then
        local createElement_4 = Roact.createElement
        v3 = {}
        v1 = ProfilerUtil.formatTimer(if not isProfiling then a2.timedProfilingDuration else a2.timedProfilingCountdown)
        v3.Text = "Time" .. (if v1 == "" then v1 else ": " .. v1)
        v3.TextSize = MainWindowHeader_2
        v3.TextColor3 = Text
        v3.Font = MainWindowHeader
        v3.AutoButtonColor = true
        v3.BackgroundColor3 = if not isProfiling then UnselectedGray else Constants.Color.InactiveBox
        v3.BackgroundTransparency = 0

        v3[Roact.Event.Activated] = function() -- Line: 631; upvalues: isProfiling (val), self (val)
            if not isProfiling then
                self.toggleTimedProfiling()
            end
        end

        table.insert(v2, (createElement_4("TextButton", v3)))
    end

    if not a4 then
        local createElement_5 = Roact.createElement
        v3 = {}
        v1 = ProfilerUtil.formatTimer(a2.average)
        v3.Text = "Average" .. (if v1 == "" then v1 else ": " .. v1)
        v3.TextSize = MainWindowHeader_2
        v3.TextColor3 = Text
        v3.Font = MainWindowHeader
        v3.AutoButtonColor = true
        v3.BackgroundColor3 = if not isProfiling then UnselectedGray else Constants.Color.InactiveBox
        v3.BackgroundTransparency = 0

        v3[Roact.Event.Activated] = function() -- Line: 653; upvalues: isProfiling (val), self (val)
            if not isProfiling then
                self.toggleAverage()
            end
        end

        table.insert(v2, (createElement_5("TextButton", v3)))
    end

    if not a4 then
        table.insert(
            v2,
            (Roact.createElement(
                BoxButton,
                {text = "Export", onClicked = self.props.dispatchStartExport}
            ))
        )
    end

    if not a4 then
        table.insert(
            v2,
            (Roact.createElement(
                DropDown,
                {
                    buttonSize = UDim2.new(0, 100, 0, SmallFrameHeight),
                    dropDownList = u193,
                    selectedIndex = if not a2.isFunctionsView then 1 else 2,
                    onSelection = self.dataViewDropDownCallback,
                }
            ))
        )
    end

    if a3 then
        table.insert(
            v2,
            (Roact.createElement(
                BoxButton,
                {
                    text = "More...",
                    onClicked = function() -- Line: 689; upvalues: self (val)
                        self.props.dispatchShowMobileSettings()
                    end,
                }
            ))
        )
    end

    return v2
end

function v1:renderUtilAndTab(a2, a3)
    -- Line: 699
    -- upvalues: Roact (val), UtilAndTab (val), Immutable (val)
    -- types: self: table, a2: table, a3: table
    return Roact.createElement(
        UtilAndTab,
        Immutable.JoinDictionaries(
            {
                layoutOrder = 1,
                windowWidth = self.props.size.X.Offset,
                formFactor = self.props.formFactor,
                tabList = self.props.tabList,
                refForParent = self.utilRef,
                onHeightChanged = self.onUtilTabHeightChanged,
            },
            a2
        ),
        a3
    )
end

function v1:renderExportView()
    -- Line: 719
    -- upvalues: Roact (val), Constants (val), MainRowPadding (val), BoxButton (val), ProfilerExportView (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = self.props.size,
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
            UtilAndTab = self:renderUtilAndTab(
                {},
                {
                    Roact.createElement(
                        BoxButton,
                        {text = "Exit", onClicked = self.props.dispatchFinishedExporting}
                    ),
                }
            ),
            ExportView = Roact.createElement(
                ProfilerExportView,
                {size = UDim2.new(1, 0, 1, -self.state.utilTabHeight)}
            ),
        }
    )
end

function v1:renderMobileSettingsUI()
    -- Line: 748
    -- upvalues: Roact (val), Constants (val), MainRowPadding (val), BoxButton (val), MobileSettingsView (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = self.props.size,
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
            UtilAndTab = self:renderUtilAndTab(
                {},
                {
                    Roact.createElement(
                        BoxButton,
                        {text = "Export", onClicked = self.props.dispatchStartExport}
                    ),
                    (Roact.createElement(
                        BoxButton,
                        {text = "Exit", onClicked = self.props.dispatchHideMobileSettings}
                    )),
                }
            ),
            MobileSettingsView = Roact.createElement(
                MobileSettingsView,
                {size = UDim2.new(1, 0, 1, -self.state.utilTabHeight)}
            ),
        }
    )
end

function v1:renderProfilerView(a2, a3, a4, a5)
    -- Line: 783
    -- upvalues: Roact (val), Constants (val), MainRowPadding (val), ProfilerFunctionsView (val), ProfilerView (val)
    -- upvalues: u186 (val)
    local isProfiling = a3.isProfiling
    local data = a3.data
    local usePercentages = self.props.usePercentages
    local isFunctionsView = a3.isFunctionsView
    local rootNode = a3.rootNode
    local rootNodeName = a3.rootNodeName
    local rootFunc = a3.rootFunc
    local size = self.props.size
    local utilTabHeight = self.state.utilTabHeight
    local v1 = nil

    if data and data.SessionStartTime and data.SessionEndTime then
        v1 = data.SessionEndTime - data.SessionStartTime
    end

    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = size,
        BackgroundColor3 = Constants.Color.BaseGray,
    }
    local v3 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, MainRowPadding),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UtilAndTab = self:renderUtilAndTab(
            {
                isClientView = a2,
                onClientButton = self.onClientButton,
                onServerButton = self.onServerButton,
                orderedCheckboxState = a5,
                onCheckboxChanged = self.onCheckboxChanged,
                onSearchTermChanged = self.onSearchTermChanged,
                searchTerm = a3.searchTerm,
            },
            a4
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = {layoutOrder = 2, size = UDim2.new(1, 0, 1, -utilTabHeight)}
    local searchFilterFlat = if not isFunctionsView then
        a3.searchFilterGraph
    else
        a3.searchFilterFlat
    v4.searchFilter = searchFilterFlat
    v4.data = data
    v4.profiling = isProfiling
    v4.showAsPercentages = usePercentages
    v4.sessionLength = v1
    v4.rootNode = rootNode
    v4.rootFunc = rootFunc
    v4.rootNodeName = rootNodeName
    v4.average = a3.average
    local showPlugins = a3.showPlugins or not u186
    v4.showPlugins = showPlugins
    v4.pluginOffsets = a3.pluginOffsets
    v4.showGC = a3.showGC
    v4.gcFunctionOffsets = a3.gcFunctionOffsets
    v4.gcNodeOffsets = a3.gcNodeOffsets
    v4.pluginGCOffsets = a3.pluginGCOffsets
    v4.expandedNodes = if not isFunctionsView then a3.expandedNodes else nil
    v3.ProfilerView = createElement_3(if not isFunctionsView then ProfilerView else ProfilerFunctionsView, v4)

    return createElement("Frame", v2, v3)
end

function v1.render(a1) -- Line: 847; upvalues: Constants (val), u186 (val)
    local v1

    if a1.props.isExporting then
        return a1:renderExportView()
    end

    if a1.props.isShowingMobileSettings then
        return a1:renderMobileSettingsUI()
    end

    local formFactor = a1.props.formFactor
    local v2, v3 = a1:getActiveState()
    local v4 = {}
    local v5 = 1

    if not (formFactor == Constants.FormFactor.Small) then
        v4[1] = {name = "Live", state = v3.liveUpdate}

        if u186 then
            v5 = v5 + 1
            v4[v5] = {name = "Plugins", state = v3.showPlugins}
        end

        v5 = v5 + 1
        v4[v5] = {name = "GC", state = v3.showGC}
    end

    return a1:renderProfilerView(v2, v3, a1:renderUtilButtons(v3, v1, v1), v4)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 882
        return {
            isClientView = a1.ScriptProfiler.isClientView,
            usePercentages = a1.ScriptProfiler.usePercentages,
            isExporting = a1.ScriptProfiler.isExporting,
            isShowingMobileSettings = a1.ScriptProfiler.isShowingMobileSettings,
            client = a1.ScriptProfiler.client,
            server = a1.ScriptProfiler.server,
        }
    end,
    function(a1)
        -- Line: 894
        -- upvalues: SetScriptProfilerState (val), SetIsProfiling (val), SetData (val), SetThreads (val)
        -- upvalues: SetTimerState (val), ClearStateForNewProfilingSession (val), SetAverage (val), SetFrequency (val)
        -- upvalues: SetDataView (val), SetLiveUpdate (val), SetShowPlugins (val), SetShowGC (val), SetSearchData (val)
        return {
            dispatchSetScriptProfilerState = function(a1_2, a2, a3, a4) -- Line: 896; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(a1_2, a2, a3, a4))
            end,
            dispatchSetIsProfiling = function(a1_2, a2) -- Line: 900; upvalues: a1 (val), SetIsProfiling (upval)
                a1(SetIsProfiling(a1_2, a2))
            end,
            dispatchSetData = function(a1_2, a2) -- Line: 904; upvalues: a1 (val), SetData (upval)
                a1(SetData(a1_2, a2))
            end,
            dispatchSetThreads = function(a1_2, a2) -- Line: 908; upvalues: a1 (val), SetThreads (upval)
                a1(SetThreads(a1_2, a2))
            end,
            dispatchSetTimer = function(a1_2, a2) -- Line: 912; upvalues: a1 (val), SetTimerState (upval)
                a1(SetTimerState(a1_2, a2))
            end,
            dispatchClearStateForNewSession = function(a1_2) -- Line: 916; upvalues: a1 (val), ClearStateForNewProfilingSession (upval)
                a1(ClearStateForNewProfilingSession(a1_2))
            end,
            dispatchSetAverage = function(a1_2, a2) -- Line: 920; upvalues: a1 (val), SetAverage (upval)
                a1(SetAverage(a1_2, a2))
            end,
            dispatchSetFrequency = function(a1_2, a2) -- Line: 924; upvalues: a1 (val), SetFrequency (upval)
                a1(SetFrequency(a1_2, a2))
            end,
            dispatchSetDataView = function(a1_2, a2) -- Line: 928; upvalues: a1 (val), SetDataView (upval)
                a1(SetDataView(a1_2, a2))
            end,
            dispatchSetLiveUpdate = function(a1_2, a2) -- Line: 932; upvalues: a1 (val), SetLiveUpdate (upval)
                a1(SetLiveUpdate(a1_2, a2))
            end,
            dispatchSetShowPlugins = function(a1_2, a2) -- Line: 936; upvalues: a1 (val), SetShowPlugins (upval)
                a1(SetShowPlugins(a1_2, a2))
            end,
            dispatchSetShowGC = function(a1_2, a2) -- Line: 940; upvalues: a1 (val), SetShowGC (upval)
                a1(SetShowGC(a1_2, a2))
            end,
            dispatchSetSearchData = function(a1_2, a2) -- Line: 944; upvalues: a1 (val), SetSearchData (upval)
                a1(SetSearchData(a1_2, a2))
            end,
            dispatchStartExport = function() -- Line: 948; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(nil, nil, nil, nil, true))
            end,
            dispatchFinishedExporting = function() -- Line: 952; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(nil, nil, nil, nil, false))
            end,
            dispatchShowMobileSettings = function() -- Line: 956; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(nil, nil, nil, nil, nil, true))
            end,
            dispatchHideMobileSettings = function() -- Line: 960; upvalues: a1 (val), SetScriptProfilerState (upval)
                a1(SetScriptProfilerState(nil, nil, nil, nil, nil, false))
            end,
        }
    end
)(v1)