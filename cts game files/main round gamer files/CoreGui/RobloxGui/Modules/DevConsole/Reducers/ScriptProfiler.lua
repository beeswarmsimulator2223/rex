-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.ScriptProfiler
-- Decompile time: 5.78 ms

local Immutable = require(script.Parent.Parent.Immutable)
local SetScriptProfilerState = require(script.Parent.Parent.Actions.SetScriptProfilerState)
local SetScriptProfilerRoot = require(script.Parent.Parent.Actions.SetScriptProfilerRoot)
local SetIsProfiling = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetIsProfiling)
local SetData = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetData)
local SetThreads = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetThreads)
local SetTimerState = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetTimerState)
local ClearStateForNewProfilingSession = require(script.Parent.Parent.Components.ScriptProfiler.Actions.ClearStateForNewProfilingSession)
local SetAverage = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetAverage)
local SetFrequency = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetFrequency)
local SetDataView = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetDataView)
local SetLiveUpdate = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetLiveUpdate)
local SetShowPlugins = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetShowPlugins)
local SetShowGC = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetShowGC)
local SetSearchData = require(script.Parent.Parent.Components.ScriptProfiler.Actions.SetSearchData)

require(script.Parent.Parent.Components.ScriptProfiler.ProfilerDataFormatV2)

local function GetSessionState(a1, a2) -- Line: 68
    if a1 then
        return a2.client
    end

    return a2.server
end

local function Update(a1, a2, a3) -- Line: 72; upvalues: Immutable (val); types: a2: table, a3: table
    local v1 = Immutable.JoinDictionaries(if not a1 then a2.server else a2.client, a3)
    return Immutable.JoinDictionaries(
        a2,
        {client = if not a1 then nil else v1, server = if not a1 then v1 else nil}
    )
end

