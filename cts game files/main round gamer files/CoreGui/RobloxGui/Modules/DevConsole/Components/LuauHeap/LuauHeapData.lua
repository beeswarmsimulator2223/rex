-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.LuauHeapData
-- Decompile time: 1.88 ms

game:GetService("ScriptContext")

local HttpService = game:GetService("HttpService")
local Signal = require(script.Parent.Parent.Parent.Signal)
local getClientReplicator = require(script.Parent.Parent.Parent.Util.getClientReplicator)
local u25 = {}
u25.__index = u25

function u25.new() -- Line: 13; upvalues: u25 (val), Signal (val)
    local v1 = {}
    setmetatable(v1, u25)

    v1._serverStatsUpdated = Signal.new()
    v1._serverStatsData = {}
    v1._isRunning = false

    return v1
end

function u25.Signal(a1) -- Line: 23
    return a1._serverStatsUpdated
end

function u25.getCurrentData(a1) -- Line: 27
    return a1._serverStatsData
end

function u25.isRunning(a1) -- Line: 31
    return a1._isRunning
end

function u25.start(a1) -- Line: 35; upvalues: getClientReplicator (val), HttpService (val)
    local v1 = getClientReplicator()

    if v1 and not a1._statsListenerConnection then
        a1._statsListenerConnection = v1.StatsReceived:connect(function(a1_2)
            -- Line: 38
            -- upvalues: a1 (val), HttpService (upval)
            if a1_2 and a1_2.ServerLuauHeapData and #a1_2.ServerLuauHeapData > 0 then
                a1._serverStatsData = HttpService:JSONDecode(a1_2.ServerLuauHeapData)
                a1._serverStatsUpdated:Fire(a1._serverStatsData)
            end
        end)
        v1:RequestServerStats(true)

        a1._isRunning = true
    end
end

function u25.stop(a1) -- Line: 49
    if a1._statsListenerConnection then
        a1._statsListenerConnection:Disconnect()

        a1._statsListenerConnection = nil
    end

    a1._isRunning = false
end

return u25