-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ServerJobs.ServerJobsData
-- Decompile time: 8.03 ms

local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local ChartHeaderNames = require(script.Parent.Parent.Parent.Constants).ServerJobsFormatting.ChartHeaderNames
local u30 = tonumber((settings():GetFVariable("NewDevConsoleMaxGraphCount")))
local u31 = {}

u31[ChartHeaderNames[1]] = function(a1, a2) -- Line: 11
    return a1.name < a2.name
end

u31[ChartHeaderNames[2]] = function(a1, a2) -- Line: 14
    return a1.dataStats.dataSet:back().data[1]
        < a2.dataStats.dataSet:back().data[1]
end

u31[ChartHeaderNames[3]] = function(a1, a2) -- Line: 17
    return a1.dataStats.dataSet:back().data[2]
        < a2.dataStats.dataSet:back().data[2]
end

u31[ChartHeaderNames[4]] = function(a1, a2) -- Line: 20
    return a1.dataStats.dataSet:back().data[3]
        < a2.dataStats.dataSet:back().data[3]
end

local minOfTable = require(script.Parent.Parent.Parent.Util.minOfTable)
local maxOfTable = require(script.Parent.Parent.Parent.Util.maxOfTable)
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local u64 = {}
u64.__index = u64

function u64.new() -- Line: 32; upvalues: u64 (val), Signal (val), ChartHeaderNames (val)
    local v1 = {}
    setmetatable(v1, u64)

    v1._serverJobsUpdated = Signal.new()
    v1._serverJobsData = {}
    v1._sortedJobsData = {}
    v1._sortType = ChartHeaderNames[1]
    v1._lastUpdate = 0
    v1._isRunning = false

    return v1
end

function u64.setSortType(a1, a2) -- Line: 46; upvalues: u31 (val)
    if not u31[a2] then
        error(string.format("attempted to pass invalid sortType: %s", (tostring(a2))), 2)
        return
    end

    a1._sortType = a2
    table.sort(a1._sortedJobsData, u31[a1._sortType])
end

function u64.getSortType(a1) -- Line: 56
    return a1._sortType
end

function u64.Signal(a1) -- Line: 60
    return a1._serverJobsUpdated
end

function u64.getCurrentData(a1) -- Line: 64
    return a1._sortedJobsData
end

function u64:updateServerJobsData(a2)
    -- Line: 68
    -- upvalues: CircularBuffer (val), u30 (val), maxOfTable (val), minOfTable (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    self._lastUpdate = os.time()
    local v9 = self

    for k, v in pairs(a2) do
        if v9._serverJobsData[k] then
            v6 = {}

            for k2, i in pairs(v9._serverJobsData[k].max) do
                v6[k2] = i
            end

            v7 = {}

            for k3, j in pairs(v9._serverJobsData[k].min) do
                v7[k3] = j
            end

            v8 = {data = v, time = v9._lastUpdate}
            v1 = v9._serverJobsData[k].dataSet:push_back(v8)

            if v1 then
                for k4, k5 in pairs(v1.data) do
                    if v6[k4] == k5 then
                        v3 = v9._serverJobsData[k].dataSet:iterator()
                        v4 = v3:next()
                        v6[k4] = v7[k4]

                        while v4 do
                            v5 = v4.data[k4] < v6[k4] and v6[k4] or v4.data[k4]
                            v6[k4] = v5
                            v4 = v3:next()
                        end
                    end
                end

                for k6, n in pairs(v1.data) do
                    if v7[k6] == n then
                        v3 = v9._serverJobsData[k].dataSet:iterator()
                        v4 = v3:next()
                        v7[k6] = v6[k6]

                        while v4 do
                            v5 = v7[k6] < v4.data[k6] and v7[k6] or v4.data[k6]
                            v7[k6] = v5
                            v4 = v3:next()
                        end
                    end
                end
            end

            v2 = v9._serverJobsData[k]
            v2.max = maxOfTable(v6, v)
            v2 = v9._serverJobsData[k]
            v2.min = minOfTable(v7, v)
        else
            v6 = CircularBuffer.new(u30)
            v6:push_back({data = v, time = v9._lastUpdate})

            v9._serverJobsData[k] = {max = v, min = v, dataSet = v6}
            table.insert(
                v9._sortedJobsData,
                {name = k, dataStats = v9._serverJobsData[k]}
            )
        end
    end
end

function u64.isRunning(a1) -- Line: 141
    return a1._isRunning
end

function u64.start(a1) -- Line: 145; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 and not a1._statsListenerConnection then
        a1._statsListenerConnection = v1.StatsReceived:connect(function(a1_2) -- Line: 148; upvalues: a1 (val)
            local Jobs = a1_2.Jobs

            if Jobs then
                a1:updateServerJobsData(Jobs)
                a1._serverJobsUpdated:Fire(a1._sortedJobsData)
            end
        end)
        v1:RequestServerStats(true)

        a1._isRunning = true
    end
end

function u64.stop(a1) -- Line: 161
    if a1._statsListenerConnection then
        a1._statsListenerConnection:Disconnect()

        a1._statsListenerConnection = nil
        a1._isRunning = false
    end
end

return u64