-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Memory.ServerMemoryData
-- Decompile time: 6.03 ms

local recursiveSort
local Signal = require(script.Parent.Parent.Parent.Signal)
local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).MemoryFormatting.ChartHeaderNames
local u30 = tonumber((settings():GetFVariable("NewDevConsoleMaxGraphCount")))
local u31 = {}

u31[ChartHeaderNames[1]] = function(a1, a2) -- Line: 11
    return a1.name < a2.name
end

u31[ChartHeaderNames[2]] = function(a1, a2) -- Line: 14
    return a1.dataStats.dataSet:back().data < a2.dataStats.dataSet:back().data
end

local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local u44 = {}
u44.__index = u44

function u44.new() -- Line: 24; upvalues: u44 (val), Signal (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u44)

    v1._init = false
    v1._isRunning = false
    v1._totalMemory = 0
    v1._memoryData = {}
    v1._memoryDataSorted = {}
    v1._coreTreeData = {}
    v1._coreTreeDataSorted = {}
    v1._placeTreeData = {}
    v1._placeTreeDataSorted = {}
    v1._placeScriptTreeData = {}
    v1._placeScriptTreeDataSorted = {}
    v1._coreScriptTreeData = {}
    v1._coreScriptTreeDataSorted = {}
    v1._treeViewUpdated = Signal.new()
    v1._sortType = ChartHeaderNames[1]

    return v1
end

function u44:updateEntry(a2, a3, a4, a5) -- Line: 53; upvalues: CircularBuffer (val), u30 (val)
    local v1

    if not a2[a4] then
        local v2 = CircularBuffer.new(u30)
        v2:push_back({data = a5, time = self._lastUpdate})

        a2[a4] = {min = a5, max = a5, dataSet = v2}
        table.insert(
            a3,
            {name = a4, dataStats = a2[a4]}
        )

        return
    end

    local max = a2[a4].max
    local min = a2[a4].min
    local v3 = {data = a5, time = self._lastUpdate}
    local v4 = a2[a4].dataSet:push_back(v3)

    if v4 then
        v1 = a2[a4].dataSet:iterator()
        local v5 = v1:next()

        if max == v4.data then
            max = min

            while v5 do
                max = v5.data < max and max or v5.data
                v5 = v1:next()
            end
        end

        if min == v4.data then
            min = max

            while v5 do
                min = min < v5.data and min or v5.data
                v5 = v1:next()
            end
        end
    end

    v1 = a2[a4]
    v1.max = max < a5 and a5 or max
    v1 = a2[a4]
    v1.min = min < a5 and min or a5
end

function u44:updateEntryList(a2, a3, a4) -- Line: 109
    local v1
    local v2 = 0

    for k, v in pairs(a4) do
        v1 = v / 1048576
        v2 = v2 + v1

        self:updateEntry(a2, a3, k, v1)
    end

    local v3, v4, v5 = a4, a2, a3

    for k2, i in pairs(a2) do
        if v3[k2] == nil then
            v4[k2] = nil

            for i2, j in ipairs(v5) do
                if k2 == j.name then
                    table.remove(v5, i2)
                    break
                end
            end
        end
    end

    return v2
end

function u44:updateWithTreeStats(a2) -- Line: 138
    local v1 = {
        PlaceMemory = 0,
        CoreMemory = 0,
        UntrackedMemory = 0,
        PlaceScriptMemory = 0,
        CoreScriptMemory = 0,
    }

    for k, v in pairs(a2) do
        if k == "totalServerMemory" then
            self._totalMemory = v / 1048576
        elseif k == "developerTags" then
            v1.PlaceMemory = self:updateEntryList(self._placeTreeData, self._placeTreeDataSorted, v)
        elseif k == "internalCategories" then
            v1.CoreMemory = self:updateEntryList(self._coreTreeData, self._coreTreeDataSorted, v)
        elseif k == "placeScriptMemoryCategories" then
            v1.PlaceScriptMemory = self:updateEntryList(self._placeScriptTreeData, self._placeScriptTreeDataSorted, v)
        elseif k == "coreScriptMemoryCategories" then
            v1.CoreScriptMemory = self:updateEntryList(self._coreScriptTreeData, self._coreScriptTreeDataSorted, v)
        end
    end

    v1.UntrackedMemory = self._totalMemory - v1.PlaceMemory - v1.CoreMemory

    if self._init then
        for k3, j in pairs(v1) do
            self:updateEntry(self._memoryData.Memory.children, self._memoryData.Memory.sortedChildren, k3, j)
        end

        self:updateEntry(self._memoryData, self._memoryDataSorted, "Memory", self._totalMemory)

        return
    end

    local v2 = {}
    local v3 = {}

    for k2, i in pairs(v1) do
        self:updateEntry(v2, v3, k2, i)
    end

    self:updateEntry(self._memoryData, self._memoryDataSorted, "Memory", self._totalMemory)

    v2.PlaceMemory.children = self._placeTreeData
    v2.PlaceMemory.sortedChildren = self._placeTreeDataSorted
    v2.CoreMemory.children = self._coreTreeData
    v2.CoreMemory.sortedChildren = self._coreTreeDataSorted
    v2.PlaceScriptMemory.children = self._placeScriptTreeData
    v2.PlaceScriptMemory.sortedChildren = self._placeScriptTreeDataSorted
    v2.CoreScriptMemory.children = self._coreScriptTreeData
    v2.CoreScriptMemory.sortedChildren = self._coreScriptTreeDataSorted
    self._memoryData.Memory.children = v2
    self._memoryData.Memory.sortedChildren = v3
    self._init = true
end

function u44.totalMemSignal(a1) -- Line: 204
    return a1._totalMemoryUpdated
end

function u44.treeUpdatedSignal(a1) -- Line: 208
    return a1._treeViewUpdated
end

function u44.getSortType(a1) -- Line: 212
    return a1._sortType
end

function recursiveSort(a1, a2) -- Line: 216; upvalues: recursiveSort (val)
    table.sort(a1, a2)

    for k, v in pairs(a1) do
        if v.dataStats.sortedChildren then
            recursiveSort(v.dataStats.sortedChildren, a2)
        end
    end
end

function u44.setSortType(a1, a2) -- Line: 225; upvalues: u31 (val), recursiveSort (val)
    if not u31[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    recursiveSort(a1._memoryDataSorted, u31[a1._sortType])
end

function u44.getMemoryData(a1) -- Line: 234
    return a1._memoryDataSorted
end

function u44.isRunning(a1) -- Line: 238
    return a1._isRunning
end

function u44.start(a1) -- Line: 242; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 and not a1._statsListenerConnection then
        a1._statsListenerConnection = v1.StatsReceived:connect(function(a1_2) -- Line: 245; upvalues: a1 (val)
            if not a1_2.ServerMemoryTree then
                return
            end

            a1._lastUpdate = os.time()
            local ServerMemoryTree = a1_2.ServerMemoryTree

            if ServerMemoryTree then
                a1:updateWithTreeStats(ServerMemoryTree)
                a1._treeViewUpdated:Fire(a1._memoryDataSorted)
            end
        end)
        v1:RequestServerStats(true)

        a1._isRunning = true
    end
end

function u44.stop(a1) -- Line: 263; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 then
        v1:RequestServerStats(false)
        a1._statsListenerConnection:Disconnect()

        a1._isRunning = false
    end
end

return u44