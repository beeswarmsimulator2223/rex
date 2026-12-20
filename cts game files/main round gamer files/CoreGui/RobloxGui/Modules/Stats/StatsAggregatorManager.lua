-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsAggregatorManager
-- Decompile time: 2.03 ms

local CoreGui = game:GetService("CoreGui")
local StatsUtils = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local StatsAggregator = require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)
local GetFFlagLazyPerfStatsInit = require(CoreGui.RobloxGui.Modules.Flags.GetFFlagLazyPerfStatsInit)
local u23 = {}
u23.__index = u23
u23.SecondsBetweenUpdate = 1
u23.NumSamplesToKeep = 20
local u26 = nil

function u23.getSingleton() -- Line: 26; upvalues: u26 (ref), u23 (val), GetFFlagLazyPerfStatsInit (val)
    if u26 == nil then
        u26 = u23.__new()

        if not GetFFlagLazyPerfStatsInit() then
            u26:StartListening()
        end
    end

    return u26
end

function u23.__new() -- Line: 36; upvalues: u23 (val), StatsUtils (val), StatsAggregator (val)
    local v1
    local v2 = {}

    setmetatable(v2, u23)

    v2._statsAggregators = {}

    for i, v in ipairs(StatsUtils.AllStatTypes) do
        v1 = StatsAggregator.new(v, u23.NumSamplesToKeep, u23.SecondsBetweenUpdate)
        v2._statsAggregators[v] = v1
    end

    return v2
end

function u23:StartListening() -- Line: 53
    for k, v in pairs(self._statsAggregators) do
        v:StartListening()
    end
end

function u23:StopListening() -- Line: 59
    for k, v in pairs(self._statsAggregators) do
        v:StopListening()
    end
end

function u23.GetAggregator(a1, a2) -- Line: 65
    return a1._statsAggregators[a2]
end

return u23