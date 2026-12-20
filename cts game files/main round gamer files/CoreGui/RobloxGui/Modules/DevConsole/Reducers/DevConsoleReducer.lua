-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.DevConsoleReducer
-- Decompile time: 1.25 ms

local Parent = script.Parent
local DevConsoleDisplayOptions = require(Parent.DevConsoleDisplayOptions)
local MainView = require(Parent.MainView)
local MemoryData = require(Parent.MemoryData)
local NetworkData = require(Parent.NetworkData)
local ScriptsData = require(Parent.ScriptsData)
local DataStoresData = require(Parent.DataStoresData)
local ServerStatsData = require(Parent.ServerStatsData)
local ServerJobsData = require(Parent.ServerJobsData)
local ActionBindingsData = require(Parent.ActionBindingsData)
local MicroProfiler = require(Parent.MicroProfiler)
local DebugVisualizationsData = require(Parent.DebugVisualizationsData)
local ScriptProfiler = require(Parent.ScriptProfiler)
local LuauHeap = require(Parent.LuauHeap)

return function(a1, a2)
    -- Line: 18
    -- upvalues: DevConsoleDisplayOptions (val), MainView (val), MemoryData (val), NetworkData (val), ScriptsData (val)
    -- upvalues: DataStoresData (val), ServerStatsData (val), ServerJobsData (val), ActionBindingsData (val)
    -- upvalues: MicroProfiler (val), DebugVisualizationsData (val), ScriptProfiler (val), LuauHeap (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {}
    return {
        DisplayOptions = DevConsoleDisplayOptions(v1.DisplayOptions, a2),
        MainView = MainView(v1.MainView, a2),
        MemoryData = MemoryData(v1.MemoryData, a2),
        NetworkData = NetworkData(v1.NetworkData, a2),
        ScriptsData = ScriptsData(v1.ScriptsData, a2),
        DataStoresData = DataStoresData(v1.DataStoresData, a2),
        ServerStatsData = ServerStatsData(v1.ServerStatsData, a2),
        ServerJobsData = ServerJobsData(v1.ServerJobsData, a2),
        ActionBindingsData = ActionBindingsData(v1.ActionBindingsData, a2),
        MicroProfiler = MicroProfiler(v1.MicroProfiler, a2),
        DebugVisualizationsData = DebugVisualizationsData(v1.DebugVisualizationsData, a2),
        ScriptProfiler = ScriptProfiler(v1.ScriptProfiler, a2),
        LuauHeap = LuauHeap(v1.LuauHeap, a2),
    }
end