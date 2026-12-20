-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsAggregator
-- Decompile time: 4.36 ms

local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local u11 = {}
u11.__index = u11

function u11.new(a1, a2, a3) -- Line: 18; upvalues: u11 (val), StatsUtils (val)
    local v1 = {}
    setmetatable(v1, u11)

    v1._statType = a1
    v1._numSamples = a2
    v1._pauseBetweenSamples = a3
    v1._statName = StatsUtils.StatNames[v1._statType]
    v1._statMaxName = StatsUtils.StatMaxNames[v1._statType]
    v1._samples = {}
    local v2 = a2 - 1

    for i = 0, v2 do
        v1._samples[i] = 0
    end

    v1._oldestIndex = 0
    v1._listeners = {}
    v1._nextListenerId = 1001

    return v1
end

function u11.AddListener(a1, a2) -- Line: 45
    local _nextListenerId = a1._nextListenerId
    a1._nextListenerId = a1._nextListenerId + 1
    a1._listeners[_nextListenerId] = a2

    return _nextListenerId
end

function u11.RemoveListener(a1, a2) -- Line: 52
    a1._listeners[a2] = nil
end

function u11:_notifyAllListeners() -- Line: 56
    for k, v in pairs(self._listeners) do
        v()
    end
end

function u11.StartListening(a1) -- Line: 62
    if a1._listening == true then
        return
    end

    spawn(function() -- Line: 70; upvalues: a1 (val)
        a1._listening = true

        while a1._listening do
            a1:_storeStatValue((a1:_getStatValue()))
            a1:_notifyAllListeners()
            wait(a1._pauseBetweenSamples)
        end
    end)
end

function u11.StopListening(a1) -- Line: 81
    a1._listening = false
end

function u11.GetValues(a1) -- Line: 85
    local v1
    local v2 = {}
    local v3 = a1._numSamples - 1

    for i = 0, v3 do
        v1 = (a1._oldestIndex + i) % a1._numSamples
        v2[i + 1] = a1._samples[v1]
    end

    return v2
end

function u11.GetAverage(a1) -- Line: 96
    local v1 = 0
    local v2 = a1._numSamples - 1

    for i = 0, v2 do
        v1 = v1 + a1._samples[i]
    end

    return v1 / a1._numSamples
end

function u11.GetLatestValue(a1) -- Line: 105
    return a1._samples[(a1._oldestIndex + a1._numSamples - 1) % a1._numSamples]
end

function u11:_storeStatValue(a2) -- Line: 111
    self._samples[self._oldestIndex] = a2
    self._oldestIndex = (self._oldestIndex + 1) % self._numSamples
end

function u11:_getStatValue() -- Line: 117
    local Stats = game:GetService("Stats")

    if Stats == nil then
        return 0
    end

    local PerformanceStats = Stats:FindFirstChild("PerformanceStats")

    if PerformanceStats == nil then
        return 0
    end

    local v1 = PerformanceStats:FindFirstChild(self._statName)

    if v1 == nil then
        return 0
    end

    return v1:GetValue()
end

function u11.GetTarget(a1) -- Line: 137
    local Stats = game:GetService("Stats")

    if Stats == nil then
        return 0
    end

    local PerformanceStats = Stats:FindFirstChild("PerformanceStats")

    if PerformanceStats == nil then
        return 0
    end

    local v1 = PerformanceStats:FindFirstChild(a1._statMaxName)

    if v1 == nil then
        return 0
    end

    return v1:GetValue()
end

return u11