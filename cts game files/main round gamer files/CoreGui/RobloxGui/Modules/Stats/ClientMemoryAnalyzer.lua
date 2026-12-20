-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.ClientMemoryAnalyzer
-- Decompile time: 3.01 ms

local __FillInMemoryUsageTreeRecursive
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local BaseMemoryAnalyzer = require(CoreGui.RobloxGui.Modules.Stats.BaseMemoryAnalyzer)
local CommonUtil = require(CoreGui.RobloxGui.Modules.Common.CommonUtil)
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local TreeViewItem = require(CoreGui.RobloxGui.Modules.Stats.TreeViewItem)

local function __GetMemoryPerformanceStatsItem() -- Line: 19; upvalues: Stats (val), StatsUtils (val)
    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

    if PerformanceStats == nil then
        return nil
    end

    return (PerformanceStats:FindFirstChild(StatsUtils.StatNames[StatsUtils.StatType_Memory]))
end

function __FillInMemoryUsageTreeRecursive(a1, a2)
    -- Line: 30
    -- upvalues: StatsUtils (val), CommonUtil (val), __FillInMemoryUsageTreeRecursive (val)
    a1:setLabelAndValue(StatsUtils.GetMemoryAnalyzerStatName(a2.Name), (a2:GetValue()))

    for i, v in ipairs((CommonUtil.SortByName((a2:GetChildren())))) do
        __FillInMemoryUsageTreeRecursive(a1:getOrMakeChildById(v.Name), v)
    end
end

local u36 = {}

setmetatable(u36, BaseMemoryAnalyzer)

u36.__index = u36

function u36.new(a1) -- Line: 61; upvalues: BaseMemoryAnalyzer (val), u36 (val)
    local v1 = BaseMemoryAnalyzer.new(a1)
    setmetatable(v1, u36)

    v1._rootTreeViewItem = nil
    v1._shouldListenForUpdates = false
    v1._spawnedLoopScheduled = false

    return v1
end

function u36.startListeningForUpdates(a1) -- Line: 86
    a1._shouldListenForUpdates = true

    if a1._spawnedLoopScheduled then
        return
    end

    a1._spawnedLoopScheduled = true
    spawn(function() -- Line: 95; upvalues: a1 (val)
        while a1._shouldListenForUpdates do
            a1:refreshMemoryUsageTree()
            a1:renderUpdates()
            wait(1)
        end

        a1._spawnedLoopScheduled = false
    end)
end

function u36.stopListeningForUpdates(a1) -- Line: 107
    a1._shouldListenForUpdates = false
end

function u36:refreshMemoryUsageTree()
    -- Line: 112
    -- upvalues: TreeViewItem (val), Stats (val), StatsUtils (val), __FillInMemoryUsageTreeRecursive (val)
    local v1

    if self._rootTreeViewItem == nil then
        self._rootTreeViewItem = TreeViewItem.new("root", nil)
    end

    local PerformanceStats = Stats and Stats:FindFirstChild("PerformanceStats")

    if (if PerformanceStats ~= nil then
        PerformanceStats:FindFirstChild(StatsUtils.StatNames[StatsUtils.StatType_Memory])
    else
        nil)
        == nil then
        return nil
    end

    __FillInMemoryUsageTreeRecursive(self._rootTreeViewItem, v1)
end

function u36.getMemoryUsageTree(a1) -- Line: 125
    return a1._rootTreeViewItem
end

return u36