return function(a1, a2)
    -- Line: 85
    -- upvalues: SetScriptProfilerState (val), Immutable (val), SetIsProfiling (val), Update (val), SetAverage (val)
    -- upvalues: SetFrequency (val), SetDataView (val), SetLiveUpdate (val), SetShowPlugins (val), SetShowGC (val)
    -- upvalues: SetSearchData (val), SetTimerState (val), SetData (val), SetThreads (val)
    -- upvalues: ClearStateForNewProfilingSession (val), SetScriptProfilerRoot (val)
    -- types: a1: table?, a2: table
    local v1, v2
    local v3 = a1
        or {
            isClientView = true,
            usePercentages = false,
            isExporting = false,
            isShowingMobileSettings = false,
            client = {
                isProfiling = false,
                frequency = 1000,
                timedProfilingDuration = 0,
                timedProfilingCountdown = 0,
                isFunctionsView = false,
                average = 0,
                searchTerm = "",
                rootNode = 0,
                rootFunc = 0,
                liveUpdate = false,
                showPlugins = false,
                showGC = false,
                searchFilterGraph = {},
                searchFilterFlat = {},
                pluginOffsets = {},
                gcFunctionOffsets = {},
                gcNodeOffsets = {},
                pluginGCOffsets = {},
                expandedNodes = {},
            },
            server = {
                isProfiling = false,
                frequency = 1000,
                timedProfilingDuration = 0,
                timedProfilingCountdown = 0,
                isFunctionsView = false,
                average = 0,
                searchTerm = "",
                rootNode = 0,
                rootFunc = 0,
                liveUpdate = false,
                showPlugins = false,
                showGC = false,
                searchFilterGraph = {},
                searchFilterFlat = {},
                pluginOffsets = {},
                gcFunctionOffsets = {},
                gcNodeOffsets = {},
                pluginGCOffsets = {},
                expandedNodes = {},
            },
        }

    if a2.type == SetScriptProfilerState.name then
        return (Immutable.JoinDictionaries(
            v3,
            {
                isClientView = a2.isClientView,
                usePercentages = a2.usePercentages,
                isExporting = a2.isExporting,
                isShowingMobileSettings = a2.isShowingMobileSettings,
                client = a2.clientSessionState,
                server = a2.serverSessionState,
            }
        ))
    end

    if a2.type == SetIsProfiling.name then
        return Update(
            a2.isClient,
            v3,
            {isProfiling = a2.isProfiling}
        )
    end

    if a2.type == SetAverage.name then
        return Update(
            a2.isClient,
            v3,
            {average = a2.average}
        )
    end

    if a2.type == SetFrequency.name then
        return Update(
            a2.isClient,
            v3,
            {frequency = a2.frequency}
        )
    end

    if a2.type == SetDataView.name then
        return Update(
            a2.isClient,
            v3,
            {isFunctionsView = a2.isFunctionsView}
        )
    end

    if a2.type == SetLiveUpdate.name then
        return Update(
            a2.isClient,
            v3,
            {liveUpdate = a2.liveUpdate}
        )
    end

    if a2.type == SetShowPlugins.name then
        return Update(
            a2.isClient,
            v3,
            {showPlugins = a2.showPlugins}
        )
    end

    if a2.type == SetShowGC.name then
        return Update(
            a2.isClient,
            v3,
            {showGC = a2.showGC}
        )
    end

    if a2.type == SetSearchData.name then
        return Update(
            a2.isClient,
            v3,
            {
                searchTerm = a2.state.searchTerm,
                searchFilterFlat = a2.state.searchFilterFlat,
                searchFilterGraph = a2.state.searchFilterGraph,
            }
        )
    end

    if a2.type == SetTimerState.name then
        return Update(
            a2.isClient,
            v3,
            {
                timedProfilingDuration = a2.state.timedProfilingDuration,
                timedProfilingCountdown = a2.state.timedProfilingCountdown,
            }
        )
    end

    if a2.type == SetData.name then
        v1 = table.clone(if not a2.isClient then v3.server else v3.client)
        v1.data = a2.state.data
        v1.serializedData = a2.state.serializedData
        local pluginOffsets = a2.state.pluginOffsets or {}
        v1.pluginOffsets = pluginOffsets
        local pluginGCOffsets = a2.state.pluginGCOffsets or {}
        v1.pluginGCOffsets = pluginGCOffsets
        local gcFunctionOffsets = a2.state.gcFunctionOffsets or {}
        v1.gcFunctionOffsets = gcFunctionOffsets
        local gcNodeOffsets = a2.state.gcNodeOffsets or {}
        v1.gcNodeOffsets = gcNodeOffsets
        local expandedNodes = a2.state.expandedNodes or {}
        v1.expandedNodes = expandedNodes
        v2 = table.clone(v3)

        if not a2.isClient then
            v2.server = v1
        else
            v2.client = v1
        end

        return Immutable.JoinDictionaries(v3, v2)
    end

    if a2.type == SetThreads.name then
        v1 = table.clone(if not a2.isClient then v3.server else v3.client)
        v1.timedProfilingThread = a2.state.timedProfilingThread
        v1.timedProfilingTimerThread = a2.state.timedProfilingTimerThread
        v1.liveUpdateThread = a2.state.liveUpdateThread
        v2 = table.clone(v3)

        if not a2.isClient then
            v2.server = v1
        else
            v2.client = v1
        end

        return Immutable.JoinDictionaries(v3, v2)
    end

    if a2.type == ClearStateForNewProfilingSession.name then
        v1 = table.clone(if not a2.isClient then v3.server else v3.client)
        v1.rootNode = 0
        v1.rootFunc = 0
        v1.rootNodeName = nil
        v1.searchFilterFlat = {}
        v1.searchFilterGraph = {}
        v1.expandedNodes = {}
        v2 = table.clone(v3)

        if not a2.isClient then
            v2.server = v1
        else
            v2.client = v1
        end

        return Immutable.JoinDictionaries(v3, v2)
    end

    if a2.type ~= SetScriptProfilerRoot.name then
        return v3
    end

    v1 = {}
    v2 = table.clone(if not v3.isClientView then v3.server else v3.client)

    if v2.rootNode == a2.rootNode then
        v2.rootNode = 0
        v2.rootFunc = 0
        v2.rootNodeName = nil
    else
        v2.rootNode = a2.rootNode
        v2.rootFunc = a2.rootFunc
        v2.rootNodeName = a2.rootNodeName
    end

    if not v3.isClientView then
        v1.server = v2
    else
        v1.client = v2
    end

    return Immutable.JoinDictionaries(v3, v1)
end