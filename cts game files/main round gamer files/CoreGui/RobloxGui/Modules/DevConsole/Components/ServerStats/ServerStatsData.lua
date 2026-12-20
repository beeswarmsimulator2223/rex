-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ServerStats.ServerStatsData
-- Decompile time: 3.73 ms

local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local u21 = tonumber((settings():GetFVariable("NewDevConsoleMaxGraphCount")))
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local u30 = {}
u30.__index = u30

function u30.new() -- Line: 14; upvalues: u30 (val), Signal (val)
    local v1 = {}
    setmetatable(v1, u30)

    v1._serverStatsUpdated = Signal.new()
    v1._serverStatsPing = Signal.new()
    v1._serverStatsData = {}
    v1._serverStatsDataCount = 0
    v1._lastUpdateTime = 0
    v1._isRunning = false

    return v1
end

function u30.avgPing(a1) -- Line: 27
    return a1._serverStatsPing
end

function u30.Signal(a1) -- Line: 31
    return a1._serverStatsUpdated
end

function u30.getCurrentData(a1) -- Line: 35
    return a1._serverStatsData
end

function u30:updateValue(a2, a3) -- Line: 39; upvalues: CircularBuffer (val), u21 (val)
    local v1, v2

    if not self._serverStatsData[a2] then
        v1 = CircularBuffer.new(u21)
        v1:push_back({value = a3, time = self._lastUpdateTime})

        self._serverStatsData[a2] = {max = a3, min = a3, dataSet = v1}

        return
    end

    v1 = self._serverStatsData[a2]
    local max = v1.max
    local min = v1.min
    local v3 = {value = a3, time = self._lastUpdateTime}
    local v4 = self._serverStatsData[a2].dataSet:push_back(v3)

    if v4 then
        v2 = self._serverStatsData[a2].dataSet:iterator()
        local v5 = v2:next()

        if max == v4.value then
            max = min

            while v5 do
                max = v5.value < max and max or v5.value
                v5 = v2:next()
            end
        end

        if min == v4.value then
            min = max

            while v5 do
                min = min < v5.value and min or v5.value
                v5 = v2:next()
            end
        end
    end

    v2 = self._serverStatsData[a2]
    v2.max = max < a3 and a3 or max
    v2 = self._serverStatsData[a2]
    v2.min = min < a3 and min or a3
end

function u30.isRunning(a1) -- Line: 87
    return a1._isRunning
end

function u30.start(a1) -- Line: 91; upvalues: getClientReplicator (val)
    local v1 = getClientReplicator()

    if v1 and not a1._statsListenerConnection then
        a1._statsListenerConnection = v1.StatsReceived:connect(function(a1_2) -- Line: 94; upvalues: a1 (val)
            if a1_2 then
                a1._lastUpdateTime = os.time()
                local v1 = 0

                for k, v in pairs(a1_2) do
                    if type(v) == "number" then
                        a1:updateValue(k, v)

                        v1 = v1 + 1
                    end
                end

                a1._serverStatsDataCount = v1
                a1._serverStatsUpdated:Fire(a1._serverStatsData)

                if a1._serverStatsData["Avg Data Ping ms"] then
                    a1._serverStatsPing:Fire((a1._serverStatsData["Avg Data Ping ms"].dataSet:back()).value)
                end
            end
        end)
        v1:RequestServerStats(true)

        a1._isRunning = true
    end
end

function u30.stop(a1) -- Line: 117
    if a1._statsListenerConnection then
        a1._statsListenerConnection:Disconnect()

        a1._statsListenerConnection = nil
    end

    a1._isRunning = false
end

return u30